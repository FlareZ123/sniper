from functools import lru_cache
from collections import Counter
from itertools import permutations
from math import comb

def avoid(pi):
    for i in range(len(pi)-3):
        a,b=pi[i:i+2]
        if a<b:
            prev=b
            for c in pi[i+2:]:
                if a<c<b:
                    if c>prev:return False
                    prev=c
    return True

def dec(seq):return all(a>b for a,b in zip(seq,seq[1:]))
def active_min(pi):return [i for i,y in enumerate(pi) if dec([v for v in pi[i+1:] if v<y])]+[len(pi)]
def rlmax(pi):return sum(all(v<y for v in pi[i+1:]) for i,y in enumerate(pi))

@lru_cache(None)
def H(n,p,a):
    if n==0:return {a:1}
    ans=Counter()
    for m in range(1,n+1):
        for t in range(p+1):
            for b,u in T(m,a+t).items():
                for ell,v in H(n-m,p-t,b).items():ans[ell]+=u*v
    return dict(ans)

@lru_cache(None)
def T(n,p):return {ell+1:v for ell,v in H(n-1,p,0).items()}

def max_children(c):
    r=len(c)
    for b in range(r):
        for t in range(c[b]+1):yield (b+t,c[b]-t)+c[b+1:]
    yield (r,)

def max_state(pi):
    a=0;out=[]
    for i,y in enumerate(pi):
        larger=[v for v in pi[i+1:] if v>y]
        if not larger:out.append(a);a=0
        elif dec(larger):a+=1
    assert a==0
    return tuple(out)

if __name__=="__main__":
    count=0
    for n in range(1,8):
        P=[pi for pi in permutations(range(1,n+1)) if avoid(pi)]
        for pi in P:
            children=[max_state(pi[:i]+(n+1,)+pi[i:]) for i in range(n+1) if avoid(pi[:i]+(n+1,)+pi[i:])]
            assert Counter(children)==Counter(max_children(max_state(pi))),pi
        stat=Counter()
        for pi in P:
            gaps=active_min(pi);g=len(gaps);lam=sum(i<=pi.index(1) for i in gaps)
            assert 1<=lam<g
            stat[rlmax(pi),g,lam]+=1
        for p in range(5):
            for a in range(5):
                pred=Counter()
                for (ell,g,lam),c in stat.items():
                    pred[ell]+=c*sum(comb(a+t+lam-1,lam-1)*comb(p-t+g-lam-1,g-lam-1) for t in range(p+1))
                assert pred==H(n,p,a),(n,p,a,pred,H(n,p,a))
                count+=1
        print(n,len(P),sum(H(n,0,0).values()),'all checks pass')
    print('H identities checked:',count)
