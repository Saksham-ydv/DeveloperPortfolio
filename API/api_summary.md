# GitHub API Summary

The GitHub Users API provides public information about a GitHub account.

## Endpoint

`https://api.github.com/users/Saksham-ydv`

The Python script sends an HTTP GET request and asks for a JSON response. It uses Python's built-in `urllib` and `json` modules, so no third-party package is needed.

## Response fields used

- `login`: account username
- `name`: public display name, when set
- `public_repos`: number of public repositories
- `followers`: follower count
- `html_url`: profile page

## Common status codes

- **200** – request completed successfully.
- **404** – the requested user was not found.
- **403** – the API rate limit may have been reached.
- **5xx** – a server-side error occurred.

Run `python3 API/fetch_api_data.py` from the repository root. The script writes the live response to `API/github_profile.json`. The generated response is excluded from Git by `.gitignore`.
