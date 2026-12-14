#!/usr/bin/env python3
"""Replay all fixed deficit-three certificates. Requires Python 3 and a C++17 compiler."""
import base64,gzip,hashlib,json,lzma,pathlib,subprocess,tempfile,sys
from nn5_constraints89 import build
ROOT=pathlib.Path(__file__).resolve().parent

def encoded(paths):return b''.join(b''.join((ROOT/p).read_bytes().split()) for p in paths)
def sha(raw):return hashlib.sha256(raw).hexdigest()
def main():
 if not __debug__:raise RuntimeError('Python assertions must be enabled')
 manifest=json.loads((ROOT/'manifest.json').read_text())
 selected=sys.argv[1:];cases=manifest['cases']
 if selected:
  assert all(s in [c['name'] for c in cases] for s in selected)
  cases=[c for c in cases if c['name'] in selected]
 else:
  assert {c['name'] for c in cases}=={'s0','s1','s2','s3-pure','s3-nonstar'}
 with tempfile.TemporaryDirectory(prefix='nn5-replay-',dir=ROOT) as td:
  td=pathlib.Path(td);rup=td/'rupcheck';short=td/'shortcheck'
  subprocess.run(['g++','-O3','-std=c++17',str(ROOT/'rupcheck89.cpp'),'-o',str(rup)],check=True)
  subprocess.run(['g++','-O3','-std=c++17',str(ROOT/'short_deficit_three89.cpp'),'-o',str(short)],check=True)
  subprocess.run([str(short)],check=True)
  for item in cases:
   raw=gzip.decompress(base64.b64decode(encoded(item['theory']),validate=True))
   assert sha(raw)==item['theory_sha256']
   cert=json.loads(raw);assert cert['r']==4 and cert['deficit']==3
   s=cert['s'];kind=cert.get('kind')
   expected={'s0':(0,None),'s1':(1,'spokes-angular'),'s2':(2,'spokes-angular'),'s3-pure':(3,'pure'),'s3-nonstar':(3,'nonstar')}
   assert (s,kind)==expected[item['name']]
   C,nbase,V=build(cert)
   proof=lzma.decompress(base64.b64decode(encoded(item['proof']),validate=True))
   assert sha(proof)==item['proof_sha256']
   cnf=td/'case.cnf';pr=td/'case.rup';C.dimacs(cnf);pr.write_bytes(proof)
   result=subprocess.run([str(rup),str(cnf),str(pr)],check=True,capture_output=True,text=True)
   print(item['name'],'PASS',len(cert['axioms']),'hypotheses',len(cert['witnesses']),'chain constraints',len(cert.get('crossings',[])),'crossing constraints',len(cert.get('angles',[])),'angle constraints',len(C.back)-1,'variables',nbase,'base clauses',len(cert['cycles']),'negative-cycle clauses;',result.stdout.strip(),flush=True)
 print('ALL REQUESTED CASES PASS',flush=True)
if __name__=='__main__':main()
