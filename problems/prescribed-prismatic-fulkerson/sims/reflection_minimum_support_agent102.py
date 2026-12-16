"""Exact shortest common support in shifted reflection orders; direct five-cover for shift 2."""
from pentagon_phase_reflection_mix_agent102 import path,small_intervals
from minimum_matched_support_agent102 import minimum_support,matchable

def shortest(n,s):
    assert n%2==1 and s>=2 and (s==2 and n>=5 or n>=2*(s+1)**2+1)
    h=(n+2*(s+1))//(2*(s+1));r=(2*(s+1)*h-1-n)//2
    assert 0<=r<=min(h,s)
    out=[0,1]
    for j in range(1,h):
        z=2*(s+1)*j-2*min(j,r)-1
        out.extend([z,n-z])
    assert len(out)==2*h==len(set(out))
    return out

def cover2(n):
    assert n>=5 and n%2==1
    if n%6==1:C={x for x in range(6,n) if x%6 in (0,1)}
    elif n%6==3:C=set(range(6,n,3))
    else:C=set(range(4,n,3))
    H={0,1,3};return [{0},{1},{3},C,set(range(n))-C-H]

def check(n,s,intervals=False,exact=False):
    R=path(n,0,1);B=path(n,s,s+1);W=shortest(n,s)
    edges=[{frozenset((u,v)) for u,v in zip(P,P[1:]+P[:1])} for P in [R,B]]
    assert all(frozenset((u,v)) in edges[i%2] for i,(u,v) in enumerate(zip(W,W[1:]+W[:1])))
    assert all(matchable(P,set(W)) for P in (R,B))
    if intervals:assert small_intervals(R,B,n-2) is None
    if exact:assert len(minimum_support(R,B))==len(W)
    if s==2:
        C=cover2(n);assert sum(map(len,C))==n and set.union(*C)==set(range(n))
        for P in [R,B]:
            pos={x:i for i,x in enumerate(P)}
            for S in C:
                a=sorted(pos[x] for x in S)
                assert a and all((v-u)%2 for u,v in zip(a,a[1:]+[a[0]+n]))

if __name__=='__main__':
    for n in range(5,1002,2):check(n,2,n>=7 and n<=201,n<=39)
    for s in range(3,21):
        for n in range(2*(s+1)**2+1,2*(s+1)**2+101,2):check(n,s,n<=301,n<=39)
    print('1399 literal shortest cycles; 499 direct covers; exact weighted matching and full interval checks PASS')
