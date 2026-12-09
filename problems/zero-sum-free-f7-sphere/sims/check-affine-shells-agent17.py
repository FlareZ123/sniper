#!/usr/bin/env python3
"""Independent standard-library replay of affine-sphere extremizers and orbit totals.
Run in a directory containing files affine-C-A-K.txt from affine.cpp.
The zero-sum check uses explicit base-7 integer indices, not packed-bit shifts.
"""
import collections, itertools, pathlib, re, sys, subprocess
P=7
V=list(itertools.product(range(P), repeat=3))
I={v:i for i,v in enumerate(V)}
N=len(V)
def dot(v,w):return sum(x*y for x,y in zip(v,w))%P
def scale(v,t):return tuple(t*x%P for x in v)
def act(m,v):return tuple(sum(v[j]*m[j][i] for j in range(3))%P for i in range(3))
def add(v,w):return tuple((a+b)%P for a,b in zip(v,w))
ADD=[[I[add(v,w)] for w in V] for v in V]
NEG=[I[scale(v,6)] for v in V]
unit=[v for v in V if dot(v,v)==1]
O=[(u,v,w) for u in unit for v in unit if dot(u,v)==0 for w in unit if dot(u,w)==dot(v,w)==0]
assert len(O)==672
CENTERS={0:(1,2,3),1:(0,0,1),3:(0,1,3)}
BASE=pathlib.Path(sys.argv[1] if len(sys.argv)>1 else '.')
def check(A):
 D={0}
 for v in A:
  assert NEG[v] not in D
  shift=ADD[v];D|={shift[w] for w in D}
 return D
def verify(c,a,k):
 center=CENTERS[c];nc=scale(center,6)
 shell=[I[v] for v in V if v!=(0,0,0) and dot(add(v,nc),add(v,nc))==a]
 maps=[]
 for m in O:
  for t in (1,2,3):
   if t*t*a%7==a and scale(act(m,center),t)==center:
    maps.append(tuple(I[scale(act(m,v),t)] for v in V))
 maps=list(set(maps))
 assert all({p[x] for x in shell}==set(shell) for p in maps)
 remaining=set(shell); orbits=[]
 while remaining:
  x=min(remaining);o=sorted({p[x] for p in maps});assert set(o)<=remaining
  remaining.difference_update(o);orbits.append(o)
 orbits.sort(key=lambda o:(-len(o),o));order=[x for o in orbits for x in o];idx={v:i for i,v in enumerate(order)}
 def key(A):return tuple(sorted(idx[v] for v in A))
 f=BASE/f'affine-{c}-{a}-{k}.txt'; lines=f.read_text().splitlines();header={x:int(y) for x,y in re.findall(r'(\w+)=(\d+)',lines[0])}
 hist=collections.Counter(); images=collections.Counter(); extensions=collections.Counter();seen=set();sample=None
 for line in lines[4:]:
  A=tuple(I[tuple(map(int,v))] for v in line.split())
  assert len(A)==k==len(set(A)) and set(A)<=set(shell)
  ka=key(A); assert ka not in seen;seen.add(ka)
  orb={key(p[v] for v in A) for p in maps};assert ka==min(orb)
  D=check(A); images[len(D)]+=len(orb)
  hist[len(orb)]+=1
  if sample is None:sample=A
  if len(D)!=N:
   E=[v for v in range(N) if v not in A and NEG[v] not in D]
   extensions[len(E)]+=len(orb)
  else:extensions[0]+=len(orb)
 total=sum(s*m for s,m in hist.items());assert total==header['total'] and len(seen)==header['extremizer_orbits']
 assert len(shell)==header['points'] and len(orbits)==header['orbits']
 print(f'{c} {a}: n={len(shell)} k={k} total={total} orbits={dict(sorted(hist.items()))} images={dict(sorted(images.items()))} extensions={dict(sorted(extensions.items()))}')
 print('witness',' '.join(''.join(map(str,V[v])) for v in sample))
 up=(BASE/f'affine-{c}-{a}-{k+1}.txt').read_text().splitlines()
 assert len(up)==4 and 'total=0' in up[0] and 'extremizer_orbits=0' in up[0]
cases=[(0,a,13 if a<3 else 14) for a in (0,1,3)]+[(c,a,15 if c==a==3 else 14 if a in (0,3,5,6) else 13) for c in (1,3) for a in range(7)]
if __name__=='__main__':
 BASE.mkdir(parents=True,exist_ok=True)
 if len(sys.argv)>2:
  for c,a,k in cases:
   for j in (k,k+1):
    with (BASE/f'affine-{c}-{a}-{j}.txt').open('w') as f:
     subprocess.run([sys.argv[2],str(c),str(a),str(j)],stdout=f,check=True)
 for c,a,k in cases:verify(c,a,k)
