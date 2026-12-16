#!/usr/bin/env python3
"""Independent exact C7 proper 5-colour game CNF, with local analytic cuts.

All extra clauses are necessary for winning legal rules; the literal proper-world
clauses alone express winning. See accompanying mathematical derivation.
"""
from itertools import product, combinations
import argparse
Q=range(5)
N=7
class CNF:
    def __init__(self): self.n=875; self.cs=[]; self.cache={}
    def new(self): self.n+=1; return self.n
    def add(self,*cs):
        if any(c is True for c in cs):return
        self.cs.append(tuple(c for c in cs if c is not False))
    def exact1(self,L,guard=()):
        self.add(*guard,*L)
        for a,b in combinations(L,2):self.add(*guard,-a,-b)
    def atleast(self,L,k,guard=()):
        if k<=0:return
        if k>len(L):self.add(*guard);return
        for S in combinations(L,len(L)-k+1):self.add(*guard,*S)
    def atmost(self,L,k,guard=()):
        if k>=len(L):return
        if k<0:self.add(*guard);return
        for S in combinations(L,k+1):self.add(*guard,*(-x for x in S))
    def threshold(self,L,k):
        key=tuple(L),k
        if key in self.cache:return self.cache[key]
        v=self.new(); self.cache[key]=v
        self.atleast(L,k,(-v,)); self.atmost(L,k-1,(v,)); return v
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cs),file=f)
            for cl in self.cs:print(*cl,0,file=f)
        print(path,self.n,len(self.cs),flush=True)
def X(i,a,c,b):
    assert b not in (a,c),(i,a,c,b)
    return 1+((5*(i%N)+a)*5+c)*5+b

def edge_left(i,a,b):return {x:X(i,x,b,a) for x in Q if x!=a}
def edge_right(i,a,b):return {y:X(i+1,a,y,b) for y in Q if y!=b}
def miss_left(i,a,b,c):return {x:X(i-1,x,b,a) for x in Q if x!=a}
def miss_right(i,a,b,c):return {y:X(i+1,b,y,c) for y in Q if y!=c}

def legal_map(i,endpoint,side):
    # side +1 means f_i(endpoint,x), -1 f_i(x,endpoint)
    return {(x,z):X(i,endpoint,x,z) if side==1 else X(i,x,endpoint,z) for x,z in product(Q,repeat=2) if z not in (x,endpoint)}

def special(C,i,endpoint,side,A,guard):
    # Balanced safe-set row/column: image exactly A; A maps cyclically;
    # two outside inputs distinct. The entire five-entry map is legal.
    M=legal_map(i,endpoint,side)
    for (x,z),v in M.items():
        if z not in A:C.add(*guard,-v)
    for z in A:
        C.add(*guard,*(M[x,z] for x in A if (x,z) in M))
    for z in A:
        L=[M[x,z] for x in Q if x not in A and (x,z) in M]
        C.atmost(L,1,guard)

def multi(C,i,endpoint,side,A,guard):
    M=legal_map(i,endpoint,side)
    for z in A:C.atleast([M[x,z] for x in Q if (x,z) in M],2,guard)

def add_path_cuts(C,i,a,b,c=None,all_special=True):
    # fixed edge i,i+1=(a,b), or missed center i of color b and endpoints a,c
    if c is None:
        L=edge_left(i,a,b);R=edge_right(i,a,b);d=b
        # First interior vertices reached from left endpoint in reverse, right in forward.
        il,ir=i-1,i+2
        guard=()
    else:
        L=miss_left(i,a,b,c);R=miss_right(i,a,b,c);d=c
        il,ir=i-2,i+2
        guard=(X(i,a,c,b),)
    C.atleast(list(L.values())+list(R.values()),2,guard)
    for x,y in product(L,R):
        G=guard+tuple(v for k,v in L.items() if k!=x)+tuple(v for k,v in R.items() if k!=y)
        # Under G=false, total>=2 implies exactly x and y hit.
        A=set(Q)-{a,x}; B=set(Q)-{d,y}
        if (c is None and A==B) or (c is not None and len(A&B)==1):
            C.add(*G);continue
        if all_special:
            special(C,il,a,-1,A,G);special(C,ir,d,1,B,G)
    if all_special:
        for Y in combinations(R,2):
            G=guard+tuple(L.values())+tuple(v for k,v in R.items() if k not in Y)
            multi(C,ir,d,1,set(Q)-{d,*Y},G)
        for Y in combinations(L,2):
            G=guard+tuple(R.values())+tuple(v for k,v in L.items() if k not in Y)
            multi(C,il,a,-1,set(Q)-{a,*Y},G)

def factors(C,i,b):
    # Left/right paths from center. F(side,a,z,t) is a superset of actual losing half paths.
    F={}
    for side in (-1,1):
        for a,z,t in product(Q,repeat=3):
            if a==b or z==t:continue
            v=C.new();F[side,a,z,t]=v
            for u in Q:
                if u in (a,z):continue
                if side==1:H=(X(i+1,b,u,a),X(i+2,a,z,u),X(i+3,u,t,z))
                else:H=(X(i-1,u,b,a),X(i-2,z,a,u),X(i-3,t,u,z))
                C.add(*H,v)
    for a,c,z,t in product(Q,repeat=4):
        if b in (a,c) or z==t:continue
        C.add(X(i,a,c,b),-F[-1,a,z,t],-F[1,c,t,z])

# Sparse state S=(empty pair, duplicate pair, predecessor mapping). A trajectory
# is selected only at the normalized (p,r)=(0,2) critical pair.
def sparse(C,Y):
    states=[]
    for E in combinations(Q,2):
        for H in combinations(sorted(set(Q)-set(E)),2):
            j=next(iter(set(Q)-set(E)-set(H)))
            for u in E:
                v=next(x for x in E if x!=u)
                states.append((E,H,{H[0]:u,H[1]:u,j:v}))
    B=tuple(sorted(set(Q)-{1,*Y})); layers=[]
    for t in range(4):
        layer=[]
        for E,H,P in states:
            if t==0 and E!=B:continue
            if t==3 and 0 not in H:continue
            v=C.new();layer.append((E,H,P,v))
            if t==0:
                for c,u in P.items():C.add(-v,-X(2,1,c,u))
            if t==3:
                for c,u in P.items():
                    if c!=0:C.add(-v,X(6,u,0,c))
        C.exact1([z[3] for z in layer]);layers.append(layer)
    for t in range(3):
        for E,H,P,v in layers[t]:
            for E2,H2,P2,w in layers[t+1]:
                if H!=E2:C.add(-v,-w);continue
                for c,b in P2.items():C.add(-v,-w,-X(3+t,P[b],c,b))
    # Actual dense prefixes from the other endpoint; one-way reachability.
    D=[]
    for t in range(4):
        d={(u,c):C.new() for u,c in product(Q,repeat=2) if u!=c};D.append(d)
        if t==0:
            for (u,c),v in d.items():
                if u!=0:C.add(X(6,c,0,u),v)
        else:
            for (u,b),v in D[t-1].items():
                for c in Q:
                    if c!=b:C.add(-v,X(6-t,c,u,b),d[b,c])
    for t,L in enumerate(layers):
        for E,H,P,v in L:
            for c,u in P.items():C.add(-v,-D[3-t][c,u])

def basic_type2(A):
    # All actual Type II relations after second interior rule contain one of these.
    from itertools import permutations
    for c,e in permutations(sorted(set(Q)-set(A))):
        for b,d,f in permutations(sorted(A)):
            for dcol in ({e,b,f},{c,b},{c,e}):
                for fcol in ({c,b,d},{e,b},{c,e}):
                    yield {c:{e},e:{b,f},b:{c,d},d:dcol,f:fcol}, {c,e,b}

def balanced(C,x,y):
    # On fixed edge (0,1), take one exact necessary Type-II subrelation on each side.
    A=set(Q)-{0,x};B=set(Q)-{1,y}
    L=list(basic_type2(A));R=list(basic_type2(B)); V=[]
    for P,T in L:
        for S,U in R:
            demands={};ok=True
            for z in Q:
                for u,v in product(P[z],S[z]):
                    if (u,v) in demands and demands[u,v]!=z:ok=False;break
                    demands[u,v]=z
                if not ok:break
            if not ok:continue
            w=C.new();V.append(w)
            # left prefix 0,6,5,4; right prefix 1,2,3,4.
            for (u,v),z in demands.items():C.add(-w,X(4,v,u,z))
            for z,t in product(Q,repeat=2):
                if z==t:continue
                # If z in P[t], some u in A with u!=z makes both 6 and 5 lose.
                # Encode that witness existentially (and exactness when t in T).
                for K,E,exact,left in ((P,A,T,True),(S,B,U,False)):
                    hs=[]
                    for u in E:
                        if u==z:continue
                        H=(X(6,z,0,u),X(5,t,u,z)) if left else (X(2,1,z,u),X(3,u,t,z))
                        if z not in K[t] and t in exact:C.add(-w,*H)
                        elif z in K[t]:
                            h=C.new();C.add(-h,-H[0]);C.add(-h,-H[1]);hs.append(h)
                    if z in K[t]:C.add(-w,*hs)
    C.exact1(V)

def mask_constraints(C,mode):
    # Optional independently justified input: each true-colour has >=4 hits,
    # and optionally exact four-hit rectangles and five-hit mask list.
    for i,b in product(range(N),Q):
        A=[a for a in Q if a!=b];V=[X(i,a,c,b) for a,c in product(A,repeat=2)]
        C.atleast(V,4)
        if mode in ('rect','mask','budget'):
            # BDD 16-bit domain: >=6 accepted; size4 exact 2x2 rectangles;
            # size5 any unless full prior mask list selected.
            rects={sum(1<<(4*r+c) for r in R for c in S) for R in combinations(range(4),2) for S in combinations(range(4),2)}
            if mode=='rect':good5=None
            else:
                from itertools import permutations
                good5={r|(1<<j) for r in rects for j in range(16) if not r>>j&1}
                reps=(61,62,91,94,107,109,124,279,283,327,345,369,372,433,440,465,468,472,1166,2190)
                for p in permutations(range(4)):
                    for tr in (False,True):
                        for m in reps:
                            good5.add(sum(1<<(4*p[c if tr else r]+p[r if tr else c]) for r,c in product(range(4),repeat=2) if m>>(4*r+c)&1))
                assert len(good5)==1152
            leaves=[True if m.bit_count()>=6 or m in rects or (m.bit_count()==5 and (good5 is None or m in good5)) else False for m in range(1<<16)]
            # bottom-up decision on low bit, then remaining bits
            cache={}
            neg=lambda v:not v if type(v) is bool else -v
            for x in V:
                new=[]
                for l,h in zip(leaves[::2],leaves[1::2]):
                    if l==h and type(l)==type(h):new.append(l);continue
                    k=(type(l),l,type(h),h)
                    if k not in cache:
                        t=C.new();cache[k]=t
                        C.add(x,neg(l),t);C.add(x,l,-t);C.add(-x,neg(h),t);C.add(-x,h,-t)
                    new.append(cache[k])
                leaves=new;cache={}
            C.add(leaves[0])
    if mode=='budget':
        for i in range(N):
            h=[C.threshold([X(i,a,c,b) for a,c in product(Q,repeat=2) if b not in (a,c)],5) for b in Q]
            C.atleast(h,4)

def build(args):
    C=CNF()
    for i,a,c in product(range(N),Q,Q):C.exact1([X(i,a,c,b) for b in Q if b not in (a,c)])
    nworld=0
    for w in product(Q,repeat=N):
        if all(w[i]!=w[(i+1)%N] for i in range(N)):
            C.add(*(X(i,w[i-1],w[(i+1)%N],w[i]) for i in range(N)));nworld+=1
    assert nworld==16380
    for i,a,b in product(range(N),Q,Q):
        if a==b:continue
        add_path_cuts(C,i,a,b,all_special=not args.nospecial)
        if args.unbalanced:
            P=C.threshold(list(edge_left(i,a,b).values()),2);R=C.threshold(list(edge_right(i,a,b).values()),2)
            C.add(P,R);C.add(-P,-R)
        for c in Q:
            if c==b:continue
            add_path_cuts(C,i,a,b,c,all_special=not args.nospecial)
    if args.factor:
        for i,b in product(range(N),Q):factors(C,i,b)
    if args.mask:mask_constraints(C,args.mask)
    if args.case in ('u0','u1'):
        Y=(0,2) if args.case=='u0' else (2,3)
        for v in edge_left(0,0,1).values():C.add(-v)
        for y,v in edge_right(0,0,1).items():C.add(v if y in Y else -v)
        if args.critical:sparse(C,Y)
    if args.case in ('b0','b1','b2'):
        x,y={'b0':(1,2),'b1':(2,2),'b2':(2,3)}[args.case]
        for z,v in edge_left(0,0,1).items():C.add(v if z==x else -v)
        for z,v in edge_right(0,0,1).items():C.add(v if z==y else -v)
        if args.critical:balanced(C,x,y)
    C.write(args.out)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('case',choices=['u0','u1','b0','b1','b2','raw']);p.add_argument('out');p.add_argument('--unbalanced',action='store_true');p.add_argument('--factor',action='store_true');p.add_argument('--critical',action='store_true');p.add_argument('--nospecial',action='store_true');p.add_argument('--mask',choices=['min','rect','mask','budget']);build(p.parse_args())
