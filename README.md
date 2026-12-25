# pem

Keys and certificates in the texts between `-----BEGIN` and `-----END`, after
[RFC 7468](https://www.rfc-editor.org/rfc/rfc7468), for Foundation programs.

- `Parse` reads every `Block` of a text, with its `Label` and its `Data`. What stands around the blocks is
  left out, so chains of certificates with comments work.
- `Find` returns the bytes of the first block with a label.
- `Encode` writes bytes under a label. `Text` writes a block again.
- `Header` returns what old files say about their encryption.

## Use

```
dependency pem ^0.1.0 registry foundation
dependency octets ^0.1.0 registry foundation
```

```foundation
import octets
import pem

fn certificateIn(source String) Result<octets.Octets, String> {
    pem.Find(source, "CERTIFICATE")
}
```

`gen/main.sh` makes the files of the tests with OpenSSL.

## License

MIT OR Apache-2.0.
