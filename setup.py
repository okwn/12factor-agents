from setuptools import setup, find_packages

setup(
    name="12factor-agents",
    version="0.1.0",
    description="12-factor app methodology for AI agents - TypeScript/Python",
    packages=find_packages(where="src"),
    package_dir={"": "src"},
    python_requires=">=3.10",
)