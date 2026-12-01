#!/usr/bin/env python3
"""Exact diagnostics for shape-threshold-agent31.md. Requires NetworkX only for atlas."""
from math import comb

def independent_coefficients(G):
    n=len(G)
    masks=[sum(1<<int(u) for u in G[v]) for v in range(n)]
    s=[0]*(n+1)
    for S in range(1<<n):
        if all(not(S&masks[i]) for i in range(n) if (S>>i)&1):
            s[S.bit_count()]+=1
    return s

def corona_coefficients(s,p):
    n=len(s)-1
    return [sum(s[i]*comb(n-i,k-i)*p**(k-i) for i in range(k+1))
            for k in range(n+1)]

def reversed_product(A,u,B,v,kmax):
    n=u+v
    fs=[A**u*B**v]
    last=0
    for j in range(min(n,kmax)):
        z=(u*B+v*A-j*(A+B))*fs[-1]+(n-j+1)*last
        nxt,rem=divmod(z,(j+1)*A*B)
        assert rem==0 and nxt>0
        last=fs[-1]
        fs.append(nxt)
    return fs

def finite_witness():
    p,r,b,a=2,14,338,2038
    n=a+r*b
    indices=(4641,4642,4657)
    j=[n-k for k in indices]
    F1=reversed_product(p+1,a,p,r*b,max(j))
    F2=reversed_product(p,n-b,p+r,b,max(j))
    F0=reversed_product(p,n,p,0,max(j))
    values=[F1[k]+F2[k]-F0[k] for k in j]
    assert values[0]>values[1]<values[2]
    print("p=2 base order",n,"corona order",(p+1)*n,
          "strict valley indices",indices,"bit lengths",[v.bit_length() for v in values])

def radical_safe(n,p):
    # n+1 <= 4*(p+sqrt(p*p-1))^2, without floating point
    z=n+1-(8*p*p-4)
    return z<=0 or z*z<=64*p*p*(p*p-1)

def atlas():
    import networkx as nx
    graphs=rows=lc=uni=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n==0:
            continue
        s=independent_coefficients(G)
        graphs+=1
        for p in (1,2,3,4,8):
            A=corona_coefficients(s,p)
            for k in range(1,n):
                m=k+1
                w=[s[i]*comb(n-i,m-i)*p**(m-i) for i in range(m+1)]
                S0=sum(w)
                Sx=sum(i*v for i,v in enumerate(w))
                Sxx=sum(i*(i-1)*v for i,v in enumerate(w))
                S1=m*S0-Sx
                S2=sum((m-i)**2*v for i,v in enumerate(w))
                assert S0==A[m]
                assert m*S0>=Sx*(p+1)
                assert Sxx*(p+1)<=(m-1)*Sx
                assert k*A[k]>=p*(n-k+1)*A[k-1]
                assert (k+1)*A[k+1]<=(p+1)*(n-k)*A[k]
                assert (A[k]**2>=A[k-1]*A[k+1])==(
                    (n-k)*(S2*S0-S1**2)<=(n-k)*S1*S0+S1**2)
                if n-k<=4*p*p:
                    assert A[k]**2>=A[k-1]*A[k+1]
                if radical_safe(n,p):
                    assert A[k]**2>=A[k-1]*A[k+1]
                    lc+=1
                rows+=1
            if n<=4*p*p*(p+1):
                descending=False
                for a,b in zip(A,A[1:]):
                    if a>b:
                        descending=True
                    if a<b:
                        assert not descending
                uni+=1
    print("PASS atlas",graphs,"interior rows",rows,
          "radical LC rows",lc,"unimodality tests",uni)

if __name__=="__main__":
    finite_witness()
    atlas()
