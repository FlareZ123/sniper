#!/usr/bin/env python3
"""Exact clipped-cap Hessian certificate with Hankel-minor compression.
For residual d, types r=1,...,d+3; all multiplicities unbounded.
The determinant identity is explained in the associated proof. Run by group
count or exact group set to parallelize independent finite symbolic checks.
"""
from itertools import combinations
from math import factorial
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
import argparse, time

def subsets(G):
    for s in range(len(G)+1):
        yield from combinations(G,s)

def check_branch(d,G,offsets=None,fixes=None,only=None,verbose=False,leading=True,unit_degree=None,proper=False):
    """Return checked leading minors and failures with exact negative coefficients."""
    L=d+2
    offsets=offsets or {}; fixes=fixes or {}
    active=[r for r in G if r not in fixes]
    R,h,*xs=ring('h'+''.join(',x%d'%r for r in active),ZZ)
    var=dict(zip(active,xs))
    n={r:R(fixes[r]) if r in fixes else var[r]+offsets.get(r,1) for r in G}
    H0=sum(fixes.get(r,offsets.get(r,1)) for r in G if r>=2)
    H=h+H0
    m=H+n.get(1,R.zero)
    hexpr=sum((var[r] for r in active if r>=2),R.zero)
    def expand_h(p):
        # Horner substitution of h=sum of free heavy multiplicities; avoids
        # expanding high powers of the common heavy-count variable early.
        by_h={}
        for mon,c in p.items():
            v=by_h.setdefault(mon[0],{})
            v[(0,)+mon[1:]]=c
        if not by_h:return R.zero
        out=R.zero
        for i in range(max(by_h),-1,-1):
            out=out*hexpr+R.from_dict(by_h.get(i,{}))
        return out
    # Compute A_s = [t^s] product_r (1+t+...+t^{r-1})^n_r.
    # Multiply by L! to clear generalized binomial denominators. Coefficients
    # are represented exactly via the logarithmic derivative recurrence:
    # s A_s = sum_{j=1}^s A_{s-j} sum_r n_r*(1-r*[r divides j]).
    # At step s we store s! A_s; multiplication by (s-1)!/(s-j)!
    # is exact, including generalized polynomial values at negative n.
    C=[R.one]
    for s in range(1,L+1):
        C.append(sum((C[s-j]*(factorial(s-1)//factorial(s-j))*
                      (H-sum((r*n[r] for r in G if r>=2 and j%r==0),R.zero))
                      for j in range(1,s+1)),R.zero))
    scale=factorial(L)
    A=[p*(scale//factorial(s)) for s,p in enumerate(C)]
    delta=[A[s]-(A[s-1] if s else R.zero) for s in range(L+1)]
    F=sum(A[:d+1],R.zero)
    # q_r=1/(1-t^r), q_z=t/(1-t). All are truncated at degree L.
    q={r:tuple(int(j%r==0) for j in range(L+1)) for r in G}
    q[0]=(0,)+(1,)*L
    def bilinear(a,b):
        coeff=[0]*(L+1)
        for i,ai in enumerate(a):
            if ai:
                for j,bj in enumerate(b[:L+1-i]):
                    if bj: coeff[L-i-j]+=ai*bj
        return sum((c*p for c,p in zip(coeff,delta) if c),R.zero)
    diag={r:bilinear(q[r],q[r]) for r in G}
    # All B entries and F,b are scaled by L!. Row/column congruence uses
    # fraction-free elimination; track its determinant-squared factor.
    def echelon(rows):
        rows=[list(q[r]) for r in rows]
        fac=1; piv=0
        for k in range(L+1):
            ii=next((i for i in range(piv,len(rows)) if rows[i][k]),None)
            if ii is None: continue
            rows[piv],rows[ii]=rows[ii],rows[piv]
            a=rows[piv][k]
            for i in range(piv+1,len(rows)):
                b=rows[i][k]
                if b:
                    rows[i]=[a*u-b*v for u,v in zip(rows[i],rows[piv])]
                    fac*=a*a
            piv+=1
            if piv==len(rows): break
        if piv<len(rows): return None,1
        return rows,fac
    def det(mat):
        # Signed subset dynamic program; no division and no floating arithmetic.
        z=len(mat); dp={0:R.one}
        for i in range(z):
            nxt={}
            for mask,a in dp.items():
                if not a: continue
                for j,p in enumerate(mat[i]):
                    if (mask>>j)&1 or not p: continue
                    nm=mask|(1<<j)
                    term=a*p
                    if (mask>>(j+1)).bit_count()%2: term=-term
                    nxt[nm]=nxt.get(nm,R.zero)+term
            dp=nxt
        return dp.get((1<<z)-1,R.zero)
    @lru_cache(None)
    def gram(S):
        if not S:return R.one
        rows,fac=echelon(S)
        if rows is None:return R.zero
        p=det([[bilinear(a,b) for b in rows] for a in rows])
        if fac!=1:
            assert all(c%fac==0 for c in p.values())
            p=R.from_dict({k:c//fac for k,c in p.items()})
        return p
    @lru_cache(None)
    def prod_n(S):
        if not S:return R.one
        return prod_n(S[:-1])*n[S[-1]]
    @lru_cache(None)
    def pterm(S):
        # Scaled principal-minor after canceling the positive factor (m F)^(s-1).
        # [F det B_S+(m-1) det Gram(q_z,q_S)]*(-1)^s*prod n_i.
        p=F*gram(S)+(m-1)*gram((0,)+S)
        p=p*prod_n(S)
        return -p if len(S)%2 else p
    def unit_coeff(p):
        if unit_degree is None:return p
        assert 1 in active
        k=1+active.index(1)
        assert all(mon[k]<=2 for mon in p)
        return R.from_dict({mon[:k]+(0,)+mon[k+1:]:c for mon,c in p.items() if mon[k]==unit_degree})
    def cert(I):
        # Horner evaluation in the diagonal entries. The expansion over all
        # subsets is identical, but every product has one degree-L factor.
        def horner(rest,S):
            if not rest:return unit_coeff(pterm(S))
            r,*tail=rest
            return diag[r]*horner(tail,S)+horner(tail,S+(r,))
        return horner(I,())
    # Full principal-minor list, unless a specific set is requested.
    order=tuple(r for r in G if r!=1)+((1,) if 1 in G else ())
    targets=[tuple(only)] if only else ([tuple(sorted(order[:i])) for i in range(1,len(G)+1)] if leading else [S for S in subsets(G) if S])
    if proper:targets=[I for I in targets if len(I)<len(G)]
    total=0;bad=[];t0=time.monotonic()
    for I in targets:
        p=expand_h(cert(I))
        neg=[(mon,int(c)) for mon,c in p.items() if c<0]
        total+=len(p)
        if neg:bad.append((I,neg[:8],len(neg)))
        if leading and len(I)<len(G) and unit_degree in (None,0):
            c=p.get((0,)*(len(active)+1),0)
            if c<=0:bad.append((I,'NONPOSITIVE CONSTANT',int(c)))
        if verbose:print('minor',G,I,'terms',len(p),'neg',len(neg),'sec',round(time.monotonic()-t0,2),flush=True)
    return len(targets),total,bad

# Every listed split is exhaustive: n_r in {1,...,q-1} or n_r>=q.
SPLITS={(2,):(2,3),(3,):(3,2),(4,):(4,2),(5,):(5,2),
        (1,2):(2,3),(1,3):(3,2),(1,4):(4,2),(1,5):(5,2),
        (1,2,5):(2,2),(1,2,6):(2,4),(1,3,6):(3,2)}
def plans(G):
    if G==(1,2,3,6):
        return [({2:2},{}),({3:2},{2:1}),({},{2:1,3:1})]
    if G in SPLITS:
        r,q=SPLITS[G]
        return [({}, {r:i}) for i in range(1,q)]+[({r:q},{})]
    return [({}, {})]

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('d',type=int,choices=(3,));ap.add_argument('--size',type=int)
    ap.add_argument('--groups',type=lambda x:tuple(map(int,x.split(','))))
    ap.add_argument('--minor',type=lambda x:tuple(map(int,x.split(','))))
    ap.add_argument('--proper',action='store_true')
    ap.add_argument('--verbose',action='store_true')
    ap.add_argument('--unit-degree',type=int,choices=(0,1,2));args=ap.parse_args()
    Gs=[args.groups] if args.groups else [g for g in subsets(tuple(range(1,args.d+4))) if g and (not args.size or len(g)==args.size)]
    branches=minors=terms=0
    for G in Gs:
        for o,f in plans(G):
            t=time.monotonic()
            z,nt,bad=check_branch(args.d,G,o,f,only=args.minor,verbose=args.verbose,unit_degree=args.unit_degree,proper=args.proper)
            assert not bad,(G,o,f,bad)
            branches+=1;minors+=z;terms+=nt
            print('PASS',G,'offset',o,'fixed',f,'minors',z,'terms',nt,'secs',round(time.monotonic()-t,2),flush=True)
    print('TOTAL',branches,'branches',minors,'minors',terms,'nonzero coefficients; PASS',flush=True)
if __name__=='__main__':main()
