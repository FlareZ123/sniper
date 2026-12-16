#!/usr/bin/env python3
"""Exact diagnostics for envelope saturation and fixed-D constructions.
No external packages; graph certificates use forced core vertices.
"""
from collections import Counter
from fractions import Fraction

def B(D,k):
    s=min(k,(D-1)//2)
    return 3*k-1+s*(D-1-s)

def highphase(D,t):
    """High-degree HH phase with an inexhaustible supply of twos."""
    h=Counter({D:t})
    a=b=j=0
    while h:
        d=max(h)
        h[d]-=1
        if h[d]==0: del h[d]
        left=d
        changes=[]
        for e in sorted(h,reverse=True):
            c=min(left,h[e]); left-=c
            if c: changes.append((e,c))
            if not left: break
        if len(changes)==1 and changes[0]==(d,d): j+=1
        for e,c in changes:
            h[e]-=c
            if h[e]==0: del h[e]
        for e,c in changes:
            if e>3: h[e-1]+=c
        b+=left; a+=1
    return a,b,j

def hh(D,t,m,L):
    """Ordinary HH on finite degree counts; stop at first new zero."""
    h=Counter({D:t,2:m-t,1:L});h+=Counter()
    k=0
    while h:
        d=max(h); h[d]-=1
        if not h[d]: del h[d]
        left=d; changes=[]
        for e in sorted(h,reverse=True):
            c=min(left,h[e]);left-=c
            if c: changes.append((e,c))
            if not left:break
        assert not left, (D,t,m,L,h)
        k+=1
        if any(e==1 and c for e,c in changes): return k
        for e,c in changes:
            h[e]-=c
            if not h[e]:del h[e]
        for e,c in changes:h[e-1]+=c
    raise AssertionError('no zero')

def forced_tree(D,t,m,check_graph=True):
    L=2+t*(D-2)
    assert t<=m<=2*L and m>=2
    degrees=[0]*t; adj=[set() for _ in range(t)]
    def edge(x,y):adj[x].add(y);adj[y].add(x)
    for i in range(t-1):edge(i,i+1);degrees[i]+=1;degrees[i+1]+=1
    extra=m-t
    for i in range(t):
        arms=D-degrees[i];assert arms>=1
        for j in range(arms):
            a=min(extra,1 if j==0 else 2);extra-=a
            if check_graph:
                x=i
                for _ in range(1+a):
                    y=len(adj);adj.append(set());edge(x,y);x=y
    assert extra==0
    if check_graph:
        ds=[len(x) for x in adj]
        assert len(adj)==m+L and sum(ds)==2*(len(adj)-1)
        assert Counter(ds)==Counter({D:t,2:m-t,1:L}) or Counter(ds)==+Counter({D:t,2:m-t,1:L})
        M={i for i,d in enumerate(ds) if d>=2}
        S={next(iter(adj[i])) for i,d in enumerate(ds) if d==1}
        R={next(iter(adj[i]&M)) for i in M if len(adj[i]&M)==1}
        assert len(M)==m and M==S|R
    return L

def saturation():
    yes=no=0
    for D in range(3,41):
        for k in range(1,151):
            m=B(D,k);t=min(k,D//2);L=2+t*(D-2)
            if m<=2*L:
                assert forced_tree(D,t,m)==L
                assert hh(D,t,m,L)==k
                yes+=1
            else:
                # Independently enumerate the concave optimizer set.
                vals=[u for u in range(1,k+1) if u*(D-1-u)==m-3*k+1]
                assert vals and all(m>2*(2+u*(D-2)) for u in vals)
                no+=1
    return yes,no

def asymptotic():
    # Choose the first t >= floor(t*) for which the explicit construction fits.
    checked=0;worst=Fraction(0);per=[]
    for D in range(3,31):
        beta=Fraction(3*(D+1),D+2);a=Fraction(D-2,D+1)
        gaps=[]
        for k in [500,1000,2000,5000,10000]:
            t0=Fraction(3*(D+1)*k,2*(D-2)*(D+2))
            t=max(2,t0.numerator//t0.denominator)
            for _ in range(1000):
                ah,b,j=highphase(D,t)
                m=3*k-1-2*ah+b
                L=2+t*(D-2)
                if t+D*(D-2)<=m<=2*L:break
                if m<t+D*(D-2):
                    # Small k relative to D: use the asymptotic test only
                    # once the sufficient high-phase supply bound fits.
                    m=None;break
                t+=1
            else:raise AssertionError((D,k))
            if m is None:continue
            assert forced_tree(D,t,m,check_graph=k<=2000)==L
            assert hh(D,t,m,L)==k
            assert abs(Fraction(ah)-a*t)<=D*(D+1)
            gap=beta*k-m;gaps.append(gap);worst=max(worst,abs(gap));checked+=1
        per.append((D,len(gaps),str(max(map(abs,gaps),default=0))))
    return checked,worst,per

if __name__=='__main__':
    print('saturation attainable / excluded',*saturation())
    n,w,p=asymptotic()
    print('asymptotic explicit trees',n,'largest absolute beta*k-m',w)
    print('D, count, largest absolute gap',p)
    print('PASS')
