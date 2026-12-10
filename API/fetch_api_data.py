#!/usr/bin/env python3
"""Collect public GitHub profile data and sample posts from JSONPlaceholder."""
import json
import sys
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

USERNAME = "Saksham-ydv"


def get_json(url):
    request = Request(
        url,
        headers={
            "Accept": "application/json",
            "User-Agent": "CS-Fundamentals-Capstone",
        },
    )
    with urlopen(request, timeout=15) as response:
        return json.load(response)


def save_json(path, data):
    with open(path, "w", encoding="utf-8") as file:
        json.dump(data, file, indent=2)


def main():
    try:
        profile = get_json(f"https://api.github.com/users/{USERNAME}")
        posts = get_json("https://jsonplaceholder.typicode.com/posts?_limit=10")
    except HTTPError as error:
        print(f"API returned HTTP {error.code}.")
        sys.exit(1)
    except URLError as error:
        print(f"Could not connect to an API: {error.reason}")
        sys.exit(1)
    except TimeoutError:
        print("The API request timed out.")
        sys.exit(1)

    save_json("API/github_profile.json", profile)
    save_json("API/sample_posts.json", posts)

    print("GitHub profile summary")
    print("----------------------")
    print(f"Username: {profile.get('login', 'Not available')}")
    print(f"Name: {profile.get('name') or 'Not provided'}")
    print(f"Public repositories: {profile.get('public_repos', 0)}")
    print(f"Followers: {profile.get('followers', 0)}")
    print(f"Profile: {profile.get('html_url', '')}")
    print(f"\nSaved {len(posts)} sample posts to API/sample_posts.json")


if __name__ == "__main__":
    main()
