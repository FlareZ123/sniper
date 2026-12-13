"""Exact first-collision certificate for sparse cardinal spectra.
Generate with SciPy (only proposes Farkas multipliers), verify with Python stdlib.
No bound on the magnitude, rationality, or relative order of real block weights.
"""
import argparse
import collections
from fractions import Fraction
import gzip
import itertools
import json
import math
from pathlib import Path


def require(ok):
    if not ok:
        raise ValueError('invalid certificate')


def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def row(a,t=0,R=0,b=0): return tuple(a)+(t,R,b)


def parts(total,k,m=1):
    if k==0:
        if total==0: yield ()
        return
    for a in range(m,total//k+1):
        for p in parts(total-a,k-1,a): yield (a,)+p


def shapes(n):
    for k in (4,5):
        for m in range(k,n+1):
            yield from parts(m,k)


def indices(mask):
    while mask:
        bit=mask&-mask
        mask-=bit
        yield bit.bit_length()-1


def problem(n,sizes):
    zero=(0,)*n
    bits=list(itertools.product((0,1),repeat=n))
    es=[tuple(int(i==j) for i in range(n)) for j in range(n)]
    groups=[]; j=0
    for sz in sizes:
        groups.append(tuple(-int(j<=i<j+sz) for i in range(n)))
        j+=sz
    # Each row represents LHS >= last coordinate, with variables (a,t,R).
    # Strict inequalities are replaced by >=1 by common positive scaling.
    base=[row(zero,R=1,b=1)]+[row(e,R=-1,b=1) for e in es]
    for g,h in zip(groups,groups[1:]):
        if sum(g)==sum(h): base.append(row(sub(g,h),b=1))
    for g in groups:
        ids=[i for i,x in enumerate(g) if x]
        for i,j in zip(ids,ids[1:]): base.append(row(sub(es[j],es[i]),b=1))
        if len(ids)==1:
            for h in groups:
                if sum(h)<-1:
                    for i,x in enumerate(h):
                        if x: base.append(row(sub(es[ids[0]],es[i]),b=1))
    for g in groups:
        base.extend((row(g,t=1),row(neg(g),t=-1,R=1)))
    anchors=set(groups)
    targets={add(g,p) for g in groups for p in bits}
    rows={v:{sub(v,p) for p in bits} for v in targets}
    ys=set().union(*rows.values())
    cand={}
    for z in sorted(ys-anchors):
        # No additional contributor at the first collision.
        if all(x<=0 for x in z) and min(z)>=-1: continue
        conds=[row(z,t=1),row(neg(z),t=-1,R=1)]
        bad=False
        for g in groups:
            d=sub(z,g)
            # A nonzero same-sign difference has magnitude > R.
            if all(x>=0 for x in d) or all(x<=0 for x in d):
                bad=True; break
            if max(map(abs,d))<=1:
                v=add(g,tuple(max(x,0) for x in d))
                # Minimal common prefix target cannot precede t, or equal t
                # unless the tail point is an anchor. v is ternary.
                if all(x<=0 for x in v): bad=True; break
                if any(x<0 for x in v): conds.append(row(v,b=1))
        if not bad: cand[z]=tuple(conds)
    return tuple(base),rows,anchors,cand


def check_farkas(cons,cert):
    require(isinstance(cert,list) and bool(cert))
    coefficients=[]
    for i,a,b in cert:
        require(isinstance(i,int) and 0<=i<len(cons) and isinstance(a,int)
                and isinstance(b,int) and a>=0 and b>0)
        coefficients.append((i,Fraction(a,b)))
    require(all(sum(q*cons[i][j] for i,q in coefficients)==0
                for j in range(len(cons[0])-1)))
    require(sum(q*cons[i][-1] for i,q in coefficients)>0)


def propose_farkas(cons):
    # Floating LP only finds a candidate certificate. It never proves infeasibility.
    import numpy as np
    from scipy.optimize import linprog
    A=np.array([r[:-1] for r in cons],dtype=float)
    b=np.array([r[-1] for r in cons],dtype=float)
    p=linprog(np.zeros(A.shape[1]),A_ub=-A,b_ub=-b,bounds=(None,None),method='highs')
    if p.status!=2: return None
    q=linprog(np.zeros(len(cons)),A_eq=np.concatenate((A.T,b[None,:])),
              b_eq=np.r_[np.zeros(A.shape[1]),1.],bounds=(0,None),method='highs')
    if not q.success: return None
    cert=[]
    for i,x in enumerate(q.x):
        if x>1e-8:
            f=Fraction(float(x)).limit_denominator(100000)
            cert.append([i,f.numerator,f.denominator])
    try: check_farkas(cons,cert)
    except ValueError: return None
    return cert


class Case:
    def __init__(self,n,sizes):
        require(tuple(sizes) in set(shapes(n)))
        self.n=n; self.sizes=tuple(sizes)
        self.base,rr,anchors,cand=problem(n,sizes)
        self.zs=sorted(cand)
        self.N=len(self.zs)
        self.cons=[cand[z] for z in self.zs]
        ids={z:i for i,z in enumerate(self.zs)}
        self.rows=[(v,len(R&anchors),sum(1<<ids[z] for z in R if z in ids))
                   for v,R in sorted(rr.items())]
        self.full=(1<<self.N)-1
        self.learned={}; self.cache={}; self.counts=collections.Counter()

    def constraints(self,T,withsupports=False):
        ids=list(indices(T)); cons=list(self.base); supports=[0]*len(cons)
        for i in ids:
            cons.extend(self.cons[i]); supports.extend([1<<i]*len(self.cons[i]))
        for i,j in itertools.combinations(ids,2):
            z,w=self.zs[i],self.zs[j]
            d=sub(w,z)
            if max(map(abs,d))<=1:
                v=add(z,tuple(max(x,0) for x in d))
                if any(v):
                    cons.append(row(v)); supports.append((1<<i)|(1<<j))
        return (tuple(cons),supports) if withsupports else tuple(cons)

    def propagate(self,T,A):
        if T&~A: return None
        while True:
            nt,na=T,A
            for v,k,m in self.rows:
                h=k+(T&m).bit_count(); rem=m&A&~T; r=rem.bit_count()
                if h>5 or (2<=h<=3 and h+r<4): return None
                if h==5 or (h==1 and r<3): na &= ~rem
                if 2<=h<=3 and h+r==4: nt |= rem
            if nt&~na: return None
            if nt==T and na==A: return T,A
            T,A=nt,na

    def choose(self,T,A):
        opts=[]
        for r,(v,k,m) in enumerate(self.rows):
            h=k+(T&m).bit_count()
            if 2<=h<=3:
                rem=m&A&~T; b=4-h
                opts.append((math.comb(rem.bit_count(),b),r,b,rem))
        return min(opts) if opts else None

    def arith(self,T):
        if T in self.cache: return self.cache[T]
        cons,supports=self.constraints(T,True)
        for L,cc in self.learned.items():
            if L&T==L:
                lookup={r:i for i,r in enumerate(cons)}
                f=[[lookup[r],a,b] for r,a,b in cc]
                check_farkas(cons,f)
                self.cache[T]=f; self.counts['reuse']+=1
                return f
        f=propose_farkas(cons)
        if f is not None:
            L=0; cc=[]
            for i,a,b in f:
                L|=supports[i]; cc.append((cons[i],a,b))
            self.learned.setdefault(L,cc)
        self.cache[T]=f
        return f

    def solve(self,T,A,limit):
        self.counts['nodes']+=1
        if self.counts['nodes']>limit: raise RuntimeError('node limit; no proof')
        p=self.propagate(T,A)
        if p is None: self.counts['logic']+=1; return ['L']
        T,A=p
        f=self.arith(T)
        if f is not None: self.counts['farkas']+=1; return ['F',f]
        # Reuse learned exact arithmetic contradictions as candidate deletions.
        bad=0
        for L in self.learned:
            miss=L&~T
            if miss and miss&(miss-1)==0 and miss&A: bad|=miss
        deletions=[]
        for i in indices(bad):
            f=self.arith(T|(1<<i)); require(f is not None)
            deletions.append([i,f]); A &= ~(1<<i)
        if deletions:
            self.counts['prune']+=len(deletions)
            return ['P',deletions,self.solve(T,A,limit)]
        opt=self.choose(T,A)
        if opt is None: raise RuntimeError('unresolved relaxation; no proof')
        _,r,b,rem=opt
        for i in indices(rem):
            f=self.arith(T|(1<<i))
            if f is not None: deletions.append([i,f]); A &= ~(1<<i)
        if deletions:
            self.counts['prune']+=len(deletions)
            return ['P',deletions,self.solve(T,A,limit)]
        children=[]
        for c in itertools.combinations(list(indices(rem)),b):
            children.append(self.solve(T|sum(1<<i for i in c),A,limit))
        return ['B',r,children]

    def generate(self,limit=300000):
        A=self.full; pre=[]
        for i,conds in enumerate(self.cons):
            f=propose_farkas(self.base+conds)
            if f is not None:
                pre.append([i,f]); A &= ~(1<<i)
        print('precheck',self.n,self.sizes,self.N,len(pre),flush=True)
        trace=self.solve(0,A,limit)
        return dict(n=self.n,sizes=self.sizes,pre=pre,trace=trace,counts=dict(self.counts))

    def verify(self,data):
        require(data['n']==self.n and tuple(data['sizes'])==self.sizes)
        A=self.full
        for i,f in data['pre']:
            require(isinstance(i,int) and 0<=i<self.N and A&(1<<i))
            check_farkas(self.base+self.cons[i],f)
            A &= ~(1<<i)
        counts=collections.Counter()
        def visit(T,A,node):
            counts['nodes']+=1
            p=self.propagate(T,A)
            if p is None:
                require(node==['L']); counts['logic']+=1; return
            T,A=p; tag=node[0]
            if tag=='F':
                require(len(node)==2); check_farkas(self.constraints(T),node[1]); counts['farkas']+=1
            elif tag=='P':
                require(len(node)==3 and bool(node[1]))
                for i,f in node[1]:
                    require(isinstance(i,int) and 0<=i<self.N and A&(1<<i) and not T&(1<<i))
                    check_farkas(self.constraints(T|(1<<i)),f); A &= ~(1<<i); counts['prune']+=1
                visit(T,A,node[2])
            elif tag=='B':
                require(len(node)==3 and isinstance(node[1],int) and 0<=node[1]<len(self.rows))
                _,k,m=self.rows[node[1]]; h=k+(T&m).bit_count(); rem=m&A&~T
                require(2<=h<=3 and len(node[2])==math.comb(rem.bit_count(),4-h))
                for c,ch in zip(itertools.combinations(list(indices(rem)),4-h),node[2]):
                    visit(T|sum(1<<i for i in c),A,ch)
            else: raise ValueError('invalid node tag')
        visit(0,A,data['trace'])
        for k in ('nodes','logic','farkas','prune'):
            require(counts[k]==data['counts'].get(k,0))
        return dict(counts)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=('generate','verify'))
    parser.add_argument('n',type=int)
    parser.add_argument('--shape',type=str)
    parser.add_argument('--dir',type=Path,default=Path('gap-certificates'))
    parser.add_argument('--limit',type=int,default=300000)
    args=parser.parse_args(); args.dir.mkdir(parents=True,exist_ok=True)
    ss=[tuple(map(int,args.shape.split(',')))] if args.shape else list(shapes(args.n))
    for s in ss:
        c=Case(args.n,s); stem='dpll%d_%s'%(args.n,''.join(map(str,s)))
        fn=args.dir/(stem+'.json.gz')
        if args.mode=='generate':
            data=c.generate(args.limit)
            with gzip.open(fn,'wt') as f: json.dump(data,f,separators=(',',':'))
        elif fn.exists():
            with gzip.open(fn,'rt') as f: data=json.load(f)
        else:
            data=json.loads((args.dir/(stem+'.json')).read_text())
        result=c.verify(data)
        print('PASS',args.n,s,'candidates',c.N,'pre',len(data['pre']),result,flush=True)

if __name__=='__main__': main()
