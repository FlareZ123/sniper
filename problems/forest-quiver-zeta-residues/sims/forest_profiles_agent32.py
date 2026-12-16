"""Exact multi-scale demand profiles and cross-prime rank pruning.

Uses the fixed-topology hull budget and disjoint-block flats. The cross-prime
necessary dimension bound is applied before enumerating faces. All values
are exact integers or Fraction rationals.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations
from fractions import Fraction
import sys, time
from forest_tropical_flat_agent32 import (
    canonical, rays, cores, possible, hull_sum, val, phi, divisors, cyc, sp,
)
from forest_codim_agent32 import partitions, scale_flats, cut_masks, forced_edges
from forest_rational_flat_agent32 import RationalSolver


def graded(K,arcs):
    out=[[] for _ in range(K)]
    for u,v in arcs:out[u].append(v)
    @lru_cache(None)
    def height(v):
        if not out[v]:return 0
        h=[height(u) for u in out[v]]
        if -1 in h or len(set(h))!=1:return -1
        return h[0]+1
    return all(height(v)>=0 for v in range(K))


def mincap(l,T):
    """Least integer c>=0 with B_l(c)>=T (exact binary search)."""
    if T.denominator==1:
        c=2*l**int(T)-2
        assert hull_sum(l,c)==T and (c==0 or hull_sum(l,c-1)<T)
        return c
    lo=0;hi=1
    while hull_sum(l,hi)<T:hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if hull_sum(l,m)>=T:hi=m
        else:lo=m+1
    return lo


def witnesses(p,f,n,g,grade=False):
    Q=p**(f//g);w=[]
    for k in divisors(n):
        for l in map(int,sp.factorint(cyc(g*k,Q))):
            v=val(k,l); h0=val(g,l); h=h0+v;k0=k//(l**v)
            if h==0:V=Fraction(val(Q**(g*k)-1,l))
            elif l==2 and h==1:V=Fraction(val(Q+1,2))
            else:V=Fraction(1,phi(l**h))
            T=V*l**v
            if grade and (g//l**h0)*k0<=2:T*=2
            w.append((l,k0,T))
    return tuple(sorted(set(w)))


def witness_profiles(C,l,k0,T):
    assert T<=hull_sum(l,C)
    u=1;L=l;prefix=Fraction(0)
    while prefix+Fraction(min(C,L-2)*l,(l-1)*L)<T:
        prefix+=Fraction(min(C,L-2),L);u+=1;L*=l
    cap=[min(C,l**j-2) for j in range(1,u+1)]
    budget=T-hull_sum(l,C)+sum((Fraction(a,l**j) for j,a in enumerate(cap,1)),Fraction(0))
    # Scale by L=l**u. Minimal profiles suffice for any actual D_j.
    rhs=budget*L; wt=[l**(u-j) for j in range(1,u+1)]
    ans=[]
    for ds in product(*(range(a+1) for a in cap)):
        score=sum(d*t for d,t in zip(ds,wt))
        if score<rhs:continue
        if any(d and score-t>=rhs for d,t in zip(ds,wt)):continue
        ans.append(tuple((l**j,k0,d) for j,d in enumerate(ds,1) if d))
    assert ans
    return tuple(ans)


def combine_profiles(A,B):
    ans=set()
    for a,b in product(A,B):
        m={}
        for L,k,D in a+b:m[L,k]=max(m.get((L,k),0),D)
        ans.add(tuple(sorted((L,k,D) for (L,k),D in m.items())))
    # Union of profile families: remove stronger requirements if a weaker
    # profile already covers them. This is safe even if witnesses differ.
    res=[];lookup=[{(L,k):D for L,k,D in a} for a in ans];aa=list(ans)
    for i,a in enumerate(aa):
        if any(i!=j and all(lookup[i].get(k,0)>=v for k,v in b.items()) for j,b in enumerate(lookup)):continue
        res.append(a)
    assert res
    return tuple(sorted(res))


@lru_cache(None)
def profiles(K,I,p,f,n,g,grade):
    C=I-1; W=witnesses(p,f,n,g,grade); ranks={}; ans=((),)
    for l,k,T in W:
        c=mincap(l,T)
        if c>C:return ()
        ranks[l]=max(ranks.get(l,0),c+1)
    if any(a+b+1>K for a,b in combinations(ranks.values(),2)):return ()
    for l,k,T in W:ans=combine_profiles(ans,witness_profiles(C,l,k,T))
    return ans


def init_profiles(K,arcs,I,p,f,n,g,grade):
    P=profiles(K,I,p,f,n,g,grade)
    if not P:return (),0,0
    if () in P:return ((),),len(P),0
    parts=list(partitions(K,arcs)); cuts=cut_masks(K,arcs); cache={}; ans=set()
    @lru_cache(None)
    def forced(R,L,k):return forced_edges(R,K,cuts,L,k)
    def fam(L,k,D):
        key=(L,k,D)
        if key not in cache:
            fs=scale_flats(K,parts,L,k,D,n)
            cache[key]={R:b for R,b in fs.items() if forced(R,L,k)<=b}
        return cache[key]
    for req in P:
        families=[]
        for L,k,D in req:
            f0=fam(L,k,D)
            if not f0:break
            families.append((L,k,D,f0))
        else:
            families.sort(key=lambda x:(-min(map(len,x[3])),len(x[3])))
            L,k,D,F=families[0]; states={R:(b,) for R,b in F.items()}; used=[(L,k,D)]
            for L,k,D,F in families[1:]:
                nexts={};used.append((L,k,D))
                for R,bb in states.items():
                    for S,b in F.items():
                        A,_,_,_=canonical(R+S,K)
                        if not rays(A,K):continue
                        new=bb+(b,)
                        if any(forced(A,l,k0)>v for (l,k0,d),v in zip(used,new)):continue
                        old=nexts.get(A)
                        nexts[A]=new if old is None else tuple(map(max,zip(old,new)))
                states=nexts
                if not states:break
            ans.update(states)
    return tuple(sorted(ans)),len(P),sum(map(len,cache.values()))


def run(K,lo=5,hi=None,first=0,last=10**9):
    count=Counter();maxsupport=maxgroups=maxsky=maxterms=0;start=time.monotonic()
    for i,(I,a,out,ind) in enumerate(cores(K)):
        if I<lo or (hi is not None and I>hi) or not first<=i<last:continue
        for p,f,n,g in possible(I):
            count['field_cases']+=1
            src=[j for j in range(K) if ind[j]==0]
            if len(src)==1 and (out[src[0]]-1)%p:
                count['unit_root']+=1;continue
            gr=graded(K,a)
            P=profiles(K,I,p,f,n,g,gr)
            if not P:
                count['arithmetic_prune']+=1;continue
            C,pr,raw=init_profiles(K,a,I,p,f,n,g,gr)
            s=RationalSolver(K,a,p,f,n)
            for R in C:assert s.run(R),(K,i,a,R,p,f,n,g)
            count['orientations/fields']+=1;count['initial_flats']+=len(C);count['raw_families']+=raw
            if not C:count['empty']+=1
            count.update(s.stats)
            maxsupport=max(maxsupport,s.maxsupport);maxgroups=max(maxgroups,s.maxgroups)
            maxsky=max(maxsky,s.maxsky);maxterms=max(maxterms,len(s.terms))
            print('PASS_CASE',K,i,I,p,f,n,g,'profiles',pr,'raw',raw,'flats',len(C),'terms',len(s.terms),'stats',dict(s.stats),'maxsupport',s.maxsupport,'time',round(time.monotonic()-start,1),flush=True)
            canonical.cache_clear();rays.cache_clear()
    print('PASS_ALL',K,lo,hi,first,last,dict(count),'maxsupport',maxsupport,'maxgroups',maxgroups,'maxsky',maxsky,'maxterms',maxterms,'seconds',round(time.monotonic()-start,1),flush=True)


if __name__=='__main__':
    K=int(sys.argv[1]);lo=int(sys.argv[2]) if len(sys.argv)>2 else 5
    hi=int(sys.argv[3]) if len(sys.argv)>3 else K-2
    first=int(sys.argv[4]) if len(sys.argv)>4 else 0
    last=int(sys.argv[5]) if len(sys.argv)>5 else 10**9
    print('PROFILES',[(I,[(t,profiles(K,I,*t,False)) for t in possible(I)]) for I in range(lo,hi+1)],flush=True)
    run(K,lo,hi,first,last)
