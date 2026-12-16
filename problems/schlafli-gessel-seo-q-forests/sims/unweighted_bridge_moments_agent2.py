from fractions import Fraction as F
from itertools import combinations, permutations
from math import prod
from collections import defaultdict

def qi(i,q): return (q**i-1)//(q-1)
def D(i,q): return prod(qi(2*j,q) for j in range(1,i+1))
def O(i,q): return prod(qi(2*j-1,q) for j in range(1,i+1))
def h(k,values):
    if k<0: return F(0)
    v=[F(1)]+[F(0)]*k
    for x in values:
        for i in range(1,k+1): v[i]+=x*v[i-1]
    return v[k]
def qp(q,e): return F(q)**e
def raw(n,m,a,k,q):
    r=q-1
    s=F(0)
    for j in range(a-1+k,n):
        E=n+j-1 if a==1 else 3*n-j-5
        A=F(r)*qp(q,E)*O(j+1,q)*O(n-j,q)/D(j-a+1,q)/D(n-j-1,q)
        bridge=prod(q**(2*i)-q**(2*j+1) for i in range(n+1,m+1))
        pre=prod(q**(2*j+1)-q**(2*i+1) for i in range(a-1,a-1+k))
        s+=A*bridge*pre
    return s
def formula(n,m,a,k,q):
    r=q-1; d=m-n; L=n-a-k
    if L<0: return F(0)
    if a==1:
        E=m-1+k*k+k+2*d*k
        odds=[qp(q,2*d+1)]
    else:
        E=3*m-6+k*k+k+2*d*k
        odds=[qp(q,2*d-1),qp(q,2*d+1)]
    return F(r)**(d+1+k)*qp(q,E)*O(k+a,q)*O(d+1,q)*h(L,odds+[qp(q,2*i) for i in range(k+d+2)])

def add(p,s):
    out=p.copy()
    for e,c in s.items(): out[e]=out.get(e,0)+c
    return {e:c for e,c in out.items() if c}
def scale(p,n): return {e:c*n for e,c in p.items() if c*n}
def shift(p,n): return {e+n:c for e,c in p.items()}
def mul(p,s):
    out=defaultdict(int)
    for e,c in p.items():
        for f,d in s.items(): out[e+f]+=c*d
    return {e:c for e,c in out.items() if c}
def hp(k,exps):
    if k<0: return {}
    v=[{0:1}]+[{} for _ in range(k)]
    for x in exps:
        for i in range(1,k+1): v[i]=add(v[i],shift(v[i-1],x))
    return v[k]
def detp(A):
    n=len(A);out={}
    for s in permutations(range(n)):
        v={0:1}
        for i,j in enumerate(s): v=mul(v,A[i][j])
        parity=sum(s[i]>s[j] for i in range(n) for j in range(i+1,n))%2
        out=add(out,scale(v,(-1)**parity))
    return out

if __name__=="__main__":
    c=0
    for q in (2,3,5):
        for m in range(1,16):
            for a in (1,2):
                for n in range(a,m+1):
                    for k in range(n-a+2):
                        x,y=raw(n,m,a,k,q),formula(n,m,a,k,q)
                        assert x==y,(q,n,m,a,k,x,y)
                        c+=1
    print("formula",c)
    c=0
    for m in range(1,8):
        for a in (1,2):
            N=m-a+1
            if N<1: continue
            A=[[shift(hp(n-a-k,([2*(m-n)+1] if a==1 else [2*(m-n)-1,2*(m-n)+1])+list(range(0,2*(k+m-n+1)+1,2))),2*(m-n)*k) for k in range(N)]for n in range(a,m+1)]
            for s in range(1,min(4,N)+1):
                for I in combinations(range(N),s):
                    for J in combinations(range(N),s):
                        p=detp([[A[i][j] for j in J] for i in I])
                        assert all(x>=0 for x in p.values()),(m,a,I,J,p)
                        c+=1
    print("symbolic reduced minors",c)
