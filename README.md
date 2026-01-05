# Supabase Daily Quote Bot

![GitHub Actions](https://github.com/your-username/supabase-daily-quote-bot/actions/workflows/daily-quote.yml/badge.svg)
![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-green)
![License](https://img.shields.io/badge/license-MIT-blue)

> 🕒 Use **GitHub Actions** as a serverless cron job to keep your **Supabase** project alive and automatically insert **daily quotes** (multi-language & multi-source).

This repository is designed to be **fork-and-run** with minimal configuration.

---

## 🧭 Architecture

```mermaid
flowchart TD
    A[GitHub Actions Cron] -->|Daily Trigger| B[Quote API Pool]
    B --> C[Normalize Data]
    C --> D[Supabase REST API]
    D --> E[(Supabase PostgreSQL)]
```

* **GitHub Actions** acts as a serverless scheduler
* Random quote source is selected per run
* Data is normalized and upserted via Supabase REST API
* Unique constraint guarantees idempotency

---

## ✨ Features

* ✅ **Prevent duplicate inserts** (idempotent & safe to rerun)
* 🌍 **Multi-language & multi-source quotes** (Chinese / English)
* 🚀 **Supabase auto keep-alive** (ideal for free / paused projects)
* ⏰ **Daily scheduled execution** via GitHub Actions
* 🚨 **Failure alerting** using GitHub Actions native notifications
* 🔐 **No server required**, secrets managed by GitHub

---

## 📦 Tech Stack

* **Supabase** (PostgreSQL + REST API)
* **GitHub Actions** (cron job)
* **jq + curl** (data processing)

---

## 📁 Repository Structure

```
.
├── .github
│   └── workflows
│       └── daily-quote.yml   # GitHub Actions cron job
├── sql
│   └── schema.sql            # Supabase table schema
├── README.md
```

---

## 🗄️ Supabase Setup

### 1️⃣ Create Table

Run the following SQL in **Supabase SQL Editor**:

```sql
create table daily_quote (
  id uuid primary key default gen_random_uuid(),
  lang text not null,              -- zh / en
  content text not null,
  author text,
  source text,
  quote_date date not null,
  created_at timestamptz default now(),
  unique (lang, quote_date)
);
```

This ensures:

* One quote per language per day
* Safe upserts (no duplicates even if workflow reruns)

---

### 2️⃣ Get Supabase Credentials

From **Supabase Dashboard → Settings → API**:

* **Project URL**
* **Service Role Key** ⚠️ (Required for server-side insert)

---

## 🔐 GitHub Secrets Configuration

In your forked repo:

**Settings → Secrets → Actions → New secrets**


| Name                   | Description                |
| ---------------------- | -------------------------- |
| `SUPABASE_URL`         | Your Supabase project URL  |
| `SUPABASE_SERVICE_KEY` | Supabase service\_role key |

---

## ⏰ GitHub Actions Workflow

The workflow is defined in:

```
.github/workflows/daily-quote.yml
```

### Schedule

```yaml
on:
  schedule:
    - cron: "0 1 * * *"   # Runs daily at 09:00 Beijing Time
  workflow_dispatch:
```

You can manually trigger it via **Actions → Run workflow**.

---

## 🌍 Quote Sources

The workflow randomly selects one source each day:


| Language | Source     | API                                                              |
| -------- | ---------- | ---------------------------------------------------------------- |
| Chinese  | Hitokoto   | [https://v1.hitokoto.cn](https://v1.hitokoto.cn/)                |
| Chinese  | Jinrishici | [https://v2.jinrishici.com](https://v2.jinrishici.com/)          |
| English  | Quotable   | [https://api.quotable.io/random](https://api.quotable.io/random) |
| English  | ZenQuotes  | [https://zenquotes.io](https://zenquotes.io/)                    |

Adding new sources only requires extending the workflow script.

---

## 🚨 Failure Alerts

If any step fails:

* ❌ GitHub Action run is marked as failed
* 📧 Email notification is sent to repo watchers

Optional:

* Add Slack / Feishu / Discord webhook in `Notify on failure` step

---

## 🧪 Example Inserted Data

```json
{
  "lang": "en",
  "content": "The best way to predict the future is to invent it.",
  "author": "Alan Kay",
  "source": "Quotable",
  "quote_date": "2026-01-05"
}
```

---

## 🚀 Why This Repo Exists

* Keep **Supabase Free projects alive**
* Create **daily content** automatically
* Demonstrate **serverless cron architecture**
* Ideal for blogs, dashboards, Chrome extensions, Web3 dApps

---

## 🌐 Live Demo (Astro)

This project can be paired with a **minimal Astro frontend** to display the daily quote.

### Demo Features

* `/daily` page shows today’s quote
* Language switch (zh / en)
* Server-side fetch from Supabase
* Zero client-side JS required

### Example Data Fetch (Astro)

```ts
---
const SUPABASE_URL = import.meta.env.PUBLIC_SUPABASE_URL;
const SUPABASE_ANON_KEY = import.meta.env.PUBLIC_SUPABASE_ANON_KEY;

const res = await fetch(
  `${SUPABASE_URL}/rest/v1/daily_quote?lang=eq.en&order=quote_date.desc&limit=1`,
  {
    headers: {
      apikey: SUPABASE_ANON_KEY,
      Authorization: `Bearer ${SUPABASE_ANON_KEY}`,
    },
  }
);

const [quote] = await res.json();
---
```

```astro
<h1>Daily Quote</h1>
<blockquote>{quote.content}</blockquote>
<p>— {quote.author}</p>
```

### Why Astro?

* Perfect for content-first pages
* Extremely fast (SSG / SSR)
* Fits well with Supabase REST API

> You can deploy the Astro demo to Vercel / Netlify in minutes.

---

## 🧩 Ideas for Extension

* 📰 Astro / Next.js frontend display
* 📱 WeChat Mini Program daily quote
* 🌐 Edge Function version (Supabase native cron)
* 🔗 Web3 signature / on-chain daily hash

---

## 🤝 Contributing

Contributions are welcome!

You can help by:

* Adding new quote sources (new languages or APIs)
* Improving failure notifications (Slack / Discord / Feishu)
* Providing frontend demo examples
* Enhancing documentation

### Development Notes

* This project intentionally avoids Node.js dependencies
* All logic runs in GitHub Actions using `bash + curl + jq`
* Keep workflows idempotent and safe to rerun

Please open an issue or pull request.

---

## 🪪 License

MIT License

---

## 🙌 Acknowledgements

* Supabase
* GitHub Actions
* Hitokoto / Jinrishici / Quotable / ZenQuotes

---

> If you find this repo useful, feel free to ⭐️ star or fork it.
>
