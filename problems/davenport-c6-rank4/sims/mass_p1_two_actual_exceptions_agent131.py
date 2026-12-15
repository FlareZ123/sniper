"""Exact ten-bit Walsh obstruction for <=2 actual exceptions at mass p+1.

No field-vector sampling. Every returned primitive integer dual is rechecked
on the literal integer Krawtchouk matrix. See the accompanying proof note.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd, lcm

ES = ((4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14))
T = tuple(range(4,16))

def dot(a,b):
    return (a&b).bit_count()%2

@lru_cache(None)
def profiles(E):
    answer=[]
    for Q in combinations(sorted(set(T)-set(E)),2):
        G=tuple(sum(dot(w,t)*(1-2*(t in Q)) for t in T if t not in E)
                for w in range(16))
        if min(G)>=0:
            answer.append((Q,G))
    return answer

@lru_cache(None)
def K(n,j,x):
    return sum((-1)**h*comb(x,h)*comb(n-x,j-h)
               for h in range(max(0,j+x-n),min(x,j)+1))

@lru_cache(None)
def grid(E, ns, ts):
    counts=list(product(*(range(n+1) for n in ns)))
    rows=[x for x in counts if x<=tuple(n-i for n,i in zip(ns,x))]
    assert rows[0]==(0,)*len(ns)
    cols=[j for j in counts if sum(j)%2==1]
    result=[]
    for Q,G in profiles(E):
        # Forbidden representative frequencies (odd, and no eligible mode).
        J=[j for j in cols
           if all(G[w]+sum(n-i if dot(w,t) else i
                           for n,t,i in zip(ns,ts,j))>3
                  for w in range(16))]
        if not J:
            continue
        def weight(x,j):
            out=1
            for n,a,b in zip(ns,x,j):
                out*=K(n,a,b)
            return out
        result.append((Q,tuple(tuple(weight(x,j) for x in rows) for j in J)))
    return rows,result

def mod_inconsistent(M,p=65537):
    """Only a pivot guide; it is not used as a proof over other primes."""
    piv={}
    for row in M:
        v=[x%p for x in row]+[1]
        for j in range(len(row)):
            a=v[j]
            if not a:
                continue
            if j not in piv:
                inv=pow(a,-1,p)
                piv[j]=[x*inv%p for x in v]
                break
            v=[(x-a*y)%p for x,y in zip(v,piv[j])]
        else:
            if v[-1]:
                return True
    return False

def exact_dual(M):
    """Find a primitive integral combination of equations 0 = nonzero."""
    piv={}
    for i,row in enumerate(M):
        v=list(map(Fraction,row)); z=Fraction(1); cert={i:Fraction(1)}
        for j in range(len(v)):
            if not v[j]:
                continue
            if j not in piv:
                a=v[j]
                piv[j]=([x/a for x in v],z/a,{k:x/a for k,x in cert.items()})
                break
            a=v[j]; w,b,c=piv[j]
            v=[x-a*y for x,y in zip(v,w)]
            z-=a*b
            for k,x in c.items():
                cert[k]=cert.get(k,0)-a*x
        else:
            if z:
                d=lcm(*(x.denominator for x in cert.values()))
                ints={k:int(x*d) for k,x in cert.items() if x}
                d=gcd(*ints.values())
                ints={k:x//d for k,x in ints.items()}
                # This is the proof check, independent of the pivot guide.
                assert all(sum(x*M[k][j] for k,x in ints.items())==0
                           for j in range(len(row)))
                rhs=sum(ints.values())
                assert rhs!=0
                return rhs,ints
    return None

def make(E,r,g,vs):
    # q=number of pairs lost on taking the maximal same-common pool.
    q=sum(k//2 for k in r)
    s=3-q                    # leave exactly p-2 pooled pairs
    assert 2<=s<=3
    ns=[]; ts=[]; sc=[]; at=0
    for i,(t,k) in enumerate(zip(E,r)):
        n=1-k%2+2*s*(i==g)
        if n:
            ns.append(n); ts.append(t); sc.append(1)
        for _ in range(k):
            ns.append(1); ts.append(t); sc.append(vs[at]); at+=1
    assert sum(ns)==10 and sum(n*a for n,a in zip(ns,sc))==4
    assert max(ns)<=7
    return tuple(ns),tuple(ts),tuple(sc)

def certificate(E,r,g,vs):
    ns,ts,sc=make(E,r,g,vs)
    rows,mats=grid(E,ns,ts)
    # L is doubled: common actual scalar is 1, common pair scalar is 2.
    # Missing is exactly L=2. The proof note checks all modular aliases.
    missing=[i for i,x in enumerate(rows)
             if sum(a*b for a,b in zip(x,sc))==2]
    assert 0 not in missing
    for Q,A in mats:
        M=[tuple(row[i] for i in missing) for row in A]
        if not mod_inconsistent(M):
            continue
        dual=exact_dual(M)
        if dual is not None:
            rhs,ints=dual
            # No prime >=11 divides any accepted primitive RHS.
            assert abs(rhs) in (4,8,12,16,20,28), (E,r,g,vs,Q,rhs)
            return abs(rhs),len(ints)
    raise AssertionError(("unresolved pattern",E,r,g,vs))

def main():
    rhs_hist=Counter(); support=Counter(); cases=0
    for E in ES:
        for num in (1,2):
            for defects in combinations_with_replacement(range(4),num):
                r=tuple(defects.count(i) for i in range(4))
                for g in range(4):
                    # Single exception -5; two exceptions x,-4-x.
                    # Every nongeneric missing row uses x in [-6,2].
                    # x=1,-5 would make one of the exceptions common.
                    cases_x=([-5],) if num==1 else (
                        (x,-4-x) for x in (-100,-6,-4,-3,-2,-1,0,2))
                    for vs in cases_x:
                        rhs,n=certificate(E,r,g,vs)
                        cases+=1;rhs_hist[rhs]+=1;support[n]+=1
        print("SHAPE",E,"cumulative cases",cases,flush=True)
    assert cases==1344
    print("EXACT primitive RHS histogram",dict(sorted(rhs_hist.items())))
    print("DUAL support sizes",dict(sorted(support.items())))
    print("PASS: all 1344 rational representatives; every prime >=11")

if __name__=="__main__":
    main()
