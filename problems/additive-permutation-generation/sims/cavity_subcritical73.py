"""Exact finite coefficient diagnostics; floating determinant comparisons illustrative."""
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import lcm, log, factorial
import numpy as np

def literal(n):
    r=n//2; R=r*(r+1); den=12*n*R**2
    E=[]
    for i in range(-r,r+1):
        for j in range(-r,r+1):
            h=-i-j
            if abs(h)>r: continue
            a,b,v=sorted(map(abs,(i,j,h))); w=a*b
            N=2*R*(r-1)*(r+2)+2*n*(3*R+2)*v+21*R*v*v-6*n*v**3+6*(n*v-R)*w
            E.append(((i+r,n+j+r,2*n+h+r),Fraction(N,den)))
    return E

def affine(n,k):
    return [(tuple(a*n+(x+a*y)%n for a in range(k)),Fraction(1,n))
            for x in range(n) for y in range(n)]

def coefficients(n,k,E):
    den=lcm(*(w.denominator for _,w in E))
    rows=[[] for _ in range(n)]
    for e,w in E:
        rows[e[0]].append((tuple(1<<(v-a*n) for a,v in enumerate(e[1:],1)),int(w*den)))
    @lru_cache(None)
    def dp(i,masks):
        if i==n: return (1,)
        z=list(dp(i+1,masks))+[0]
        for edge,w in rows[i]:
            if not any(a&b for a,b in zip(masks,edge)):
                zz=dp(i+1,tuple(a|b for a,b in zip(masks,edge)))
                for j,v in enumerate(zz): z[j+1]+=w*v
        return tuple(z)
    return [Fraction(v,den**j) for j,v in enumerate(dp(0,(0,)*(k-1)))]

def data(n,k,E):
    T=np.zeros((k*n,k*n)); S=sum(w*w for _,w in E)
    adj=[[] for _ in range(k*n)]; pairs=set()
    for e,w in E:
        for v in e:
            adj[v].append((tuple(x for x in e if x!=v),w))
            for u in e:
                if u==v:continue
                assert (v,u) not in pairs; pairs.add((v,u)); T[v,u]=float(w)
    assert all(sum(w for _,w in row)==1 for row in adj)
    return T,S,adj

def exact_first(n,k,adj):
    def b(D,v):
        return n*sum(w for e,w in adj[v] if any(u in D for u in e))
    total=Fraction(0)
    for v,row in enumerate(adj):
        for e,w in row:
            for order in permutations(e):
                D={v}
                for u in order:
                    total+=w*b(D,u)/factorial(k-1);D.add(u)
    return total/(k*n)

def test(n,k,E):
    T,S,adj=data(n,k,E); ev=np.linalg.eigvalsh(T);co=coefficients(n,k,E)
    assert exact_first(n,k,adj)==(k-1)*S
    assert co[0]==1 and co[1]==n
    print('n,k,edges,S',n,k,len(E),float(S),flush=True)
    for t in (Fraction(1,10*(k-1)),Fraction(1,2*(k-1)),Fraction(4,5*(k-1)),Fraction(49,50*(k-1))):
        p=1-t;s=t/p**k; terms=[c*s**j for j,c in enumerate(co)]
        Z=sum(terms);mu=sum(j*c for j,c in enumerate(terms))/Z
        f=(k-1)*n*float(t)+k*n*log(float(p))+log(float(Z))
        df=(k-1)*n-k*n/p+(1+(k-1)*t)/(t*p)*mu
        x=float(t);det=-(k-1)*(k-2)*float(S)*x*x/4-.5*np.log1p(x*ev).sum()
        ddet=x/2*np.sum(ev*ev/(1+x*ev))-(k-1)*(k-2)*float(S)*x/2
        print(' t',str(t),'n*log error',round(n*(f-det),7),'n*derivative error',round(n*(float(df)-ddet),7),flush=True)

if __name__=='__main__':
    for n in (5,7,9,11):test(n,3,literal(n))
    for k in (2,3,4,5):test(5,k,affine(5,k))
    for k in (3,4):test(7,k,affine(7,k))
    print('PASS: exact degree/pair and first-cavity identities; numerical comparisons illustrative only')
