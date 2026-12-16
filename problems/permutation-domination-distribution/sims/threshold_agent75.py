from itertools import permutations, combinations
from collections import Counter
from math import factorial

# state rows b=1,...,m+1, cols a=0,...,m+1. None means impossible/over K.
def add(x,y,T):
    if x is None:return y
    if y is None:return x
    if x[0]<y[0]:return x
    if y[0]<x[0]:return y
    return x[0],min(T,x[1]+y[1])

def step(P,y,K,T):
    m=len(P)-1
    def get(a,b):
        # increasing standardization, old y absent
        return P[b-int(b>y)-1][a-int(a>y)]
    Q=[]
    for b in range(1,m+3):
        row=[]
        for a in range(m+3):
            skip=get(max(a,y+1) if y<b else a,b)
            v=get(0 if y>=a else a,min(b,y))
            take=None if v is None or v[0]>=K else (v[0]+1,v[1])
            row.append(add(skip,take,T))
        Q.append(tuple(row))
    return tuple(Q)

def start(): return (((0,1),None),)

def state(p,K,T):
    S=start()
    for i,y in enumerate(p):
        r=1+sum(x<y for x in p[:i])
        S=step(S,r,K,T)
    return S

def literal(p,K,T):
    n=len(p); pos={v:i for i,v in enumerate(p)}
    N=[sum(1<<(w-1) for w in p if v==w or (v-w)*(pos[v]-pos[w])<0) for v in range(1,n+1)]
    out=[[None]*(n+2) for _ in range(n+1)]
    for d in range(min(n,K)+1):
        for sub in combinations(range(1,n+1),d):
            mask=0
            for v in sub:mask|=N[v-1]
            b=1
            while b<=n and mask>>(b-1)&1:b+=1
            for j in range(b):
                for a in range(max(sub,default=0)+1):
                    out[j][a]=add(out[j][a],(d,1),T)
    return tuple(map(tuple,out))

def count(N,K,T):
    C={start():1}
    for m in range(N):
        D=Counter()
        for P,w in C.items():
            for y in range(1,m+2):D[step(P,y,K,T)]+=w
        C=D
        assert sum(C.values())==factorial(m+1)
    h=Counter()
    for P,w in C.items():h[P[-1][0]]+=w
    return h,len(C)

def test():
    tests=0
    for n in range(0,8):
        for p in permutations(range(1,n+1)):
            for K,T in [(n,3),(min(2,n),1),(min(4,n),2)]:
                a=state(p,K,T);b=literal(p,K,T)
                assert a==b,(p,K,T,a,b)
                tests+=1
        print('literal PASS',n,tests,flush=True)
    for n in range(0,10):
        K=min(3,n);T=3
        h,s=count(n,K,T)
        print(n,s,sorted((str(k),v) for k,v in h.items()),flush=True)
    print('PASS',tests)
if __name__=='__main__':test()
