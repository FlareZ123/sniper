"""Exact positive small-case certificates for odd-dihedral-agent13.md."""
from itertools import product
from math import gcd

W = {
    (3,7):(0x34680,0x1fa118,[3,4,10,48,82,84]),
    (3,11):(0x13026000,0x3c478265,[3,4,12,65,121,132]),
    (3,13):(0x600b004000,0xb462449e4,[3,4,11,77,146,156]),
    (3,17):(0x139149c8a0000,0x1cce450a29324,[3,4,16,115,203,204]),
    (5,3):(0x4260,0x1f88,[3,4,9,33,56,60]),
}
def decode(mask,p,q):
    assert 0<=mask<1<<(p*q)
    return {(a,b) for a,b in product(range(p),range(q)) if mask>>(a*q+b)&1}
def check(p,q,U,V):
    assert gcd(p,q)==1 and p>1 and q>1 and p%2==q%2==1
    assert all(a!=0 and ((-a)%p,b) in U for a,b in U)
    assert all((a,(-b)%q) in V for a,b in V)
    n=2*p*q
    coords=list(product(range(2),range(p),range(q)))
    adj=[[] for _ in range(2*n)]
    for i,(k,a,b) in enumerate(coords):
        for j,(l,c,d) in enumerate(coords):
            edge= ((c-a)%p,(d-b)%q) in U if k==l else ((c+a)%p,(d+b)%q) in V
            if edge:
                adj[i].append(n+j)
                adj[n+j].append(i)
    color=[0]+[1]*(n-1)+[2]*n
    counts=[3]
    while True:
        keys=[(color[i],tuple(sorted(color[j] for j in nbr))) for i,nbr in enumerate(adj)]
        z={key:i for i,key in enumerate(sorted(set(keys)))}
        color=[z[key] for key in keys]
        if len(z)==counts[-1]:return counts
        counts.append(len(z))
        if len(z)==2*n:return counts

if __name__=="__main__":
    for (p,q),(u,v,expected) in W.items():
        counts=check(p,q,decode(u,p,q),decode(v,p,q))
        assert counts==expected and counts[-1]==4*p*q
        print(p,q,hex(u),hex(v),counts)
    print("All five small positive cases verified.")
    for mask in range(32):
        S={s for s in range(5) if mask>>s&1}
        assert any({(c-s)%5 for s in S}==S for c in range(5))
    print("All 32 C5 subsets admit the reflection used in the analytic obstruction.")
