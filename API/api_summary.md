# API Interaction Summary

This part of the capstone uses two public REST APIs and JSON data.

## 1. What is a REST API?

A REST API lets one application request or send information to another application over HTTP. It commonly uses URLs to identify resources and returns data in formats such as JSON.

## 2. GitHub profile API

The GitHub Users API provides public information about a GitHub account.

Endpoint:

```text
https://api.github.com/users/Saksham-ydv
```

Fetch and save the response from the repository root:

```bash
curl https://api.github.com/users/Saksham-ydv > API/github_profile.json
```

Extract the four fields required by the assignment:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `name:.name` displays the public name.
- `repos:.public_repos` displays the number of public repositories.
- `followers:.followers` displays the follower count.
- `joined:.created_at` displays the account creation timestamp.

## 3. JSONPlaceholder posts API

Fetch all sample posts and save the response:

```bash
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
```

Count the posts in the response:

```bash
cat API/sample_posts.json | jq length
```

## 4. HTTP status codes

- **200 OK:** the request completed successfully.
- **404 Not Found:** the requested resource or URL was not found.

Record the status codes actually observed during your own requests. A successful response normally returns HTTP 200.

## 5. Tools used

- `curl` sends HTTP requests and saves the response.
- `jq` reads JSON and selects or counts values.
- The output files are `github_profile.json` and `sample_posts.json`.

## 6. Run the commands

Run these commands from the root of the repository. On Ubuntu, install the required tools if needed:

```bash
sudo apt update
sudo apt install curl jq -y
```

Do not submit placeholder or shortened API responses as the final evidence. Run the commands and commit the actual JSON files.
