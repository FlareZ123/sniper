"""Apply an exact, hash-checked source delta to the edgeless replay archive."""
import gzip,json,hashlib,sys
from pathlib import Path
D=json.loads(gzip.decompress(Path(sys.argv[1]).read_bytes()))
for name,changes in D.items():
 p=Path(name);s=p.read_text();assert hashlib.sha256(s.encode()).hexdigest()==changes['base_sha256'],name
 for i,j,z in reversed(changes['ops']):s=s[:i]+z+s[j:]
 assert hashlib.sha256(s.encode()).hexdigest()==changes['result_sha256'],name;p.write_text(s)
