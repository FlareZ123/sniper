#!/usr/bin/env python3
"""Reconstruct the pinned inherited standard-library certificate locally."""
import hashlib,io,pathlib,tarfile
root=pathlib.Path(__file__).resolve().parent
parts=[root.parent/f'a143-radical-section-certificate.tar.gz.part{i:02}' for i in range(4)]
data=b''.join(p.read_bytes() for p in parts)
want='49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a'
assert hashlib.sha256(data).hexdigest()==want,'Inherited archive SHA256 mismatch'
(root/'base').mkdir(exist_ok=True)
with tarfile.open(fileobj=io.BytesIO(data),mode='r:gz') as archive:
    archive.extractall(root/'base',filter='data')
print('Prepared pinned A143 base:',want)
