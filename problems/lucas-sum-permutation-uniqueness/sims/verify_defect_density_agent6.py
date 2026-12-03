"""Diagnostic replay for bounded-defect-density-agent6.md.
No external packages. Analytic proofs do not depend on these finite ranges.
"""
from bisect import bisect_right
from functools import lru_cache
from fractions import Fraction
import random

def greedy(S,k):
    p=[0]*(k+1)
    while k:
        F=max(s for s in S if s<=2*k)
        assert F>k
        t=F-1-k
        for i in range(t+1,k+1): p[i]=F-i
        k=t
    return p

def edges(S,p):
    k=len(p)-1
    return [set()]+[{p[s-x] for s in S if 1<=s-x<=k and s-x!=p[x]} for x in range(1,k+1)]

def cycle(E):
    n=len(E)-1; deg=[0]*(n+1)
    for e in E:
        for y in e: deg[y]+=1
    q=[x for x in range(1,n+1) if deg[x]==0]; c=0
    while q:
        x=q.pop(); c+=1
        for y in E[x]:
            deg[y]-=1
            if deg[y]==0: q.append(y)
    return c<n

def make(prefix,cs,n):
    S=list(prefix); d=[None]*len(S)
    while len(S)<n:
        c=cs[(len(S)-len(prefix))%len(cs)]
        S.append(2*S[-1]-c); d.append(c)
    assert all(a<b<=2*a for a,b in zip(S,S[1:]))
    return S,d

def state_values(S,cs):
    C=max(cs); values=sorted(set(cs)-{0,1}); mask={x:1<<i for i,x in enumerate(values)}; full=(1<<len(values))-1
    T=[sorted(set(S)|{c for c in values if D&mask[c]}) for D in range(full+1)]
    @lru_cache(None)
    def v(k,D):
        if k==0:return 1
        R=T[D]; j=bisect_right(R,2*k)-1; F=R[j]; t=F-1-k
        assert F>k
        if j and R[j-1]>k:return 0
        if F>C*6+10:
            assert j>=2 and 3*(F-R[j-1])>F and F>=R[j-1]+R[j-2]
            q=2*R[j-1]-F
            assert q in mask or q<=1,(S,k,D,q)
            return v(t,D|mask.get(q,0))
        p=greedy(R,k)
        return int(not cycle(edges(R,p)) and all(not (D&mask.get(i+p[i],0)) for i in range(1,k+1)))
    def b(j,D,d):
        c=d[j]; a=c//2; E=D|mask.get(c,0); H=E|mask.get(d[j-1],0)
        return sum(v(u,E) for u in range(d[j+1]//2))+sum(v(u,H) for u in range(a,c))
    return v,b,mask,full

def period_data(prefix,cs,n=15):
    S,d=make(prefix,cs,n+1); v,b,mask,full=state_values(S,cs); J=len(prefix)+2
    cnt=[sum(v(k,D) for k in range(S[J-1])) for D in range(full+1)]
    allcnt=[cnt]; checks=0
    for j in range(J,n):
        new=[cnt[D]+cnt[D|mask.get(d[j],0)]-b(j,D,d) for D in range(full+1)]
        if S[j]<=20000:
            brute=[sum(v(k,D) for k in range(S[j])) for D in range(full+1)]
            assert new==brute,(prefix,cs,j,new,brute)
            checks+=full+1
        assert all(new[D]>=new[full]>=0 for D in range(full+1))
        allcnt.append(new); cnt=new
    p=len(cs); x=allcnt[0][full]; y=S[J-1]
    B=sum(b(J+i,full,d)*2**(p-1-i) for i in range(p))
    C=sum(d[J+i]*2**(p-1-i) for i in range(p)); q=2**p-1
    density=Fraction(q*x-B,q*y-C)
    assert 0<=density<=1
    return density,checks,allcnt[-1][0],S[n-1]

def independent_checks():
    rng=random.Random(6061203); checked=0; ident=0
    cases=[([2,4,8,16],(0,2)),([2,4,8,16],(2,3)),(list(range(2,11)),(2,3,3)),(list(range(2,11)),(2,2,2,3)),([2,3,4,5,9],(4,9)),([2,3,4,5,6,11],(5,11)),([2,3,4,5,6,7,13],(4,13))]
    for _ in range(5):cases.append(([2,4,8,16],tuple(rng.randrange(5) for i in range(5))))
    for prefix,cs in cases:
        S,d=make(prefix,cs,len(prefix)+7); v,b,mask,full=state_values(S,cs)
        for D in range(full+1):
            T=sorted(set(S)|{c for c in mask if D&mask[c]})
            for k in range(min(300,(S[-1]+1)//2)):
                p=greedy(T,k)
                truth=int(not cycle(edges(T,p)) and all(not (D&mask.get(i+p[i],0)) for i in range(1,k+1)))
                assert v(k,D)==truth,(prefix,cs,D,k)
                checked+=1
        den,c,_,_=period_data(prefix,cs,len(prefix)+len(cs)+5); ident+=c
    assert (checked,ident)==(16312,382)
    print("independent matching comparisons",checked,"additional endpoint identities",ident)

def sharp_examples():
    # The following are diagnostic prefixes of the analytic constructions.
    for a in range(4,9):
        for b in range(2*a+1,2*a+10,2):
            n=b//2; l=b-a; prefix=list(range(2,n+2))+[b]
            S,d=make(prefix,(a,b),len(prefix)+7)
            v,_,_,full=state_values(S,(a,b))
            for k in range(2,min(400,(S[-1]+1)//2)):
                assert v(k,0)==v(k,full)==int(k%l==n)
    for p in range(2,7):
        for ell in range(1,p):
            cs=(3,)*ell+(2,)*(p-ell)
            density,_,_,_=period_data(list(range(2,11)),cs,24)
            assert density==0
    print("sharp residue-pair and zero-density examples PASS")

if __name__=="__main__":
    checks=0
    for cs in [(0,1),(0,2),(1,2),(2,3),(1,3),(2,4),(3,4),(0,3),(1,4),(0,2,4),(2,3,4),(2,4,2),(1,2,3),(3,3,4),(2,3,2,4),(0,4),(0,5),(2,5),(3,5),(4,5),(5,6),(4,6),(6,7),(0,2,3,4)]:
        a,c,x,y=period_data([2,4,8,16],cs)
        checks+=c
        if cs==(0,2):assert a==Fraction(11,23)
        print(cs,a,float(a),x/y)
    assert checks==732
    print("count identities",checks)
    independent_checks()
    sharp_examples()
