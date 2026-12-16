#!/usr/bin/env python3
"""Pinned CI entry point; all generated files live outside the checkout."""
import base64,hashlib,lzma,os,shutil,subprocess,sys,tarfile,tempfile,venv
from pathlib import Path
here=Path(__file__).resolve().parent
def run(*a):subprocess.run(a,check=True)
out=Path(os.environ.get('SNIPER_REPLAY_OUT',tempfile.mkdtemp(prefix='order17-result-')))
out.mkdir(parents=True,exist_ok=True)
with tempfile.TemporaryDirectory(prefix='order17-source-') as name:
 d=Path(name);src=d/'src';src.mkdir()
 archive=base64.b64decode(b''.join((here/f'source-{i:02d}.b64').read_bytes() for i in range(5)),validate=True)
 assert hashlib.sha256(archive).hexdigest()=='b0a3a300a565ae42bba31efa0316dab1efc514f6863b962e87e75fdd84574e3a'
 (d/'source.tar.xz').write_bytes(archive)
 with tarfile.open(d/'source.tar.xz','r:xz') as t:t.extractall(src,filter='data')
 shutil.copy(here/'discover86.py',src)
 venv.EnvBuilder(with_pip=True).create(d/'venv');py=str(d/'venv/bin/python')
 run(py,'-m','pip','install','numpy==2.3.5','scipy==1.17.0')
 run(py,str(src/'discover86.py'))
 raw=(src/'certs86.json').read_bytes();(out/'certs86.json.xz').write_bytes(lzma.compress(raw,preset=9))
 run(py,str(src/'replay86.py'))
 print('Regenerated literal certificate SHA256:',hashlib.sha256((out/'certs86.json.xz').read_bytes()).hexdigest(),flush=True)
