#!/usr/bin/env python3
"""Fetch public GitHub profile information using Python's standard library."""
import json
import sys
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

USERNAME = "Saksham-ydv"
API_URL = f"https://api.github.com/users/{USERNAME}"


def main():
    request = Request(
        API_URL,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "CS-Fundamentals-Capstone",
        },
    )

    try:
        with urlopen(request, timeout=15) as response:
            data = json.load(response)
    except HTTPError as error:
        print(f"GitHub API returned HTTP {error.code}.")
        sys.exit(1)
    except URLError as error:
        print(f"Could not connect to GitHub: {error.reason}")
        sys.exit(1)

    print("GitHub profile summary")
    print("----------------------")
    print(f"Username: {data.get('login', 'Not available')}")
    print(f"Name: {data.get('name') or 'Not provided'}")
    print(f"Public repositories: {data.get('public_repos', 0)}")
    print(f"Followers: {data.get('followers', 0)}")
    print(f"Profile: {data.get('html_url', '')}")

    with open("API/github_profile.json", "w", encoding="utf-8") as file:
        json.dump(data, file, indent=2)

    print("\nRaw response saved to API/github_profile.json")


if __name__ == "__main__":
    main()
