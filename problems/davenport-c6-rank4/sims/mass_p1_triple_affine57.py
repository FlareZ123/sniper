"""Mass p+1 triple terminal (pure + one projection-deficit).

Theorem prerequisites: large-pool-and-actual-majority-agent57.md, part 4.
For all triple shapes this covers the projection-pure sector. For same-row
and good cross-row it covers every case (capacity <=1), at p>=11.
Small masses, actual outliers and arbitrary H-components retained.
Transposed Walsh/missing-count duals branch only on affine exceptional
residues. Rational certificates and ALL tracked exceptional fields.
An OPEN case is not an exclusion.
"""
import argparse
from collections import Counter
from itertools import product, permutations
from functools import lru_cache
from fractions import Fraction as F
from math import gcd,lcm,prod
from mass_p_affine_agent21 import Field, combine, restrict, allowed, symmetries
from mass_p1_two_values57 import TRIPLES, grids, forbidden_profiles, fcoef, solve_rows

# Fiber state = (m, common count, tuple of noncommon group sizes, def, kind)
# m=-1 means arbitrary common-dominated mass. Its common count is
# represented by parity only: r=0 or1 retained outliers.
# Noncommon group sizes carry their own scalar variables.
# kind=0: pure (noncommon scalar nonzero if present)
# kind=1: arbitrary common-dominated outlier (may be zero)
# kind=2: noncommon dominant nonzero + one common/noncommon outlier
# kind=3: arbitrary mass-one triple with >=2 noncommon positions.
def states(defects):
    a=[(-1,1,(),0,0)]
    b=[(m,0,(2*m+1,),0,0) for m in range(5)]
    if defects:
        a.append((-1,0,(1,),1,1))
        for m in range(1,5):
            b += [(m,1,(2*m,),1,2),(m,0,(2*m,1),1,2)]
        b += [(1,1,(1,1),1,3),(1,0,(1,1,1),1,3)]
    return a,b

def patterns(E,defects):
    a,b=states(defects);seen={}
    for st in product(a+b,repeat=3):
        A=tuple(i for i,s in enumerate(st) if s[0]<0)
        B=tuple(i for i,s in enumerate(st) if s[0]>=0)
        if not A or sum(s[3] for s in st)>defects:continue
        c=sum(st[i][0] for i in B)
        if c+sum(st[i][3] for i in A)>4:continue
        if len(A)==1 and c<3:continue
        # All-common impossible from total projection 2p+5.
        if not any(s[2] for s in st):continue
        smax=min(4,(12-c+len(A)-1)//len(A))
        assert smax>=2
        for g in A:
            orb=[]
            for h in symmetries(E):
                ss=[None]*3
                for i,j in enumerate(h):ss[j]=st[i]
                orb.append((tuple(ss),h[g]))
            key=min(orb)
            seen[key]=min(seen.get(key,4),smax)
    return sorted((st,g,smax) for (st,g),smax in seen.items())

class Terminal:
    def __init__(self,E,P):
        self.E=E;self.P=P;self.st,self.g,self.smax=P
        self.c=sum(max(0,s[0]) for s in self.st)
        # Each noncommon scalar is a separate affine variable.
        self.groups=[]
        self.forbid=[]
        for i,s in enumerate(self.st):
            for j,n in enumerate(s[2]):
                self.groups.append((i,n))
                nz=s[4]==0 or (s[4]==2 and j==0)
                self.forbid.append((0,1) if nz else (1,))
        assert self.groups
        self.n=len(self.groups)
        self.options=None

    def initial(self,f):
        # Total doubled projection:
        # sum n_i*x_i = sum n_i - 5 (marked size=2p+5).
        # Solve for last variable; every n_i < p for p>=11.
        ns=[n for _,n in self.groups];D=ns[-1]
        T=[tuple(f.num(x) for x in (0,*[int(i==j) for j in range(self.n-1)]))
           for i in range(self.n-1)]
        T.append(tuple(f.div(f.num(x),f.num(D)) for x in
                       (sum(ns)-5,*[-v for v in ns[:-1]])))
        return tuple(T)

    def build(self):
        if self.options is not None:return
        out=[];st=self.st
        for s in range(max(0,2-self.c),self.smax+1):
            C=self.c+s-1
            assert C>=1
            for pp in product(*(range(n//2+1) for _,n in self.groups)):
                types=[];sizes=[];forms=[]
                for i,row in enumerate(st):
                    a=row[1]+2*s*(i==self.g)
                    if a:
                        types.append(self.E[i]);sizes.append(a)
                        forms.append((1,*[0]*self.n))
                for j,((i,n),v) in enumerate(zip(self.groups,pp)):
                    # Compress only equal-scalar positions within one fiber.
                    if v:
                        types.append(0);sizes.append(v)
                        forms.append((0,*[2*int(k==j) for k in range(self.n)]))
                    if n-2*v:
                        types.append(self.E[i]);sizes.append(n-2*v)
                        forms.append((0,*[int(k==j) for k in range(self.n)]))
                sizes=tuple(sizes);types=tuple(types);forms=tuple(forms)
                assert all(0<a<11 for a in sizes)
                # Constant terms after substituting all scalars=1:
                assert sum(n*sum(v) for n,v in zip(sizes,forms)) == 2*C+5
                cost=prod(n+1 for n in sizes)
                out.append((cost,s,C,types,sizes,forms,pp))
        self.options=sorted(out)

    def visit(self,T,f,seen,stats,failed):
        if not allowed(T,f):return True
        if T in seen:return seen[T]
        stats['nodes']+=1
        self.build()
        chosen=None;minb=10**9
        for cost,s,C,types,sizes,forms,pp in self.options:
            _,reps=grids(sizes)
            scratch=f.scratch()
            formrows=tuple(combine(tuple(sum(x*v[k] for x,v in zip(row,forms))
                           for k in range(self.n+1)),T,scratch) for row in reps)
            missing=[];branches={}
            # A row missing identically at the current affine space is an
            # unknown. For every other row, store all genuine subspaces where
            # it could become missing. Track all denominators and nonzero
            # constants used in these decisions, including pruned branches.
            for i,L in enumerate(formrows):
                U=set();ident=False
                for h in range(1,C):
                    V=restrict(T,(scratch.norm(L[0]-2*h),*L[1:]),scratch)
                    if V==T:ident=True;break
                    if V is not None and allowed(V,scratch):U.add(V)
                if ident:missing.append(i)
                else:branches[i]=U
            mrows=[reps[i] for i in missing]
            for Q,forbidden in forbidden_profiles(self.E,types,sizes,C):
                rows=[tuple(fcoef(sizes,x,j) for x in mrows) for j in forbidden]
                if f.p:
                    w=solve_rows(rows,f.p)
                else:
                    v=solve_rows(rows,65537)
                    if not v:continue
                    ids=sorted(v)
                    z=solve_rows([rows[i] for i in ids],0)
                    w={ids[i]:a for i,a in z.items()} if z else solve_rows(rows,0)
                if not w:continue
                if not f.p:
                    den=lcm(*(x.denominator for x in w.values()))
                    w={i:int(x*den) for i,x in w.items()}
                    div=gcd(*w.values());w={i:x//div for i,x in w.items()}
                origin=sum(w.values())
                assert origin%f.p if f.p else origin
                assert all((sum(w[i]*rows[i][j] for i in w)%f.p if f.p else
                            sum(w[i]*rows[i][j] for i in w))==0
                           for j in range(len(missing)))
                U=set()
                for i,sub in branches.items():
                    if not sub:continue
                    a=sum(w[j]*fcoef(sizes,reps[i],forbidden[j]) for j in w)
                    if a%f.p if f.p else a:
                        U|=sub
                    elif not f.p:
                        # Integer zero remains zero in all fields.
                        assert a==0
                if len(U)<minb:
                    chosen=(U,scratch.nums.copy(),origin);minb=len(U)
                    if not minb:break
            if minb==0 or (chosen is not None and minb<=2):break
        if chosen is None:
            failed.append(T);seen[T]=False;return False
        U,nums,origin=chosen
        f.nums|=nums;f.bad(origin)
        stats['branches']+=len(U)
        seen[T]=True
        for V in sorted(U):
            assert len(V[0])<len(T[0])
            if not self.visit(V,f,seen,stats,failed):seen[T]=False
        return seen[T]

    def run(self,p=0):
        f=Field(p,tuple(self.forbid));T=self.initial(f)
        stats=Counter();failed=[]
        ok=self.visit(T,f,{},stats,failed)
        return ok,stats,(f.primes() if not p else set()),failed

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--shape',type=int,required=True,choices=range(4))
    ap.add_argument('--defects',type=int,default=0,choices=(0,1))
    ap.add_argument('--shards',type=int,default=1)
    ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--case',type=int)
    args=ap.parse_args();E=TRIPLES[args.shape]
    allcases=patterns(E,args.defects)
    cases=list(enumerate(allcases))[args.shard::args.shards] if args.case is None else [(args.case,allcases[args.case])]
    print('CASES',E,args.defects,'all',len(allcases),'shard',args.shard,'of',args.shards,'count',len(cases),flush=True)
    failed=[];fields=0;nodes=0
    for i,P in cases:
        a=Terminal(E,P)
        ok,stats,exc,fail=a.run()
        nodes+=stats['nodes']
        if not ok:
            failed.append((i,'Q'));print('OPEN',i,P,'Q',dict(stats),'fail',fail[:4],flush=True);continue
        bad=[]
        for p in sorted(q for q in exc if q>=11):
            yes,st,_,fs=a.run(p);fields+=1;nodes+=st['nodes']
            if not yes:bad.append(p)
        if bad:
            failed.append((i,bad));print('OPEN',i,P,'fields',bad,flush=True)
        else:
            print('PASS',i,P,dict(stats),'exceptional fields',sorted(q for q in exc if q>=11),flush=True)
    print('SUMMARY',E,'defects',args.defects,'cases',len(cases),'closed',len(cases)-len(failed),
          'nodes',nodes,'modular replays',fields,'open',failed,flush=True)
    if failed:raise SystemExit(1)
if __name__=='__main__':main()
