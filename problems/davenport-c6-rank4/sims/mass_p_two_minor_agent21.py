"""Targeted exact mass-p certificate search after universal two-minority lemma.
Uses mass_p_affine_agent21.py as the checked primitive dual engine.
"""
import mass_p_affine_agent21 as b
from collections import Counter
from itertools import product
import argparse,time
from mass_p_split_defect_agent21 import SplitDefect

class TwoMinor(b.Pattern):
    def build(self):
        if self.options is not None:return
        self.options=[];E=self.E;B=self.B;g=self.g;e=self.e;n=len(self.mm)
        self.smax=max(self.smax,min(4,(7-self.c+len(B)-1)//len(B)))
        for s in range(0 if self.c else 1,self.smax+1):
            # Split additional minority pairs when their actual labels are known constant.
            # A possible exceptional mass-one pair is kept as a block.
            for rs in product(*(range(m+1) if h!=e or m>=2 else range(1) for h,m in zip(self.minor,self.mm))):
                types=[0]*n;sizes=[m-r for m,r in zip(self.mm,rs)]
                vals=[(0,*[2*int(i==j) for j in range(n)],0) for i in range(n)]
                for h in E:
                    r=rs[self.minor.index(h)] if h in self.minor else 0
                    v=(1,*[0]*n,0) if h in B else (0,*[int(h==a) for a in self.minor],0)
                    q=2*s*(h==g)+2*r
                    if h==e:
                        types.append(h);sizes.append(1);vals.append((0,*[0]*n,1))
                        if q:types.append(h);sizes.append(q);vals.append(v)
                    else:
                        types.append(h);sizes.append(q+1);vals.append(v)
                types2=[];sizes2=[];vals2=[]
                for h,m,v in zip(types,sizes,vals):
                    while m>5:types2.append(h);sizes2.append(5);vals2.append(v);m-=5
                    types2.append(h);sizes2.append(m);vals2.append(v)
                types,sizes,vals=tuple(types2),tuple(sizes2),tuple(vals2);C=self.c+s
                assert C>0 and max(sizes)<=5
                xs=tuple(x for x in product(*(range(m+1) for m in sizes)) if x<=tuple(m-k for m,k in zip(sizes,x)))
                assert not any(xs[0])
                forms=tuple(tuple(sum(k*v[j] for k,v in zip(x,vals)) for j in range(n+2)) for x in xs)
                for d,Q,degs in b.colopts(E,types,sizes):
                    mat=tuple(b.rowvec(sizes,degs,x) for x in xs)
                    self.options.append((s,Q,C,forms,mat,xs))
        self.options.sort(key=lambda o:(len(o[4][0]),o[0],o[1]))
    def run(self,p=0):
        self.cache.clear();n=len(self.minor);f=b.Field(p,((0,1),)*n+((),))
        T=tuple(tuple(f.num(x) for x in [0]+[int(i==j) for j in range(n)]) for i in range(n))
        rho=tuple(f.num(x) for x in [2*self.c-len(self.B)+int(self.e in self.B)]+[-2*m-int(h!=self.e) for h,m in zip(self.minor,self.mm)])
        T=T+(rho,)
        # At c=2, all pairings must retain >=p-2 majority sums. If the exceptional
        # singleton is in a majority type, swap it with a paired position; any
        # nonconstant scalar would introduce a third minority block. This also
        # applies to an arbitrary exceptional triple (mass one).
        if self.c==2 and self.e in self.B:
            T=b.restrict(T,(f.norm(rho[0]-1),*rho[1:]),f)
        stats=Counter();fail=[]
        ok=True if T is None else self.visit(T,f,{},stats,fail)
        if not ok and ((self.e in self.minor and self.mm[self.minor.index(self.e)]==1) or (self.e in self.B and self.e!=self.g)):
            split=SplitDefect(self.E,self.P);left=[]
            for T0 in fail:
                yes,st,nums,fs=split.solve_leaf(T0,p);f.nums|=nums
                stats['split_nodes']+=sum(v for k,v in st.items() if isinstance(k,int))
                if not yes:left.extend(fs)
            fail=left;ok=not fail
        return ok,stats,(f.primes() if not p else set()),fail

def count_patterns(E):return [P for P in b.patterns(E) if sum(max(0,x) for x in P[0])<=2]

def check(E,P,p=0):
    a=TwoMinor(E,P);t=time.monotonic();ok,stats,exc,fail=a.run(p);bad=[]
    if not ok:bad.append((p,fail))
    if not p and ok:
        for q in sorted(exc):
            if q<7:continue
            yes,st,_,fs=a.run(q)
            if not yes:bad.append((q,fs))
            stats['modular_nodes']+=sum(v for k,v in st.items() if isinstance(k,int))
            stats['exceptional_fields']+=1
    print('case',E,P,'field',p or 'Q','PASS' if not bad else 'FAIL','stats',dict(stats),'exceptions',sorted(exc),'failures',bad,'secs',round(time.monotonic()-t,3),flush=True)
    return not bad,bad

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int,choices=range(4),required=True)
    ap.add_argument('--prime',type=int,default=0);ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--case',type=int);ap.add_argument('--list',action='store_true');args=ap.parse_args()
    E=b.SHAPES[args.shape];cases=count_patterns(E);assert len(cases)==(93,65,243,130)[args.shape]
    if args.list:
        for i,P in enumerate(cases):print(i,P)
        return
    ids=[args.case] if args.case is not None else list(range(args.shard,len(cases),args.shards));assert ids
    fails=[]
    for i in ids:
        print('index',i,'of',len(cases),flush=True)
        ok,bad=check(E,cases[i],args.prime)
        if not ok:fails.append(i)
    print('SUMMARY',E,args.prime,'shard',args.shard,'/',args.shards,'cases',len(ids),'failures',fails,flush=True)
    if fails:raise SystemExit(1)

if __name__=='__main__':main()
