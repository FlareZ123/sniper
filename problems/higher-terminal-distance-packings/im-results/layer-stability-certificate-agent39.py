#!/usr/bin/env python3
"""Exact certificate for arbitrary-residue five-label diameter stability.

Run without options to verify the stored proof (stdlib only).
Run with --generate to regenerate it using scipy (not a trust dependency).
See layer-stability-agent39.md for the mathematical premises.
"""
from itertools import combinations, permutations
from fractions import Fraction
from math import gcd,lcm
import base64,zlib,json,sys

N=11
# x_0,...,x_4 are twice the cyclic edge weights; x_5,...,x_9
# are twice the chord weights; x_10 is the deficit delta.
EDGES=[tuple(sorted((i,(i+1)%5))) for i in range(5)]+[tuple(sorted((i,(i+2)%5))) for i in range(5)]
def unit(i):return tuple(int(i==j) for j in range(N))
def add(*vs):return tuple(sum(v[i] for v in vs) for i in range(N))
def mul(k,v):return tuple(k*x for x in v)
def sub(v,w):return add(v,mul(-1,w))
U=[unit(i) for i in range(10)];D=unit(10)
M2=sub(add(*U),mul(3,D))
Q2={}
for a,b in combinations(range(5),2):
 Q2[a,b]=Q2[b,a]=sub(add(*(U[i] for i,p in enumerate(EDGES) if (a in p)!=(b in p))),mul(2,D))
G4={(a,b,c):sub(add(Q2[a,b],Q2[a,c]),Q2[b,c]) for a in range(5) for b,c in permutations([i for i in range(5) if i!=a],2)}
base=[(sub(add(*U[5:]),mul(2,D)),0)]
for a,b in combinations(range(5),2):
 base += [(add(Q2[a,b],mul(-1,M2),D),-3),(mul(-1,Q2[a,b]),0)]
for i,j,k in combinations(range(5),3):
 for a,b,c in [(i,j,k),(i,k,j),(j,k,i)]:base.append((sub(Q2[a,b],add(Q2[a,c],Q2[b,c])),2))
# A disjunction is a tuple of options; an option is a conjunction of rows.
choices=[]; names=[]
def choice(name,opts):names.append(name);choices.append(opts)
for a,b,c,d in combinations(range(5),4):
 ms=[add(Q2[a,b],Q2[c,d]),add(Q2[a,c],Q2[b,d]),add(Q2[a,d],Q2[b,c])]
 choice(('four',a,b,c,d),[[(sub(add(ms[i],ms[j]),mul(2,M2)),0)] for i,j in combinations(range(3),2)])
for a,b in permutations(range(5),2):
 for v,z in combinations([i for i in range(5) if i not in (a,b)],2):
  p=add(Q2[v,z],mul(2,Q2[a,b]),mul(-2,M2));x=sub(Q2[a,v],Q2[a,z])
  choice(('prefix',a,b,v,z),[[(add(p,x),4)],[(sub(p,x),4)]])
for a in range(5):
 oth=[i for i in range(5) if i!=a];pp=list(combinations(oth,2))
 for b in oth:
  for (v,w),(s,t) in combinations(pp,2):
   if len({v,w,s,t})!=4:continue
   gg,hh=G4[a,v,w],G4[a,s,t];p=sub(Q2[a,b],M2);opts=[]
   for i in (v,w):
    for j in (s,t):
     opts.append([(sub(mul(2,add(p,Q2[a,i],Q2[a,j])),add(gg,hh)),8)])
     opts.append([(sub(mul(2,add(p,Q2[a,l])),g),4) for l in (i,j) for g in (gg,hh)])
   choice(('layers2',a,b,v,w,s,t),opts)

def check(tree, rows=base, seen=frozenset()):
 """Return number of nodes/leaves; each leaf proves 0 <= negative integer."""
 if 'leaf' in tree:
  cert=tree['leaf'];assert cert and len({i for i,k in cert})==len(cert)
  assert all(type(i) is int and type(k) is int and 0<=i<len(rows) and k>0 for i,k in cert)
  a=tuple(sum(k*rows[i][0][j] for i,k in cert) for j in range(N));b=sum(k*rows[i][1] for i,k in cert)
  assert min(a)>=0 and b<0, (a,b,cert)
  return (1,1)
 i=tree['branch'];assert type(i) is int and 0<=i<len(choices) and i not in seen
 children=tree['children'];assert len(children)==len(choices[i])
 subs=[check(child,rows+opt,seen|{i}) for child,opt in zip(children,choices[i])]
 return (1+sum(a for a,b in subs),sum(b for a,b in subs))

def generate():
 import numpy as np
 from scipy.optimize import linprog
 nodes=0
 def infeas_cert(rows):
  aa=np.array([a for a,b in rows]);bb=np.array([b for a,b in rows]);n=len(rows)
  res=linprog(np.ones(n),A_ub=np.vstack([-aa.T,bb]),b_ub=np.array([0]*N+[-1]),bounds=(0,None),method='highs')
  assert res.success,res
  for den in [100,1000,10000,1000000]:
   fs=[Fraction(float(x)).limit_denominator(den) for x in res.x];l=lcm(*(x.denominator for x in fs));ints=[int(x*l) for x in fs];g=gcd(*ints);ints=[x//g for x in ints]
   cert=[[i,k] for i,k in enumerate(ints) if k]
   tree={'leaf':cert}
   try:check(tree,rows);return tree
   except AssertionError:pass
  raise RuntimeError('failed rational reconstruction')
 def rec(rows,remaining):
  nonlocal nodes;nodes+=1
  aa=np.array([a for a,b in rows]);bb=np.array([b for a,b in rows]);res=linprog(np.array(add(M2,mul(2,D))),A_ub=aa,b_ub=bb,bounds=(0,None),method='highs')
  if res.status==2:return infeas_cert(rows)
  assert res.success,res;x=res.x
  def score(i):return min(max(np.dot(a,x)-b for a,b in opt) for opt in choices[i]) / (2 if names[i][0]=='layers2' else 1)
  violated=[(score(i),i) for i in remaining];violated=[(s,i) for s,i in violated if s>1e-7]
  if not violated:raise RuntimeError(('feasible',x))
  s,i=max(violated,key=lambda p:(p[0],-len(choices[p[1]])))
  return {'branch':i,'children':[rec(rows+opt,[j for j in remaining if j!=i]) for opt in choices[i]]}
 tree=rec(base,list(range(len(choices))));print('generated',nodes,'nodes',file=sys.stderr);return tree

# zlib-compressed JSON proof tree, not executable code. Every leaf and every
# option is independently checked by check(); --dump exposes the plain JSON.
CERT="eNrNWM1u5CAMvvcx5pxDDIaQvsqoh263VStVPfRa9d07CUkAgx3IzmqqkSYTgfn899lmvk5/Ph8/nl5P96i709Pr2/vfz+eP0/35a1tw3AKAIyvvz48vlx/nvrMP3Vl36vJt5m8YOpxeVAfTQ18eD99dLAF9JDLtBVglp4caveRygMkPyCB1LC8gZ4IeuIQBfi/Ge22CNb0ZIJD66sa6ss6w6AaJfLPN8+Y1zGpoifL8gh7X5ri4Sax7bY6YJ9ami2F1cTQyA+eKRUFWMxOMIIpZYOEz8aHN6ZtEncx/z2q3n8439Eoh/THQ8CrpX5fllXmLqsJF7LnYcxW4510P3kdzpVndM/jX4JiFgSSgiKK2aWG1veReUoSHGXgROY5ZSqPA/0CRuADoUJPSrLqF1UFIKx8mN6eXj9ZlPxLChaJqVjtsEz7Zq/rYXUsLc1KOYCMcHx7NTQSpkdMRUqFKQz2tKEXapiL8FOiSWIN5hc1J2ZSwriFdlgi7fyWJqSFJKgJSMG5kPBXCrBDzTV2EqaEExGNdSglsoIRpaO3ybJv2f+y9SsCP1ccoI0HrSuhfOWPuB4sYpioMG9iJcWQ698BdqkZgFvQoUy4JDsf9MCfhAda3qcCw3hRySWQ92Dh3baJ+PJ5u6pNp5jZac0J1NYuFOzQHH8Yq7C5bY2h3HOVOm52Csp5+JCmYuF6Y0ymCv+Oows29IpeuqQlXUK+bGYu9jrF339C21HCcP4T/MKI/QTLR4tW92Jt2EjKCwxjOCXCagas0ksyc/KgEfX7v5ocy2Q3FsYPJoSKMtvWX5n0YUHTsoC1HyTY5bh6HGno0WlYH5j93P6VUvCA="
if __name__=='__main__':
 tree=generate() if '--generate' in sys.argv else json.loads(zlib.decompress(base64.b64decode(CERT)))
 if '--dump' in sys.argv:print(json.dumps(tree,separators=(',',':')))
 print('PASS exact certificate: %d nodes, %d leaves'%check(tree))
