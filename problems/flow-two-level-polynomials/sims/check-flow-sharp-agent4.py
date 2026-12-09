#!/usr/bin/env python3
"""Independent exact regression for support expansion and sharp truncation."""
from collections import Counter
from itertools import combinations, product
from math import comb, factorial, prod


def mul(p,q,R):
    out=[0]*(min(R+1,len(p)+len(q)-1))
    for i,x in enumerate(p):
        if x:
            for j,y in enumerate(q[:R-i+1]):
                out[i+j]+=x*y
    return out


def add_shift(out,p,r,factor=1):
    for j,x in enumerate(p[:len(out)-r]):
        out[r+j]+=factor*x


def binpoly(n,R):
    return [(-1)**i*comb(n,i) for i in range(min(n,R)+1)]


def submasks(mask):
    x=mask
    while True:
        yield x
        if not x: return
        x=(x-1)&mask


def beta(n,edges,mask):
    p=list(range(n)); c=n
    def root(x):
        while p[x]!=x: x=p[x]
        return x
    for i,(u,v) in enumerate(edges):
        if mask>>i&1:
            u,v=root(u),root(v)
            if u!=v: p[u]=v; c-=1
    return mask.bit_count()-n+c


def local_audit():
    checks=0
    for n in range(1,6):
        edges=list(combinations(range(n),2)); N=1<<len(edges)
        bet=[beta(n,edges,S) for S in range(N)]
        flow=[]
        for H in range(N):
            e=H.bit_count(); c=n-e+bet[H]
            f=[0]*(bet[H]+1)
            z=[0]*(n+bet[H]+1)
            for A in submasks(H):
                a=A.bit_count(); sign=(-1)**(e-a); ca=n-a+bet[A]
                f[bet[A]]+=sign
                for i in range(ca+1):
                    z[a+i]+=sign*(-1)**(ca-i)*comb(ca,i)
            flow.append(f)
            bridges=sum(bet[H^(1<<i)]==bet[H] for i in range(len(edges)) if H>>i&1)
            deg=max(i for i,v in enumerate(z) if v)
            assert (deg,z[deg])==(n+bet[H]-bridges,1)
            for t in (2,3,5,7):
                lhs=sum(v*t**i for i,v in enumerate(z))
                rhs=sum(t**B.bit_count()*sum(v*(t-1)**i for i,v in enumerate(flow[B])) for B in submasks(H))
                if n>=e: rhs*=(t-1)**(n-e)
                else:
                    assert rhs%(t-1)**(e-n)==0
                    rhs//=(t-1)**(e-n)
                assert lhs==rhs,(n,H,t)
                checks+=1
    return checks


def partitions(n,lo=1):
    if n==0: yield (); return
    for i in range(lo,n+1):
        for t in partitions(n-i,i): yield (i,)+t


def partition_coeff_complete(n,R):
    m=comb(n,2); out=[0]*(R+1)
    for parts in partitions(n):
        s=len(parts); b=m-sum(comb(i,2) for i in parts); r=b-s+1
        if r>R: continue
        den=prod(factorial(i) for i in parts)*prod(factorial(v) for v in Counter(parts).values())
        mult=factorial(n)//den
        p=binpoly(m-b,R-r)
        for i in range(1,s): p=mul(p,[1,-i],R-r)
        add_shift(out,p,r,(-1)**b*mult)
    return out


def motif_complete(n,h,R):
    m=comb(n,2); delta=n-1; out=[0]*(R+1)
    for a in range(h+1):
        e=comb(a,2)
        # Group small-shore partitions directly rather than use the support identity.
        for parts in partitions(a):
            s=1+len(parts); b=a*(n-a)+e-sum(comb(i,2) for i in parts); r=b-s+1
            if r>R: continue
            den=prod(factorial(i) for i in parts)*prod(factorial(v) for v in Counter(parts).values())
            p=binpoly(m-b,R-r)
            for i in range(1,s): p=mul(p,[1,-i],R-r)
            add_shift(out,p,r,(-1)**b*comb(n,a)*(factorial(a)//den))
    return out


def support4(n,m,delta,T,C,D,K,R):
    out=[0]*(R+1)
    def term(a,shift,pol,number):
        r=a*(delta-1)-shift
        if r<=R:
            p=mul(binpoly(m-a*(delta-1),R-r),pol,R-r)
            add_shift(out,p,r,number*(-1)**(a*delta))
    for a in range(5): term(a,0,[1],comb(n,a))
    term(3,4,[1,-2],T)
    term(4,4,[1,-2],T*(n-3))
    term(4,5,[1,-2],C)
    term(4,7,[1,-5,6],D)
    term(4,9,[1,-9,26,-24],K)
    return out


def complete_audit():
    checks=0
    for n in range(8,25):
        R=5*(n-5)-1 if n>=11 else 3*(n-3)-1
        actual=partition_coeff_complete(n,R)
        for a in range(1,6):
            if (a==1 and n<4) or (a==2 and n<7) or (a>=3 and n<2*a+1): continue
            r=(n-2) if a==1 else (2*n-4) if a==2 else a*(n-a)-1
            if r>R: continue
            approx=motif_complete(n,a-1,r)
            dif=[actual[i]-approx[i] for i in range(r+1)]
            assert not any(dif[:-1]) and dif[-1]==(-1)**(a*(n-1))*comb(n,a),(n,a,dif[-1])
            checks+=1
        if n>=11:
            approx=support4(n,comb(n,2),n-1,comb(n,3),3*comb(n,4),6*comb(n,4),comb(n,4),R)
            assert approx[:-1]==actual[:-1]
            assert actual[-1]-approx[-1]==(-1)**(5*(n-1))*comb(n,5)
            checks+=1
    return checks


def motif_counts(vertices,adj):
    edges={frozenset((u,v)) for u,v in combinations(vertices,2) if adj(u,v)}
    T=C=D=K=0
    for S in combinations(vertices,3):
        T+=all(frozenset(e) in edges for e in combinations(S,2))
    for S in combinations(vertices,4):
        E=[e for e in combinations(S,2) if frozenset(e) in edges]
        K+=len(E)==6
        for B in combinations(E,5): D+=1 # every 5-edge 4-vertex graph is a diamond
        for B in combinations(E,4):
            deg=Counter(v for e in B for v in e)
            C+=len(deg)==4 and set(deg.values())=={2}
    return T,C,D,K


def family_audit():
    cases=0
    for q in range(3,8):
        for k in range(1,min(3,q)+1):
            vs=[frozenset(S) for S in combinations(range(q),k)]; n=len(vs)
            for family in ('Kneser','Johnson'):
                if family=='Kneser':
                    adj=lambda u,v:not u&v
                    Ns=lambda s:n*comb(k,s)*comb(q-k,k-s)//2
                    cs=lambda s:comb(q-2*k+s,k) if q-2*k+s>=k else 0
                    C=sum(Ns(s)*comb(cs(s),2) for s in range(k))//2
                    D=Ns(0)*comb(cs(0),2)
                    T=prod(range(q-3*k+1,q+1))//(factorial(k)**3*6) if q>=3*k else 0
                    K=prod(range(q-4*k+1,q+1))//(factorial(k)**4*24) if q>=4*k else 0
                else:
                    adj=lambda u,v:len(u&v)==k-1
                    N1=n*k*(q-k)//2; N2=n*comb(k,2)*comb(q-k,2)//2
                    C=(N1*comb(q-2,2)+6*N2)//2; D=N1*comb(q-2,2)
                    def cl(a):return comb(q,k-1)*comb(q-k+1,a)+comb(q,k+1)*comb(k+1,a)
                    T,K=cl(3),cl(4)
                assert motif_counts(vs,adj)==(T,C,D,K),(family,q,k)
                cases+=1
    for q,k in [(2,1),(3,1),(4,1),(2,2),(3,2),(4,2),(2,3),(3,3)]:
        vs=list(product(range(q),repeat=k)); n=len(vs)
        adj=lambda u,v:sum(a!=b for a,b in zip(u,v))==1
        N1=n*k*(q-1)//2; N2=n*comb(k,2)*(q-1)**2//2
        T=k*q**(k-1)*comb(q,3); K=k*q**(k-1)*comb(q,4)
        C=(N1*comb(q-2,2)+N2)//2; D=N1*comb(q-2,2)
        assert motif_counts(vs,adj)==(T,C,D,K),(q,k)
        cases+=1
    return cases


if __name__=='__main__':
    print('local transform evaluations:',local_audit())
    print('complete-graph exact cutoff/band checks:',complete_audit())
    print('family motif count checks:',family_audit())
