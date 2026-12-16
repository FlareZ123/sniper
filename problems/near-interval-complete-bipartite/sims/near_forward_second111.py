#!/usr/bin/env python3
"""Exact aggregate certificate for the forward second-band coloring theorem."""
from collections import Counter, defaultdict

def construct(r,e,d):
    assert 1<=e<r and 2<=d<r and r<d*e<=2*r
    q=r-d;D=d+1;m=2*r+e;a=r+e;L=m+1;n=q*m+r;t=n+d+2
    assert e>=d+1 and q*e>=r
    groups={};holes=defaultdict(Counter);A=defaultdict(Counter)
    def add(j,b,s):
        assert j not in groups and b>=1 and 0<=s<=s+L<=t
        groups[j]=(b,s)
    def hole(j,c,z):
        b,s=groups[j];assert s<=c<s+L and z>=0
        holes[j][c]+=z;assert holes[j][c]<=b and sum(holes[j].values())<=b
    def cap(j,c):
        b,s=groups[j];return b-holes[j][c] if s<=c<s+L else 0
    def O(k):return ('O',k)
    def S(k):return ('S',k)
    def E(k):return ('E',k)
    def startv(k):return L-((k+1)*m+r)//r if k>=0 else L
    add('I',r,0)
    deficit={};remaining=r
    for c in range(D,min(2*D,r+1)):
        deficit[c]=min(e,remaining);remaining-=deficit[c]
    assert remaining==0
    for c in range(r+1):A['I'][c]=r-deficit.get(c,0)
    for k in range(q):
        P=(k+1)*m
        add(O(k),r,k*L+D);add(S(k),e,k*L+2*D);add(E(k),r,k*L+startv(k))
        J=list(range(k*L+startv(k),k*L+startv(k-1)))
        assert len(J) in (2,3) and J[-1]<=P
        old='I' if k==0 else E(k-1)
        quotas={O(k):r,S(k):e,old:groups[old][0]-sum(holes[old].values()),E(k):r-((k+1)*e%r)}
        assert sum(quotas.values())==r*len(J)
        for c in J:
            z=r
            for j in quotas:
                x=min(z,quotas[j]);hole(j,c,x);quotas[j]-=x;z-=x
            assert z==0
        assert not any(quotas.values())
        # assign A to combined ordinary group, then repair on overlap
        U=Counter({c:r for c in range(k*m+r+1,P+1)})
        A[E(k)].update({c:r for c in range(P+1,P+r+1)})
        partners=iter(range(P+1,P+1+min(r,k+D)))
        for c in J:
            delta=max(0,U[c]-cap(O(k),c)-cap(S(k),c))
            if delta:
                cp=next(partners);assert not holes[E(k)][cp] and not holes[O(k)][cp] and not holes[S(k)][cp]
                U[c]-=delta;A[E(k)][c]+=delta;U[cp]+=delta;A[E(k)][cp]-=delta
        assert sum(U.values())==r*a
        lo={c:max(0,x-cap(O(k),c)) for c,x in U.items()}
        hi={c:min(x,cap(S(k),c)) for c,x in U.items()}
        assert all(lo[c]<=hi[c] for c in U)
        assert sum(lo.values())<=r*e<=sum(hi.values()),(r,e,k,sum(lo.values()),r*e,sum(hi.values()))
        rem=r*e-sum(lo.values())
        for c,x in U.items():
            v=lo[c]+min(rem,hi[c]-lo[c]);rem-=v-lo[c]
            A[S(k)][c]=v;A[O(k)][c]=x-v
        assert rem==0
    assert startv(q-1)==2*D
    x=q*e%r;assert x==2*r-d*e
    hole(E(q-1),t-1,x)
    deg=[0]*t;ac=[0]*t
    for j,(b,s) in groups.items():
        assert sum(holes[j].values())==b
        assert sum(A[j].values())==r*b
        assert all(0<=x<=cap(j,c) for c,x in A[j].items())
        for c in range(s,s+L):deg[c]+=cap(j,c);ac[c]+=A[j][c]
    assert sum(b for b,s in groups.values())==n
    assert ac==[r-deficit.get(c,0) for c in range(n+1)]+[0]*D
    assert deg==[r]*D+[2*r]*D+[m]*(n+1-2*D)+[a]*(D-1)+[a-x],(r,e,deg[-10:])
    assert all(0<=deg[c]-ac[c]<=a and (c>=D or deg[c]==ac[c]) for c in range(t))
    assert all(deg)
    return groups,holes,A

if __name__=='__main__':
    N=0
    for r in range(4,51):
        for d in range(2,r):
            for e in range(d+1,r):
                if r<d*e<=2*r and (r-d)*e>=r:
                    try:construct(r,e,d)
                    except Exception:
                        print('FAIL',r,e,d,flush=True);raise
                    N+=1
    print('passed',N)
