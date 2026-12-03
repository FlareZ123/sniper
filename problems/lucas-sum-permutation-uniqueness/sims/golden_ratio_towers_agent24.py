#!/usr/bin/env python3
"""Finite exact replay; analytic proof handles unbounded scales."""
from bisect import bisect_right
from collections import deque
from functools import lru_cache
from random import Random

def graph_unique(k,S):
    if k==0:return True,set()
    r=[set() for _ in range(k+1)];c=[set() for _ in range(k+1)]
    for s in S:
        for i in range(max(1,s-k),min(k,s-1)+1):
            v=s-i;r[i].add(v);c[v].add(i)
    q=deque(i for i in range(1,k+1) if len(r[i])==1);n=0;used=set()
    while q:
        i=q.popleft()
        if len(r[i])!=1:continue
        j=r[i].pop();n+=1;used.add(i+j)
        for u in c[j]:
            if u!=i:
                r[u].discard(j)
                if len(r[u])==1:q.append(u)
        c[j].clear()
    return n==k,used if n==k else set()

def greedy(k,S):
    out=[]
    while k:
        F=S[bisect_right(S,2*k)-1]
        assert k<F<=2*k,(k,F,S)
        out.append(F);k=F-1-k
    return tuple(out)

def artificial(F,k,S):
    D=[F-s for s in S if s<=k and F-s<=F-2];R={0};Q=set();n=0
    while R:
        n+=1;R={a+b for a in R for b in D if a+b<=F-2}
        if n>=2:Q.update(F-a for a in R)
    return frozenset(Q)

def unique(k,S):return _unique(k,tuple(s for s in S if s<=2*k))
@lru_cache(maxsize=400000)
def _unique(k,S):
    if k==0:return True
    if len(S)-bisect_right(S,k)!=1:return False
    F=S[-1];t=F-1-k;Q=artificial(F,k,S);T=tuple(sorted(set(S)|Q))
    return unique(t,T) and Q.isdisjoint(greedy(t,T))

def guard(S,j):
    if j<4:return False
    J,I,H,G,F,N=S[j-4:j+2];h=F-G;q=2*G-F
    if not(q>=2 and 3*h>F-2 and G+I<F+2 and 2*H<F+2):return False
    lo=max((F+1)//2,G);hi=(N-1)//2
    if lo>hi:return True
    amin,amax=F-1-hi,F-1-lo
    # These intervals are short for bounded defects, but may be long for
    # unbounded rules. The reflection inequalities are affine, so endpoints suffice.
    a,b=amin,min(amax,(H-1)//2)
    if a<=b and not(b<q<=2*a):return False
    a,b=max(amin,H),amax
    if a<=b:
        for t in (a,b):
            u=G-1-t;v=H-1-u
            if not(t<G<=2*t and u<H<=2*u and v<q<=2*v):return False
    return True

def all_scales(S):
    U=[];guards=tested=0
    for j in range(len(S)-1):
        F,N=S[j:j+2];lo,hi=(F+1)//2,(N-1)//2
        if guard(S,j):
            cand=sorted({F-1-t for t in U[j-2] if lo<=F-1-t<=hi});guards+=1
        else:
            assert hi<=900,('unguarded large scale',j,hi)
            cand=range(lo,hi+1)
        tested+=len(cand)
        us=tuple(k for k in cand if unique(k,S))
        if guard(S,j):
            assert all(S[j-2]<=2*(F-1-k)<S[j-1] and F-1-k in U[j-2] for k in us)
        U.append(us)
    return U,guards,tested

def build(seed,fn,n):
    S=list(seed)
    while len(S)<n:
        j=len(S);f=S[-1]+S[-2]+fn(j)
        if not S[-1]<f<=2*S[-1]:return None
        S.append(f)
    return tuple(S)

def width(A):return max(A)-min(A)
def gap(A):
    a=sorted(A);return max((y-x for x,y in zip(a,a[1:])),default=0)
def defect(S,j):return S[j]-S[j-1]-S[j-2]

def test():
    rng=Random(2403);counts={}
    def add(k,v=1):counts[k]=counts.get(k,0)+v
    for case in range(120):
        S=[2]
        while S[-1]<110:S.append(rng.randint(S[-1]+1,2*S[-1]))
        S=tuple(S)
        for k in range(1,61):
            u=unique(k,S);g,used=graph_unique(k,S)
            assert u==g,('general E',S,k,u,g)
            if u:assert used==set(greedy(k,S));add('graph_unique')
            add('graph_checks');add('arbitrary_E')
            if len([s for s in S if k<s<=2*k])==1:
                F=max(s for s in S if s<=2*k);add('nonempty_Q',bool(artificial(F,k,S)))
    for _ in range(500):
        A={0}|{rng.randint(-80,80) for _ in range(rng.randrange(1,14))};d=rng.randint(-50,50)
        B={0}|{d+a+b for a in A for b in A}
        assert 2*width(A)<=width(B)<=2*width(A)+abs(d)
        assert gap(B)<=max(gap(A),abs(d));add('width_gap')
    periods=[(0,),(1,),(-1,),(-2,),(-3,),(0,1),(1,-1),(-1,1),(0,0,1,1),(1,1,0,0),(0,1,1,0),(1,0,0,1),(-2,-2,-1,-1),(-3,-3,1,1),(0,0,2,2),(0,0,-1,-1),(0,1,2),(1,1,2,2,0,0),(2,-2,2,-2)]
    periods += [tuple(rng.randint(-4,4) for _ in range(rng.randint(1,8))) for _ in range(65)]
    seeds=[(2,3),(2,4),(2,3,5),(2,3,4),(2,4,7),(2,4,8),(2,3,6,11)]
    rules=[(cs,lambda j,cs=cs:cs[j%len(cs)],True) for cs in periods]
    for _ in range(12):
        cs=tuple(rng.randint(-5,5) for _ in range(90));rules.append((cs,lambda j,cs=cs:cs[j%len(cs)],False))
    rules += [((tag,),fn,False) for tag,fn in [('linear+',lambda j:j//2),('linear-',lambda j:-(j//2)),('paired+',lambda j:(j//2)**2),('paired-',lambda j:-(j//2)**2),('oscillatory',lambda j:(-1)**j*(j//3)),('paired-mixed',lambda j:(-1)**(j//2)*(j//2)),('exp-negative',lambda j:-(2**(j//4)))]]
    seen=set()
    for label,fn,periodic in rules:
        trial=seeds if isinstance(label[0],str) else rng.sample(seeds,3)
        for seed in trial:
            S=build(seed,fn,64)
            if S is None or S in seen:continue
            seen.add(S)
            if any(not guard(S,j) and (S[j+1]-1)//2>900 for j in range(len(S)-1)):continue
            U,gc,tc=all_scales(S);add('sequences');add('guarded_scales',gc);add('tested_scale_candidates',tc)
            add('unbounded_defect_rule_sequences',isinstance(label[0],str));add('absent_artificial_sequences',any(-defect(S,j)>=2 and -defect(S,j) not in S for j in range(4,len(S))))
            uset={k for group in U for k in group}
            for k in range(1,101):
                g,used=graph_unique(k,S);assert g==(k in uset),('scale exact',label,seed,k)
                if g:assert used==set(greedy(k,S));add('graph_unique')
                add('graph_checks')
            for j in range(4,len(U)):
                if not guard(S,j):continue
                F,G,H,I=S[j],S[j-1],S[j-2],S[j-3];q=2*G-F;d=G+H-F
                for k in U[j]:
                    t=F-1-k;Q=artificial(F,k,S)
                    assert Q==({q}|({d} if d>=2 else set()));assert Q.isdisjoint(greedy(t,tuple(sorted(set(S)|Q))));assert G not in greedy(k,S)
                    if t<H<2*t<G<k<F<=2*k and 4*t-F>=2:
                        add('safe_margin_checks')
                        if 18<=j<=25 and all(defect(S,a)==defect(S,a-1) for a in range(12+j%2,j+1,2)):
                            A=k-G;B=G-2*t
                            for off in {-1,1,A,-B+1,A//2,-B//2}:
                                z=G+off
                                if off and 2*t<z<=k:
                                    assert not unique(k,tuple(sorted(set(S)|{z}))),('augmented safe window',label,j,k,z)
                                    add('augmented_window_exclusions')
            if periodic:
                for p in (0,1):
                    clean=all(fn(j)==fn(j-1) for j in range(24+p,24+p+2*len(label),2))
                    add('clean_nonempty_parities' if clean and U[60+p] else 'clean_empty_parities' if clean else 'dirty_parities')
                    for j in range(48+p,63,2):
                        assert U[j]==tuple(sorted(S[j]-1-t for t in U[j-2])),('periodic tower',label,seed,j,U[j]);add('late_periodic_tower_checks')
                        if not clean:assert not U[j],('dirty tail',label,seed,j,U[j]);add('dirty_tail_checks')
            _unique.cache_clear()
    S=build((2,3),lambda j:int(j%4>=2),100);U,gc,tc=all_scales(S)
    assert U[3]==(6,7) and U[5]==(18,);k=7;add('explicit_period4_tower_levels')
    for j in range(5,99,2):
        k=S[j]-1-k;assert U[j]==(k,);assert not U[j-1];add('explicit_period4_tower_levels')
    print(dict(status='PASS',**counts))
if __name__=='__main__':test()
