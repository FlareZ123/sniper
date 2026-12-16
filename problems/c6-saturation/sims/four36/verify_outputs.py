from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parent
manifest=json.loads((root/'manifest.json').read_text())
for name,expected in manifest['generated_output_hashes'].items():
    p=root/name
    h=hashlib.sha256()
    with p.open('rb') as f:
        for block in iter(lambda:f.read(1048576),b''):h.update(block)
    assert p.stat().st_size==expected['bytes'], name
    assert h.hexdigest()==expected['sha256'], name
print('PASS: all recorded completed-output hashes match; incomplete patterns remain outside this claim.')
