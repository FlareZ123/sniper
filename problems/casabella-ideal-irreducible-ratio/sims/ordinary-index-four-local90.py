"""Literal exact local generator-pair CSP, q=4 with ordinary low T.

For each minimal qT-generator g choose a pair b+c=g in target I.
All selected cross sums must be in I; each factor must omit some minimal
generator. This is equivalent to local proper decomposition by taking
qT-closures of the chosen summands and 0.
"""
from itertools import product

def local_reducible(A,s,v=1):
    q=len(A)
    G=[]
    for j in range(q):
        if j: G.append(A[j])
        if s[j]<v: G.append(A[j]+q*(2*s[j]+1))
    if len(G)<2:return False
    def inI(x):
        j=x%q; d=x-A[j]
        if d<0:return False
        z=d//q
        return z%2==0 or z>=2*s[j]+1
    mx=max(G)
    I=[inI(n) for n in range(2*mx+1)]
    domains=[[(b,g-b) for b in range(g+1) if I[b] and I[g-b]] for g in G]
    n=len(G)
    comp={}
    for i in range(n):
      for j in range(n):
        if i==j:continue
        comp[i,j]=[sum(1<<l for l,(c,d) in enumerate(domains[j]) if I[a+d] and I[c+b]) for a,b in domains[i]]
    def search(ds,remaining):
        if not remaining:return True
        i=min(remaining,key=lambda i:ds[i].bit_count())
        rem=tuple(j for j in remaining if j!=i)
        z=ds[i]
        while z:
            bit=z&-z;k=bit.bit_length()-1;z-=bit
            nd=list(ds);ok=True
            for j in rem:
                nd[j]&=comp[i,j][k]
                if not nd[j]:ok=False;break
            if ok and search(nd,rem):return True
        return False
    for p in G:
      for r in G:
        if p>r:continue
        ds=[sum(1<<k for k,(b,c) in enumerate(D) if b!=p and c!=r) for D in domains]
        if all(ds) and search(ds,tuple(range(n))):return True
    return False

def count(direction,v=1,scale=6):
    q=len(direction)+1
    A=[0]+[q*scale*d+j for j,d in enumerate(direction,1)]
    irr=[]
    for s in product(range(v+1),repeat=q):
        if not local_reducible(A,s,v):irr.append(s)
    return irr

if __name__=='__main__':
    seen={}
    for x,y,z in product(range(1,9),repeat=3):
        if not all((x-y-z,z-x-y,y-2*x,y-2*z)):continue
        k=(x>y+z,z>x+y,y>2*x,y>2*z)
        if k not in seen or sum((x,y,z))<sum(seen[k]):seen[k]=(x,y,z)
    assert len(seen)==8
    for k,d in sorted(seen.items()):
        ir=count(d)
        print(k,d,ir,flush=True)
        assert ir==([(0,1,1,1)] if not any(k) else [])
    print('all',len(seen),'sign cells, 128 decisions PASS')
