#!/usr/bin/env python3
"""Exact rational replay of the center+tetrahedral pure quotient theorem.
Only Python standard library. The directions are a literal positive-support witness;
no LP, tolerance, or floating point is used in verification.
"""
from fractions import Fraction as F
from itertools import permutations, combinations
from math import factorial, prod, comb
from pathlib import Path
import json
from functools import lru_cache

# One representative for each orbit of monomials under S4 rows, S3 angular
# coordinates and even sign flips of the angular coordinates.
def parts(n,k,m):
    if k==0:
        if n==0: yield ()
        return
    for a in range(min(n,m),-1,-1):
        for p in parts(n-a,k-1,a): yield (a,)+p
E=[p+q for n in range(7) for p in parts(n,4,6) if p[2]==0
   for q in parts(6-n,3,6) if len({x%2 for x in q})==1]
assert len(E)==17

@lru_cache(None)
def symmoment(p,d):
    return F(sum(prod(v**e for v,e in zip(t,p)) for t in permutations(d)),factorial(len(d)))

def moment(e,d):
    d=tuple(d)
    return symmoment(e[:4],d[:4])*symmoment(e[4:],d[4:])

# Compute all normalized target coefficients from the displayed quartic,
# independently of the certificate support selection.
Q=[{}, {}, {}]
def term(k,c,**kw):
    e=tuple(int(kw.get('x'+str(i),0)) for i in range(7))
    Q[k][e]=Q[k].get(e,0)+c
for i in range(4):
    term(0,1,**{'x'+str(i):4})
    term(1,24,**{'x'+str(i):1,'x4':1,'x5':1,'x6':1})
    for j in range(4,7): term(2,6,**{'x'+str(i):2,'x'+str(j):2})
for j in range(4,7): term(0,4,**{'x'+str(j):4})
for i,j in combinations(range(4,7),2): term(0,24,**{'x'+str(i):2,'x'+str(j):2})

def normcoef(q,e,block):
    v=0
    for i in block:
        if e[i]>=2:
            h=list(e);h[i]-=2;v+=q.get(tuple(h),0)
    return F(v*prod(factorial(i) for i in e),factorial(6))
C0=[[normcoef(q,e,range(4)) for e in E]for q in Q]
C1=[[normcoef(q,e,range(4,7)) for e in E]for q in Q]

def coeff(C,l,r):
    return [a+(l+r)/2*b+l*r*c for a,b,c in zip(*C)]

def controls(l,r):
    c0,cm,c2=[coeff(C0,a,b) for a,b in [(l,l),(l,r),(r,r)]]
    v0,vm,v2=[coeff(C1,a,b) for a,b in [(l,l),(l,r),(r,r)]]
    zero=[F(0)]*len(E)
    y=[c0,[(2*a+b)/3 for a,b in zip(cm,c0)],[(a+2*b)/3 for a,b in zip(c2,cm)],c2]
    v=[[v0,zero],[[2*a/3 for a in vm],[a/3 for a in v0]],
       [[a/3 for a in v2],[2*a/3 for a in vm]],[zero,v2]]
    return y,v

def eliminate(rows, n):
    """Reduced row echelon form, exact; return pivot columns and rows."""
    a=[[F(x) for x in row] for row in rows]; p=0; piv=[]
    for j in range(n):
        k=next((k for k in range(p,len(a)) if a[k][j]),None)
        if k is None:continue
        a[p],a[k]=a[k],a[p]; v=a[p][j];a[p]=[x/v for x in a[p]]
        for k in range(len(a)):
            if k!=p and a[k][j]:
                v=a[k][j];a[k]=[x-v*y for x,y in zip(a[k],a[p])]
        piv.append(j);p+=1
    return piv,a

def verify_large():
    data=json.loads(Path(__file__).with_name('centered_tetrahedral97_supports.json').read_text())
    end=F(1,4);total=0; full=[]
    for row in data:
        l,r=F(row['l']),F(row['r']);assert l==end and l<r<=1;end=r
        ds=[(k,d) for k,dd in enumerate(row['dirs']) for d in dd]
        assert len(row['dirs'])==4 and all(len(d)==7 and d[2]==d[3]==0 and any(d) for k,d in ds)
        y,v=controls(l,r);rows=[];n=len(ds)+2
        for k in range(4):
            for i,e in enumerate(E):
                rows.append([moment(e,d) if k==kk else 0 for kk,d in ds]+[-v[k][s][i] for s in range(2)]+[y[k][i]])
        if r==1:rows.append([0]*len(ds)+[0,1,4])
        piv,a=eliminate(rows,n)
        assert piv==list(range(n)) and all(all(x==0 for x in row)for row in a[n:])
        w=[a[i][-1] for i in range(n)]
        assert all(x>0 for x in w)
        assert all(sum(x*z for x,z in zip(row,w))==row[-1] for row in rows)
        rank=len(eliminate([[moment(e,d)for k,d in ds]for e in E],len(ds))[0])
        if rank==17:full.append((str(l),str(r)))
        print('interval',l,r,'positive weights',len(ds),'beta endpoints',w[-2:],'orbit rank',rank)
        total+=len(ds)
    assert end==1
    print('large certificate PASS:',total,'positive coefficients; full-rank open intervals',full)

# Univariate rational polynomial arithmetic (tuple of ascending coefficients).
def trim(a):
    a=list(map(F,a))
    while len(a)>1 and not a[-1]:a.pop()
    return tuple(a or [F(0)])
def add(a,b):
    return trim([(a[i]if i<len(a)else 0)+(b[i]if i<len(b)else 0)for i in range(max(len(a),len(b)))])
def sc(a,c):return trim([x*c for x in a])
def sub(a,b):return add(a,sc(b,-1))
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def pp(a,n):
    r=(F(1),)
    for _ in range(n):r=mul(r,a)
    return r
def psum(a):
    r=(F(0),)
    for x in a:r=add(r,x)
    return r
def pmoment(e,d):
    # Average independently over row and angular permutations. Even sign-flip
    # averaging fixes each chosen monomial, since angular exponents have one parity.
    a=[]
    for p,q in [(e[:4],d[:4]),(e[4:],d[4:])]:
        a.append(sc(psum(psumprod(pp(x,j) for x,j in zip(v,p))for v in permutations(q)),F(1,factorial(len(p)))))
    return mul(*a)
def psumprod(a):
    r=(F(1),)
    for x in a:r=mul(r,x)
    return r

def bern_positive(a):
    # p(t/4) in degree-d Bernstein basis on [0,1].
    d=len(a)-1
    c=[sum(a[j]*F(comb(i,j),comb(d,j)*4**j)for j in range(i+1))for i in range(d+1)]
    assert min(c)>=0
    return min(c)

def verify_small():
    b=trim([0,1]);one=trim([1]);zero=trim([0]);b2=pp(b,2);b3=pp(b,3);b4=pp(b,4);b6=pp(b,6)
    w1=sc(mul(b,sub(one,sc(b2,4))),F(4,15));w2=sc(mul(b,add((2,),b2)),F(1,30));P=sc(sub(sub(one,b2),b4),F(2,5))
    V6=sub(sub(sub(one,sc(add(one,b6),F(1,5))),sc(P,F(1,2))),sc(add(w1,w2),F(1,4)))
    L=sub(sc(psum([one,sc(b2,6),sc(b4,-3)]),F(1,15)),sc(add(w1,sc(w2,4)),F(1,4)))
    M=sub(sc(add(one,sc(b2,21)),F(1,15)),sc(add(w1,sc(w2,16)),F(1,4)))
    N=sub(sc(add(one,sc(b2,5)),F(1,15)),sc(add(w1,sc(w2,16)),F(1,4)))
    D=sub(M,N);C=sub(sub((F(12,5),),w1),sc(w2,64))
    row=sub(mul(V6,pp(M,2)),mul(add(N,sc(D,3)),pp(L,2)))
    triple=sub(mul(C,L),sc(mul(N,M),4));axis=sub(sc(L,F(64,15)),sc(mul(D,M),4))
    tests=[w1,w2,P,L,M,N,D,C,row,triple,axis]
    mins=[bern_positive(v) for v in tests];assert min(mins[3:6])>0
    # Verify symbolic identity after clearing denominator M^2 L.
    den=mul(pp(M,2),L)
    def l2power(k):
        assert -2<=k<=1
        return mul(pp(M,2+k),pp(L,1-k))
    def pd(v):return tuple(x if isinstance(x,tuple)else trim([x])for x in v)
    fixed=[((1,b,0,0,1,1,1),(F(2,5),)),((1,sc(b,-1),0,0,1,1,-1),(F(2,5),)),
           ((1,1,0,0,0,0,0),sc(P,F(1,2))),((1,-1,0,0,0,0,0),sc(P,F(1,2))),
           ((1,0,0,0,1,1,1),w1),((1,0,0,0,2,2,2),w2)]
    for i,e in enumerate(E):
        rhs=mul(den,psum(mul(w,pmoment(e,pd(d)))for d,w in fixed))
        # Single row, equal absolute angular amplitudes and sign-balanced.
        if sum(e[4:])%2==0:
            k=sum(e[4:])//2-2
            rhs=add(rhs,mul(sc(N,4*moment(e,(1,0,0,0,1,1,1))),l2power(k)))
            rhs=add(rhs,mul(sc(D,12*moment(e,(1,0,0,0,1,0,0))),l2power(k)))
        # Remaining pure row and pure angular parts.
        rhs=add(rhs,sc(mul(row,L),4*moment(e,(1,0,0,0,0,0,0))))
        rhs=add(rhs,sc(mul(triple,pp(M,2)),moment(e,(0,0,0,0,1,1,1))))
        rhs=add(rhs,sc(den,F(64,5)*moment(e,(0,0,0,0,1,1,0))))
        rhs=add(rhs,sc(mul(axis,pp(M,2)),3*moment(e,(0,0,0,0,1,0,0))))
        target=trim([C0[k][i]+4*C1[k][i]for k in range(3)])
        assert rhs==mul(den,target),(e,rhs,mul(den,target))
    print('small certificate PASS: 17 polynomial identities; 11 Bernstein sign checks; minima',mins)

if __name__=='__main__':
    verify_small();verify_large()
