"""Exact gamma-polynomial exploration for Defant Question 9.4.

No proof conclusion is based on floating-point roots.  A candidate is certified
by an exact Newton inequality violation or by an exact real-root count.
"""
from functools import lru_cache
from math import comb
from itertools import product
import json, random, sys, time

@lru_cache(None)
def qpoly(d):
    return tuple(comb(2*j,j)//(j+1)*comb(d,2*j) for j in range(d//2+1))

def add(a,b):
    z=list(a)+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): z[i]+=x
    return tuple(z)

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)

def gamma_tree(edges,d):
    """edges=(u,v,m). d_v=a_v-1; a_v must be positive."""
    r=len(d); adj=[[] for _ in range(r)]
    for u,v,m in edges:
        adj[u].append((v,m));adj[v].append((u,m))
    def rec(v,parent,parent_m):
        # B[s] records allocation s toward v from its child edges.
        B=[(1,)]
        for w,m in adj[v]:
            if w==parent: continue
            child=rec(w,v,m)
            C=[(0,)]*(len(B)+m)
            for s,p in enumerate(B):
                for k in range(m+1):
                    C[s+k]=add(C[s+k],mul(p,child[m-k]))
            B=C
        return [sum_polys(mul(p,qpoly(d[v]+incoming+s)) for s,p in enumerate(B))
                for incoming in range(parent_m+1)]
    return rec(0,-1,0)[0]

def sum_polys(seq):
    out=(0,)
    for p in seq: out=add(out,p)
    return out

def newton_violation(g):
    D=len(g)-1
    for k in range(1,D):
        # (g_k/binom(D,k))^2 >= adjacent normalized coefficients
        L=g[k]*g[k]*k*(D-k)
        R=g[k-1]*g[k+1]*(k+1)*(D-k+1)
        if L<R: return {'index':k,'left':L,'right':R}
    return None

def lc_violation(g,degree):
    # x^r times this coefficient sequence is the original Narayana sum.
    b=[0]*(degree+1)
    for k,x in enumerate(g):
        for j in range(degree-2*k+1): b[j+k]+=x*comb(degree-2*k,j)
    for k in range(1,len(b)-1):
        if b[k]*b[k]<b[k-1]*b[k+1]:
            return {'index':k,'left':b[k]*b[k],'right':b[k-1]*b[k+1]}
    return None

def numerical_bad(g):
    import numpy as np
    # Variable scaling reduces coefficient range, but does not certify anything.
    if len(g)<3:return False
    D=len(g)-1
    scale=(g[0]/g[-1])**(1/D)
    c=np.array([float(x)*scale**k for k,x in enumerate(g)],dtype=float)
    c/=max(c)
    roots=np.polynomial.polynomial.polyroots(c)
    return max(abs(z.imag)/(1+abs(z.real)) for z in roots)>1e-5

def exact_count(g):
    import sympy as sp
    z=sp.Symbol('z'); p=sp.Poly.from_list(list(reversed(g)),z,domain=sp.ZZ)
    fac=sp.sqf_list(p)[1]
    n=sum(int(f.count_roots(-sp.oo,sp.oo))*e for f,e in fac)
    return n,p.degree()

def run(seed=439204,count=5000,max_r=8,max_m=5,max_d=10,exact=False):
    rng=random.Random(seed);started=time.time();suspects=0;timeouts=0
    for n in range(count):
        r=rng.randint(2,max_r)
        if n%4==0: pairs=[(0,v) for v in range(1,r)]
        elif n%4==1:pairs=[(v-1,v) for v in range(1,r)]
        else:pairs=[(rng.randrange(v),v) for v in range(1,r)]
        edges=[(u,v,rng.randint(1,max_m)) for u,v in pairs]
        d=[rng.randint(0,max_d) for _ in range(r)]
        g=gamma_tree(edges,d)
        viol=newton_violation(g)
        rec={'n':n,'edges':edges,'d':d,'gamma':g,'degree':sum(d)+sum(e[2] for e in edges)}
        if viol:
            rec['newton_violation']=viol;print(json.dumps(rec),flush=True);return rec
        if exact and numerical_bad(g):
            import signal
            suspects+=1
            def timed_out(signum,frame): raise TimeoutError('exact root count timeout')
            old=signal.signal(signal.SIGALRM,timed_out);signal.alarm(12)
            try: real,deg=exact_count(g)
            except TimeoutError:
                timeouts+=1;signal.alarm(0);signal.signal(signal.SIGALRM,old)
                continue
            finally:
                signal.alarm(0);signal.signal(signal.SIGALRM,old)
            if real<deg:
                rec['real_root_count']=real;rec['gamma_degree']=deg
                print(json.dumps(rec),flush=True);return rec
        if n%100==99:
            print(json.dumps({'completed':n+1,'elapsed':time.time()-started,'suspects':suspects,'timeouts':timeouts}),flush=True)
    print(json.dumps({'completed':count,'seed':seed,'max_r':max_r,'max_m':max_m,'max_d':max_d,'no_newton_violation':True,'exact_mode':exact,'elapsed':time.time()-started}),flush=True)

if __name__=='__main__':
    args=[int(s) for s in sys.argv[1:6]]
    defaults=[439204,5000,8,5,10]
    defaults[:len(args)]=args
    run(*defaults,exact='--exact' in sys.argv)
