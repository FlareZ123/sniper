#!/usr/bin/env python3
"""Exact degree-unbounded (1,7) filter. Input: matrix keys from companion C++.
Requires SymPy 1.14.0. All algebra and root intervals are rational-exact.
The manuscript proves the structural exclusions applied after this enumeration.
"""
import sys
from collections import Counter
import sympy as sp
x,y=sp.symbols('x y')
P=lambda e:sp.Poly(e,x,domain=sp.QQ)
X,ONE,ZERO=P(x),P(1),P(0)
VALUES=(X,ONE-X,ONE-X+X**2)
M=5

def matrix(k):
    E=[[0]*M for _ in range(M)]; p=0
    for i in range(M):
        for j in range(M):
            if i!=j:
                E[i][j]=(k>>p)&1;p+=1
    return E

def cramer(E):
    D=P(sp.Matrix([[-e for e in row] for row in E]).charpoly(x).as_expr())
    coef=[D.nth(i) for i in range(M+1)]
    ns=[[0]*M for _ in range(M)];ns[M-1]=[1]*M
    for k in range(M-1,0,-1):
        ns[k-1]=[coef[k]-sum(E[i][j]*ns[k][j] for j in range(M)) for i in range(M)]
    assert all(sum(E[i][j]*ns[0][j] for j in range(M))==coef[0] for i in range(M))
    return D,[P(sum(ns[k][j]*x**k for k in range(M))) for j in range(M)]

def factors(p):
    assert not p.is_zero
    return [h.monic() for h,m in sp.factor_list(p)[1] if 2<=h.degree()<=4 and all(c.q==1 for c in h.monic().all_coeffs())]

def intervals(h):
    return [iv for iv,m in sp.polys.polytools.intervals(h,inf=0,sup=1,eps=sp.Rational(1,10**18))]

def inside(v,h,iv):
    if v.is_zero or v==ONE:return False
    lo,hi=iv
    for exp in (18,36,72,144,288):
        a=b=sp.Rational(0)
        for c in v.all_coeffs():
            ts=(a*lo,a*hi,b*lo,b*hi);a,b=min(ts)+c,max(ts)+c
        if 0<a and b<1:return True
        if b<=0 or a>=1:return False
        lo,hi=sp.polys.polytools.refine_root(h,lo,hi,eps=sp.Rational(1,10**(2*exp)))
    raise AssertionError(('undecided sign',v,h,lo,hi))

def integral(v,h):
    c=sp.Poly(sp.resultant(h.as_expr(),y-v.as_expr(),x),y,domain=sp.QQ)
    assert c.degree()==h.degree() and c.LC()==1
    return all(z.q==1 for z in c.all_coeffs())

def masks(v,h):
    t=VALUES[2].rem(h)
    return [s for s in range(1,1<<M) if sum((v[i] for i in range(M) if s>>i&1),ZERO)==t]

def valid(v,h,counts):
    if sum(any(z==f.rem(h) for f in VALUES) for z in v)<2:return
    counts['boundary']+=1
    if not masks(v,h):return
    counts['subset']+=1
    if not all(integral(z,h) for z in v):return
    counts['integral']+=1
    for iv in intervals(h):
        if all(inside(z,h,iv) for z in v):
            counts['positive']+=1
            yield v

def singular(E,h):
    # The only adjugate-consistent singular cases have rank four.
    A=[[X if i==j else P(E[i][j]) for j in range(M)]+[ONE] for i in range(M)]
    row=0;piv=[]
    for col in range(M):
        p=next((i for i in range(row,M) if not A[i][col].is_zero),None)
        if p is None:continue
        A[row],A[p]=A[p],A[row];inv=sp.invert(A[row][col],h);A[row]=[(v*inv).rem(h) for v in A[row]]
        for i in range(M):
            if i!=row:
                c=A[i][col]; A[i]=[(a-c*b).rem(h) for a,b in zip(A[i],A[row])]
        piv.append(col);row+=1
    assert piv==[0,1,2,3] and all(z.is_zero for z in A[4])
    slope=[-A[i][4] for i in range(4)]+[ONE];c=[A[i][5] for i in range(4)]+[ZERO]
    assert all(not z.is_zero for z in slope)
    # At least one of the boundary equalities fixes the free parameter.
    ts={((f-ci)*sp.invert(si,h)).rem(h) for f in VALUES for ci,si in zip(c,slope)}
    assert len(ts)==11
    return [[(a*t+b).rem(h) for a,b in zip(slope,c)] for t in ts]

def sorted_values(v):return tuple(sorted(str(z.as_expr()) for z in v))
def sig(E):return tuple(sorted(map(sum,E)))

def final(E,h,v,counts,types):
    D=h.degree();bb=(ONE-X).rem(h);vv=v+[bb,bb]
    if all(z==bb for z in v):counts['uniform']+=1;return
    pp=[(-1)**(D-1)*z.nth(D-1) for z in vv if z.nth(D-1)]
    if any(z.q!=1 for z in pp):counts['noninteger P coeff']+=1;return
    if not 1<=len(pp)<=7-2*(D-2):counts['P support bound']+=1;return
    if pp.count(1)<min(2,len(pp)) or (len(pp)==1 and pp!=[1]):counts['P endpoints']+=1;return
    ps=sum(pp)
    if ps==0:counts['P(1)=0']+=1;return
    if D>=3:
        tau=-h.nth(D-1)
        u=((-1)**(D-2)*sum(z.nth(D-2) for z in vv))/ps-tau
        if u.q!=1 or u<2:counts['U(1) inadmissible']+=1;return
        bs=(P((-1)**D*h.eval(-u)*ps)*sp.invert(P(x+u),h)).rem(h)
        dif=bs-sum(vv,ZERO)
        if dif.degree()>0 or dif.nth(0).q!=1 or dif.nth(0)<2:counts['B(1) mismatch']+=1;return
        if min(pp)>=0 and u>2:counts['P nonnegative U>2']+=1;return
        if D==4:
            assert pp==[1] and u==2
            counts['D4 P=1']+=1;return
        assert D==3 and sorted(pp)==[-1,1,1]
        if h==P(x**3+x**2-1):
            assert u==6 and sorted_values(v)==sorted_values([P(x**2),bb,P(-x**2-x+2),bb,P(x**2)])
            counts['D3 small negative']+=1;return
        assert h==P(x**3-2*x**2+3*x-1) and u==2
        assert sorted_values(v)==sorted_values([P(1-x**2),P(x),P(x),P(x**2-2*x+1),P(x**2-2*x+1)])
        counts['D3 trace two']+=1;return
    assert D==2
    if min(pp)>=0:
        rows=list(map(sum,E))
        if max(rows)>2:counts['D2 row degree']+=1;return
        if rows.count(1)<2:counts['D2 endpoint degree']+=1;return
        assert any(E[i][j] and E[j][i] for i in range(M) for j in range(i))
        counts['D2 2cycle']+=1;return
    assert h==P(x**2+x-1)
    a=[i for i in range(M) if v[i]==X];c=[i for i in range(M) if v[i]!=X]
    assert len(a)==2 and len(c)==3 and all(E[i][j]==int(j==a[1-k]) for k,i in enumerate(a) for j in range(M))
    if all(v[i]==bb for i in c):
        assert all(E[i][j] for i in c for j in c if i!=j)
        assert all(sum((mask>>i)&1 for i in c)==2 and sum((mask>>i)&1 for i in a)==0 for mask in masks(v,h))
        counts['D2 signed b']+=1;return
    assert all(v[i]==P(2-3*x) for i in c)
    counts['D2 signed c']+=1

def main():
    keys=[int(z) for z in sys.stdin];assert len(keys)==len(set(keys))==1387
    nc=Counter();sc=Counter();fc=Counter();sing=[];types=Counter()
    for k in keys:
        E=matrix(k);D,N=cramer(E)
        for h in factors(D):
            if not intervals(h):continue
            sc['singular candidates']+=1
            if any(not n.rem(h).is_zero for n in N):sc['inconsistent adjugate']+=1;continue
            sing.append((k,str(h.as_expr())))
            for v in singular(E,h):
                for z in valid(v,h,sc):final(E,h,z,fc,types)
        cand={}
        for i,n in enumerate(N):
            for f in VALUES:
                for h in factors(n-f*D):cand[h]=cand.get(h,0)|(1<<i)
        for h,match in cand.items():
            if match.bit_count()<2 or D.rem(h).is_zero or not intervals(h):continue
            v=[(n*sp.invert(D,h)).rem(h) for n in N]
            for z in valid(v,h,nc):final(E,h,z,fc,types)
    assert sing==[(212022,'x**3 - 2*x**2 + 3*x - 1'),(219497,'x**3 - x**2 + 2*x - 1')]
    print('NONSINGULAR',dict(nc),'SINGULAR',dict(sc),'FINAL',dict(fc),sep='\n')
    assert nc['boundary']==1522 and nc['subset']==764 and nc['positive']==280
    assert sc==Counter({'singular candidates':168,'inconsistent adjugate':166,'boundary':6,'subset':5,'integral':5,'positive':2})
    assert fc==Counter({'uniform':93,'U(1) inadmissible':87,'B(1) mismatch':31,'P endpoints':9,'P nonnegative U>2':9,'D4 P=1':9,'D3 small negative':2,'D3 trace two':1,'D2 row degree':21,'D2 endpoint degree':13,'D2 2cycle':4,'D2 signed b':1,'D2 signed c':2}),fc
    assert sum(fc.values())==282
    print('PASS: all matrix candidates have one of the proved exclusion types.')
if __name__=='__main__':main()
