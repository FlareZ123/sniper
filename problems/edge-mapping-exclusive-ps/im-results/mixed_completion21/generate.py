#!/usr/bin/env python3
"""Exact necessary mixed-K=4 projections, Agent21, 14 December 2026.

The inherited A127/A128 encoder is imported byte-for-byte from three tracked
archives. Added constraints: A35's N<=10+q projection and mixed tag demands;
optionally A109's ordinary-step no-common-outneighbor lemma, only when the
whole step is represented. Unrepresented host vertices remain unrestricted.
"""
import argparse, hashlib, importlib.util, itertools as it, json, pathlib, sys, tarfile

ARCHIVES = {
 'Frontier127-v1.tar.gz': ('992e5c54e50ccd43293f927faa0b8dfff59d58584fd79867a1f0e2b704be57f6', {
  'frontier127.py':'359967120f552c378345417b61da89ce6e8785481e5620bee24807413f205760',
  'Check127.lean':'4bd7fbec77fba46d5272a8bae521402e0ee787fd2e07ba351680f00e8069882b'}),
 'Frontier127-v2.tar.gz': ('bdfe80753dd919de0196097b2be9be7c25560d0c998e5530b2ff4d360428887e', {
  'site127.py':'e6c034e5c4cd38a4e7869c374b920ae7a4e6ac30c3ab9ebe9926dc2425ec4168'}),
 'Frontier128-v1.tar.gz': ('97a7020ed15a636d18f8610b864bc7d73451d5b76f98a197078a64b409d5dbd7', {
  'frontier128.py':'a25f1d010d0e7522ef2af9f849a687f33bd3920717129d2247156ee45bd1351f'})}

def sha(data): return hashlib.sha256(data).hexdigest()

def load_sources(source_dir, out):
 source_dir,out=pathlib.Path(source_dir),pathlib.Path(out)
 out.mkdir(parents=True,exist_ok=True)
 for name,(expected,members) in ARCHIVES.items():
  raw=(source_dir/name).read_bytes()
  if sha(raw)!=expected: raise ValueError('archive hash mismatch: '+name)
  with tarfile.open(source_dir/name) as tar:
   for member,pin in members.items():
    info=tar.getmember(member)
    if not info.isfile() or info.size>1_000_000: raise ValueError('bad source member')
    data=tar.extractfile(info).read()
    if sha(data)!=pin: raise ValueError('member hash mismatch: '+member)
    (out/member).write_bytes(data)
 for name in ['frontier127','site127','frontier128']:
  spec=importlib.util.spec_from_file_location(name,out/(name+'.py'))
  module=importlib.util.module_from_spec(spec);sys.modules[name]=module;spec.loader.exec_module(module)
 return sys.modules['frontier127'],sys.modules['frontier128']

def add_mixed_demands(cnf,d):
 """The three-site consequences of A35, no finite profile census imported."""
 U,odd,R=d['U'],d['odd'],d['R'];G,Q,A,O=cnf.GE,cnf.EQ,cnf.AND,cnf.OR
 for v in range(3):
  cnf.add(G(2,U[v]))
  if v!=2: cnf.imp(odd[v],G(4,U[v]))
 for v in range(3,d['N']):
  cnf.imp(O(R.get((i,v),-1) for i in range(3)),G(2,U[v]))
  cnf.imp(odd[v],G(4,U[v]))

def add_ordinary_step_obstruction(cnf,d):
 """A109 Lemma1; require represented a-p-b, ordinary a->b, b's two good incidences."""
 V=range(d['N']);R,F,P=d['R'],d['F'],d['P'];A,O=cnf.AND,cnf.OR
 def r(i,a):return R.get((i,a),-1)
 def f(a,b,c):return F.get((*sorted((a,b)),c),-1) if len({a,b,c})==3 else -1
 def pair(v,a,b):return P.get((v,*sorted((a,b))),-1) if len({v,a,b})==3 else -1
 for v in V:
  leaves=[x for x in V if x!=v]
  for a,b in it.permutations(leaves,2):
   dirs=[A([pair(v,a,p),pair(v,p,b),f(a,p,b)]) for p in leaves if p not in [a,b]]
   h=A([O(dirs),f(v,a,b),-r(b,v),-r(b,a)])
   for z in leaves:
    if z not in [a,b]:cnf.add(-h,-f(v,a,z),-f(v,b,z))

def build(modules,mask,q,ordinary):
 if mask not in (17,20,48,49) or q not in (0,1):raise ValueError('unsupported case')
 base,layer=modules;n=10+q
 layer.build=lambda s,m,level=3:base.build(s,m,level,n=n)
 cnf,d,_,_=layer.build128(3,mask)
 add_mixed_demands(cnf,d)
 cnf.add(d['odd'][2] if q else -d['odd'][2])
 if ordinary:add_ordinary_step_obstruction(cnf,d)
 return cnf,d

def encoded_lines(cnf):
 yield f'p cnf {cnf.n} {len(cnf.cl)}\n'.encode()
 for clause in cnf.cl:yield (' '.join(map(str,clause))+' 0\n').encode()

def digest(cnf):
 h=hashlib.sha256()
 for data in encoded_lines(cnf):h.update(data)
 return h.hexdigest()

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('q',type=int);p.add_argument('output');p.add_argument('--ordinary',action='store_true');p.add_argument('--source-dir',type=pathlib.Path,default=pathlib.Path(__file__).resolve().parent.parent);a=p.parse_args()
 out=pathlib.Path(a.output);out.parent.mkdir(parents=True,exist_ok=True)
 modules=load_sources(a.source_dir,out.parent/'sources')
 cnf,d=build(modules,a.mask,a.q,a.ordinary)
 pin=cnf.write(out)
 print(json.dumps({'mask':a.mask,'q':a.q,'ordinary':a.ordinary,'N':d['N'],'variables':cnf.n,'clauses':len(cnf.cl),'cnf_sha256':pin},sort_keys=True))
