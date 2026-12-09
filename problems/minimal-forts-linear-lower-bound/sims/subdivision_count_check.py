"""Independent exact subset checks of weighted cycle and gluing bounds."""
from collections import Counter
from itertools import combinations
from random import Random
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"zero-forcing-irrelevant-star-centers"/"sims"))
from path_state_check import neighbors,add_paths,brute,connected,words

def conn_edges(h,E):
    if h==0:return False
    return connected(neighbors(h,E))

def blocksimple(h,E):
    if h<2:return False
    if not conn_edges(h,E):return False
    for v in range(h):
        ids={u:i for i,u in enumerate(w for w in range(h) if w!=v)}
        if not conn_edges(h-1,[(ids[a],ids[b]) for a,b in E if v not in (a,b)]):return False
    return True

def cycles(h,P):
    ans=[]
    for mask in range(1,1<<len(P)):
        d=[0]*h;E=[]
        for i,(a,b,L) in enumerate(P):
            if mask>>i&1:d[a]+=1;d[b]+=1;E.append((a,b))
        if any(x not in (0,2) for x in d):continue
        V=[v for v in range(h) if d[v]];ix={v:i for i,v in enumerate(V)}
        if conn_edges(len(V),[(ix[a],ix[b]) for a,b in E]):ans.append(mask)
    return ans

def exact_check(h,P,Ksimple=True):
    N,_=add_paths([0]*h,P);M=len(brute(N));n=len(N)
    assert 3*M>=n,(h,P,M)
    assert (3*M==n)==(n==3),(h,P,M)
    if blocksimple(h,[(a,b) for a,b,L in P]) and (h>=3 or len(P)>=2):
        C=cycles(h,P);mu=len(P)-h+1
        assert len(C)>=mu*(mu+1)//2
        for i in range(len(P)):assert sum(c>>i&1 for c in C)>=mu
        W=[len(words(L,0,0)[(0,0)]) for a,b,L in P]
        lower=0
        for c in C:
            x=1
            for i,w in enumerate(W):
                if c>>i&1:x*=w
            lower+=x
        r=1
        if any(L not in (2,4) for a,b,L in P):r=2
        else:r+=sum(L==4 for a,b,L in P)
        assert M>=lower+r,(h,P,M,lower,r)
        if Ksimple or n!=4:assert 3*M>=n+3,(h,P,M)
        return True
    return False

def main():
    C=Counter();rng=Random(13873841)
    for h in range(2,5):
        E=list(combinations(range(h),2))
        for mask in range(1,1<<len(E)):
            K=[e for i,e in enumerate(E) if mask>>i&1]
            if not conn_edges(h,K):continue
            for _ in range(12):
                P=[(*e,rng.randint(2,5)) for e in K]
                if h+sum(L-1 for a,b,L in P)>15:continue
                C['simple']+=1;C['simple_blocks']+=exact_check(h,P)
    for _ in range(800):
        h=rng.randint(2,5);E=list(combinations(range(h),2))
        P=[(*e,rng.randint(2,5)) for e in E if rng.random()<.48]
        if not conn_edges(h,[(a,b) for a,b,L in P]):continue
        if h+sum(L-1 for a,b,L in P)>15:continue
        C['simple']+=1;C['simple_blocks']+=exact_check(h,P)
    for _ in range(650):
        h=rng.randint(2,4);E=list(combinations(range(h),2))
        P=[(*rng.choice(E),rng.randint(2,5)) for i in range(rng.randint(3,8))]
        if not blocksimple(h,[(a,b) for a,b,L in P]):continue
        d=[sum(v in (a,b) for a,b,L in P) for v in range(h)]
        if min(d)<3 or h+sum(L-1 for a,b,L in P)>15:continue
        C['kernel']+=1;assert exact_check(h,P,False)
    w=[1,0,1,1]
    for L in range(4,101):w.append(w[L-2]+w[L-3])
    assert all(3*(w[L]-1)>=max(0,L-4) for L in range(2,101))
    for mu in range(2,1001):
        Cmin=mu*(mu+1)//2
        assert 3*(Cmin+1)>=5*(mu-1)+3
        assert mu==3 or 3*(Cmin+2)>=11*(mu-1)+3
    print(dict(C),'word inequalities L=2..100; cyclomatic arithmetic mu=2..1000 PASS')
if __name__=='__main__':main()
