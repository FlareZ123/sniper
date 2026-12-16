#!/usr/bin/env python3
"""Exact singleton-regime residue gates, A17 #4107.
No floating point. The full-beta coefficient cross-check uses a different
normalization and independently expands the factorial weight coefficients.
"""
from fractions import Fraction as F
from math import gcd, isqrt, prod, factorial
from random import Random
import argparse


def mul(a,b,n):
    out=[F(0)]*(n+1)
    for i,x in enumerate(a[:n+1]):
        if x:
            for j,y in enumerate(b[:n+1-i]):
                if y: out[i+j]+=x*y
    return out


def div(a,b,n):
    assert b[0]
    out=[F(0)]*(n+1)
    for i in range(n+1):
        out[i]=(F(a[i] if i<len(a) else 0)-sum(b[j]*out[i-j] for j in range(1,min(i+1,len(b)))))/F(b[0])
    return out


def sub(a,b):
    assert len(a)==len(b)
    return [x-y for x,y in zip(a,b)]


def p_coeff(tail,n):
    p=[0]*(n+1);p[0]=1
    for l in tail:
        s=(-1)**(l+1)
        for i in range(n,l-1,-1):p[i]+=s*p[i-l]
    return p


def fbar(j,n):
    # f_j(z)/((j+1)z). Coefficient k>=1 is
    # j**k - 2*(2**k-1)*j**(k-1).
    return [F(1)]+[F(j**(k-1)*(j-2*(2**k-1))) for k in range(1,n+1)]


def q_series(j,p,n):
    out=[F(0)]*(n+1);out[0]=1
    v=[F(1)]; lead=1
    for s in range(1,min(n+1,len(p))):
        lead*=j+s
        v=mul(v,fbar(j+s-1,n-s),n-s)
        if p[s]:
            for i,x in enumerate(v):out[i+s]+=p[s]*lead*x
    return out


class Gates:
    def __init__(self,d,tail,m):
        C=sum(tail)
        assert 1<=m<=d-3 and C<=d-3 and all(l>=2 for l in tail)
        self.d=d; self.tail=tuple(tail); self.m=m; self.C=C
        self.D=[d] + [prod(range(d,d+j+1)) for j in range(1,m+2)]
        self.l=[None]+[prod(range(d+2,d+j+1)) for j in range(1,m+2)]
        q=d*(d+1); B=d+1
        self.a1=F(C+2,q)
        p=p_coeff(tail,m+1)
        qs={j:q_series(j,p,m+1) for j in range(d-1,d+m+2)}
        # H0 = a1/z + k0 + R0; T = t0/z**2.
        h0=[self.a1,F(-C*d+2*C+6,q)]+[F((d+2)*(2*C+2*d+6),q)*(2*d+2)**k for k in range(m)]
        numer=[F(1)]
        for j in (d-1,d,2*d-2):numer=mul(numer,[F(1),F(-j)],3)
        t0=div(numer,[F(q),F(-q*(2*d+2))],m+1)
        a=mul(h0,sub(qs[d],qs[B]),m+1)
        b=mul(t0,sub(qs[d-1],qs[d]),m+1)
        assert a[0]==0 and b[0]==b[1]==0
        corr=div([a[i+1]+b[i+2] for i in range(m)],qs[B],m-1)
        self.H=[h0[i+1]+corr[i] for i in range(m)]
        self.G=[[F(1)]+[F(0)]*m]
        v=[F(1)]
        for i in range(1,m+1):
            v=mul(v,fbar(B+i-1,m-i),m-i)
            rat=div(qs[B+i],qs[B],m-i)
            self.G.append([F(0)]*i+[self.l[i+1]*x for x in mul(v,rat,m-i)])
        assert all(g[i]==self.l[i+1] for i,g in enumerate(self.G))

    def K(self,j,a,b):
        # a[1..j], b[1..j-1] (index zero unused)
        assert len(a)==j+1 and len(b)==j
        assert a[1]==self.a1
        x=self.H[j-1]
        for k in range(2,j+1):
            x+=(-1)**k*a[k]*self.G[k-1][j]
            if k<j:x+=(-1)**k*b[k]*self.G[k-1][j-1]
        ans=(-1)**(j+1)*x/self.l[j]
        assert (ans*self.D[j]).denominator==1
        return ans

    def remaining(self,j,a):
        return 1-sum((self.d+k)*a[k] for k in range(1,j+1))

    def K_full(self,j,a,b):
        # Independent check: original full factorial weight divided by z^l,
        # including the common signed polynomial, through degree d+j.
        d=self.d; n=d+j; C=self.C
        p=p_coeff(self.tail,j+2)
        # Coefficients of W_l(z)/z^l are l! (1-2lz)/prod(1-iz).
        def w(l,k):
            h=[1]+[0]*k
            for i in range(1,l):
                for t in range(1,k+1):h[t]+=i*h[t-1]
            return factorial(l)*(h[k]-(2*l*h[k-1] if k else 0))
        def weighted(l,k):
            return sum(p[s]*w(l+s,k-l-s) for s in range(min(len(p),k-l+1))) if k>=l else 0
        def term(l,slope,offset):
            return (-1)**(l+1)*(slope*weighted(l,n+1)+offset*weighted(l,n))
        x=term(d-1,F(0),F(1))+term(d,F(1,d),F(1-C-d,d))
        for k in range(1,j+1):x-=term(d+k,a[k],b[k] if k<j else F(0))
        return x/(((-1)**(n+1))*factorial(n))


def threshold(d,m):
    root=isqrt(d)+(isqrt(d)**2<d)
    X=32*(m+root);Y=4*X
    D=prod(range(d,d+m+1))
    return 4096*d*X*Y**(m-1)*D


def join_crt(m0,mod,A,B,D):
    # M=m0+mod*t, A*M+B == 0 (mod D).
    a=A*mod;b=-B-A*m0;g=gcd(a,D)
    if b%g:return None
    n=D//g
    t=0 if n==1 else (b//g)*pow(a//g,-1,n)%n
    return (m0+mod*t)%(mod*n),mod*n


def initial_crt(d,tail):
    C=sum(tail);e=sum(l%2==0 for l in tail)%2
    if d%2:
        if e:return None
        return (C-1)%d,d
    # r == e mod 2, M=rd+C-1
    return (d*e+C-1)%(2*d),2*d


def search(d,tail,m,max_nodes):
    G=Gates(d,tail,m);ini=initial_crt(d,tail)
    if ini is None:return [],[0]*m,False
    a=[None,G.a1];b=[None];counts=[0]*m;last=[];abort=False
    def rec(j,m0,mod):
        nonlocal abort
        if abort:return
        if j>m:
            last.append((m0,mod));return
        D=G.D[j];A=int(D*a[j]);K=G.K(j,a,b);P=int(D*K);S=G.remaining(j,a)*D
        assert S.denominator==1 and S>=0
        lo=max(0,P) if A==0 else P
        hi=P+int(S)
        g=gcd(A*mod,D);start=lo+(-A*m0-lo)%g
        for B in range(start,hi+1,g):
            counts[j-1]+=1
            if sum(counts)>max_nodes:abort=True;return
            new=join_crt(m0,mod,A,B,D);assert new is not None
            b.append(F(B,D));a.append(F(B-P,G.D[j+1]));rec(j+1,*new);a.pop();b.pop()
            if abort:return
    rec(1,*ini)
    return last,counts,abort


def tests():
    rng=Random(1704107);n=0
    for _ in range(240):
        d=rng.randrange(5,48);m=rng.randrange(1,min(d-3,10)+1)
        C=rng.randrange(d-2);tail=[]
        while C>=2:
            l=rng.randrange(2,C+1);tail.append(l);C-=l
        G=Gates(d,tail,m);a=[None,G.a1];b=[None];X=32*(m+isqrt(d)+1);Y=4*X
        c=tail.count(2);u=tail.count(3);C=sum(tail)
        for j in range(1,m+1):
            K=G.K(j,a,b);assert K==G.K_full(j,a,b);n+=1
            if j==1:assert K==F(-C*d+2*C+2*c*d+2*c+6,d*(d+1))
            if j==2:
                R=int(a[2]*G.D[2])
                P=(d+2)*(2*(c+1)*(C+d+3)-3*u*(d+1))+(d-1)*R
                assert K==-F(P,G.D[2])
            assert abs(K)<=104*Y**(j-1)
            S=G.remaining(j,a)*G.D[j]
            assert S.denominator==1 and S>=0
            R=rng.randrange(int(S)+1);b.append(K+F(R,G.D[j]));a.append(F(R,G.D[j+1]))
            assert abs(b[j])<=128*Y**(j-1)
    for d in range(5,100):
        for m in range(1,d-2):
            D=prod(range(d,d+m+1));X=32*(m+isqrt(d)+(isqrt(d)**2<d))
            assert threshold(d,m)<=1024*d*d*(8*d*X)**m
            assert threshold(d,m)>=256*d*d
    print('PASS',n,'exact normalized/full-weight coefficient checks; 240 random paths; all threshold comparisons d=5..99')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--search',type=int);p.add_argument('--tail',type=int,nargs='*',default=[]);p.add_argument('--gates',type=int,default=10);p.add_argument('--max-nodes',type=int,default=1000000);args=p.parse_args()
    if args.search is None:tests()
    else:
        leaves,counts,abort=search(args.search,args.tail,args.gates,args.max_nodes)
        print('d',args.search,'tail',args.tail,'gates',args.gates,'counts',counts,'leaves',len(leaves),'aborted',abort,'threshold',threshold(args.search,args.gates))
