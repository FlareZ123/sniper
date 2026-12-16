from functools import lru_cache
from itertools import combinations
import random

def pop(x): return x.bit_count()

def tstar(H, types):
    n=len(H)
    for W in range(1,1<<n):
        K=sum(c for s,c in types if s&W)
        assert K>=pop(W)
        for b in range(n):
            v=sum(c for s,c in types if s&W and s>>b&1)
            if 0<v<=pop(W): return False
    return True

def exact(H, types):
    n=len(H); masks=tuple(s for s,c in types); counts=tuple(c for s,c in types)
    @lru_cache(None)
    def f(D, C):
        z=0
        for i,s in enumerate(masks):
            if C[i] or (s&~D):
                cc=list(C); cc[i]=max(0,cc[i]-1)
                z=max(z,1+f(D|s,tuple(cc)))
        for b in range(n):
            d=D|H[b]|(1<<b)
            cc=tuple(0 if s>>b&1 else c for s,c in zip(masks,C))
            if d!=D or cc!=C: z=max(z,1+f(d,cc))
        return z
    return f(0,counts)

def mixed(H, types):
    J=[h|(1<<b) for b,h in enumerate(H)]
    for s,c in types:
        for b in range(len(H)):
            if s>>b&1: J[b]|=s
    @lru_cache(None)
    def f(D):
        return max([0]+[1+f(D|J[b]) for b,h in enumerate(H) if h&~D])
    return f(0)

def explicit(H, types):
    N=[h|(1<<b) for b,h in enumerate(H)]
    for s,c in types:
        for _ in range(c):
            a=len(N); N.append(s|(1<<a))
            for b in range(len(H)):
                if s>>b&1: N[b]|=1<<a
    @lru_cache(None)
    def f(D): return max([0]+[1+f(D|s) for s in N if s&~D])
    return f(0)

def run():
    rng=random.Random(381486); tests=0; explicit_tests=0; strict=0
    for n in range(1,6):
        for trial in range(90):
            part=rng.randrange(1<<n)
            H=[0]*n
            for u,v in combinations(range(n),2):
                if ((part>>u)^(part>>v))&1 and rng.randrange(2):
                    H[u]|=1<<v; H[v]|=1<<u
            avail=[s for s in range(1,1<<n) if (s&part)==s or not(s&part)]
            M={s:rng.randrange(n+1,n+3) for s in rng.sample(avail,min(len(avail),rng.randrange(1,4)))}
            for b in range(n):
                if not any(s>>b&1 for s in M): M[1<<b]=n+1
            types=tuple(M.items())
            assert tstar(H,types)
            g=exact(H,types); q=mixed(H,types); a=sum(M.values()); z=mixed(H,[(1<<b,1) for b in range(n)])
            assert g==a+q,(n,H,types,g,a,q)
            strict+=q<z; tests+=1
            if a+n<=17:
                assert explicit(H,types)==g
                explicit_tests+=1
    natural=0
    for _ in range(1200):
        n=rng.randrange(1,5); part=rng.randrange(1<<n); H=[0]*n
        for u,v in combinations(range(n),2):
            if ((part>>u)^(part>>v))&1 and rng.randrange(2): H[u]|=1<<v; H[v]|=1<<u
        avail=[s for s in range(1,1<<n) if (s&part)==s or not s&part]
        M={s:rng.randrange(1,2*n+2) for s in rng.sample(avail,min(len(avail),rng.randrange(1,5)))}
        if any(not any(s>>b&1 for s in M) for b in range(n)): continue
        if any(sum(c for s,c in M.items() if s&W)<pop(W) for W in range(1,1<<n)): continue
        types=tuple(M.items())
        if not tstar(H,types): continue
        assert exact(H,types)==sum(M.values())+mixed(H,types)
        natural+=1
    print('blowup tests',tests,'explicit direct checks',explicit_tests,'strict mixed-vs-Z',strict,'nonuniform T* tests',natural)

if __name__=='__main__': run()
