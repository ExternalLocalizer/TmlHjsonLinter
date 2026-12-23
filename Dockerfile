FROM mcr.microsoft.com/dotnet/runtime:8.0

RUN apt-get update && apt-get install -y \
    curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /usr/local/bin/TmlHjsonLinter \
    https://github.com/ExternalLocalizer/TmlHjsonLinter/releases/latest/download/TmlHjsonLinter \
    && chmod +x /usr/local/bin/TmlHjsonLinter

ENTRYPOINT ["TmlHjsonLinter"]
