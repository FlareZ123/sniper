#!/usr/bin/env python3
"""Necessary-condition windows for arbitrary proper five-colour cycles.
Independent implementation of A28's shared critical path constraints, with
longer fixed-block initial prefixes and global balanced special-cross cuts.
"""
from itertools import product, combinations, permutations
import argparse
Q=tuple(range(5)); PAIRS=list(combinations(Q,2)); EDGES=[(c,u) for c in Q for u in Q if c!=u]
ST=[]
for E in PAIRS:
    for H in combinations(sorted(set(Q)-set(E)),2):
        j=next(iter(set(Q)-set(E)-set(H)))
        for u in E:
            v=next(x for x in E if x!=u); ST.append((E,H,{H[0]:u,H[1]:u,j:v}))
assert len(ST)==60
class CNF:
    def __init__(self,n): self.n=n*125;self.cs=[];self.cache={};self.gates={};self.N=n
    def new(self):self.n+=1;return self.n
    def add(self,*cs):self.cs.append(tuple(cs))
    def atleast(self,L,k,guard=()):
        if k<=0:return
        if k>len(L):self.add(*guard);return
        for S in combinations(L,len(L)-k+1):self.add(*guard,*S)
    def atmost(self,L,k,guard=()):self.atleast([-v for v in L],len(L)-k,guard)
    def amo(self,L):
        if len(L)<2:return
        S=[self.new() for _ in range(len(L)-1)]
        self.add(-L[0],S[0]);self.add(-L[-1],-S[-1])
        for i in range(1,len(L)-1):self.add(-L[i],S[i]);self.add(-S[i-1],S[i]);self.add(-L[i],-S[i-1])
    def threshold(self,L,k):
        L=tuple(sorted(L));key=L,k
        if key in self.cache:return self.cache[key]
        v=self.new();self.cache[key]=v;self.atleast(L,k,(-v,));self.atmost(L,k-1,(v,));return v
    def AND(self,L):
        L=tuple(sorted(set(L)))
        if len(L)==1:return L[0]
        if L in self.gates:return self.gates[L]
        v=self.new();self.gates[L]=v
        for z in L:self.add(-v,z)
        self.add(v,*(-z for z in L));return v
    def OR(self,L):return -self.AND([-z for z in L])
    def eq(self,x,y,guard=()):self.add(*guard,-x,y);self.add(*guard,x,-y)
    def X(self,i,a,c,b):
        assert 0<=i<self.N and b not in (a,c),(i,a,c,b)
        return 1+((5*i+a)*5+c)*5+b
    def G(self,i,d,a,c,b):return self.X(i,a,c,b) if d==1 else self.X(i,c,a,b)
    def row(self,i,d,a,b):return [self.G(i,d,a,c,b) for c in Q if c!=b]
    def col(self,i,d,c,b):return [self.G(i,d,a,c,b) for a in Q if a!=b]
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cs),file=f)
            for cl in self.cs:print(*cl,0,file=f)
        print(path,self.n,len(self.cs),flush=True)
    def special(self,i,d,a,A):
        # exact condition for a row: image A, 3-cycle on A, distinct outside outputs
        assert a not in A and len(A)==3
        M={(x,z):self.G(i,d,a,x,z) for x,z in product(Q,repeat=2) if z not in (x,a)}
        key=('special',i,d,a,tuple(sorted(A)))
        if key in self.cache:return self.cache[key]
        L=[-v for (x,z),v in M.items() if z not in A]
        for z in A:
            L.append(self.OR([M[x,z] for x in A if (x,z) in M]))
            L.append(-self.threshold([M[x,z] for x in Q if x not in A and (x,z) in M],2))
        v=self.AND(L);self.cache[key]=v;return v
    def rel(self):return {k:self.new() for k in EDGES}
    def overlaps(self,R):return {(a,b):self.OR([self.AND([R[a,u],R[b,u]]) for u in Q if u not in (a,b)]) for a,b in PAIRS}
    def dense(self,R):
        for c in Q:self.atleast([R[c,u] for u in Q if u!=c],2)
        O=self.overlaps(R);K=[self.new() for _ in Q]
        for (a,b),v in O.items():self.add(K[a],K[b],v);self.add(-K[a],-K[b],v)
        return O
    def advance(self,i,d,old,new):
        for c,z in new:
            W=[self.AND([old[z,u],-self.G(i,d,u,c,z)]) for u in Q if u!=z]
            self.eq(new[c,z],self.OR(W))
    def balanced(self,R,active):
        # Exact necessary Type II properties, including unique disjoint triple.
        K={E:self.new() for E in PAIRS};self.amo(list(K.values()));self.add(-active,*K.values())
        for v in K.values():self.add(-v,active)
        O=self.overlaps(R)
        for c in Q:self.add(-active,*(R[c,u] for u in Q if u!=c))
        for E,k in K.items():
            D=sorted(set(Q)-set(E))
            for a,b in combinations(D,2):self.add(-k,-O[a,b])
            for u in Q:self.add(-k,*(R[c,u] for c in D if c!=u))
            for c in D:self.atmost([R[c,u] for u in Q if u!=c],2,(-k,))
            for c in E:
                self.atleast([R[c,u] for u in Q if u!=c],2,(-k,))
                self.atleast([O[tuple(sorted((c,a)))] for a in D],2,(-k,))
            self.add(-k,O[E])
        return K
    def pet(self,A,B):
        for E,k in A.items():
            for F,l in B.items():
                if set(E)&set(F):self.add(-k,-l)
    def sparse(self,acts,R4,R3,bact,steps,initial=None):
        keys=[];S=[]
        for t in range(len(acts)-1):
            K={E:self.new() for E in PAIRS};self.amo(list(K.values()));keys.append(K)
        for t,act in enumerate(acts):
            V=[]
            for E,H,P in ST:
                if t==0 and initial is not None and initial[2] in E:continue
                v=self.new();V.append((E,H,P,v));self.add(-v,act)
                if t:self.add(-v,keys[t-1][E])
                if t+1<len(acts):self.add(-v,keys[t][H])
                if t==0 and initial is not None:
                    j,d,b,hf=initial
                    for u,h in hf.items():self.add(-v,h if u in E else -h)
                    for c,u in P.items():self.add(-v,-self.G(j+d,d,b,c,u))
                for c,u in P.items():self.add(-v,R4[t][c,u]);self.add(-v,-bact,R3[t][c,u])
            self.amo([v for E,H,P,v in V]);self.add(-act,*(v for E,H,P,v in V));S.append(V)
        for t,(i,d) in enumerate(steps):
            for E,H,P,v in S[t]:
                for F,I,P2,w in S[t+1]:
                    if H!=F:continue
                    for c,u in P2.items():self.add(-v,-w,-self.G(i,d,P[u],c,u))
        return S

def groups(C,j,d,b,K):
    # Proper fixed block from j in direction -d; all its strictly internal vertices miss.
    G,row,col=C.G,C.row,C.col
    out={2:[(a,b,col(j-d,d,b,a),row(j,d,a,b),[]) for a in Q if a!=b]}
    for z in Q:
        if z==b:continue
        reach={(b,z):None};R=row(j,d,z,b)
        for k in range(3,K+1):
            nxt={}
            for v,a in EDGES:
                W=[]
                for u in Q:
                    if (u,v) not in reach:continue
                    H=-G(j-(k-2)*d,-d,u,a,v);r=reach[u,v];W.append(H if r is None else C.AND([r,H]))
                if not W:continue
                w=C.OR(W);nxt[v,a]=w;L=col(j-(k-1)*d,d,v,a)
                C.atleast(L+R,2,(-w,));out.setdefault(k,[]).append((a,v,L,R,[-w]))
            reach=nxt
    return out

def flags(C,j,d,b,gp):
    hf={u:C.threshold(C.row(j+d,d,b,u),2) for u in Q if u!=b}
    pres={u:C.threshold(C.row(j+d,d,b,u),1) for u in Q if u!=b}
    U={};B={};D={}
    for k,gg in gp.items():
        U[k]=[];B[k]=[];D[k]=[]
        for a,z,L,R,hit in gg:
            L1,L2,L3=[C.threshold(L,k) for k in (1,2,3)];R1,R2,R3=[C.threshold(R,k) for k in (1,2,3)]
            h=C.AND([-L1,-R3]+[-v for v in hit]);U[k].append((a,h,L,R))
            h4=C.AND([-R1,-L3]+[-v for v in hit]);D[k].append((a,h4,L,R))
            h3=C.AND([L1,R1,-L2,-R2]+[-v for v in hit]);B[k].append((a,h3,L,R))
            for u,v in zip([u for u in Q if u!=b],R):
                C.eq(hf[u],-v,(-h,));C.eq(pres[u],-v,(-h3,));C.add(-h3,-v,C.special(j+d,d,b,set(Q)-{b,u}))
    return U,B,D,hf,pres

def terminal(C,j,d,b,flags,K):
    U,B,D,hf,pres=flags;ks=list(range(K,1,-1));T=len(ks)
    steps=[(j-k*d,d) for k in ks[:-1]]
    R4=[C.rel() for _ in ks];R3=[C.rel() for _ in ks];O4=[C.dense(R) for R in R4]
    for t,(i,dd) in enumerate(steps):C.advance(i,dd,R4[t],R4[t+1]);C.advance(i,dd,R3[t],R3[t+1])
    initial=C.rel()
    for (c,u),v in initial.items():
        if u==b:C.add(-v)
        else:C.eq(v,-C.G(j+d,d,b,c,u))
    some_init=C.OR([-v for v in C.overlaps(initial).values()])
    for t in range(T):
        for v in O4[t].values():C.add(v,some_init)
        for x,v in R3[t].items():C.add(-v,R4[t][x])
    BA=[C.OR([h for k in ks[t:] for a,h,L,R in B[k]]) for t in range(T)]
    UA=[C.OR([h for k in ks[t:] for a,h,L,R in U[k]]) for t in range(T)]
    BT=[C.balanced(R3[t],BA[t]) for t in range(T)]
    for t in range(T-1):C.pet(BT[t],BT[t+1])
    S=C.sparse(UA,R4,R3,BA[0],steps)
    for t,k in enumerate(ks):
        i=j-k*d
        for a,h,L,R in D[k]+B[k]:
            rr=R4[t] if (a,h,L,R) in D[k] else R3[t]
            for c,v in zip([c for c in Q if c!=a],L):
                for u in Q:
                    if u!=c:C.add(-h,v,-rr[c,u],C.G(i,d,u,a,c))
        for a,h,L,R in B[k]:
            for E,v in BT[t].items():
                if a not in E:C.add(-h,-v)
                else:C.add(-h,-v,L[[c for c in Q if c!=a].index(next(x for x in E if x!=a))])
        for a,h,L,R in U[k]:
            for E,H,P,v in S[t]:
                if a not in H:C.add(-h,-v);continue
                for c,u in P.items():
                    if c!=a:C.add(-h,-v,C.G(i,d,u,a,c))
    return R4,R3,BT,BA,S

def initial(C,j,d,b,flags,depth,minm):
    U,B,D,hf,pres=flags;ts=range(depth)
    # Context length k permits t<=m-k-2. We use only contexts known live at minimum m.
    def acts(F):return [C.OR([h for k,ls in F.items() if k+t+2<=minm for a,h,L,R in ls]) for t in ts]
    UA,BA,DA=acts(U),acts(B),acts(D)
    R4=[C.rel() for _ in ts];R3=[C.rel() for _ in ts]
    for (c,u),v in R4[0].items():
        if u==b:C.add(-v);C.add(-R3[0][c,u])
        else:
            hit=C.G(j+d,d,b,c,u);C.eq(v,-hit);C.eq(R3[0][c,u],C.AND([pres[u],-hit]))
    steps=[(j+(t+2)*d,d) for t in range(depth-1)]
    for t,(i,dd) in enumerate(steps):C.advance(i,dd,R4[t],R4[t+1]);C.advance(i,dd,R3[t],R3[t+1])
    for t in ts:
        for x,v in R3[t].items():C.add(-v,R4[t][x])
        O=C.dense(R4[t]);C.add(-DA[t],*(-v for v in O.values()))
    BK={}
    for t in range(1,depth):
        K=C.balanced(R3[t],BA[t]);BK[t]=K
        if t==1:
            for E,k in K.items():
                if b in E:C.add(-k)
                else:
                    for u in E:C.add(-k,pres[u])
        else:C.pet(BK[t-1],K)
    S=C.sparse(UA,R4,R3,BA[0],steps,initial=(j,d,b,hf))
    return R4,R3,BK,BA,S

def cross(C,i):
    # A35 two-sided critical path: a Type II/Type II internal vertex has a special
    # row and column of image triples intersecting only in their crossing output.
    choices=[]
    for a,c in product(Q,repeat=2):
        for A in combinations([u for u in Q if u!=a],3):
            for B in combinations([u for u in Q if u!=c],3):
                z=set(A)&set(B)
                if len(z)!=1:continue
                b=next(iter(z))
                if b in (a,c):continue
                # The left observation lies in B\A, right observation in A\B.
                if a not in B or c not in A:continue
                choices.append(C.AND([C.special(i,1,a,set(A)),C.special(i,-1,c,set(B)),C.X(i,a,c,b)]))
    return C.OR(choices)


def build(n,path,K=4,mode='joint',repeat=True,crosscut=True,sync=True):
    minm=n+6;K=min(K,n-2);C=CNF(n);inside=lambda *i:all(0<=j<n for j in i)
    for i,a,c in product(range(n),Q,Q):
        L=[C.X(i,a,c,b) for b in Q if b not in (a,c)];C.add(*L);C.amo(L)
    # Main balanced edge: the same path carries two-sided exact Type-II states.
    R=[C.rel() for _ in range(n+1)];S=[C.rel() for _ in range(n+1)];yes=C.AND([])
    KR=[C.balanced(r,yes) for r in R];KS=[C.balanced(s,yes) for s in S]
    for i in range(n+1):
        for c,u in EDGES:C.add(-R[i][c,u],-S[i][u,c])
        if sync:
            for E in KR[i]:C.eq(KR[i][E],KS[i][E])
    for i in range(n):
        C.advance(i,1,R[i],R[i+1]);C.advance(i,-1,S[i+1],S[i]);C.pet(KR[i],KR[i+1]);C.pet(KS[i],KS[i+1])
        if crosscut:C.add(cross(C,i))
    # A35 normal form permits a single global relabeling of the triple.
    for c,P in [(0,{1}),(1,{2,4}),(2,{0,3})]:
        for u in Q:
            if u!=c:C.add(R[0][c,u] if u in P else -R[0][c,u])
    for i,a,b in product(range(n),Q,Q):
        if a==b:continue
        if inside(i,i+1):
            L=C.col(i,1,b,a);V=C.row(i+1,1,a,b);C.atleast(L+V,2)
            if repeat:C.add(-C.X(i,b,b,a),-C.X(i+1,a,a,b),C.threshold(L,2),C.threshold(V,2))
        if inside(i-1,i+1):
            for c in Q:
                if c==b:continue
                L=C.col(i-1,1,b,a);V=C.row(i+1,1,b,c);H=C.X(i,a,c,b)
                C.atleast(L+V,2,(H,));C.add(H,C.threshold(L,1),C.threshold(V,2));C.add(H,C.threshold(L,2),C.threshold(V,1))
    if mode=='joint':
        for j,d,b in product(range(n),(-1,1),Q):
            if not inside(j-d,j+d):continue
            maxk=K
            while maxk>=2 and not inside(j-(maxk-1)*d):maxk-=1
            if maxk<2:continue
            F=flags(C,j,d,b,groups(C,j,d,b,maxk));tk=maxk
            while tk>=2 and not inside(j-tk*d):tk-=1
            dep=n-1-j if d==1 else j
            initial(C,j,d,b,F,dep,minm)
            if tk>=2:terminal(C,j,d,b,F,tk)
    C.write(path)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('out');p.add_argument('--K',type=int,default=4);p.add_argument('--mode',choices=['joint','cuts'],default='joint');p.add_argument('--no-repeat',action='store_true');p.add_argument('--no-cross',action='store_true');p.add_argument('--no-sync',action='store_true');a=p.parse_args();build(a.n,a.out,a.K,a.mode,not a.no_repeat,not a.no_cross,not a.no_sync)
