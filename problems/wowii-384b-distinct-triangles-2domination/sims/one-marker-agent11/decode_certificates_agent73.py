#!/usr/bin/env python3
"""Decode Agent73's literal certificates and run the unchanged exact verifier.

Only Python's standard library is required. Place this script and its JSON
archive beside the original Agent11 sources, then run with --directory OUTPUT.
The optional source/archive paths support review from a separate checkout.
"""
import argparse
import base64
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
PINS={
    'replay.py':'655cc024cc3948cd2514850e5571b0f605b1dce4',
    'strong_relax.py':'a79e2a5b233e9dadf37628674b9683130a2ab3d6',
    'split_relax.py':'f01835e08383d04e149ff048411295ae89369da2',
    'leaf_relax.py':'d837eb8fc33b21b4966336702ab38f42e2ab00a4',
    'search.py':'34a64d108e6bd708861c188a54692c7c83b82bec',
    '../one_marker_relax_agent52.py':'5d70633ed3cb91a6755aab4347a294bd8e5d2b0c',
    '../one-marker-certs-agent52.json.gz':'fffaa988f236a7ac87713758fa0808905484b5b7',
    '../check_regular_two_marker_agent52.py':'bc4dda1cf3c7a03e2211a06c72af5d511c598630',
    '../odd-matching-switch-agent3/verify.py':'2df7e5a924ac95660ee5f5ad46cd53dcd2da77fb',
    '../odd-matching-switch-agent3/compact-m1.gz':'309a1f8510d916eeeb2851d562ec11896e380cfe',
    'frontier.txt':'d68ede0ae7af823c071797439ff713574a9d12cf',
}

def git_blob(data):
    return hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--directory',required=True,type=Path)
    ap.add_argument('--source-directory',type=Path,default=HERE)
    ap.add_argument('--archive',type=Path,default=HERE/'exact-certificates-agent73.json')
    args=ap.parse_args()
    if not __debug__:raise RuntimeError('Run without -O: original proof assertions must remain enabled')
    source=args.source_directory.resolve();target=args.directory.resolve()
    bundle=json.loads(args.archive.read_text())
    assert bundle['format']=='agent73-one-marker-certificate-archive-v1'
    assert bundle['source_git_blobs']==PINS
    for name,pin in PINS.items():assert git_blob((source/name).read_bytes())==pin,name
    records=bundle['archives']
    assert len(records)==3
    assert {r['name'] for r in records}=={f'stage{i}.json.gz' for i in (1,2,3)}
    target.mkdir(parents=True,exist_ok=True)
    for record in records:
        data=base64.b64decode(record['gzip_base64'],validate=True)
        assert hashlib.sha256(data).hexdigest()==record['sha256'],record['name']
        temporary=target/(record['name']+'.tmp')
        temporary.write_bytes(data);temporary.replace(target/record['name'])
        print('DECODED',record['name'],len(data),'bytes SHA256',record['sha256'],flush=True)
    env=os.environ.copy();env['PYTHONDONTWRITEBYTECODE']='1';env.pop('PYTHONPATH',None)
    subprocess.run([sys.executable,'-S',str(source/'replay.py'),'--verify','--directory',str(target)],env=env,check=True)
    frozen=set()
    for line in (source/'frontier.txt').read_text().splitlines():
        h,p,br,k,anchors=line.split()
        for anchor in anchors.split(','):frozen.add((int(h),tuple(map(int,p)),br,int(k),int(anchor)))
    generated={(h,tuple(p),br,k,a) for h,p,br,k,a in json.loads((target/'frontier.json').read_text())}
    assert len(frozen)==172 and generated==frozen
    print('PASS: exact frontier equality, 172 anchors,',len({r[:4] for r in generated}),'groups,',len({r[:2] for r in generated}),'profiles; by h',dict(sorted(Counter(r[0] for r in generated).items())),flush=True)
    print('PASS: all 2668 literal integer certificates verified with unchanged pinned source and Python standard library.',flush=True)

if __name__=='__main__':main()
