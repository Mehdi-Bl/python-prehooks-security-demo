"""Generate a cryptographically secure demonstration token."""

import argparse
import secrets
import string

DEFAULT_TOKEN_LENGTH = 32
MINIMUM_TOKEN_LENGTH = 16
TOKEN_ALPHABET = string.ascii_letters + string.digits


def generate_api_token(length: int = DEFAULT_TOKEN_LENGTH) -> str:
    """Return a random token with a security-conscious minimum length."""
    if length < MINIMUM_TOKEN_LENGTH:
        message = f"token length must be at least {MINIMUM_TOKEN_LENGTH}"
        raise ValueError(message)

    return "".join(secrets.choice(TOKEN_ALPHABET) for _ in range(length))


def parse_args() -> argparse.Namespace:
    """Parse command-line arguments."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--length", type=int, default=DEFAULT_TOKEN_LENGTH)
    return parser.parse_args()


def main() -> None:
    """Run the command-line interface."""
    args = parse_args()
    print(generate_api_token(args.length))


if __name__ == "__main__":
    main()
