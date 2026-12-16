"""Exact polynomial identity and partial-spread check for Agent9's cubic core."""
from itertools import product
P=3

def field(coeff):
    n=len(coeff); q=P**n
    dig=[tuple((a//P**i)%P for i in range(n)) for a in range(q)]
    def enc(v): return sum(x*P**i for i,x in enumerate(v))
    def add(a,b): return enc([(x+y)%P for x,y in zip(dig[a],dig[b])])
    def mul(a,b):
        c=[0]*(2*n-1)
        for i,x in enumerate(dig[a]):
            for j,y in enumerate(dig[b]): c[i+j]=(c[i+j]+x*y)%P
        for i in range(len(c)-1,n-1,-1):
            for j,x in enumerate(coeff): c[i-n+j]=(c[i-n+j]-c[i]*x)%P
        return enc(c[:n])
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    assert all(1 in M[a] for a in range(1,q))
    def power(a,e):
        b=1
        while e:
            if e&1:b=M[a][b]
            a=M[a][a];e//=2
        return b
    return q,A,M,power

def polyops(F):
    q,A,M,power=F
    def lin(cs): return {tuple(int(i==j) for i in range(3)):c for j,c in enumerate(cs) if c}
    def pmul(f,g):
        h={}
        for u,a in f.items():
            for v,b in g.items():
                k=tuple(i+j for i,j in zip(u,v)); h[k]=A[h.get(k,0)][M[a][b]]
        return {k:v for k,v in h.items() if v}
    def pfrob(f,i):return {k:power(v,3**i) for k,v in f.items()}
    def ptrace(f,n):
        r={}
        for k,v in f.items():
            s=0
            for i in range(n):s=A[s][power(v,3**i)]
            assert s<3
            if s:r[k]=s
        return r
    def pnorm(f,n):
        r={(0,0,0):1}
        for i in range(n):r=pmul(r,pfrob(f,i))
        assert all(v<3 for v in r.values())
        return r
    return lin,pmul,pfrob,ptrace,pnorm

K=field([1,2,0]); L=field([2,1,0,0])
kl,km,kf,kt,kn=polyops(K)
ll,lm,lf,lt,ln=polyops(L)
t=kl([1,3,9]); Nt=kn(t,3); t3=km(km(t,t),t)
basis=[km(Nt,t)]+[km(t3,kf(t,j)) for j in range(3)]
co=[1,6,14,10]
H={}
for c,b in zip(co,basis):
    f=kt({k:K[2][v][c] for k,v in b.items()},3)
    for k,v in f.items():H[k]=(H.get(k,0)+v)%3
H={k:v for k,v in H.items() if v}
assert H==ln(ll([1,3,9]),4)
print('Polynomial identity PASS:',sorted(H.items()))
q,A,M,pow=K
def trace(x):return A[A[x][pow(x,3)]][pow(x,9)]
def norm(x):return pow(x,13)
def F(a,w):
    a3=pow(a,3); ws=pow(w,3); ws2=pow(w,9)
    return A[A[M[a3][w]][M[M[pow(6,9)][pow(pow(a,9),3)]][ws]]][A[M[M[14][a3]][ws2]][M[M[10][a3]][ws]]]
X=[x for x in range(q) if trace(x)==0]
assert len(X)==9
def R(a,x,w):return A[M[a][x]][F(a,w)], M[a][w]//3
for t in range(1,q):
    inv=pow(t,25)
    h=trace(M[norm(t)][M[t][co[0]]])
    for j in range(3):h=A[h][trace(M[co[j+1]][M[pow(t,3)][pow(t,3**j)]])]
    assert h==L[3](t,40) and h!=0
    assert trace(M[inv][F(t,inv)])==M[h][pow(norm(t),25)]
    assert all(R(t,x,w)!=(0,0) for x,w in product(X,range(q)) if x or w)
    for a,c in product(range(q),range(3)):
        assert F(A[a][M[c][t]],inv)==A[F(a,inv)][M[c][F(t,inv)]]
print('26 slope identities, 26 nonsingular 5x5 maps, 2106 affine-line checks PASS')
