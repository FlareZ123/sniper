#!/usr/bin/env python3
"""Exact scalar checks for arbitrary 3-primary exponent reduction (A100).
Analytic proof treats D>=14.  No census or floating-point decisions.
Run with assertions enabled; the manuscript supplies all additive inputs.
"""
from math import isqrt, comb
from fractions import Fraction as R
from collections import Counter


def F(m):
    assert m >= 0
    return 1+(m+1)**2//4


def T(s): return s*(s+1)//2


def Q(c,L):
    c=max(c,0); t,r=divmod(c,L)
    return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)


def A(M,N,m):
    B=min(N-1,(F(m)-1)//(M//N))
    assert B>=1
    return isqrt(4*B-1)-1


def rows(D):
    M=3**D
    return (m for m in range(1,isqrt(4*M-1)+1)
            if 2*F(m)>M+1 and F(m-1)<M)


def credit(M,N,a,P,v,z):
    return max(F(a)*(M//N)+(N-F(a))*(P//N)*z,
               F(v)*(M//P)+(P-F(v))*z)


def line_tests(M,m):
    target=min(M,F(m)); P=3; count=0
    while P<M:
        q=M//P
        for v in range(1,A(M,P,m)+1):
            # Occupied line: restricted doubling of equal multibin layers.
            z=min(q,max(1,Q(m-v,P)-2))
            assert credit(M,3,1,P,v,z)>=target,(M,m,P,v,'restricted')
            count+=1
        for v in ([0] if P==3 else range(A(M,P,m)+1)):
            # Empty origin: a full triple, or two double bins if no triple.
            for b,L in ((2,P),(4,2*P//3)):
                z=min(q,Q(m-v-b,L))
                assert credit(M,3,0,P,v,z)>=target,(M,m,P,v,b)
                count+=1
        P*=3
    return count


def nine_tests(M,m):
    target=min(M,F(m)); count=0
    for a in range(A(M,9,m)+1):
        g=max(9-F(a),3); b=2*g; P=9
        assert max(0,a-1)+g-1<=7
        while P<M:
            for v in ([a] if P==9 else range(a,A(M,P,m)+1)):
                z=min(M//P,Q(m-v-b,P//3+1))
                assert credit(M,9,a,P,v,z)>=target,(M,m,P,a,v,'nine')
                count+=1
            P*=3
    return count


E={3:1,9:7}


def zlower(M,m,N,s,a=None):
    if a is None:a=A(M,N,m)
    c=max(0,s-a); z=c+1
    for J,B in E.items():
        if J>N:continue
        e=min(c,B)
        z=max(z,Q(c,N//J+B),Q(c-e,N//J)+e)
    return z


def triangle(M,m,N,s):
    q=M//N; z=zlower(M,m,N,s)
    if z>=q or (N+1)//2*z>=T(s)+1:return 0
    count=0
    for a in range(min(s,A(M,N,m))+1):
        z=zlower(M,m,N,s,a)
        if z>=q:continue
        H=3
        while H<=N:
            for b in ([a] if H==N else range(min(a,A(M,H,m))+1)):
                B=max(F(b),(H+1)//2,4 if b>=2 else 1)
                if B>=H or 2**b<B:continue
                count+=1
                assert B*(N//H)*z>=T(s)+1,(M,m,N,s,a,H,b)
            H*=3
    return count


def faith(M,m,c,proj):
    """No proper nonzero subgroup violates the faithful deficiency bound."""
    G=M//3 if proj else M; n=3; count=0
    while n<G:
        N=n*(3 if proj else 1); a=A(M,N,m)-(1 if proj else 0)
        ell=min(G//n,1+(2*c-1)//n);ell-=1-ell%2
        if ell>=3:
            cap=ell*N
            for J,b in E.items():
                if J>N:continue
                cap=min(cap,ell*(N//J)+b,a+(ell-1)*(N//J)+b)
            assert c>cap,(M,m,c,proj,n,ell,cap)
        count+=1;n*=3
    return count


def line_triangle(M,m,s):
    c=s-1;target=(T(s)+2)//2
    assert 2*F(c)+F(c-2)>=T(s)+1
    cnt=faith(M,m,c,True)
    if F(c)<target:
        b=min(F(c),M//3-target+1)
        assert b>0
        lam=c-(c*(c-3)+b-1)//b+1
        assert F(c-1)+lam>=target,(M,m,s,b,lam)
    return cnt


def projected(M,m,N,s):
    q=M//N; P=N; ans=q
    while P<M:
        # Index-three saturation is guaranteed by the chosen split.
        z=3 if M//P==3 else zlower(M,m,P,s)
        ans=min(ans,(P//N)*min(M//P,z));P*=3
    return ans


def balance(D,M,m,k):
    # Number of maximal subgroups <= (h-1)/2 from the line pair budget.
    h=max(3**r for r in range(D+1) if 3**r*(m*m-M)<=M*(m-1))
    out=m-A(M,M//3,m)
    cases=([(m%2,2)] if m<=2*k-2 else [(1,3)] if m==2*k-1
           else [(0,3),(2,4)] if m==2*k else [(1,4)])
    for d,r in cases:
        # At most d unpaired elements reserved; p outside opposite pairs.
        v=max(R(sum(comb(n,i) for i in range(min(n,r-p-1)+1)),2**n)
              for p in range(r) for n in [max(0,(out-2*p-d+1)//2)])
        assert (h-1)*v<1,(D,m,d,r,h,v)
    return len(cases)


def tail_constants():
    X=2187; m=3061
    assert R(19,11)**2<3 and R(7,5)*(1-R(11,19))==R(56,95)
    assert R(X,95)-R(3,19)-16>1
    assert 2*R(1,46)+R(16,X)<R(7,125)
    assert R(3,2)*R(24,25)**2>R(6,5)
    assert R(9,4)*R(24,25)**2>2
    # N>=81, a+2 <= N/2; all large-N differences increase.
    assert 4*81 <= (81-4)**2//4
    for N,a in ((3,1),(9,4),(27,9)):
        assert (m-a)**2+2*N*(m-a)-4*N>=m*m+2*m+5
    for N,a in ((9,4),(27,9)):
        assert (m-a-2)**2+2*N*(m-a-2)+4*N>=m*m+2*m+5
    assert R(7,5)*(81-2)-R(3,4)*81-4-R(5,81)>0
    assert R(1001,1000)/3+R(9,3061)<R(1,2)
    assert R(1001,1000)/35+R(55,133)<R(1,2)
    assert R(2,46)+R(7,X)<R(7,100)*(R(7,10)-R(2,X))
    assert R(9,8)*R(93,100)**2>R(3,4)
    assert R(1,3)-R(2,46)-R(9,X)>0
    assert R(1,2)-R(11,38)>R(1,5)
    assert 10*(50+5)*50**3<2**50
    assert R(51,50)*R(51,50)**3<2
    assert 243//3>=2*27+6
    assert (X-4)**2>2*X*X//3+4
    assert R(9,4)*R(93,100)**2>1


def main():
    tail_constants();total=Counter()
    for D in range(4,14):
        M=3**D;k=isqrt(M);cnt=Counter()
        for m in rows(D):
            cnt['m']+=1;cnt['line']+=line_tests(M,m)
            if D>=6:cnt['nine']+=nine_tests(M,m)
            if D<7:continue
            cnt['balance']+=balance(D,M,m,k)
            for s in range(m//2-1,k):
                if A(M,3,m)>=1:
                    cnt['line_triangle']+=1
                    cnt['projected_faith']+=line_triangle(M,m,s)
                for j in range(2,D-1):
                    cnt['triangle']+=1
                    cnt['refined']+=triangle(M,m,3**j,s)
            for s in (k,k+1):
                cnt['faith']+=faith(M,m,s,False)
            pairs=((k-1,k),) if m==2*k-1 else ((k,k),(k-1,k+1)) if m==2*k else ()
            for s,t in pairs:
                for j in range(1,D):
                    N=3**j;cnt['overlap']+=1
                    assert projected(M,m,N,s)+projected(M,m,N,t)>=M//N+2
        total.update(cnt);print(D,dict(cnt),flush=True)
    print('TOTAL',dict(total))
    print('PASS: all D>=7 minimum-counterexample rows excluded')


if __name__=='__main__':main()
