"""Exact parity-split transfer of one-hole matchings to binary X-rays.
Covers every integer multiplicity ratio, and a sufficient Euclidean budget
for noninteger rational ratios. No solver or external packages required.
"""
from all_even_xray48 import check_unit


def euclid_cost(v,w):
    """Number of subtractive Euclidean steps before a zero entry."""
    c=0
    while v and w:
        if v<w:v,w=w,v
        k=v//w
        v-=k*w;c+=k
    return c


def middle_general(p,q,v,w):
    """One-hole matching with H=p(v+w), G=q(v+w), e=qv, A=pw.
    Integer p/q is always allowed; otherwise p>=q*euclid_cost(v,w).
    """
    assert min(p,q,v,w)>=0 and q>=1
    H=p*(v+w); G=q*(v+w); A=p*w; e=q*v; f=q*w
    if not H:return [],[]
    if not v:return list(range(H)),list(range(H))
    if not w:return list(range(G,G+H)),list(range(H))
    if v<w:
        Y,S=middle_general(p,q,w,v)
        return [H+G-1-y for y in reversed(Y)],[H-1-s for s in reversed(S)]
    assert p>=q
    Y0,S0=middle_general(p-q,q,v-w,w)
    Y=list(range(e+2*A,2*e+2*A))+list(range(A))+[A+G+y for y in Y0]
    S=list(range(A,A+e))+list(range(A))+[A+e+s for s in S0]
    assert len(Y)==len(S)==H
    return Y,S


def verify_middle(p,q,v,w):
    H=p*(v+w); G=q*(v+w); A=p*w; e=q*v
    Y,S=middle_general(p,q,v,w)
    assert sorted(Y)==list(range(A))+list(range(A+G,H+G))
    assert sorted(S)==list(range(H))
    assert all(j+y==e+2*s for j,(y,s) in enumerate(zip(Y,S)))
    return Y,S


def transfer(H,A,G,e,Y,S):
    """All four parity cases of the general one-hole -> two-level theorem."""
    assert 0<=A<=H and G>=0 and (H+e)%2==1 and (H+G+A)%2==1
    n=H+G;a=(H+e-1)//2;b=(n-1+A)//2
    c=lambda z,r:(z+1-r)//2
    r=H%2; m=H//2; l=(H+1)//2
    ha=l+c(A,r); ea=l+c(A+G,r); ta=l+c(n,r)
    hb=m+c(A,1-r); eb=m+c(A+G,1-r); tb=m+c(n,1-r)
    assert 0<=ha<=ea<=ta<=n and 0<=hb<=eb<=tb<=n
    assert ea-ha==n-tb and eb-hb==n-ta
    pairs=[]
    for j,y in enumerate(Y):
        x,z=(j//2,m+y//2) if j%2==0 else (l+y//2,j//2)
        assert x+z==a+S[j]
        pairs.append((x,z))
    pairs += list(zip(range(ha,ea),range(tb,n)))
    pairs += list(zip(range(ta,n),range(hb,eb)))
    assert sorted(x for x,y in pairs)==sorted(y for x,y in pairs)==list(range(n))
    pairs.sort(key=lambda t:sum(t));P,Q=map(list,zip(*pairs))
    scores=[a]*H+[b]*G
    assert [x+y for x,y in pairs]==[j+s for j,s in enumerate(scores)]
    return P,Q,scores


def construct(p,q,g,u,reverse=False):
    assert p>=q>=1 and g>=1 and 0<=u<=g
    H=p*g;G=q*g;A=p*u;e=q*(g-u);n=H+G
    assert (H+e)%2==1 and (n+A)%2==1
    assert p%q==0 or p>=q*euclid_cost(g-u,u)
    Y,S=verify_middle(p,q,g-u,u)
    P,Q,scores=transfer(H,A,G,e,Y,S)
    if reverse:
        P=[n-1-x for x in reversed(P)];Q=[n-1-y for y in reversed(Q)]
        scores=[n-1-s for s in reversed(scores)]
    assert sorted(P)==sorted(Q)==list(range(n))
    assert [x+y for x,y in zip(P,Q)]==[j+s for j,s in enumerate(scores)]
    return P,Q,scores


if __name__=='__main__':
    count=literal=rational=ratlit=0
    for p in range(1,31):
        for g in range(1,37):
            n=(p+1)*g
            for u in range(g+1):
                if (n-1-u)%2 or (n-1+p*u)%2:continue
                for rev in (False,True):
                    P,Q,s=construct(p,1,g,u,rev);count+=1
                    if n<=120:check_unit(P,Q,s);literal+=1
    from math import gcd
    for p in range(2,31):
        for q in range(2,p):
            if gcd(p,q)!=1:continue
            for g in range(1,25):
                n=(p+q)*g
                for u in range(g+1):
                    if (n-1-q*u)%2 or (n-1+p*u)%2:continue
                    if p<q*euclid_cost(g-u,u):continue
                    for rev in (False,True):
                        P,Q,s=construct(p,q,g,u,rev);rational+=1
                        if n<=120:check_unit(P,Q,s);ratlit+=1
    for p,q,g in ((1,1,10001),(2,1,1001),(37,1,301),(100,1,101),(1000,1,21),(4095,1,3),(101,3,601),(101,7,303)):
        for u in sorted({0,1,g//3,g//2,(2*g)//3,g-1,g}):
            n=(p+q)*g
            if (n-1-q*u)%2 or (n-1+p*u)%2:continue
            if p%q and p<q*euclid_cost(g-u,u):continue
            construct(p,q,g,u)
    print(f'PASS integer boards={count}, literal={literal}; noninteger Euclidean-budget boards={rational}, literal={ratlit}; large selected cases')
