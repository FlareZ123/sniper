#!/usr/bin/env python3
"""Exact rank-four relation-space diagnostic (all subspaces over F3).
The proof handles all odd primes; this finite census is independent corroboration.
"""
from itertools import product, combinations
from collections import Counter
from low_valuation65 import valuation
from class2_valuation65 import rank

P=3
PAIRS=list(combinations(range(4),2))

def encode(x,p=P):
    s=0
    for a in reversed(x):s=s*p+a%p
    return s

def projective(x,p=P):
    if not any(x):return None
    u=pow(next(a for a in x if a),-1,p)
    return encode([(u*a)%p for a in x],p)

def vecs(d,p=P):return list(product(range(p),repeat=d))

def lines(d,p=P):return [x for x in vecs(d,p) if any(x) and next(a for a in x if a)==1]

def wedge(x,y):return tuple((x[i]*y[j]-x[j]*y[i])%P for i,j in PAIRS)

def pf(w):return (w[0]*w[5]-w[1]*w[4]+w[2]*w[3])%P

def bil(w,z):return (w[0]*z[5]+w[5]*z[0]-w[1]*z[4]-w[4]*z[1]+w[2]*z[3]+w[3]*z[2])%P

def span(B,d=6):
    A=[(0,)*d]
    for b in B:A=[tuple((x+a*y)%P for x,y in zip(v,b)) for v in A for a in range(P)]
    return A

def mask(V):
    S=set(projective(v) for v in V);S.discard(None)
    return sum(1<<j for j in S)

def rref_subspaces(n,k):
    for piv in combinations(range(n),k):
        slots=[(i,j) for i,a in enumerate(piv) for j in range(a+1,n) if j not in piv]
        for vals in product(range(P),repeat=len(slots)):
            B=[[int(j==a) for j in range(n)] for a in piv]
            for (i,j),v in zip(slots,vals):B[i][j]=v
            yield B

def ell(n):
    return {0:0,1:1,4:2,13:3}[n]

def expected_q(w,r):
    table={0:[0,0,0,2,1,2,3],1:{1:1,2:1,3:1,4:2,5:3},
           2:{2:2,3:2,4:3},3:{3:2}}
    return table[r][w]

def check():
    F=[mask(span([wedge(f,e) for e in [[int(i==j) for i in range(4)] for j in range(4)]])) for f in lines(4)]
    ISO=sum(1<<encode(v) for v in lines(6) if pf(v)==0)
    hist=Counter(); n=0
    for w in range(7):
        for B in rref_subspaces(6,w):
            X=span(B);W=mask(X)
            rad=[v for v in X if any(v) and all(bil(v,b)==0 for b in B)]
            r=0;t=len(rad)+1
            while t>1:t//=P;r+=1
            Sm=mask(rad)
            ls=[ell((W&f).bit_count()) for f in F]
            L=(P-1)*sum(P**l for l in ls)
            q=valuation(L,P)
            Z=1+(P-1)*(W&ISO).bit_count()
            assert L==(P*P-1)*(P*P+Z)
            assert q==expected_q(w,r),(w,r,Z,q)
            if r==1:
                lower=min(l+(0 if Sm&f else 2) for l,f in zip(ls,F))
            elif r==2:
                lower=min(l+{2:0,1:1,0:3}[ell((Sm&f).bit_count())] for l,f in zip(ls,F))
            elif r==3:
                if max(ls)==3:
                    assert Counter(ls)=={3:1,1:39}
                    lower=min(l+(0 if l==3 else 1) for l in ls)
                else:
                    assert Counter(ls)=={2:13,0:27}
                    lower=min(l+(0 if l==2 else 3) for l in ls)
            elif w==3:
                assert Counter(ls)=={1:16,0:24}
                lower=min(l+(0 if l==1 else 1) for l in ls)+1
            else:lower=min(ls)
            assert min(3,lower)>=q,(w,r,Z,ls,lower,q)
            hist[(w,r,q)]+=1;n+=1
    print('All F3 subspaces of Lambda^2(F3^4):',n)
    for key,v in sorted(hist.items()):print(key,v)
    print('PASS')

def extraspecial_lifts(p,d,R,f,m):
    # H of order p^(2m+1), E = <first symplectic vector, center>.
    # Fix chi=f, enumerate all quotient coordinates, and solve the exact
    # linear equations in the missing first symplectic coordinate.
    pairs=list(combinations(range(d),2))
    rows=[]
    for r in R:
        row=[0]*d
        for c,(i,j) in zip(r,pairs):
            row[i]+=c*f[j];row[j]-=c*f[i]
        rows.append(row)
    rr=rank(p,rows,d);count=0
    for xs in product(product(range(p),repeat=2*(m-1)),repeat=d):
        c=[sum(xs[i][k]*xs[j][k+1]-xs[i][k+1]*xs[j][k]
               for k in range(0,2*(m-1),2))%p for i,j in pairs]
        rhs=[-sum(a*b for a,b in zip(r,c))%p for r in R]
        if rank(p,[row+[b] for row,b in zip(rows,rhs)],d+1)==rr:count+=1
    return count

def check_lifting():
    R=[(0,1,0,0,0,0),(0,0,0,0,1,0),(0,0,1,1,0,0)]
    n=0
    for p in (3,5):
        for m in (1,2):
            a=extraspecial_lifts(p,4,R,(1,0,0,0),m)
            b=extraspecial_lifts(p,4,R,(1,0,0,1),m)
            assert a%p==b%p
            if m==1:assert a==b==1
            else:assert a!=b and a%p==0
            # Rank-one and rank-two source character orbits.
            N1=(p+1)*(p*p-1);N2=p*(p-1)**2*(p+1)
            total=p**6*N1*a+p**5*N2*b
            assert total%p**7==0
            print('Extraspecial lift test',p,m,a,b)
            n+=2
    print('Exact nonuniform lift-fiber cases:',n)

if __name__=='__main__':
    check()
    check_lifting()
