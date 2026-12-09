"""Seeded exact central-slice tests for symmetric interval constraints.
Diagnostic only; does not certify the conjecture beyond sampled systems.
"""
from random import Random
import sys

def precompute(n):
    m=n//2
    ranks=[[x for x in range(1<<n) if x.bit_count()==k] for k in (m-1,m)]
    masks={}
    for i in range(n):
        for j in range(i+2,n+1):
            mask=((1<<(j-i))-1)<<i
            for c in range(1,(j-i)//2+1):
                bitsets=[]
                for rr in ranks:
                    bits=bytearray((len(rr)+7)//8)
                    for p,x in enumerate(rr):
                        s=(x&mask).bit_count()
                        if c<=s<=j-i-c:
                            bits[p//8]|=1<<(p%8)
                    bitsets.append(int.from_bytes(bits,'little'))
                masks[i,j,c]=tuple(bitsets)
    return masks,tuple((1<<len(rr))-1 for rr in ranks)

def random_search(n,tests):
    assert n%2==0 and n>=2
    rng=Random(n)
    masks,allm=precompute(n)
    keys=list(masks)
    ks1=[k for k in keys if k[2]==1]
    m=n//2
    for t in range(tests):
        pool=ks1 if t%2 else keys
        iv=rng.sample(pool,rng.randint(1,min(30,len(pool))))
        a,b=allm
        for key in iv:
            ma,mb=masks[key]
            a&=ma
            b&=mb
            if not a:
                break
        aa,bb=a.bit_count(),b.bit_count()
        assert (m+1)*aa<=m*bb,(n,iv,aa,bb)
    print("passed",n,tests,flush=True)

if __name__=="__main__":
    if len(sys.argv)>1:
        random_search(int(sys.argv[1]),int(sys.argv[2]))
    else:
        for n in (8,10,12,14):
            random_search(n,100000)
