import pytest

from secure_demo.cli import MINIMUM_TOKEN_LENGTH, TOKEN_ALPHABET, generate_api_token


def test_generate_api_token_has_requested_length_and_alphabet() -> None:
    token = generate_api_token(24)

    assert len(token) == 24
    assert set(token) <= set(TOKEN_ALPHABET)


def test_generate_api_token_rejects_short_tokens() -> None:
    with pytest.raises(ValueError, match="token length must be at least"):
        generate_api_token(MINIMUM_TOKEN_LENGTH - 1)
