# API Summary

This part uses two public REST APIs to practise sending GET requests and working with JSON.

## 1. GitHub Users API

Endpoint: `https://api.github.com/users/Saksham-ydv`

Fields used in the terminal summary:
- `login` — GitHub username
- `name` — public display name, if set
- `public_repos` — public repository count
- `followers` — follower count
- `html_url` — profile link

## 2. JSONPlaceholder Posts API

Endpoint: `https://jsonplaceholder.typicode.com/posts?_limit=10`

The script requests ten sample posts and saves the JSON response to `API/sample_posts.json`. The tracked file in this repository contains a small example response; running the script refreshes it with ten records.

## Run the collector

From the repository root:

```bash
python3 API/fetch_api_data.py
```

The script uses Python's built-in `urllib` and `json` modules. No extra package is required.

## Common HTTP status codes

- **200** — request completed successfully.
- **404** — requested resource was not found.
- **403** — request may have been rate limited or denied.
- **5xx** — server-side error.

A network connection is required. The live GitHub profile response is saved to `API/github_profile.json`, which is ignored by Git so the generated personal snapshot is not committed automatically.
