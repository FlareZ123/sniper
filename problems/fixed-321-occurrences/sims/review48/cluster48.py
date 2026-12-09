from collections import Counter
from functools import lru_cache
from math import comb

# unmarked arcs are encoded by 0, marked arcs by their strictly positive opening time
# q=0 can close unmarked only; q>0 closes marked only.
@lru_cache(None)
def closures(q,t):
    out=[]
    for i,op in enumerate(q):
        if i==0 and op==0:
            out.append((q[1:],0))
        elif i>0 and op>0:
            out.append((q[:i]+q[i+1:],i*(i+t-op)))
    return out

def opens(q,t):
    return [q+(0,),q+(t,)]

def marked(q): return sum(op>0 for op in q)

# product of two independent queue moves, keeping literal step type.
def step(q,p,t):
    for u in opens(q,t):
        for v in opens(p,t): yield u,v,0
    for u,c in closures(q,t):
        for v,d in closures(p,t): yield u,v,c+d
    for u,c in closures(q,t):
        for w in opens(u,t): yield w,p,c
    for v,c in closures(p,t):
        for w in opens(v,t): yield q,w,c
    if q: yield q,p,len(q)**2

def clusters(R):
    K=Counter()
    for a in range(1,R+1):
        def visit(q,p,t,cost,mult):
            for u,v,dc in step(q,p,t):
                cc=cost+dc
                if cc>R: continue
                if (u and u[0]) or (v and v[0]):continue
                pending=sum(t-op+2 for op in u+v if op)
                if cc+pending>R:continue
                if pending==0:
                    if cc and t<=cc: K[cc,a,len(u),t]+=mult
                elif t<R:
                    visit(u,v,t+1,cc,mult)
        visit((0,)*a,(0,)*a,1,0,1)
    return K

def add(a,b):
    z=Counter(a);z.update(b);return z

def mul(a,b):
    z=Counter()
    for i,x in a.items():
        for j,y in b.items(): z[i+j]+=x*y
    return +z if all(v>=0 for v in z.values()) else Counter({k:v for k,v in z.items() if v})

@lru_cache(None)
def powzm1(n): return Counter({j:(-1)**(n-j)*comb(n,j) for j in range(n+1)})

@lru_cache(None)
def G(a,b):
    z=Counter({j+1:v for j,v in powzm1(a+b).items()})
    for m in range(1,min(a,b)+1): z.update({j+2:v for j,v in powzm1(a+b-2*m).items()})
    return z

def xpow(l): return Counter({j-2*l:v for j,v in powzm1(l).items()})

def full(R):
    K=clusters(R)
    print('K states',len(K),'total histories',sum(K.values()))
    assert all(1<=a<=j and 1<=b<=j and 1<=l<=j for j,a,b,l in K)
    print('cost counts',[(j,sum(v for (jj,*_),v in K.items() if jj==j)) for j in range(1,R+1)])
    bycost={j:[(a,b,l,v) for (jj,a,b,l),v in K.items() if jj==j] for j in range(1,R+1)}
    @lru_cache(None)
    def T(r,a):
        if not r:return G(a,0)
        z=Counter()
        for j in range(1,r+1):
            for b,c,l,v in bycost[j]:
                w=mul(mul(G(a,b),xpow(l)),T(r-j,c))
                z.update({k:v*vv for k,vv in w.items()})
        return Counter({k:v for k,v in z.items() if v})
    for r in range(R+1):
        z=T(r,0);print(r,min(z),max(z),[z[k] for k in range(min(z),max(z)+1)])
    return K,T
if __name__=='__main__':
    import sys
    full(int(sys.argv[1]) if len(sys.argv)>1 else 8)
