"""Exact diagnostics for recursive binary balance and fixed-split Hadamard obstruction."""
from itertools import product
from random import Random

def col(t,a):
    return [(-1)**((u&a).bit_count()%2) for u in range(t)]

def check_hadamard(m):
    t=1<<m
    h=[col(t,a) for a in range(1,t)]
    assert all(sum(x)==0 for x in h)
    assert all(sum(x*y for x,y in zip(h[a],h[b]))==(t if a==b else 0) for a in range(t-1) for b in range(t-1))
    for x in h:
        pos=[u for u in range(t) if x[u]>0]
        neg=[u for u in range(t) if x[u]<0]
        perm=[u for pair in zip(pos,neg) for u in pair]
        assert len(set(perm))==t and perm[0]==0
        all2=[0]*t; hi2=[0]*t
        for j in range(t):
            u,v=perm[j],perm[(j+1)%t]
            all2[u]+=1;all2[v]+=1
            if j%2==0: hi2[u]+=1;hi2[v]+=1
        assert all(y==2 for y in all2) and all(y==1 for y in hi2)
        for s in (0,1):
            own=[0]*t
            for j in range(0,t,2): own[perm[(j+s)%t]]+=1
            assert [2*y-1 for y in own]==[(-1)**s*y for y in x]
    rng=Random(13979+m)
    signs=product((-1,1),repeat=t-1) if t<=16 else (tuple(rng.choice((-1,1)) for _ in range(t-1)) for _ in range(200))
    n=0; best=t
    for s in signs:
        e2=[sum(x[u]*s0 for x,s0 in zip(h,s)) for u in range(t)]
        assert sum(e2)==0 and sum(x*x for x in e2)==t*(t-1)
        rg=max(e2)-min(e2)
        assert rg%2==0 and rg*rg>=4*(t-1)
        best=min(best,rg//2);n+=1
    return t,n,best

def test_factor():
    rng=Random(23017)
    for _ in range(50000):
        H=rng.randrange(200000);a=rng.randrange(2,100);b=rng.randrange(2,100)
        lo,hi=H//a,(H+a-1)//a
        for z in (lo,hi):
            assert H//(a*b)<=z//b<= (z+b-1)//b <= (H+a*b-1)//(a*b)
    print('50000 exact floor/ceiling composition checks PASS')

if __name__=='__main__':
    for m in range(1,8): print('Hadamard',*check_hadamard(m))
    test_factor()
