from math import factorial, comb
from itertools import product
from collections import defaultdict
import sys

# Polynomials in positive lengths d1..d4 and minimum height v.
N=5; zero=(0,)*N
class P(dict):
    def __init__(self,x=0):
        if isinstance(x,dict): super().__init__(x)
        elif x: super().__init__({zero:x})
        else: super().__init__()
    def __add__(a,b):
        if not isinstance(b,P): b=P(b)
        c=P(a)
        for k,v in b.items():
            c[k]=c.get(k,0)+v
            if not c[k]: del c[k]
        return c
    __radd__=__add__
    def __neg__(a): return P({k:-v for k,v in a.items()})
    def __sub__(a,b): return a+(-b)
    def __mul__(a,b):
        if not isinstance(b,P): return P({k:v*b for k,v in a.items() if v*b})
        c=defaultdict(int)
        for i,v in a.items():
            for j,w in b.items(): c[tuple(x+y for x,y in zip(i,j))]+=v*w
        return P({k:v for k,v in c.items() if v})
    __rmul__=__mul__
    def __pow__(a,n):
        c=P(1)
        while n:
            if n&1: c=c*a
            n>>=1
            if n:a=a*a
        return c
    def stats(a):
        return len(a),sum(v<0 for v in a.values()),min(a.values(),default=0),max(a.values(),default=0)

var=[P({tuple(int(i==j) for j in range(N)):1}) for i in range(N)]

def chart(n,order,types,verbose=False):
    # scaled generator f=l min(x,s), width w=f-s(x-a)_+
    pos={name:i+1 for i,name in enumerate(order)}
    x=[P(0)]
    for z in var[:4]:x.append(x[-1]+z)
    a,s,t=(x[pos[k]] for k in 'ast'); b=x[-1]; ell=b-a; v=var[-1]
    h=[v+b-z for z in x]
    k=[z-a if i>=pos['a'] else P(0) for i,z in enumerate(x)]
    fs=[ell*x[min(i,pos['s'])] for i in range(5)]; ft=[ell*x[min(i,pos['t'])] for i in range(5)]
    ws=[f-s*j for f,j in zip(fs,k)];wt=[f-t*j for f,j in zip(ft,k)]
    assert all(min(p.values(),default=0)>=0 for p in ws+wt)
    # compute all integrals scaled by (n+3)!, fixed exact scale.
    from functools import lru_cache
    @lru_cache(None)
    def moments(i,deg,j):
        # integral over segment of rho times (1-u)^(deg-j)u^j
        out=P()
        for l in range(n+1):
            c=comb(n,l)*factorial(l+j)*factorial(n-l+deg-j)*(factorial(n+3)//factorial(n+deg+1))
            out += (h[i]**(n-l))*(h[i+1]**l)*c
        return out*var[i]
    def integ(*funcs,stop=4):
        out=P(); deg=len(funcs)
        for i in range(stop):
            for eps in product([0,1],repeat=deg):
                term=moments(i,deg,sum(eps))
                for f,e in zip(funcs,eps): term=term*f[i+e]
                out+=term
        return out
    F=integ(); Fa=integ(stop=pos['a']); X=integ(x); Xa=integ(x,stop=pos['a']); Delta=X*Fa-Xa*F
    Ps=integ(fs);Pt=integ(ft);Ws=integ(ws);Wt=integ(wt);XWs=integ(x,ws);XWt=integ(x,wt)
    D_s=Ps*Fa if types[0]=='R' else integ(fs,stop=pos['a'])*F
    D_t=Pt*Fa if types[1]=='R' else integ(ft,stop=pos['a'])*F
    cs=F*XWs-X*Ws;ct=F*XWt-X*Wt
    bracket=F*integ(ws,wt)
    if types[0]=='R':bracket-=F*integ(fs,wt)-Ps*Wt
    if types[1]=='R':bracket-=F*integ(ft,ws)-Pt*Ws
    result=D_s*ct+D_t*cs+Delta*bracket
    if verbose and any(c<0 for c in result.values()):
        print('negative examples',[(i,c) for i,c in result.items() if c<0][:10],flush=True)
    return result

if __name__=='__main__':
    charts=[('ast','RR'),('sat','RR'),('sta','RR'),('sta','LL'),('tsa','LR'),('sta','LR'),('sat','LR')]
    for n in range(int(sys.argv[1]),int(sys.argv[2])+1):
        for order,types in charts:
            r=chart(n,order,types,True); print(n,order,types,r.stats(),flush=True)
            assert all(v>=0 and sum(k)==4*n+9 for k,v in r.items())
            if n==0 and (order,types)==('ast','RR'):
                assert r[(7,2,0,0,0)]==r[(7,0,0,2,0)]==108
            if n==0 and order=='sta' and types in ('RR','LL'):
                assert r[(7,0,0,2,0)]==108
