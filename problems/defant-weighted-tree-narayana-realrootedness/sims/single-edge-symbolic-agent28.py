from fractions import Fraction as F
from functools import lru_cache, reduce
from math import comb, gcd
from sympy.polys.fields import field
from sympy.polys.domains import QQ

K,D=field('D',QQ)
R=K.ring

def trim(a):
    a=list(a)
    while a and not a[-1]: a.pop()
    return a
def add(a,b):
    c=list(a)+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]+=x
    return trim(c)
def scale(a,s): return trim([s*x for x in a])
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

@lru_cache(None)
def p(n):
    if n==0:return [F(1)]
    if n==1:return [F(0),F(1)]
    return scale(add(scale(mul([0,1],p(n-1)),2*n+1),scale(p(n-2),-(n-1))),F(1,n+2))

def beta(n):return n*(n+4)/((2*n+5)*(2*n+3))
def delta(n):return n*(n-1)/((2*n+3)*(2*n+1))
def rho(k):
    a=(D+3)*(D+4)/(4*(2*D+3)*(D+1))
    for j in range(k):a=a*(D-j+2)/(D-j+QQ(1,2))
    return a
def dictadd(a,b,s=1):
    c=dict(a)
    for i,x in b.items():c[i]=c.get(i,K.zero)+s*x
    return {i:x for i,x in c.items() if x}
def wmul(a):
    c={}
    for n,x in a.items():
        c[n+1]=c.get(n+1,K.zero)+x/2
        c[n-1]=c.get(n-1,K.zero)+2*beta(D+n)*x
    return {i:x for i,x in c.items() if x}
def polymul(a,q):
    c={};v=a
    for x in q:
        if x:c=dictadd(c,v,QQ(x.numerator,x.denominator))
        v=wmul(v)
    return c
@lru_cache(None)
def prefix(s):
    if s==0:return {}
    k=s-1
    return dictadd(prefix(k),polymul({-k:K.one,-k-2:-4*delta(D-k)},p(k)),rho(k))
def band(a,b):
    c=dictadd(dictadd({0:K.one},prefix(a),-1),prefix(b),-1)
    s=max(a,b);assert all(-2*s<=i<=0 and i%2==0 for i in c)
    return [c.get(-2*j,K.zero) for j in range(s+1)]
def tail(bs):
    s=len(bs)-1;U=[[K.one]];V=[[]]
    def a(i):
        n=D-2*s+2*i
        return beta(n)+beta(n+1)
    def g(i):
        n=D-2*s+2*i
        return beta(n)*beta(n-1)
    U.append([-4*a(0),K(4)]);V.append([K.one])
    for i in range(1,s):
        L=[-4*a(i),K(4)];c=-16*g(i)
        U.append(add(mul(L,U[-1]),scale(U[-2],c)))
        V.append(add(mul(L,V[-1]),scale(V[-2],c)))
    u=[];v=[]
    for j,b in enumerate(bs):
        u=add(u,scale(U[s-j],b));v=add(v,scale(V[s-j],b))
    return u,v
def clear(u,v):
    den=R.one
    for x in u+v:den=den.lcm(K(x).denom)
    return [K(x).numer*den.exquo(K(x).denom) for x in u],[K(x).numer*den.exquo(K(x).denom) for x in v]
def bezout(u,v):
    n=len(u)-1
    v=v+[R.zero]*(len(u)-len(v));A=[[R.zero]*n for _ in range(n)]
    for i in range(n+1):
        for j in range(i):
            c=u[i]*v[j]-u[j]*v[i]
            if c:
                for k in range(i-j):A[i-1-k][j+k]+=c
    assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
    return A
def leading_minors(A):
    n=len(A);prev=R.one
    for k in range(n):
        pivot=A[k][k];assert pivot
        yield pivot
        if k==n-1:return
        for i in range(k+1,n):
            for j in range(i,n):
                z=(A[i][j]*pivot-A[i][k]*A[k][j]).exquo(prev)
                A[i][j]=A[j][i]=z
        prev=pivot
def shifted_pos(p,c):
    a=[p.get((i,),QQ.zero) for i in range(p.degree()+1)]
    b=[]
    for v in reversed(a):
        b=[v]+b
        for i in range(len(b)-1):b[i]+=c*b[i+1]
    return all(x>=0 for x in b) and b[0]>0

def qpoly(d):
    return [comb(2*j,j)//(j+1)*comb(d,2*j) for j in range(d//2+1)]
def primitive(a):
    a=trim(a)
    if not a:return []
    c=reduce(gcd,(abs(x) for x in a),0);assert c>0
    return [x//c for x in a]
def sturm(g):
    a=primitive(g);b=primitive([i*a[i] for i in range(1,len(a))]);seq=[a,b]
    while b:
        r=a[:];q=len(b)-1
        while len(r)>q:
            shift=len(r)-len(b);lc=r[-1];lead=b[-1];r=[abs(lead)*x for x in r]
            for i,x in enumerate(b):r[i+shift]-=lc*(1 if lead>0 else -1)*x
            r=primitive(r)
        r=[-x for x in r]
        if not r:break
        seq.append(r);a,b=b,r
    return seq
def sign(x):return (x>0)-(x<0)
def var(s):
    s=[x for x in s if x];return sum(x!=y for x,y in zip(s,s[1:]))
def main():
    pairs=minors=cases=total=repeat=0
    for s in range(1,9):
        for a in range(s+1):
            b=s;u,v=tail(band(a,b));assert len(u)==s+1 and len(v)==s
            u,v=clear(u,v);A=bezout(u,v)
            for i,P in enumerate(leading_minors(A)):
                assert shifted_pos(P,2*s+2),(a,b,i+1)
                minors+=1
            pairs+=1
            for D0 in range(a+b+1,2*s+2):
                m=D0-a-b
                g=reduce(add,(mul(qpoly(a+k),qpoly(b+m-k)) for k in range(m+1)),[])
                total+=len(g)-1;assert g[0]>0 and all(x>=0 for x in g)
                if len(g)>1:
                    seq=sturm(g)
                    nneg=var([sign(a[-1])*(-1)**(len(a)-1) for a in seq])-var([sign(a[0]) for a in seq])
                    distinct=len(g)-len(seq[-1]);assert nneg==distinct,(a,b,m)
                    repeat+=len(seq[-1])-1
                cases+=1
            print('PASS pair',a,b,flush=True)
    assert (pairs,minors,cases,total,repeat)==(44,240,164,860,0)
    print(f'PASS {pairs} symbolic pairs, {minors} positive shifted principal minors; {cases} residual cases, total gamma degree {total}, repeated degree {repeat}')
if __name__=='__main__':main()
