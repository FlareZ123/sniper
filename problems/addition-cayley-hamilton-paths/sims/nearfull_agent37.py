#!/usr/bin/env python3
"""Near-full mixed-color endpoint factors; independent full graph replay.
Uses coordinates ia+jb, ma=0, db=ha, -r<=j<=r.
"""
from math import gcd
from multiwind_agent37 import components


def first_good(a,delta):
    """First t>=0 satisfying the gcd/same-half criterion; None if impossible."""
    if a==1:return 0
    g=gcd(a,delta)
    if g==3:return 0
    if g>3:return None
    u=pow(delta,-1,a);k=a//2
    if u>k:return 0
    w=a-2*u;l0=(u+w-1)//w;l1=(k+w)//w
    return 2*l0-(l0==l1)


def reflection_formula(n,a,b):
    """Two reversal matchings with middle block length two; endpoint cases allowed."""
    a,b=max(a,b),min(a,b);D=a-b
    assert D>0 and D%2
    if D==1:return 1
    g=gcd(n+2,D);al=(-b-1)%D
    if g>1:return (g+3)//2 if (al-1)%g==0 else (g-1)//2
    z=al*pow(2,-1,D)%D;inv=pow(n+2,-1,D)
    u=(-z*inv)%D;v=((1-z)*inv)%D
    return 1 if (0<u<=D//2)==(0<v<=D//2) else 2


def meander(n,a,b):
    E=[]
    for x in (a,b):
        for lo,hi in ((0,x),(x,x+2),(x+2,n)):
            for i in range(lo,hi):
                j=lo+hi-1-i
                if i<j:E.append((i,j))
    return components(n,E)


def reduced(n,a,b):
    a,b=max(a,b),min(a,b);D=a-b;R=n-a-2
    E=[(0,1),(D,D+1)]
    for i in range(D):
        j=(-b-1-i)%D
        if i<j:E.append((i,j))
        j=(R-1-i)%D
        if i<j:E.append((i+2,j+2))
    return components(D+2,E)


def direct(m,d,h,t,C):
    """Uniform first r-1 pairs (C color-1), mixed near-full final pair."""
    r=(d-1)//2;k=(m-1)//2;x=(-t)%m
    assert 0<=t<=k and 0<=C<=r-1
    def v(i,j):return i%m+(j+r)*m
    def dec(u):return u%m,u//m-r
    def norm(i,j):
        carry,j0=divmod(j+r,d)
        return (i+carry*h)%m,j0-r
    edges=[];adj=[set()for _ in range(m*d)]
    def edge(u,w):
        assert u!=w and w not in adj[u]
        i,j=dec(u);p,q=dec(w)
        assert norm(i+p,j+q) in {(0,0),(1,0),(0,1)}
        edges.append((u,w));adj[u].add(w);adj[w].add(u)
    P=[0]+[v0%m for i in range(1,k+1) for v0 in (i,-i)]
    cut=set(range(0,2*t,2))|set(range(2*t+1,m-1,2))
    for i,(u,w) in enumerate(zip(P,P[1:])):
        if i not in cut:edge(v(u,0),v(w,0))
    hole=x
    for j in range(1,r):
        e=int(j<=C);entries=set(range(m))-{(-hole)%m}
        for i in entries:edge(v(-i,-(j-1)),v(i,j))
        for i in range(m):
            for color in (0,1):
                if color==e and i in entries:continue
                edge(v(i,j),v(color-i,-j))
        hole=(hole+e)%m
    # Opposite pair coordinate w=-i for the positive coset, y for negative.
    # Its cycle is +w,-(w+1),+(w+1),... . Delete the unique matching
    # that leaves +hole and -(h/2) uncovered.
    z=h*pow(2,-1,m)%m
    cy=[(hole+j//2)%m if j%2==0 else (hole+(j+1)//2)%m+m for j in range(2*m)]
    u=cy.index(z+m);assert u%2==1
    removed=set()
    for lo,hi in ((1,u),(u+1,2*m)):
        for i in range(lo,hi,2):removed.add(tuple(sorted((cy[i],cy[i+1]))))
    for w in range(m):
        if w!=hole:edge(v(w,-(r-1)),v(-w,r))
        for y in (w,(w+1)%m):
            if (w,y+m) not in removed:edge(v(-w,r),v(y,-r))
        y=(h-w)%m
        if w<y:edge(v(w,-r),v(y,-r))
    ends={v(0,0),v(k+1,0)}
    assert all(len(a)==(1 if u in ends else 2) for u,a in enumerate(adj))
    return components(m*d,edges)


def formula(m,h,t):
    hh=(h+2*t)%m
    if hh==1:return None # isolated triangle in the opposite pair
    a=m-3 if hh==0 else 2*(hh//2)-2
    return reflection_formula(m-1,a,2*t-1)


def criterion(m,h):
    h%=m
    if h<=3:return True
    h=min(h,m+3-h)
    if h%2==0:return gcd(m+1,h-1)<=3
    D1=gcd(m+1,h-2);D2=gcd(m+1,h)
    return D1<=3 or D2==3 or (D2==1 and m%h!=1)


def analytic_witness(m,h):
    """Return carry after optional reflection, t. None iff criterion fails.
    Trivial h<=3 can use the earlier two-arm theorem instead.
    """
    h%=m
    if h<=3:return None
    for hh in {h,(3-h)%m}:
        if hh%2==0:a,b=hh-1,m+2-hh;T=(b-3)//2
        else:a,b=hh-2,m+1-hh;T=(b-1)//2
        t=first_good(a,m+1)
        if t is not None and 0<=t<=T:return hh,t
    return None


if __name__=='__main__':
    tests=0
    for n in range(4,122,2):
        for a in range(0,n-1,2):
            for b in range(1,n-2,2):
                assert meander(n,a,b)==reduced(n,a,b)==reflection_formula(n,a,b)
                tests+=1
    print(tests,'three-by-three reflection component checks PASS')
    tests=verts=0
    for m in range(3,52,2):
        for h in range(m):
            for t in range(m//2+1):
                z=formula(m,h,t);p=direct(m,3,h,t,0)
                assert (p>1 if z is None else p==z),(m,h,t,p,z)
                tests+=1;verts+=3*m
    print(tests,'direct index-three factors,',verts,'vertices PASS')
    tests=0
    for m in range(3,32,2):
        for h in range(m):
            for t in range(m//2+1):
                for d in (7,11,15):
                    C=(d-3)//4;z=formula(m,(h-2*C)%m,t)
                    p=direct(m,d,h,t,C)
                    assert (p>1 if z is None else p==z),(m,d,h,t,p,z)
                    tests+=1
    print(tests,'balanced-pair higher-index factors PASS')
    tests=0
    for a in range(3,300,2):
        for delta in range(1,a):
            if gcd(a,delta)!=1:continue
            v=pow(delta,-1,a);k=a//2
            t=next(t for t in range(a) if (0<t*v%a<=k)==(0<(t+1)*v%a<=k))
            assert first_good(a,delta)==t
            tests+=1
    print(tests,'first-good arithmetic checks PASS')
    tests=good=0
    for m in range(5,1502,2):
        for h in range(4,(m+3)//2+1):
            w=analytic_witness(m,h)
            assert (w is not None)==criterion(m,h),(m,h,w)
            if w is not None:assert formula(m,*w)==1;good+=1
            tests+=1
    print(tests,'reflected nontrivial carry classes,',good,'near-full certified; arithmetic classification PASS')
