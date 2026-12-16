"""Exact descriptor checker for ordinary domination root -26."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import base64,zlib,sys

p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('minus-twenty-six-agent6.txt.zlib.b64')
data=zlib.decompress(base64.b64decode(p.read_bytes()))
assert sha256(data).hexdigest()=='387a83f9f1f5e435d1eed5134a1d2b74f1f9c73545ef132cbd0a88237a4e190e'
m=26
order=1; edges=0; branches=0; total=Counter(); maxn=0; singleton=False; rows=0
for line in data.decode().splitlines():
    k,n,R,E=map(int,line.split())
    assert k>0 and 1<=n<=13 and 0<R<1<<n and 0<=E<1<<(n*(n-1)//2)
    adj=[{i} for i in range(n)]
    bit=0
    for i in range(n):
        for j in range(i+1,n):
            if E>>bit&1:
                adj[i].add(j);adj[j].add(i)
            bit+=1
    seen={0}
    while (new:=set().union(*(adj[i] for i in seen)))!=seen:
        seen=new
    assert len(seen)==n
    marked={i for i in range(n) if R>>i&1}
    V=set(range(n))
    D=T=B=0
    for s in range(1<<n):
        S={i for i in range(n) if s>>i&1}
        cov=set().union(*(adj[i] for i in S))
        w=(-m)**len(S)
        if V<=cov:
            D+=w
            if not S&marked:B+=w
        if V-marked<=cov:T+=w
    assert T
    ratio=Fraction(D,T)
    assert ratio>0
    if n==1:
        assert B==0
        singleton=True
    for q,sign in ((ratio.numerator,1),(ratio.denominator,-1)):
        d=2
        while d*d<=q:
            while q%d==0:
                total[d]+=sign*k;q//=d
            d+=1
        if q>1:total[q]+=sign*k
    order+=k*n;edges+=k*(E.bit_count()+len(marked));branches+=k;rows+=1;maxn=max(maxn,n)
assert singleton and {p:e for p,e in total.items() if e}=={2:1,13:1}
assert (order,edges,branches,rows,maxn)==(612195,1263083,71676,470,13)
print(f'm={m} order={order} edges={edges} branches={branches} rows={rows} max_branch_order={maxn} D(-m)=0')
