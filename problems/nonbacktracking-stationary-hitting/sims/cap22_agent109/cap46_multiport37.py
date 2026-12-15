"""Degree-only order-21/23--26 minimum 4/6-cut certificate.

A37 generalizes A109's separated-shore envelope, replaces the three separate
centroid cut counts with joint weighted packing, and uses concentrated-port
articulation reductions and exact color-orbit neighborhood refinement.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from collections import Counter
import argparse,time
import cap_profiles_multiport37 as P
from portbox37 import options
from laminar109 import weighted
from cap2_spectral37 import target,direct_bound
from spectral37 import SpectralLocal as Local

@lru_cache(None)
def local_score(ds,flags=(),root=0):
    L=Local(ds,flags,root,generic=True)
    return min(L.bound(),direct_bound(L))

def articulation(A,B):
    K,k=A.K,A.k
    if A.b0==K:
        assert k-K in (2,4,6) and max(B.bs)==1
        assert A.s<=18 and B.s+1<=18
        return target(A.s,k-K)+target(B.s+1,K)
    if K in A.bs:
        assert max(B.bs)==1 and B.s+1<=18
        return local_score(tuple(8-b for b in A.bs),A.flags,k)+target(B.s+1,K)
    if K in B.bs:
        assert max(A.b)==1 and B.s<=18
        return local_score((8,)*A.m+(K,),A.flags+(A.b0,),k)+target(B.s,8-K)
    if k==2 and A.b0==1 and K-1 in A.bs and A.flags[A.bs.index(K-1)]:
        assert A.m<=18
        # The root edge goes to one of the opposite ports j, and the other
        # K-1 slots go to the ordinary articulation u. Check every possible j.
        ans=[]
        for j,b in enumerate(B.bs):
            if b and max(x-int(i==j) for i,x in enumerate(B.bs))<=1:
                flags=tuple(int(i==j) for i in range(B.m))+(1,)
                ans.append(local_score((8,)*B.m+(K,),flags,2))
        assert ans
        return target(A.m,8-K)+max(ans)
    return None

@lru_cache(None)
def refinements(S):
    """Refine the neighborhood of one most deficient ordinary vertex.
    Permutations within (crossing degree,root flag) groups preserve all
    abstract data, so only the counts of selected neighbors matter."""
    v=max(range(S.m),key=lambda i:S.dc[i]);d=S.d[v]
    assert d>0
    groups={}
    for i in range(S.m):
        if i!=v:groups.setdefault((S.bs[i],S.flags[i]),[]).append(i)
    groups=tuple(groups.values());out=[]
    for counts in product(*(range(len(g)+1) for g in groups)):
        if sum(counts)!=d:continue
        neigh=tuple(i for g,c in zip(groups,counts) for i in g[:c])
        ds=tuple(S.dc[i]-1+int(i in neigh) for i in range(S.m) if i!=v)
        if P.graphical(ds):
            out.append(P.Shore(S.s,S.k,S.K,S.b0,S.bs,S.flags,S.dc,(v,neigh)))
    return tuple(out)

class MixedLocal(Local):
    def cutbase(self):
        # A concentrated-cut articulation: every nonsingleton cut of
        # this local block extends to a nonsingleton cut of the full
        # graph by putting the other block on the articulation side.
        return P.up(F(self.n-1,7)+weighted(tuple(sorted(self.D)),floor=4))

def rescue(A,B,k,K,T):
    if K==4 and K in A.bs:
        L=MixedLocal(tuple(8-b for b in A.bs),A.flags,k,refine=A.refine,generic=True)
        z=3*(min(L.bound(),direct_bound(L))+target(B.s+1,K))
        if z<T:return z
    z=P.bound_pair(A,B,k,K,T,dual=True)
    if z is None or z<T:return z
    if B.s==9 or (B.s==10 and not B.k):ops=options(A,B);small="B"
    elif A.s==9:ops=options(B,A);small="A"
    else:return z
    if not ops:return z
    vals=[P.bound_pair(A,B,k,K,T,tiny=o,dual=True,small=small) for o in ops]
    vals=[v for v in vals if v is not None]
    return max(vals) if vals else None

def run(n,ks,Ks,ss):
    P.configure(n);print("UNCROSSING",n,P.check_uncrossing(),flush=True)
    start=time.monotonic();counts=Counter();margins={};residuals=[]
    def record(cat,margin):
        margins[cat]=min(margins.get(cat,margin),margin)
    for K,k,s in product(Ks,ks,ss):
        a=min(s,n-s);T=P.target3(k);row=Counter()
        for A,B in product(P.profiles(s,k,K,a),P.profiles(n-s,0,K,a)):
            z=P.bound_pair(A,B,k,K,T)
            if z is None:continue
            row["pairs"]+=1
            if z<T:
                row["direct"]+=1;record("direct",(T-z)/3);continue
            h=articulation(A,B)
            if h is not None and 3*h<=T:
                row["articulation"]+=1;record("articulation",T/3-h);continue
            row["refined_pairs"]+=1
            refine_A=max(A.dc)>=max(B.dc)
            pairs=((X,B) for X in refinements(A)) if refine_A else ((A,X) for X in refinements(B))
            bad=[]
            for X,Y in pairs:
                z1=P.bound_pair(X,Y,k,K,T)
                if z1 is None:continue
                row["refinements"]+=1
                if z1<T:record("refinement",(T-z1)/3);continue
                # Refine the second shore as well, retaining exact coverage.
                pairs2=((X,Y1) for Y1 in refinements(Y)) if refine_A else ((X1,Y) for X1 in refinements(X))
                for X1,Y1 in pairs2:
                    z2=P.bound_pair(X1,Y1,k,K,T)
                    if z2 is None:continue
                    row["double_refinements"]+=1
                    if z2<T:record("double",(T-z2)/3)
                    else:
                        z3=rescue(X1,Y1,k,K,T)
                        if z3 is None:continue
                        if z3<T:
                            row["rescued"]+=1;record("rescue",(T-z3)/3)
                        else:bad.append((X1.data(),Y1.data(),str((T-z3)/3),float((T-z3)/3)))
            if bad:
                row["residual"]+=1;residuals.extend((K,k,s,x) for x in bad)
        counts.update(row)
        print("ROW",n,K,k,s,dict(row),flush=True)
    print("SUMMARY",n,dict(counts),[(k,str(v),float(v)) for k,v in margins.items()],
          "seconds",round(time.monotonic()-start,3),flush=True)
    for x in residuals:print("RESIDUAL",x,flush=True)
    return not residuals

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--n",type=int,required=True,choices=range(21,27))
    p.add_argument("--k",type=int,choices=(2,4,6))
    p.add_argument("--K",type=int,choices=(4,6))
    p.add_argument("--s",type=int)
    p.add_argument("--require",action="store_true")
    args=p.parse_args()
    ok=run(args.n,(args.k,) if args.k else (2,4,6),(args.K,) if args.K else (4,6),
           (args.s,) if args.s else range(9,args.n-8))
    print("CERTIFIED" if ok else "UNRESOLVED",args.n,flush=True)
    if args.require:assert ok
