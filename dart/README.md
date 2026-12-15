# URL Unshortener API - Dart/Flutter Client

URL Unshortener expands shortened links to reveal their final destination URL and destination domain. Send any short link to inspect the resolved address, redirect count, final HTTP status and whether the link's own domain is a known URL shortener; paid plans add the full redirect chain with each hop's status, a phishing check on the destination, and loop and HTTPS-downgrade flags.

[![pub package](https://img.shields.io/pub/v/apiverve_urlunshortener.svg)](https://pub.dev/packages/apiverve_urlunshortener)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [URL Unshortener API](https://apiverve.com/marketplace/urlunshortener?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_urlunshortener: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_urlunshortener/apiverve_urlunshortener.dart';

void main() async {
  final client = UrlunshortenerClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'url': 'https://bit.ly/3k3j4'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "source": "https://bit.ly/3k3j4",
    "destination": "http://www.allclimbing.com/archive/2009/09/climbing-video-alex-puccio-on-trice-v12/",
    "unshortened": true,
    "redirectCount": 1,
    "destinationDomain": "www.allclimbing.com",
    "redirectChain": [
      "https://bit.ly/3k3j4",
      "http://www.allclimbing.com/archive/2009/09/climbing-video-alex-puccio-on-trice-v12/"
    ],
    "finalStatusCode": 200,
    "isShortener": true,
    "hops": [
      {
        "url": "https://bit.ly/3k3j4",
        "status": 301
      },
      {
        "url": "http://www.allclimbing.com/archive/2009/09/climbing-video-alex-puccio-on-trice-v12/",
        "status": 200
      }
    ],
    "loopDetected": false,
    "httpsDowngrade": true,
    "destinationPhishing": false
  }
}
```

## API Reference

- **API Home:** [URL Unshortener API](https://apiverve.com/marketplace/urlunshortener?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/urlunshortener](https://docs.apiverve.com/ref/urlunshortener?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
