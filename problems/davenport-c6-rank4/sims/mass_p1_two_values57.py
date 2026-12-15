"""Uniform two-value three- and four-mark mass p+1 residual search, Agent57.

The fixed actual majority theorem gives r_i noncommon actual positions.
Both scalars are nonzero: the zero-minority sector is handled by the
two-exterior p+1 bound. The normalized doubled scalar x=(R-2-|E|)/R is fixed
by total projection, so no affine branching is needed. This checker
uses the transpose of the count-grid system: forbidden Fourier columns
are equations on the *missing* count rows, often much smaller than the
forward system. Rational duals explicitly track every new missing-row
prime; no bounded-prime inference. A failed case is an unresolved case.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from itertools import product, combinations
from math import comb, gcd, lcm, prod, isqrt
from mass_p_affine_agent21 import SHAPES as FOUR, symmetries

TRIPLES=((4,5,6),(4,5,8),(4,8,12),(4,8,13))
SHAPES=FOUR+((4,5,8,9),)+TRIPLES

def capacity_limit(E):
    return 1 if E in (TRIPLES[0],TRIPLES[2]) else 2

def parity(w):return w.bit_count()%2

@lru_cache(None)
def prime_factors(n):
    n=abs(n);assert n
    out=set()
    for d in range(2,isqrt(n)+1):
        if n%d==0:
            out.add(d)
            while n%d==0:n//=d
        if n==1:break
    if n>1:out.add(n)
    return out

def patterns(E,max_R):
    """Enumerate a relaxation of all feasible actual minority count patterns.
    A: common-dominated types, r_i<=m_i, capacity deficit r_i.
    B: minority-dominated, actual common count c_i<=2, deficit c_i.
    g is the largest common-pair pool type, necessarily in A.
    smax is a uniform lower bound on its available common pairs (capped 4).
    """
    seen={};G=symmetries(E);n=len(E);D=capacity_limit(E)
    for r in product(range(10),repeat=n):
        R=sum(r);q=sum(x//2 for x in r)
        if not 1<=R<=max_R or R==n+2 or q>4:continue
        for mask in range(1,1<<n):
            A=tuple(i for i in range(n) if mask>>i&1)
            B=tuple(i for i in range(n) if i not in A)
            da=sum(r[i] for i in A)
            if da>D or any(r[i]==0 for i in B):continue
            for cs in product(*(tuple(c for c in range(D+1)
                                      if (c+r[i])%2==1) for i in B)):
                mb=tuple((r[i]+c-1)//2 for i,c in zip(B,cs))
                if any(m>=r[i] for i,m in zip(B,mb)):continue
                if da+sum(cs)>D or da+sum(mb)>4:continue
                if len(A)==1 and sum(mb)<3:continue # m_g<=p-2
                pb=sum(c//2 for c in cs)
                # p>=11, total pure common pairs p+1-q.
                smax=min(4,(12-q-pb+len(A)-1)//len(A))
                assert smax>=2
                for g in A:
                    orb=[]
                    for h in G:
                        rr=[0]*n
                        for i,j in enumerate(h):rr[j]=r[i]
                        orb.append((tuple(rr),h[g]))
                    key=min(orb)
                    seen[key]=min(seen.get(key,4),smax)
    return sorted(((r,g,s) for (r,g),s in seen.items()),
                  key=lambda p:(sum(p[0]),p))

@lru_cache(None)
def profiles(E):
    U=tuple(t for t in range(4,16) if t not in E)
    out=[]
    for r in (3,2,1,0):
        for Q in combinations(U,r):
            G=tuple(sum(parity(w&t)*(1-2*(t in Q)) for t in U) for w in range(16))
            if min(G)>=0:out.append((Q,G))
    return out

@lru_cache(maxsize=256)
def grids(sizes):
    allx=tuple(product(*(range(n+1) for n in sizes)))
    reps=tuple(x for x in allx if x<tuple(n-i for n,i in zip(sizes,x)))
    assert len(reps)*2==len(allx) # at least one group of odd size
    assert not any(reps[0])
    return allx,reps

@lru_cache(maxsize=20000)
def K(n,x,j):
    return sum((-1)**i*comb(j,i)*comb(n-j,x-i)
               for i in range(max(0,x-(n-j)),min(j,x)+1))

@lru_cache(maxsize=1000)
def forbidden_profiles(E,types,sizes,C):
    allx,_=grids(sizes)
    out=[];seen=set()
    # Restriction masks only depend on aggregate group degrees at each type.
    for Q,G in profiles(E):
        d=5-len(Q);eta=(1+len(Q))%2
        if 11-C<d:continue # pool-moment denominators valid at every p>=11
        bymask={}
        for w in range(16):
            mask=tuple(parity(w&t) for t in types)
            bymask[mask]=min(bymask.get(mask,99),G[w])
        # Every forbidden j has the required complement parity but lies
        # outside every allowed degree ball. No factorial denominators here.
        forbidden=tuple(j for j in allx if sum(j)%2==eta and
           all(g+sum(n-v if h else v for n,v,h in zip(sizes,j,mask))>d
               for mask,g in bymask.items()))
        if forbidden and forbidden not in seen:
            seen.add(forbidden);out.append((Q,forbidden))
    # Prefer many forbidden rows (often gives a one/two-row dual).
    return sorted(out,key=lambda a:-len(a[1]))

def option_groups(E,r,g,smax):
    R=sum(r);q=sum(x//2 for x in r);L=len(E)+2
    out=[]
    for s in range(max(0,2-q),smax+1):
        C=q+s-1
        assert C>=1
        for pair in product(*(range(x//2+1) for x in r)):
            types=[];sizes=[];num=[]
            if sum(pair):
                types.append(0);sizes.append(sum(pair));num.append(2*(R-L))
            for i,t in enumerate(E):
                a=1-r[i]%2+2*s*(i==g)
                b=r[i]-2*pair[i]
                if a:types.append(t);sizes.append(a);num.append(R)
                if b:types.append(t);sizes.append(b);num.append(R-L)
            types,sizes,num=tuple(types),tuple(sizes),tuple(num)
            assert all(0<n<11 for n in sizes)
            assert sum(n*v for n,v in zip(sizes,num))==2*C*R
            out.append((prod(n+1 for n in sizes),s,pair,C,types,sizes,num))
    return sorted(out)

def solve_rows(rows,p):
    """Rows are equations A*y=1. Return sparse dual, or None."""
    piv={};D=len(rows[0])
    for i,base in enumerate(rows):
        r=list(base)+[1]
        r=[x%p for x in r] if p else list(map(Fraction,r))
        w={i:1 if p else Fraction(1)}
        for j in range(D):
            a=r[j]
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p) if p else 1/a
                piv[j]=([x*inv%p if p else x*inv for x in r],
                        {k:x*inv%p if p else x*inv for k,x in w.items()})
                break
            v,other=piv[j]
            r=[(x-a*y)%p if p else x-a*y for x,y in zip(r,v)]
            for k,x in other.items():
                z=w.get(k,0)-a*x
                if p:z%=p
                if z:w[k]=z
                elif k in w:del w[k]
        else:
            if r[-1]:return w
    return None

def fcoef(sizes,x,j):
    return prod(K(n,v,h) for n,v,h in zip(sizes,x,j))

def checked_dual(E,P,p=0):
    r,g,smax=P;R=sum(r)
    if p and R%p==0:
        assert (len(E)+2)%p
        return ("total",),set()
    for cost,s,pair,C,types,sizes,num in option_groups(E,r,g,smax):
        _,reps=grids(sizes)
        vals=tuple(sum(v*n for v,n in zip(x,num)) for x in reps)
        missing=tuple(x for x,v in zip(reps,vals) if
                      any((v-2*h*R)%p==0 if p else v==2*h*R
                          for h in range(1,C)))
        for Q,forbidden in forbidden_profiles(E,types,sizes,C):
            rows=[tuple(fcoef(sizes,x,j) for x in missing) for j in forbidden]
            if p:
                w=solve_rows(rows,p)
            else:
                tentative=solve_rows(rows,65537)
                if tentative is None:continue
                ids=sorted(tentative)
                v=solve_rows([rows[i] for i in ids],0)
                w={ids[i]:a for i,a in v.items()} if v else solve_rows(rows,0)
            if not w:continue
            if not p:
                den=lcm(*(x.denominator for x in w.values()))
                w={i:int(x*den) for i,x in w.items()}
                div=gcd(*w.values());w={i:x//div for i,x in w.items()}
            origin=sum(w.values())
            assert origin%p if p else origin
            assert all((sum(w[i]*rows[i][j] for i in w)%p if p else
                        sum(w[i]*rows[i][j] for i in w))==0
                       for j in range(len(missing)))
            exc=set()
            if not p:
                exc|=prime_factors(origin)|prime_factors(R)
                # A new missing count row is harmless if the dual
                # coefficient at it vanishes. Track every other possible
                # new missing row, not just the old missing columns.
                mset=set(missing)
                for x,v in zip(reps,vals):
                    if x in mset:continue
                    a=sum(w[i]*fcoef(sizes,x,forbidden[i]) for i in w)
                    if not a:continue
                    for h in range(1,C):
                        z=v-2*h*R
                        assert z
                        exc|={q for q in prime_factors(z) if a%q}
            return (s,pair,Q,len(missing),len(w),origin),exc
    return None,set()

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--shape',type=int,choices=range(len(SHAPES)),required=True)
    ap.add_argument('--max-R',type=int,default=5,choices=range(1,12))
    ap.add_argument('--min-R',type=int,default=1)
    ap.add_argument('--shards',type=int,default=1)
    ap.add_argument('--shard',type=int,default=0)
    args=ap.parse_args();E=SHAPES[args.shape]
    allcases=[P for P in patterns(E,args.max_R) if sum(P[0])>=args.min_R]
    cases=allcases[args.shard::args.shards]
    print('CASES',E,len(allcases),'shard',args.shard,'of',args.shards,len(cases),flush=True)
    failed=[];fields=0
    for i,P in enumerate(cases):
        cert,exc=checked_dual(E,P)
        if cert is None:
            failed.append((P,'Q'));print('OPEN',P,'Q',flush=True);continue
        bad=[]
        for p in sorted(q for q in exc if q>=11):
            v,_=checked_dual(E,P,p)
            fields+=1
            if v is None:bad.append(p)
        if bad:
            failed.append((P,bad));print('OPEN',P,'fields',bad,flush=True)
        else:
            print('PASS',P,'certificate',cert,'exceptions',sorted(q for q in exc if q>=11),flush=True)
    print('SUMMARY',E,'range',args.min_R,args.max_R,'cases',len(cases),
          'closed',len(cases)-len(failed),'modular replays',fields,'open',failed,flush=True)
    if failed:raise SystemExit(1)
if __name__=='__main__':main()
