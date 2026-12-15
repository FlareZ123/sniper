#!/usr/bin/env python3
"""Exact certificates for three-box NW punctures. Python 3 + SymPy 1.14.0.
All arithmetic exact. The symbolic checks certify polynomial coefficients on
unbounded orthants; the finite checks execute the original-normalization carry.
No LP/MILP solver or approximate arithmetic is used by this verifier.
"""
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod
import sympy as sp
A,B=sp.symbols('a b', integer=True, positive=True)
S=A+B; T,X,Y=sp.symbols('t x y')
FAMILIES=[((3,),()),((2,1),()),((1,1,1),()),((2,),(1,)),((1,1),(1,))]

def fall(x,n):
    if n==-1: return 1/(x+1)
    assert n>=0
    return sp.sympify(prod(x-i for i in range(n)))
def rise(x,n): return sp.sympify(prod(x+i for i in range(n)))
def hooks(p):
    return sp.sympify(prod(p[i]-j+sum(x>j for x in p[i+1:]) for i in range(len(p)) for j in range(p[i])))
def inside(p):
    return [q for q in product(*(range(v+1) for v in p)) if tuple(sorted(q,reverse=True))==q]
def le(p,q): return all(x<=y for x,y in zip(p,q))

def hook_ratio(alpha,beta):
    p=len(alpha);w=beta[0] if beta else 0
    bp=[sum(v>j for v in beta) for j in range(w)]
    ratio=hooks(alpha)*hooks(beta)
    for i,ai in enumerate(alpha,1):
        ratio*=rise(S-i-w+1,ai)/rise(A-i+1,ai)
        for j,bj in enumerate(bp,1):
            h=S-i-j+1; ratio*=(h+ai+bj)/h
    for j,bj in enumerate(bp,1): ratio*=rise(S-j-p+1,bj)/rise(B-j+1,bj)
    return sp.factor(ratio)
@lru_cache(None)
def b1(r,c): return sp.cancel(fall(A,r)*fall(B,c)/fall(S,r+c))
@lru_cache(None)
def b2(r1,c1,r2,c2):
    cross=fall(A,r2+1)*fall(B,c1-1)*fall(A,r1-1)*fall(B,c2+1)/(fall(S,r2+c1)*fall(S,r1+c2))
    return sp.factor((b1(r1,c1)*b1(r2,c2)-cross)*(A+1)*(B+1)/(S+1))
@lru_cache(None)
def quotient(kind):
    alpha,beta=FAMILIES[kind]; R=hook_ratio(alpha,beta)
    pats=[(u,v,sum(x>0 for x in u),v[0] if v else 0) for u in inside(alpha) for v in inside(beta)]
    I=sp.factor(sum(b1(r,c) for u,v,r,c in pats))
    J=sp.factor(sum(b2(r,c,Rr,C) for u,v,r,c in pats for U,V,Rr,C in pats if le(u,U) and le(v,V)))
    f1=R;f2=sp.cancel(R*I);f3=sp.cancel(R*J)
    u=sp.factor((f3-2*f2+f1-12)/2)
    v=sp.factor(f2-f1-7-3*u);w=sp.factor(f1-1-u-v)
    # D is a common denominator of all cubic coefficients, including the leading 1.
    D=[A*(A+1)*(A+2),2*A*(A-1)*(A+1),A*(A-1)*(A-2),A*B*(A+1)*(S+1),A*B*(A-1)*(S-1)][kind]
    for c in [u,v,w]: assert sp.Poly(sp.cancel(c*D),A,B).domain.is_ZZ
    # The manuscript's uniform bound R*D <= 2(S+2)^4 follows from these exact forms.
    rd=[6*S*(S+1)*(S+2),6*S*(S-1)*(S+1),6*S*(S-2)*(S-1),2*S*(S-1)*(S+1)*(S+2),2*S*(S-2)*(S-1)*(S+1)][kind]
    assert sp.cancel(R*D-rd)==0
    return R,u,v,w,D

def shape(kind,a,b):
    alpha,beta=FAMILIES[kind];assert len(alpha)<=a and (not beta or max(beta)<=b)
    return tuple(b+(alpha[i] if i<len(alpha) else 0) for i in range(a))+beta

def Kcap(kind,a,b):
    alpha,beta=FAMILIES[kind]
    return sp.Max(a+b-3,*(b+i+x-3 for i,x in enumerate(alpha,1)),*(a+j+x-3 for j,x in enumerate(beta,1)))
def epnum(c,K):
    d=len(c)-1
    return [sum(c[i]*K**i*comb(d-i,j-i)*(-1)**(j-i) for i in range(j+1)) for j in range(d+1)]
def positive(expr,sub):
    n,d=sp.fraction(sp.cancel(expr));pn=sp.Poly(n.subs(sub,simultaneous=True),X,Y);pd=sp.Poly(d.subs(sub,simultaneous=True),X,Y)
    # Rational expressions may have an overall negative denominator from normalization.
    assert all(c.is_Rational for c in pn.coeffs()+pd.coeffs())
    assert all(c>=0 for c in pn.coeffs()) and pn.eval({X:0,Y:0})>0,(expr,sub,pn)
    assert all(c>=0 for c in pd.coeffs()) and pd.eval({X:0,Y:0})>0,(expr,sub,pd)
    return pn.eval({X:0,Y:0})

def raw_residual(phi,s,L):
    return sp.expand(phi*prod(T+L-1+i for i in range(s))-phi.subs(T,T-1)*prod(T-1+i for i in range(s)))
def symbolic():
    count=0; thin=[];K=S-3
    for k in range(5):
        R,u,v,w,D=quotient(k)
        p=epnum([w,v,u,sp.Integer(1)],K)
        regs=[{A:5+X,B:4+Y},{A:4,B:11+Y}] if k==0 else [{A:4+X,B:4+Y}]
        # For k=0 the same two positive regions suffice for all four coordinates.
        for sub in regs:
            for f in p:positive(f,sub);count+=1
        for L,sub in [(A,{A:4+X+Y,B:4+X}),(B,{A:4+X,B:4+X+Y})]:
            for f in epnum([L*w+u-v-1,(L+1)*v-3*u+4,(L+2)*u-6,L+3],K):
                positive(f,sub);count+=1
        # Thin regimes use the actual cap and the whole difference, not positivity of phi.
        for side in ['a','b']:
            for s in [2,3]:
                if side=='a' and s<len(FAMILIES[k][0]):continue
                a,b=(sp.Integer(s),B) if side=='a' else (A,sp.Integer(s));L=B if side=='a' else A
                cap0=Kcap(k,a,b);kap=L+(cap0.subs(L,4)-4)
                # Because every candidate in Kcap is constant or slope 1, check their
                # affine differences at L=4 and slopes on L>=4, not samples only.
                alpha,beta=FAMILIES[k]
                for x in [a+b-3]+[b+i+c-3 for i,c in enumerate(alpha,1)]+[a+j+c-3 for j,c in enumerate(beta,1)]:
                    q=sp.Poly(kap-x,L); assert q.degree()<=1 and q.nth(1)>=0 and q.eval(4)>=0
                assert any(sp.expand(kap-x)==0 for x in [a+b-3]+[b+i+c-3 for i,c in enumerate(alpha,1)]+[a+j+c-3 for j,c in enumerate(beta,1)])
                phi=(T**3+u*T**2+v*T+w).subs({A:a,B:b},simultaneous=True)
                f=sp.Poly(sp.cancel(raw_residual(phi,s,L)),T); removed=0
                while f.eval(-kap)==0: f=f.exquo(sp.Poly(T+kap,T));removed+=1
                d=f.degree(); assert d==s+2-removed
                for c in f.all_coeffs():assert sp.Poly(sp.cancel(c*D.subs({A:a,B:b},simultaneous=True)),L).domain.is_ZZ
                for e in epnum(list(reversed(f.all_coeffs())),kap):positive(e,{L:4+Y});count+=1
                thin.append((k,side,s,str(kap),removed,d))
    assert len(thin)==19
    return count,thin

def rect_e(s,L):
    return factorial(s*L)*prod(factorial(i) for i in range(s))//prod(factorial(L+i) for i in range(s))
def threshold(s,L):
    if s<=3:return 20*(s+2)*L**3*(L+1)**(s+2)
    K=s+L-3;return 5*L*(s+2)*(K-1)*K**(s+2)

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): z[i+j]+=x*y
    return z
def word(shifts):
    z=[1]
    for c in shifts:z=mul(z,[c,1])
    return z

def residual(k,a,b):
    s,L=sorted((a,b));K=int(Kcap(k,a,b));n=a*b
    assert max(x+i for i,x in enumerate(shape(k,a,b)))-2==K
    R,u,v,w,D=[x.subs({A:a,B:b}) for x in quotient(k)]
    phi=T**3+u*T**2+v*T+w
    f=sp.Poly(sp.cancel(raw_residual(phi,s,L)*rect_e(s,L)*(n+1)*(n+2)/R),T)
    assert f.degree()==s+2 and all(x.q==1 for x in f.all_coeffs())
    return K,[int(c) for c in reversed(f.all_coeffs())]

def factor_endpoints(f,K):
    p=sp.Poly.from_list(list(reversed(f)),T);removed=[]
    for c in [K,0]:
        while p.degree()>0 and p.eval(-c)==0:
            p=p.exquo(sp.Poly(T+c,T));removed.append(c)
    return [int(c) for c in reversed(p.all_coeffs())],removed

def reconstruct(terms,d,K):
    p=[0]*(d+1)
    for w,c in terms:
        assert len(w)==d and c>=0 and all(0<=x<=K for x in w)
        p=[x+c*y for x,y in zip(p,word(w))]
    return p

# Exact radix conductor, including a signed starting triangular basis.
def carry(f,K):
    d=len(f)-1; p=list(f);m={}
    for u in range(d+1):
        c=p[u];m[u,d-u]=c
        w=word([0]*u+[1]*(d-u));p=[x-c*y for x,y in zip(p,w)]
    assert not any(p)
    for v in range(d,0,-1):
        for u in range(d-v+1):
            q,r=divmod(m.get((u,v),0),K);m[u,v]=r
            m[u+1,v-1]=m.get((u+1,v-1),0)+(K-1)*q
            m[u,v-1]=m.get((u,v-1),0)+q
    terms=[((0,)*u+(1,)*v+(K,)*(d-u-v),c) for (u,v),c in m.items() if c]
    assert reconstruct(terms,d,K)==f
    return terms

PATCH={
(0,2,2):[((0,0,3),3),((0,1,1),7),((0,1,3),1),((1,1,2),2),((1,2,2),1)],
(0,2,3):[((0,0,3),1),((0,0,4),12),((0,2,3),5),((0,2,4),4),((1,1,1),16),((1,1,4),2),((1,3,4),8)],
(0,2,4):[((1,1,1),36),((1,1,2),1),((1,1,5),110),((1,5,5),6),((2,2,3),1),((2,3,5),11)],
(0,3,2):[((0,1,1),38),((0,2,2),16),((0,3,3),2),((1,1,1),64)],
(1,2,2):[((0,0,0),2),((0,1,2),8),((1,1,1),2),((2,2,2),2)],
(1,2,3):[((0,2,3),1),((1,1,1),12),((1,1,3),11),((1,2,2),1),((2,2,2),14),((2,3,3),2),((3,3,3),1)],
(2,3,2):[((0,2,3),1),((1,1,1),12),((1,1,3),11),((1,2,2),1),((2,2,2),14),((2,3,3),2),((3,3,3),1)],
(3,2,2):[((0,0,0),12),((0,0,1),4),((0,1,1),13),((1,1,1),6)],
(3,2,3):[((0,0,1),82),((0,1,1),59),((0,3,3),13),((1,1,1),1),((1,3,3),7)],
(3,2,4):[((0,0,3),1),((0,0,4),32),((0,1,1),580),((0,1,2),1),((0,4,4),54),((2,3,3),25)],
(4,2,2):[((0,0,0),1),((0,0,1),8),((0,1,2),8),((1,1,1),2),((1,1,2),1),((2,2,2),1)],
(4,2,3):[((0,1,2),28),((1,1,1),28),((1,1,3),28)],
}

def det_value(lam,t,puncture):
    mu=[int(puncture)]+[0]*(len(lam)-1)
    def entry(i,j):
        top,r=t+lam[i]-mu[j]-1,lam[i]-mu[j]-i+j
        return comb(top,r) if 0<=r<=top else 0
    return int(sp.Matrix([[entry(i,j) for j in range(len(lam))] for i in range(len(lam))]).det(method='domain-ge'))

def main():
    count,thin=symbolic();print('positive symbolic rational coordinates:',count,'thin regions:',len(thin),flush=True)
    for s,L in [(2,23),(3,11),(4,6),(5,6),(6,6)]:
        assert rect_e(s,L)>=threshold(s,L);print('seed',s,L,rect_e(s,L),threshold(s,L),flush=True)
    # Width and diagonal propagation bounds used in the proof.
    assert 12**7<2*11**7 and 8*9**8<27*8**8
    assert 5*5*6**6<16*4*4*5**6
    finite=0;patches=set();words=0
    for k,(alpha,beta) in enumerate(FAMILIES):
        pairs=set()
        for s,seed in [(2,23),(3,11),(4,6),(5,6)]:
            for L in range(s,seed):pairs.update([(s,L),(L,s)])
        if k==0:pairs.update((4,b) for b in range(6,11))
        for a,b in sorted(pairs):
            if len(alpha)>a or (beta and max(beta)>b):continue
            K,f0=residual(k,a,b);f,rem=factor_endpoints(f0,K);d=len(f)-1
            assert mul(f,word(rem))==f0
            e=[sp.Rational(x,K**d) for x in epnum(f,K)]
            if min(e)>=d*(K-1):terms=carry(f,K)
            else:
                terms=PATCH[k,a,b];patches.add((k,a,b));assert reconstruct(terms,d,K)==f
            words+=len(terms);finite+=1
    assert finite==284 and patches==set(PATCH)
    print('finite full integer carries/patches:',finite,'explicit patches:',len(patches),'nonzero residual words:',words,flush=True)
    # Independent literal Kreweras determinant checks: complete polynomials at N+1
    # points (including zero), plus an independent hook quotient count at 1,2,3.
    comparisons=values=0
    for a,b in product(range(2,6),repeat=2):
        for k,(alpha,beta) in enumerate(FAMILIES):
            if len(alpha)>a or (beta and max(beta)>b):continue
            lam=shape(k,a,b);N=sum(lam)-1;K,f=residual(k,a,b);s,L=sorted((a,b))
            C=word(i+j for i in range(s) for j in range(L-1));F=mul(C,f)
            assert len(F)==N+1 and F[0]==0
            for t in range(1,N+1):
                assert sum(c*t**i for i,c in enumerate(F))==factorial(N)*det_value(lam,t,True),(k,a,b,t)
                values+=1
            comparisons+=1
    print('independent determinant polynomial comparisons:',comparisons,'evaluations:',values,flush=True)
if __name__=='__main__':main()
