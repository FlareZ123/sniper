"""Independent exact checks of A135 gap matrices and Agent43 k-tree frontier."""
from itertools import combinations
from math import comb
from collections import Counter

def C(n,r): return comb(n,r) if 0<=r<=n else 0
def cc(adj,S):
    c=0
    while S:
        c+=1; front=S&-S; S^=front
        while front:
            b=front&-front; front^=b
            new=adj[b.bit_length()-1]&S; S^=new; front|=new
    return c
def constructions(k,n):
    A=tuple(((1<<k)-1)^(1<<i) for i in range(k))
    def go(a):
        if len(a)==n:
            yield a; return
        x=len(a)
        for p in combinations(range(x),k):
            if any(not (a[u]>>v&1) for u,v in combinations(p,2)): continue
            mask=sum(1<<u for u in p)
            b=tuple(z|((1<<x) if mask>>u&1 else 0) for u,z in enumerate(a))+(mask,)
            yield from go(b)
    yield from go(A)
def path(k,n):
    return tuple(sum(1<<j for j in range(n) if 0<abs(i-j)<=k) for i in range(n))
def hist(a):
    h=Counter(); e=Counter()
    for S in range(1,1<<len(a)):
        t=S.bit_count(); c=cc(a,S); h[t]+=c==1; e[t]+=c-1
    return h,e
def triple_increment(a,k,i):
    j=k+i-1
    return sum(cc(a,(1<<j)|(1<<u)|(1<<v))==1 and min(u,v)<k for u,v in combinations(range(j),2))
def inc_formula(a,k,i):
    j=k+i-1; R=a[j]&((1<<k)-1); r=R.bit_count()
    q=C(k,2)-C(k-r,2)
    for y in range(k,j):
        Ry=a[y]&((1<<k)-1)
        q+=(Ry if a[j]>>y&1 else Ry&R).bit_count()
    return q

# Exact integer polynomial ring, independent of author Lean implementation.
class P(tuple):
    def __new__(cls,x):
        if isinstance(x,int): x=(x,)
        x=list(x)
        while x and x[-1]==0: x.pop()
        return tuple.__new__(cls,x)
    def __add__(a,b):
        b=P(b)
        return P([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
    __radd__=__add__
    def __neg__(a): return P([-x for x in a])
    def __sub__(a,b): return a+-P(b)
    def __rsub__(a,b): return P(b)+-a
    def __mul__(a,b):
        b=P(b)
        if not a or not b: return P(0)
        out=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): out[i+j]+=x*y
        return P(out)
    __rmul__=__mul__
def gaps():
    X=P((0,1)); p=[P(1)]; c=[P(1)]
    for _ in range(9): p.append(1+X*c[-1]); c.append(p[-2]+X*c[-1])
    def d(i,j):
        r=i+j; a,b,q,e=p[i],c[i],p[j],c[j]
        return [b*e-c[r],a*q+X*b*e-c[r+1],a*e+b*q+X*b*e-c[r+1]-c[r],
                a+X*b*q+X*a*e+X*X*b*e-c[r+2],
                a+q+X*b*q+X*a*e+X*(1+X)*b*e-c[r+2]-c[r+1]]
    def op(f,i):
        return f(0) if i==0 else f(i)-f(i-1)
    expected=[
      [[0,0,0],[0,0,X],[0,X,2*X*X]],
      [[0,0,0],[0,X,X*X],[0,X*X,X*X*(X+1)]],
      [[0,0,0],[0,X,X*(X+1)],[0,X*(X+1),X*X*(X+2)]],
      [[0,0,0],[X,X*X,X*X*(X+1)],[X*X,X*X*(X+1),X*X*X*(X+2)]],
      [[0,0,0],[0,X,2*X*X],[0,2*X*X,X*X*(3*X+1)]]]
    for g in range(5):
        for i in range(3):
            for j in range(3):
                z=op(lambda a:op(lambda b:d(a,b)[g],j),i)
                assert z==P(expected[g][i][j]),(g,i,j,z)
                assert all(x>=0 for x in z)
    print("45 exact mixed-difference matrix entries PASS")

def run():
    gaps(); cases=comps=increments=0
    for k,max_n in [(1,6),(2,7),(3,7),(4,8)]:
        for n in range(k,max_n+1):
            ph,_=hist(path(k,n))
            for a in constructions(k,n):
                h,e=hist(a); cases+=1
                for t in range(1,n+1):
                    assert e[t]==(t-1)*C(n-k,t),(k,n,t,e[t]); comps+=1
                    if t<=4 or n-t<2*k: assert h[t]>=ph[t],(k,n,t,h[t],ph[t])
                for i in range(1,n-k+1):
                    val=inc_formula(a,k,i)
                    assert val==triple_increment(a,k,i),(k,n,i,val)
                    assert val>=inc_formula(path(k,n),k,i),(k,n,i,val); increments+=1
            print(k,n,cases,flush=True)
    assert (cases,comps,increments)==(2175,15399,9615)
    print("PASS",cases,comps,increments)
if __name__=="__main__": run()
