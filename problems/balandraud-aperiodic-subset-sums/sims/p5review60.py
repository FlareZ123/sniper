#!/usr/bin/env python3
"""Independent exact p=5 finite checks. No imported repository checker.
D>=4 line tail and D>=9 triangle tail are proved analytically in the manuscript.
The finite triangle check enumerates every s, not the original interval polynomial.
"""
from collections import Counter
from fractions import Fraction as R
from math import isqrt

P=5
def F(m): return 1+(m+1)**2//4
def T(s): return s*(s+1)//2
def Q(c,L):
    c=max(0,c);t,r=divmod(c,L)
    return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)
def A(M,N,m):
    b=min(N-1,(F(m)-1)//(M//N))
    if b<1:return -1
    return isqrt(4*b-1)-1
def rows(M):
    return [m for m in range(1,isqrt(4*M-1)+1) if 2*F(m)>M+1 and F(m-1)<M]
def stages(a):
    yield 'five',2,5,a==2
    yield 'four',2*next(r for r in (1,2) if r*(4-r)>=5-F(a)),4,False
    if a==2: yield 'three',2,3,False
    yield 'weight',2*(5-F(a)),2 if a==2 else 3,False

def line_tail():
    # X>=25, m>=4X/3 gives m>=34. Every large lift paid.
    assert R(17,60)*25>R(69,10)
    assert 16*34>448
    assert (125-16)**2>16*125
    # For N>=125, (N-2)*(4N/3)-3N^2/4+4N-4>0.
    assert R(7,12)*125**2+R(4,3)*125-4>0
    ct=0
    for a in range(3):
        for name,b,L,repair in stages(a):
            assert (5-L)*34+5*(2*L-a-b)-L*(L+1)>=0
            for m in range(34,34+2*L):
                c=m-a-b;bonus=int(repair and c%10==0)
                assert 5*(Q(c,L)+bonus)>=F(m),(a,name,m)
                ct+=1
    return ct

def pay125(m,a,b,ql,B=5):
    target=min(125,F(m))
    return min(B*ql,5*B*Q(m-A(125,25,m)-b,25),25*B)>=target

def line125():
    counts=Counter()
    for m in rows(125):
        for a in range(A(125,5,m)+1):
            for name,b,L,repair in stages(a):
                c=m-a-b;bonus=int(repair and c%10==0)
                if pay125(m,a,b,Q(c,L)+bonus):
                    counts['stage']+=1;continue
                assert name=='weight',(m,a,name)
                counts['fallback']+=1
                for n3 in range((m-a)//3+1 if a<2 else 1):
                    for n2 in range((m-a-3*n3)//2+1):
                        n1=m-a-3*n3-2*n2
                        if n2+2*n3<5-F(a): continue
                        counts['profile']+=1
                        wins=[]
                        for k3 in range(n3+1):
                            for k2 in range(n2+1):
                                B=min(5,F(a)+k2+2*k3);b=2*(k2+k3)
                                # One virtual copy retained by each selected triple.
                                u1,u2,u3=n1+k3,n2-k2,n3-k3
                                q=1+sum(F(t)-1 for t in (u1+u2+u3,u2+u3,u3))
                                if pay125(m,a,b,q,B):wins.append(B)
                        assert wins,(m,a,n1,n2,n3)
                        counts['partial_only']+=max(wins)<5
    return counts

def kind(D,m):
    if m==2*isqrt(5**D):return 0
    return 1 if D==3 else 2 if D==4 else 0
def cap(M,N,m,typ):
    a=A(M,N,m)
    return min(a,(a+1)//2+int(typ==2 and N>5)) if typ else a
def z(c,N,deletions=3):
    c=max(0,c);b=min(c,deletions)
    return max(c+1,Q(c,N//5+3),Q(c-b,N//5)+b)

def check_triangle(M,N,m,s,typ,counts):
    a0=cap(M,N,m,typ);q=M//N;target=T(s)+1
    zz=z(s-a0,N)
    if zz>=q or (N+1)//2*zz>=target:
        counts['direct']+=1;return
    counts['refine']+=1
    for a in range(min(s,a0)+1):
        b=3
        if N==5:
            sa=max(a,2*a-1) if typ else a
            b-=sa*sa//4
            if b<0:continue
        zz=z(s-a,N,b)
        if zz>=q:continue
        H=5
        while H<=N:
            bs=[a] if H==N else range(min(a,cap(M,H,m,typ))+1)
            for o in bs:
                B=max(F(o),(H+1)//2,4 if o>=2 else 1)
                if B>=H or 2**o<B:continue
                counts['feasible']+=1
                assert B*(N//H)*zz>=target,(M,N,m,s,typ,a,H,o,B,zz)
            H*=5

def proj(M,H,m,s,typ):
    N=H;out=M//H
    while N<M:
        out=min(out,N//H*min(M//N,z(s-cap(M,N,m,typ),N)))
        N*=5
    return out

def finite():
    total=Counter()
    for D in range(3,9):
        M=5**D;k=isqrt(M);counts=Counter()
        for m in rows(M):
            counts['m']+=1;typ=kind(D,m);lo=m//2-1;hi=k-1
            assert lo>cap(M,M//5,m,typ),(D,m,lo)
            # Directly enumerate every integer s and every possible period lift.
            for s in range(lo,hi+1):
                assert 2*s*s+3*s<=2*M+5
                for j in range(1,D):
                    check_triangle(M,5**j,m,s,typ,counts)
            if m==2*k-1:pairs=[(k-1,k)]
            elif m==2*k:pairs=[(k,k),(k-1,k+1)]
            else:pairs=[]
            for s,t in pairs:
                for j in range(1,D):
                    H=5**j
                    assert proj(M,H,m,s,typ)+proj(M,H,m,t,typ)>=M//H+2,(D,m,s,t,j)
                    counts['overlap']+=1
        print('D',D,dict(counts));total.update(counts)
    return total

def triangle_tail():
    # X>=1250, m>=7X/5, and q in [5,X/sqrt(5)].
    assert R(1)+R(2,1750)<R(1002,1000)
    assert R(1002,1000)*R(9,20)+R(5,1750)<R(1,2)
    assert R(1002,1000)*R(3,70)+R(9,28)<R(1,2)
    assert R(2,35)+R(3,1250)<R(1,10)*(R(7,10)-R(2,1250))
    assert R(5,8)*R(9,10)**2>R(1,2)+R(1,200)+R(1,10000)
    assert 1-R(2,35)-R(5,1250)>R(93,100)
    assert R(5,4)*R(93,100)**2>1
    # Line signed-envelope bound for ell>=5; high-subgroup bound for N>=25.
    assert 16*25>20*(4*5-3)
    assert 25*R(4,5)-10+4>0
    # Middle endpoint impossible modulo 5, no Nagell-Ljunggren dependence.
    assert all((k*k+k+1)%5 for k in range(5))

if __name__=='__main__':
    print('line tail residue comparisons',line_tail())
    print('M=125 line census',dict(line125()))
    triangle_tail()
    print('triangle and overlap totals',dict(finite()))
    print('PASS: independent p=5 scalar certificate')
