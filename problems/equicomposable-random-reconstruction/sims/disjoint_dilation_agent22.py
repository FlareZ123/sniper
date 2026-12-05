#!/usr/bin/env python3
"""Literal modular kernels, physical words and rational variational certificate."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
import random


def rank(rows, p):
    a = [[x % p for x in row] for row in rows]
    r = 0
    for j in range(len(a[0]) if a else 0):
        i = next((i for i in range(r, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        inv = pow(a[r][j], -1, p)
        a[r] = [x * inv % p for x in a[r]]
        for i in range(r + 1, len(a)):
            if a[i][j]:
                b = a[i][j]
                a[i] = [(x - b*y) % p for x, y in zip(a[i], a[r])]
        r += 1
    return r


def columns(g, sym=False, norm=False):
    n = len(g)
    jset = range(1 if norm else 0, (n+1)//2 if sym else n)
    bases = [[int(i == j or (sym and i == n-1-j)) for i in range(n)] for j in jset]
    C = [[sum(h[j]*(g[j]-g[i-j]) for j in range(max(0, i-n+1), min(n-1, i)+1))
          for i in range(2*n-1)] for h in bases]
    return bases, [list(r) for r in zip(*C)]


def base(k, q):
    t, m, n = 2*k, 4*k, 4*k*q
    g = ([0, 1]*k + [1, 0]*k)*q
    R = set(range(0, t, 2)) | set(range(t+1, m-1, 2))
    I = [i for i in range(n-t-1) if i % m in R]
    V = [[int(j-i in (0, 1, t, t+1)) for j in range(n)] for i in I]
    return g, I, V


def rev(x):
    return x[::-1]


def dilate(g, T):
    return [x for x in g for _ in range(T)]


def differences(x):
    return [0]+[x[i]-x[i-1] for i in range(1, len(x))]


def disjoint_rows(g, bases, p):
    return [[h[i]-h[i-1] for h in bases] for i in range(1,len(g)) if (g[i]-g[i-1]) % p]


def dimension(g, sym, norm, p, extra=None):
    B, A = columns(g, sym, norm)
    if extra is not None:
        A += extra(g, B, p)
    return len(B)-rank(A,p)


def boundary_rows(g, B, p):
    n=len(g)
    return [[h[0] for h in B]]+[[h[i]-h[n-i] for h in B] for i in range(1,n) if (g[i]-g[i-1]) % p]


def orbit_basis(k,q,T):
    g,I,V=base(k,q);M=len(g);ell=M-2*k-2
    idx={i:j for j,i in enumerate(I)}
    def assemble(a):
        return [a[r][j] for j in range(M) for r in range(T)]
    if T==1:
        for j in range(1,(q+1)//2):
            yield [int(i//(4*k) in (j,q-1-j)) for i in range(M)]
        return
    for j in range(1,(q+1)//2):
        X=[int(i//(4*k) in (j,q-1-j)) for i in range(M)]
        a=[[0]*M for _ in range(T)];a[0]=X;a[-1]=rev(X);yield assemble(a)
    for r in range(1,(T-1)//2+1):
        if r==T-1-r:break
        for X in V:
            a=[[0]*M for _ in range(T)];a[r]=X;a[T-1-r]=rev(X);yield assemble(a)
    if T%2:
        r=T//2
        for i in I:
            if i>ell-i:continue
            X=V[idx[i]];Y=V[idx[ell-i]]
            X=X if i==ell-i else [x+y for x,y in zip(X,Y)]
            a=[[0]*M for _ in range(T)];a[r]=X;yield assemble(a)


def signature(f):
    n=len(f);b=[0]*n
    for i in range(1,(n+1)//2):
        if i==n-i:continue
        b[i]=int(f[i]==1);b[n-i]=int(f[i]==-1)
    a=[0]
    for v in b[1:]:a.append(a[-1]+v)
    return tuple((sum(s),sum(x*x for x in s)) for l in range(1,n) for s in [[a[i+l]-a[i] for i in range(n-l)]])


def physical_checks():
    cases=0;words=0;gen=0
    for k,q,T in product(range(1,4),range(1,4),range(1,6)):
        g,I,V=base(k,q);M=len(g);D=len(I);G=dilate(g,T);n=len(G)
        expected=(q-1)//2 if T==1 else (q-1)//2+(T//2-1)*D+(D+1)//2*(T%2)
        if T%2 and T>1: expected=(q-1)//2+((T-3)//2)*D+(D+1)//2
        B=list(orbit_basis(k,q,T));assert len(B)==expected,(k,q,T,expected,len(B))
        for p in (2,3,1009):
            assert dimension(G,True,True,p,disjoint_rows)==expected,(k,q,T,p)
            if B:assert rank(B,p)==expected
            cases+=1
        gdiff=differences(G)
        for H in B:
            assert H[0]==H[-1]==0 and H==H[::-1] and set(H)<={0,1}
            h=differences(H);assert not any(x*y for x,y in zip(gdiff,h))
            f=[x+y for x,y in zip(gdiff,h)];f2=[-x+y for x,y in zip(gdiff,h)]
            assert signature(f)==signature(f2);words+=1
    rng=random.Random(20261205)
    for M in range(3,10):
        for _ in range(4):
            g=[0]*M
            for i in range(1,(M+1)//2):g[i]=g[M-1-i]=rng.randrange(-2,3)
            for T,p in product((2,3,4,5),(2,5,1009)):
                D=dimension(g,False,False,p)
                B=dimension(g,False,False,p,boundary_rows)
                E=dimension(g,True,False,p)
                want=B+(T//2-1)*D if T%2==0 else B+((T-3)//2)*D+E
                assert dimension(dilate(g,T),True,True,p,disjoint_rows)==want
                gen+=1
    print('PASS',cases,'sharp-family modular ranks,',gen,'general dilation ranks,',words,'literal moment pairs')


def weight(a):
    return sum((F(1,2)**sum(abs(t-h) for t in a) for h in (-1,0,1)
                if all(abs(t-h)<=1 for t in a)), F(0))


def log_unit(t,k=14):
    assert 1<=t<=2
    y=(t-1)/(t+1)
    s=2*sum((y**(2*j+1)/F(2*j+1) for j in range(k)),F(0))
    return s,s+2*y**(2*k+1)/(F(2*k+1)*(1-y*y))


L2,U2=log_unit(F(2))


def logi(t):
    s=0
    while t>=2:t/=2;s+=1
    while t<1:t*=2;s-=1
    a,b=log_unit(t)
    return (a+s*L2,b+s*U2) if s>=0 else (a+s*U2,b+s*L2)


def form(B):
    a=b=F(0)
    for x,c in B.items():
        l,u=logi(x)
        a+=c*(l if c>=0 else u);b+=c*(u if c>=0 else l)
    return a,b


def certificate():
    S=list(product((-1,0,1),repeat=4));E=((0,1),(0,2),(1,3),(2,3))
    w={a:F(1,6)**sum(t!=0 for t in a)*F(3,2)**sum(a[i]==a[j]!=0 for i,j in E)
       *F(2,3)**sum(a[i]==-a[j]!=0 for i,j in E)*weight(a) for a in S}
    z=sum(w.values());P={a:t/z for a,t in w.items()};P2=defaultdict(F);P1=defaultdict(F)
    H=defaultdict(F);I=defaultdict(F);B=defaultdict(F);C=defaultdict(F)
    for a,p in P.items():
        P2[a[:2]]+=p;P1[a[0]]+=p;H[p]-=p;I[weight(a)]+=p
    for a,p in P2.items():
        for b,q in P2.items():B[weight(a+b)]+=p*q
    for a in S:
        p=F(1)
        for h in a:p*=P1[h]
        C[weight(a)]+=p
    o=[form(A) for A in [H,I,B,C]]
    Jlo=(o[0][0]+o[1][0]+2*o[2][0]+o[3][0])/4
    Jhi=(o[0][1]+o[1][1]+2*o[2][1]+o[3][1])/4
    assert z==F(31142353,13436928) and P1[0]==F(2332368,2831123)
    assert Jlo>F(3034,10000) and o[2][1]<0 and o[3][1]<0
    K=4096
    R=U2/2-Jlo/8+F(2*K-1,2*K*K)*(1-P1[0])*U2
    assert R<F(3087,10000)
    assert logi(F(32,5))[0]/6>F(3093,10000)
    print('PASS 81-state rational log certificate; J in',float(Jlo),float(Jhi),'finite rate upper',float(R))


if __name__=='__main__':
    physical_checks();certificate()
