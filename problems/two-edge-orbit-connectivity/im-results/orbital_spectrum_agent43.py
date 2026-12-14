#!/usr/bin/env python3
"""Exact necessary atom test. Only Python integers and SymPy exact QQ polynomials.
No bound on orbit count, no heuristic pruning, no group catalogue.
"""
from functools import lru_cache
from math import gcd, lcm, isqrt
import argparse, json
from sympy import Matrix, Poly, factor_list

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

def profiles(r, s):
    allowed = [b for b in range(1, s+1) if r//gcd(r,b) <= s-1]
    def partner(b,c,same):
        return lcm(r,b,c) <= b*(c-same)
    allowed = [b for b in allowed if partner(b,b,True) or
               any(b+c <= s and partner(b,c,False) for c in allowed)]
    @lru_cache(None)
    def reachable(n,i):
        return n==0 or any(b<=n and reachable(n-b,j)
                           for j,b in enumerate(allowed[i:],i))
    def rec(n,i):
        if n==0:
            yield ()
        else:
            for j,b in enumerate(allowed[i:],i):
                if b>n: break
                if reachable(n-b,j):
                    for tail in rec(n-b,j): yield (b,)+tail
    for bs in rec(s,0):
        if all(any(partner(b,c,i==j) for j,c in enumerate(bs))
               for i,b in enumerate(bs)):
            yield bs

def pair_matrices(a,r,bs):
    s=sum(bs); k=len(bs); C=[[0]*k for _ in bs]; row=[0]*k
    upper=[b*(s-1)//r for b in bs]
    caps=[]
    for i,b in enumerate(bs):
        for j in range(i,k):
            c=bs[j]; step=lcm(r,b,c)//r
            cap=b*(c-(i==j))//(r*step)
            if cap: caps.append((i,j,step,cap))
    last=[max((t for t,(i,j,_,_) in enumerate(caps) if h in (i,j)),default=-1)
          for h in range(k)]
    def rec(t):
        if any(row[i]==0 and last[i]<t for i in range(k)): return
        if t==len(caps):
            mu=sum(row); T2=s*(s-1)-r*mu
            if all(row) and T2>=0 and T2%2==0 and a*(T2//2)%3==0:
                yield tuple(tuple(x) for x in C)
            return
        i,j,step,cap=caps[t]
        cap=min(cap,(upper[i]-row[i])//step,(upper[j]-row[j])//step)
        for n in range(cap+1):
            z=n*step; C[i][j]=C[j][i]=z; row[i]+=z
            if i!=j: row[j]+=z
            yield from rec(t+1)
            row[i]-=z
            if i!=j: row[j]-=z
            C[i][j]=C[j][i]=0
    yield from rec(0)

def left_matrix(r,bs,C):
    """Basis [D, F_1,...,F_k,I]; column j gives D times basis j."""
    k=len(bs); s=sum(bs); c=[sum(x) for x in C]; mu=sum(c)
    L=[[0]*(k+2) for _ in range(k+2)]
    L[0][0]=r-1-s+mu; L[0][-1]=1; L[-1][0]=r
    for i,b in enumerate(bs):
        assert (r*c[i])%b==0
        L[0][i+1]=b-c[i]
        L[i+1][0]=r*(b-c[i])//b
        for j in range(k):
            assert (r*C[i][j])%b==0
            L[i+1][j+1]=r*C[i][j]//b
    assert all(x>=0 for row in L for x in row)
    return L

def spectral(L,a,r):
    """Return exact irreducible factors and positive integral multiplicities, or None."""
    M=Matrix(L); n=len(L)
    factors=[Poly(f) for f,e in factor_list(M.charpoly().as_expr())[1]]
    u=sum(f.degree() for f in factors)
    vals=[]
    for f in factors:
        m=f.degree(); cs=f.monic().all_coeffs(); sums=[m]
        for k in range(1,u):
            x=-sum(cs[j]*sums[k-j] for j in range(1,min(k,m+1)))
            if k<=m: x-=k*cs[k]
            sums.append(x)
        vals.append(sums)
    v=Matrix([0]*(n-1)+[1]); traces=[]
    for k in range(u):
        traces.append(a*v[-1]); v=M*v
    try: sol=Matrix(vals).T.gauss_jordan_solve(Matrix(traces))[0]
    except ValueError: return None
    if any(x.is_Integer is not True or x<1 for x in sol): return None
    principal=[m for f,m in zip(factors,sol) if f.degree()==1 and f.eval(r)==0]
    if principal != [1]: return None
    return [[str(f.as_expr()),int(m)] for f,m in zip(factors,sol)]

def evaluate(a,r,s):
    assert a==1+r+s and r%2==1 and gcd(a,r)==1 and s>0
    if 2*r>s*(s-1): return {'a':a,'r':r,'s':s,'profiles':0,'matrices':0,'survivors':[]}
    np=nm=0; survivors=[]
    for bs in profiles(r,s):
        np+=1
        for C in pair_matrices(a,r,bs):
            nm+=1
            L=left_matrix(r,bs,C); spec=spectral(L,a,r)
            if spec is not None: survivors.append({'b':bs,'C':C,'spectrum':spec})
    return {'a':a,'r':r,'s':s,'profiles':np,'matrices':nm,'survivors':survivors}

def census(p,k,include_equality=False):
    assert prime(p) and p%6==1 and 4*k<=3*(p+1)
    out=[]
    for a in range((p+3)//3, (k+(1 if include_equality else 0)-1)//2+1):
        if a%2:continue
        r=p-2*a; s=a-1-r
        assert r>0 and s>0
        out.append(evaluate(a,r,s))
    return {'p':p,'bound':k,'include_equality':include_equality,'rows':out}

CASES={367:276,379:285,439:330,463:348,487:352,523:393,547:400,607:432,
       613:448,631:474,739:555,1009:736,2017:1408,2137:1480,2833:1960}

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('p',type=int,nargs='*'); ap.add_argument('--bound',type=int); ap.add_argument('--equality',action='store_true'); ap.add_argument('--json',action='store_true'); args=ap.parse_args()
    results=[]
    for p in (args.p or list(CASES)):
        z=census(p,args.bound or CASES[p],args.equality); results.append(z)
        if not args.json:
            residual=[(x['a'],len(x['survivors'])) for x in z['rows'] if x['survivors']]
            print(p,z['bound'],len(z['rows']),sum(x['profiles'] for x in z['rows']),sum(x['matrices'] for x in z['rows']),residual,flush=True)
    if args.json:print(json.dumps(results,indent=2))
