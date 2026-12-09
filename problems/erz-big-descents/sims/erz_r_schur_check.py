"""Exact marginal and gap checks, all 64 sets of allowed triples."""
from itertools import permutations, combinations
P=('123','132','213','231','312','321')
BITS={tuple(map(int,p)):1<<i for i,p in enumerate(P)}
def mask(w):
    m=0
    for a,b,c in combinations(w,3):
        p=(1+(a>b)+(a>c),1+(b>a)+(b>c),1+(c>a)+(c>b))
        m|=BITS[p]
        if m==63:break
    return m

def good(s,r):
    a,b=bool(s&8),bool(s&16)
    if not a and not b:return True
    if a!=b:
        return not (s&1) and not (s&32 and s&(4 if a else 2))
    return s in (25,63) or (r>=3 and s in (24,26,28,30,56))

def check(N=8):
    counts={};observations=0;gap_formula=0
    for n in range(2,N+1):
        h=[[[0]*(n-1) for _ in range(64)] for _ in range(n)]
        for w in permutations(range(1,n+1)):
            ds=[w[i]-w[i+1] for i in range(n-1)]
            if max(ds)<2:continue
            s=mask(w)
            for i,g in enumerate(ds):
                for r in range(1,g):h[r][s][i]+=1
        for r in range(1,n):
            for j in range(6):
                for s in range(64):
                    if s>>j&1:h[r][s]=[a+b for a,b in zip(h[r][s],h[r][s^(1<<j)])]
            for s,row in enumerate(h[r]):
                if r>=2 and good(s,r):
                    if s==25:assert row==[int(n>=r+2)]*(n-1)
                    elif s==63:assert row==[max(0,(n-r)*(n-r-1)//2)*__import__('math').factorial(n-2)]*(n-1)
                    else:assert not any(row),(n,r,s,row)
                    observations+=1
                if s in (13,19,21,11,44,50):
                    assert sum(row)==max(0,n-r-1),(n,r,s,row)
                    gap_formula+=1
                if s in (42,52):
                    assert sum(row)==(n-2 if r==1 else 0),(n,r,s,row)
                    gap_formula+=1
            counts[n,r]=h[r]
    witnesses=0
    for r in range(2,N-2):
        for s in range(64):
            if not good(s,r):
                assert any(len(set(counts[n,r][s]))>1 for n in (r+2,r+3)),(r,s)
                witnesses+=1
        assert sum(good(s,r) for s in range(64))==(30 if r==2 else 35)
    print('good marginal checks',observations,'bad witnesses',witnesses,'moved-point gap checks',gap_formula)
if __name__=='__main__':check()
