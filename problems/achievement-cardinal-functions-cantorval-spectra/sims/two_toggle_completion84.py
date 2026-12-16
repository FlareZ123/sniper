#!/usr/bin/env python3
"""Exact length-12 orbit geometry, sparse-row models, and necessary CNFs.

Python 3 standard library only. Run with no args to check all witness data and
geometry. --cnf DIR writes six DIMACS formulas for independent LRAT replay.
No solver result enters the model verifier. This is a relaxation, not a
construction of an achievement sequence.
"""
from collections import defaultdict, Counter
from itertools import product, combinations
from pathlib import Path
from math import gcd
import argparse, json

CROSS = ((0,1),(0,2),(1,0),(1,1),(1,2),(1,3),
         (2,0),(2,1),(2,2),(2,3),(3,1),(3,2))
EXCLUDED = ((3,2),(4,1),(4,3),(5,1),(6,1),(7,1))
COLLAPSED = ((2,1),(3,1))
EXCEPTIONS = ((2,1),(3,1),(3,2),(4,1),(4,3),(5,1),(5,2),
              (5,3),(5,4),(6,1),(6,5),(7,1),(7,2),(7,3),
              (7,4),(7,5),(8,1),(8,3),(9,1))

def add(x,y):
    return (x[0]+y[0],x[1]+y[1]) if isinstance(x,tuple) else x+y

def neg(x):
    return (-x[0],-x[1]) if isinstance(x,tuple) else -x

def sub(x,y): return add(x,neg(y))

def projected(p,q):
    # The least projected cross vertex is q when p>q>0.
    return tuple(sorted({q*x+p*y-q for x,y in CROSS}))

def geometry_check():
    formal=set(); nonzero=0
    for s in product((-1,1),repeat=6):
      for t in product((-1,1),repeat=6):
        x=y=0; walk=[(0,0)]
        for a,b in zip(s,t):
            x+=a;walk.append((x,y));y+=b;walk.append((x,y))
        v=walk[:-1]
        if x==y==0:
            if len(set(v))==12:
                u=min(i for i,j in v);w=min(j for i,j in v)
                formal.add(tuple(sorted((i-u,j-w) for i,j in v)))
        elif x*y<0 and abs(x)>abs(y):
            g=gcd(abs(x),abs(y));p,q=abs(x)//g,abs(y)//g
            if len({q*i+p*j for i,j in v})==12:nonzero+=1
    assert formal=={CROSS} and nonzero==0
    assert all(len(projected(p,q))<12 for p,q in COLLAPSED)

def matchings(F,a,b):
    """Unique perfect matching along each finite even run, plus connectivity."""
    F=set(F);edges=[]
    for d in (a,b):
      for x in sorted(F):
        if sub(x,d) in F:continue
        run=[];y=x
        while y in F:run.append(y);y=add(y,d)
        assert len(run)%2==0
        edges.extend((run[j],run[j+1],d) for j in range(0,len(run),2))
    assert len(edges)==len(F)
    G=defaultdict(list)
    for x,y,d in edges:G[x].append(y);G[y].append(x)
    seen={min(F)};stack=list(seen)
    while stack:
        x=stack.pop()
        for y in G[x]:
            if y not in seen:seen.add(y);stack.append(y)
    assert seen==F
    return edges

def model_check(U,F,a,b):
    """Check every positive convolution coordinate, not just a bounded window."""
    D=(sub(a,a),a,b,add(a,b));A=Counter();C=defaultdict(lambda:[0]*5)
    for h,r,n in U:
        assert 0<=r<5 and 1<=n<=6
        A[h,r]+=n
        for d in D:C[add(h,d)][r]+=n
    for x,v in C.items():
        assert sorted(n for n in v if n) in ([1],[5],[6],[1,5],[1,1,1,1,1]),(x,v)
    assert all(C[x]==[1]*5 for x in F)
    for x,y,d in matchings(F,a,b):
        e=b if d==a else a
        assert sum(bool(A[x,r] or A[sub(x,e),r]) for r in range(5))>=3
    return set(C)

def check_models(path):
    data=json.loads(Path(path).read_text());a,b=(1,0),(0,1)
    T=[(tuple(h),r,n) for h,r,n in data['formal']]
    S=model_check(T,CROSS,a,b)
    ratios=set()
    for (x,y),(z,t) in combinations(S,2):
        dx,dy=x-z,y-t
        if dx*dy<0 and abs(dx)>abs(dy):
            g=gcd(abs(dx),abs(dy));ratios.add((abs(dx)//g,abs(dy)//g))
    assert ratios==set(EXCEPTIONS)
    remaining=ratios-set(COLLAPSED)-set(EXCLUDED)
    assert set(data['rational'])=={f'{p}/{q}' for p,q in remaining}
    for p,q in sorted(remaining):
        U=data['rational'][f'{p}/{q}']
        model_check(U,projected(p,q),q,p)
    print(f'PASS formal witness ({len(T)} anchors, {len(S)} positive points), '
          f'{len(remaining)} exceptional rational witnesses; {len(ratios)} collision ratios')

class CNF:
    def __init__(self):self.n=0;self.cl=[]
    def var(self):self.n+=1;return self.n
    def clause(self,*l):self.cl.append(tuple(l))
    def exactly_one(self,l):
        self.clause(*l)
        for x,y in combinations(l,2):self.clause(-x,-y)
    def equiv_or(self,z,l):
        self.clause(-z,*l)
        for x in l:self.clause(-x,z)
    def equiv_and(self,z,l):
        self.clause(z,*(-x for x in l))
        for x in l:self.clause(-z,x)
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def encode(p,q,R=4):
    """Necessary constraints in R-step neighborhood (requires R*b < g).

    All contributing anchors are included; no zero boundary condition.
    U[h,r][k-1] means anchor multiplicity >= k. At F it is at most one.
    Saturated thresholds of each row sum are exact through threshold seven.
    """
    F=set(projected(p,q));a,b=q,p;D=(0,a,b,a+b)
    assert len(F)==12
    W={x+i*a+j*b for x in F for i in range(-R,R+1)
                           for j in range(-R+abs(i),R-abs(i)+1)}
    A={w-d for w in W for d in D};fixed={w-d for w in F for d in D};C=CNF();U={}
    for h in sorted(A):
      for r in range(5):
        us=[C.var() for k in range(1 if h in fixed else 6)]
        for l,j in zip(us,us[1:]):C.clause(-j,l)
        U[h,r]=us
    for w in sorted(F):
      for r in range(5):C.exactly_one([U[w-d,r][0] for d in D])
    for x,y,d in matchings(F,a,b):
        e=b if d==a else a;goods=[]
        for r in range(5):
            z=C.var();C.equiv_or(z,[U[x,r][0],U[x-e,r][0]]);goods.append(z)
        for t in combinations(goods,3):C.clause(*t)
    def thresholds(l):
        p=[]
        for x in l:
            n=[]
            for j in range(min(7,len(p)+1)):
                if j==0:
                    if not p:z=x
                    else:z=C.var();C.equiv_or(z,[p[0],x])
                elif j==len(p):
                    z=C.var();C.equiv_and(z,[p[j-1],x])
                else:
                    z=C.var()
                    C.clause(-p[j],z);C.clause(-p[j-1],-x,z)
                    C.clause(-z,p[j],p[j-1]);C.clause(-z,p[j],x)
                n.append(z)
            p=n
        return p
    for w in sorted(W-F):
        pos=[];many=[];six=[]
        for r in range(5):
            t=thresholds([v for d in D for v in U[w-d,r]])
            pos.append(t[0]);many.append(t[1])
            if len(t)<5:C.clause(-t[1]);six.append(None)
            else:
                C.clause(-t[1],t[4]);six.append(t[5] if len(t)>=6 else None)
                if len(t)>=7:C.clause(-t[6])
        for i in range(5):
          for j in range(i):
            C.clause(-many[i],-many[j])
            if six[i]:C.clause(-six[i],-pos[j])
            if six[j]:C.clause(-six[j],-pos[i])
            for k in range(5):
                if k not in (i,j):
                    C.clause(-pos[i],-pos[j],many[i],many[j],pos[k])
                    C.clause(-many[i],-pos[j],-pos[k])
                    C.clause(-many[j],-pos[i],-pos[k])
    return C

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--models',type=Path,
        default=Path(__file__).with_name('two_toggle_models84.json'))
    p.add_argument('--cnf',type=Path);args=p.parse_args()
    geometry_check();print('PASS all 4096 sign pairs, unique cross, no nonzero closure')
    check_models(args.models)
    if args.cnf:
        args.cnf.mkdir(parents=True,exist_ok=True)
        for p,q in EXCLUDED:
            c=encode(p,q);name=args.cnf/f'{p}_{q}.cnf';c.write(name)
            print(name,c.n,len(c.cl))
