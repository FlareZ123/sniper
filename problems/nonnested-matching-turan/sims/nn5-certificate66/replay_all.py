#!/usr/bin/env python3
"""Regenerate and independently replay all three deficit-two certificates."""
import base64,gzip,hashlib,json,os,pathlib,subprocess,sys,tempfile
from nn5_certificate import replay
if not __debug__:raise RuntimeError('Assertions must be enabled')
root=pathlib.Path(__file__).resolve().parent
raw=gzip.decompress(base64.b64decode((root/'cores-4-2.b64').read_bytes()))
assert hashlib.sha256(raw).hexdigest()=='b53a505d9c9176723eb6fd5f0ac984d21cc48f2aeccbb78986f45ff6ed9196b0'
cores=json.loads(raw)
assert [(c['r'],c['s'],c['deficit']) for c in cores]==[(4,0,2),(4,1,2),(4,2,2)]
solver=sys.argv[1] if len(sys.argv)>1 else os.environ.get('CADICAL','cadical')
env=dict(os.environ,CADICAL=solver)
with tempfile.TemporaryDirectory() as td:
 for c in cores:
  p=pathlib.Path(td)/f"core-4-{c['s']}-2.json"
  p.write_text(json.dumps(c))
  subprocess.run([sys.executable,str(root/'theory.py'),str(p)],cwd=td,env=env,check=True)
  out=pathlib.Path(td)/f"NN5Theory66-4-{c['s']}-2.b64"
  cert_raw=gzip.decompress(base64.b64decode(out.read_bytes()))
  cert=json.loads(cert_raw)
  assert all(cert[k]==v for k,v in c.items())
  print('INDEPENDENT REPLAY',c['s'],replay(cert,solver),'SHA256',hashlib.sha256(cert_raw).hexdigest(),flush=True)
print('All three cases PASS.')
