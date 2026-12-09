#!/usr/bin/env python3
"""Independent mark counts and exact shard coverage (all accepted signatures)."""
from pathlib import Path
import sys,math,collections,hashlib,json
K,v,lo,hi=map(int,sys.argv[1:5]);log=Path(sys.argv[5])
p=v+5;M=55-p
coeff=[1]+[0]*M
for _ in range(K):coeff=[sum(coeff[max(0,n-20):n]) for n in range(M+1)]
for n in range(K,M+1):assert coeff[n]==sum((-1)**i*math.comb(K,i)*math.comb(n-1-20*i,K-1) for i in range(K+1) if n-1-20*i>=K-1)
groups=M-K+1;profiles=sum(coeff)
sig=Path(f'sig{K}-{v}.txt');lines=sig.read_text().splitlines();vv,pp,ns,marks=map(int,lines[0].split());assert (vv,pp)==(v,p) and ns==len(lines)-1
expected={}
for line in lines[1:]:
 a=list(map(int,line.split()));i,m,aut=a[:3];assert i not in expected and m>0 and aut>0 and math.factorial(K)%aut==0;expected[i]=(m,aut)
assert set(expected)==set(range(ns)) and sum(m for m,a in expected.values())==marks
kernels=Path(f'kernels-{v}.txt').read_text().splitlines();n,kv,kp=map(int,kernels[0].split());assert n==len(kernels)-1 and (kv,kp)==(v,p)
allmark=0
for line in kernels[1:]:
 a=list(map(int,line.split()));mult=collections.Counter(zip(a[::2],a[1::2]));dp=[1]+[0]*K
 for m in mult.values():
  nxt=[0]*(K+1)
  for j in [m-1,m]:
   for k in range(K+1-j):nxt[k+j]+=dp[k]*math.comb(m,j)
  dp=nxt
 allmark+=dp[K]
assert allmark==marks
hi=min(hi,ns);assert 0<=lo<=hi<=ns
actual={};tot=collections.Counter()
for line in log.read_text().splitlines():
 s=line.split();assert s[:2]==['PASS',str(v)] and len(s[3:])%2==0;i=int(s[2]);assert i not in actual and lo<=i<hi;d=dict(zip(s[3::2],map(int,s[4::2])));assert (d['marks'],d['aut'])==expected[i];assert (d['groups'],d['profiles'],d['indexed'])==(groups,profiles,profiles*d['marks']);assert d['intervals']>=0;actual[i]=line;tot.update(d)
assert set(actual)==set(range(lo,hi));assert tot['indexed']==profiles*sum(expected[i][0] for i in range(lo,hi))
h=lambda b:hashlib.sha256(b).hexdigest()
print(json.dumps(dict(k=K,v=v,lo=lo,hi=hi,kernels=n,all_marks=marks,all_signatures=ns,groups=tot['groups'],profiles=tot['profiles'],indexed=tot['indexed'],intervals=tot['intervals'],axis=tot['axis'],box=tot['box'],point=tot['point'],pointnodes=tot['pointnodes'],marks=tot['marks'],sig_sha256=h(sig.read_bytes()),log_sorted_sha256=h(('\n'.join(actual[i] for i in sorted(actual))+'\n').encode())),sort_keys=True))
