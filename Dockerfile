FROM ghcr.io/cirruslabs/flutter:stable

WORKDIR /app

COPY pubspec.* ./

RUN flutter pub get

COPY . .

CMD ["flutter", "build", "apk", "--release"]