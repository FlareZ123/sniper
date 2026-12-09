#!/usr/bin/env python3
"""Finite equal-weight Reuleaux extremality: sharper local cap certificate.
Run global_caps_agent5.py first to regenerate the original exact records.
This checker uses only the verified original interval primitives and exact
rational scalar comparisons. No finite empirical optimization is assumed.
"""
from fractions import Fraction as F
from collections import defaultdict
from pathlib import Path
import json, time
from global_caps_agent5 import PI, shape, proposal, upper_energy, grid, lambda_grid, sincos, END

# Sharper e-position second derivative, after rotating by midpoint of
# the three contact angular slopes (pairwise slope gaps <=2).
M=F(8,3); R=F(578,1000)
assert F(7,2)*R+F(1,4)+F(1,3)<M
assert (4*R)**2+F(2,3)**2<M*M
L=F('0.66752773643232') # verified Q3 lower bound
# New near-degenerate radius; whole lambda mesh at that radius.
delta=F(1,750); m=6; n=800
triples=[(i,j,m-i-j) for i in range(m+1) for j in range(i,m+1) if m-i-j>=j]
assert len(triples)==7
U=F(0);t0=time.monotonic()
for tr in triples:
    lam=[(1-F(i,m))/2 for i in tr]
    p,h=shape(delta,lam,n);w,_,_=proposal(p);v,mu,el=upper_energy(p,h,w)
    U=max(U,v)
    print('PASS local shape',tr,'nodes',len(p),'upper',float(v),flush=True)
U+=F(4,3)*delta*delta/(m*m)
# The existing exact global records are required, not their printed rounded values.
D=defaultdict(list)
for line in Path(__file__).with_name('global_caps_agent5_records.jsonl').open():
    z=json.loads(line); D[F(z['epsilon'])].append(z)
assert sorted(D)==grid()
A=[]
for e,rs in sorted(D.items()):
    mm,tt=lambda_grid(e);assert all(z['m']==mm for z in rs)
    assert sorted(tuple(z['triple']) for z in rs)==sorted(tt)
    # Recompute the exact upper and parameter mesh penalty.
    v=max(2*F(z['M_upper'])/(1-F(z['h'])**2/32)-F(z['energy_lower']) for z in rs)
    assert all(F(z['upper'])==2*F(z['M_upper'])/(1-F(z['h'])**2/32)-F(z['energy_lower']) for z in rs)
    A.append((e,v+F(4,3)*e*e/(mm*mm)))
A=[(delta,U)]+[(e,v) for e,v in A if e>delta]
assert A[-1][0]==END
local=L-U-M*delta*delta
inter=min(min(L-u,L-v)-M*(b-a)**2/4 for (a,u),(b,v) in zip(A,A[1:]))
disk=4/(2*sincos((PI/3-END)/2)[0]*PI)
tail=L-disk.b
margin=min(local,inter,tail)
assert margin>0
# Stratified quantile sampling loss <= pi/(2 N^2).
N=1
while PI.b/(2*N*N)>=margin:N+=1
assert PI.b/(2*N*N)<margin
print('PASS local margin',float(local),'positive-radius margin',float(inter),'disk tail margin',float(tail),'N>=',N,'sec',round(time.monotonic()-t0,2),flush=True)
print('exact local cap upper',str(U),'exact finite-n margin',str(margin),flush=True)
