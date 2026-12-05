from math import comb
from collections import Counter

def packed(n):
    if n==0:
        yield ()
        return
    for w in packed(n-1):
        k=max(w,default=0)
        for a in range(1,k+1):
            yield w+(a,)
        for a in range(1,k+2):
            yield tuple(b+(b>=a) for b in w)+(a,)

def avoids(w,m,l):
    for i,b in enumerate(w):
        for a in range(1,b):
            if w[:i].count(a)>=m and w[i+1:].count(a)>=l:
                return False
    return True

def counts(d,nmax):
    c=[[0]*(nmax+1) for _ in range(nmax+1)]
    c[0][0]=1
    for n in range(1,nmax+1):
        for r in range(1,n+1):
            j=min(r,d-1)
            mul=comb(n-r+j,j)
            for k in range(1,n+1):
                c[n][k]+=mul*c[n-r][k-1]
    return c

def check(nmax=7,dmax=6):
    tables={d:counts(d,nmax) for d in range(1,dmax+1)}
    rows=0
    for n in range(nmax+1):
        ws=list(packed(n))
        assert len(ws)==len(set(ws))
        for d,c in tables.items():
            for m in range(d+1):
                l=d-m
                got=Counter(max(w,default=0) for w in ws if avoids(w,m,l))
                assert [got[k] for k in range(nmax+1)]==c[n], (d,m,n,got,c[n])
                rows+=1
            if n<nmax:
                for k in range(nmax+1):
                    left=c[n+1][k]-sum(comb(n,j)*c[n-j+1][k-1] for j in range(1,min(d-1,n)+1) if k>=1)
                    right=c[n][k]+(c[n][k-1] if k else 0)-(n==0 and k==0)
                    assert left==right,(d,n,k,left,right)
    print(f'PASS: {rows} exact refined count rows, d=1..{dmax}, n=0..{nmax}; independent derivative recurrence')
    print('d=3 unrefined:',[sum(x) for x in tables[3]])
    print('d=3 max-refined n=4:',tables[3][4][:5])
if __name__=='__main__': check()
