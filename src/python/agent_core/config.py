import os


class Config:
    """Configuration management following 12-factor app principles."""

    def __init__(self):
        self.debug = os.getenv("DEBUG", "false").lower() == "true"
        self.log_level = os.getenv("LOG_LEVEL", "INFO")
        self.api_key = os.getenv("API_KEY", "")
        self.model = os.getenv("MODEL", "gpt-4")

    def to_dict(self):
        return {
            "debug": self.debug,
            "log_level": self.log_level,
            "api_key": self.api_key,
            "model": self.model,
        }