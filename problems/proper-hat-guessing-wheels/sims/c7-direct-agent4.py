#!/usr/bin/env python3
"""Independent C7 necessary formula: arbitrary local rules, no mask/budget census.
Graph cuts and exact critical-edge constraints are derived from losing path semantics.
Variants can independently omit expensive clauses for experimentation.
"""
import argparse
from itertools import combinations, product, permutations
from pathlib import Path
import hashlib, time

Q=range(5)
E=list(combinations(Q,2)); ED={e:i for i,e in enumerate(E)}
P=[(a,b) for a,b in product(Q, repeat=2) if a!=b]
ALL=31

def overlap(cols):
    return sum(1<<j for j,(a,b) in enumerate(E) if cols[a]&cols[b])

def graph_tables():
    independent=[0]*32
    for s in range(32):
        independent[s]=sum(1<<j for j,(a,b) in enumerate(E) if (s>>a&1) and (s>>b&1))
    k0=[]; ts=[]
    for g in range(1024):
        k0.append(sum(1<<h for h in range(1024) if not g&h))
        opt=[]
        for z in Q:
            universe=ALL^(1<<z)
            valid=[s for s in range(32) if not s&~universe and not independent[s]&g]
            opt.append([universe^s for s in valid if not any((s|t)==t and s!=t for t in valid)])
        ts.append(sorted({overlap(c) for c in product(*opt)}))
    levels=[k0]
    for _ in range(2):
        last=levels[-1]; nxt=[]
        for g in range(1024):
            v=0
            for h in ts[g]: v|=last[h]
            nxt.append(v)
        levels.append(nxt)
    bad=[]
    for K in levels[1:]:
        B=[]
        for g in range(1024):
            for h in range(1024):
                if K[g]>>h&1: continue
                if any(not (K[g^(1<<i)]>>h&1) for i in range(10) if g>>i&1): continue
                if any(not (K[g]>>(h^(1<<i))&1) for i in range(10) if h>>i&1): continue
                B.append((g,h))
        bad.append(B)
    assert sum(map(len,ts))==67153
    assert [sum(x.bit_count() for x in k) for k in levels[1:]]==[344906,603096]
    assert list(map(len,bad))==[840,1490]
    # all downward closed and symmetric, check independently
    for K in levels:
        for g in range(1024):
            for h in range(1024):
                assert ((K[g]>>h)&1)==((K[h]>>g)&1)
            for i in range(10):
                if g>>i&1: assert not (K[g]&~K[g^(1<<i)])
    return bad

class Formula:
    def __init__(self):self.n=875;self.cl=[];self.memo={}
    def add(self,*l):
        if any(-x in l for x in l):return
        self.cl.append(tuple(dict.fromkeys(l)))
    def v(self):self.n+=1;return self.n
    def equiv_or(self, out, lits):
        self.add(-out,*lits)
        for x in lits:self.add(-x,out)
    def exactly_one(self,lits):
        self.add(*lits)
        for a,b in combinations(lits,2):self.add(-a,-b)
    def atleast(self,lits,k,guard=()):
        if k<=0:return
        if k>len(lits):self.add(*guard);return
        for c in combinations(lits,len(lits)-k+1):self.add(*guard,*c)
    def threshold(self,lits,k):
        key=(tuple(sorted(lits)),k)
        if key in self.memo:return self.memo[key]
        v=self.v();self.memo[key]=v
        self.atleast(lits,k,(-v,))
        self.atleast([-x for x in lits],len(lits)-k+1,(v,))
        return v
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')
        print(path,self.n,len(self.cl),hashlib.sha256(Path(path).read_bytes()).hexdigest(),flush=True)

def X(i,a,c,b):
    assert b not in (a,c),(i,a,c,b)
    return 1+((5*(i%7)+a)*5+c)*5+b

def hit(i,d,e,u,side):
    return X(i,d,u,e) if side==1 else X(i,u,d,e)

def step(i,e,z,u,side):
    return X(i+side,e,z,u) if side==1 else X(i+side,z,e,u)

def hlist(i,d,e,side):return [hit(i,d,e,u,side) for u in Q if u!=e]

def initial_rigidity(F,i,e,side,A,guard):
    # For p=r=1, first interior map image exactly A; its restriction to A is
    # a 3-cycle, and outputs at two outside inputs distinct.
    for z in Q:
        for u in Q:
            if u not in (e,z) and u not in A:F.add(*guard,-step(i,e,z,u,side))
    for z,t in combinations(A,2):
        for u in A:
            if u not in (z,t):F.add(*guard,-step(i,e,z,u,side),-step(i,e,t,u,side))
    z,t=[u for u in Q if u not in A]
    for u in A:F.add(*guard,-step(i,e,z,u,side),-step(i,e,t,u,side))

def critical_constraints(F,left,right,guard=(),triple=False,rigid=True):
    # left/right = (endpoint index, fixed exterior neighbor, endpoint color, direction inward)
    i,d,a,s=left;j,e,b,t=right
    L=hlist(*left);R=hlist(*right);F.atleast(L+R,2,guard)
    # Conditions apply if all other endpoint hits are absent.
    for x,y in product([u for u in Q if u!=a],[u for u in Q if u!=b]):
        g=tuple(guard)+tuple(z for z in L if z!=hit(i,d,a,x,s))+tuple(z for z in R if z!=hit(j,e,b,y,t))
        # If both remaining hits are present, this is a balanced critical pair.
        if (triple and len({a,x,b,y})==4) or (not triple and {a,x}=={b,y}):F.add(*g);continue
        if rigid:
            initial_rigidity(F,i,a,s,set(Q)-{a,x},g)
            initial_rigidity(F,j,b,t,set(Q)-{b,y},g)
    if rigid:
        for Y in combinations([u for u in Q if u!=b],2):
            g=tuple(guard)+tuple(L)+tuple(z for z in R if z not in [hit(j,e,b,y,t) for y in Y])
            for v in set(Q)-({b}|set(Y)):
                F.atleast([step(j,b,z,v,t) for z in Q if z!=v],2,g)
        for Y in combinations([u for u in Q if u!=a],2):
            g=tuple(guard)+tuple(R)+tuple(z for z in L if z not in [hit(i,d,a,y,s) for y in Y])
            for v in set(Q)-({a}|set(Y)):
                F.atleast([step(i,a,z,v,s) for z in Q if z!=v],2,g)

def graphs(F):
    G={}
    for i,side,d,e in product(range(7),[-1,1],Q,Q):
        if d==e:continue
        g=[F.v() for _ in E];G[i,side,d,e]=g
        for k,(z,t) in enumerate(E):
            witnesses=[]
            for u in Q:
                if u in (e,z,t):continue
                # common predecessor survives endpoint and both first interior choices
                lits=[hit(i,d,e,u,side),step(i,e,z,u,side),step(i,e,t,u,side)]
                F.add(*lits,g[k])
    return G

def graphcuts(F,G,bad,left,right,triple=False,guard=()):
    i,d,a,s=left;j,e,b,t=right
    gl=G[i%7,s,d,a];gr=G[j%7,t,e,b]
    for x,y in bad[0 if triple else 1]:
        F.add(*guard,*[-gl[k] for k in range(10) if x>>k&1],*[-gr[k] for k in range(10) if y>>k&1])

def sparse(F,Y):
    B=set(Q)-{1}-set(Y)
    S=[]
    for E0 in combinations(Q,2):
        for H in combinations(set(Q)-set(E0),2):
            for u in E0:
                v=next(x for x in E0 if x!=u);j=next(x for x in Q if x not in E0 and x not in H)
                S.append((set(E0),set(H),{H[0]:u,H[1]:u,j:v}))
    vars=[]
    for t in range(4):
        v=[F.v() for _ in S];vars.append(v);F.exactly_one(v)
        for k,(e,h,col) in enumerate(S):
            if (t==0 and e!=B) or (t==3 and 0 not in h):F.add(-v[k]);continue
            if t==0:
                for c,u in col.items():F.add(-v[k],-X(2,1,c,u))
            if t==3:
                for c,u in col.items():
                    if c!=0:F.add(-v[k],X(6,u,0,c))
        if t:
            for k,(e,h,col) in enumerate(S):
                for l,(e0,h0,col0) in enumerate(S):
                    g=(-v[k],-vars[t-1][l])
                    if e!=h0:F.add(*g);continue
                    for c,b in col.items():F.add(*g,-X(t+2,col0[b],c,b))
    # Actual reverse relation, all valid losing-prefix witnesses force reachability.
    D=[{(u,c):F.v() for u,c in P} for _ in range(4)]
    for u,c in P:
        if u!=0:F.add(X(6,c,0,u),D[0][u,c])
    for t in range(1,4):
        for u,b in P:
            for c in Q:
                if c!=b:F.add(-D[t-1][u,b],X(6-t,c,u,b),D[t][b,c])
    for t in range(4):
        for k,(_,_,col) in enumerate(S):
            for c,u in col.items():F.add(-vars[t][k],-D[3-t][c,u])

def factors(F):
    # independent exact existential join: each fixed center (i,b) and first neighbor a,
    # losing 3-vertex half paths ending at proper pair (z,t).
    for i,b in product(range(7),Q):
        D={}
        for side,a,(z,t) in product([-1,1],[a for a in Q if a!=b],P):
            v=F.v();D[side,a,z,t]=v
            for u in Q:
                if u in (a,z):continue
                if side==1:l=[X(i+1,b,u,a),X(i+2,a,z,u),X(i+3,u,t,z)]
                else:l=[X(i-1,u,b,a),X(i-2,z,a,u),X(i-3,t,u,z)]
                F.add(*l,v)
        for a,c,(z,t) in product([x for x in Q if x!=b],[x for x in Q if x!=b],P):
            F.add(X(i,a,c,b),-D[-1,a,z,t],-D[1,c,t,z])

def build(case, opts):
    F=Formula()
    for i,a,c in product(range(7),Q,Q):F.exactly_one([X(i,a,c,b) for b in Q if b not in (a,c)])
    if 'noworld' not in opts:
        nw=0
        for w in product(Q,repeat=7):
            if all(w[i]!=w[(i+1)%7] for i in range(7)):
                nw+=1;F.add(*[X(i,w[i-1],w[(i+1)%7],w[i]) for i in range(7)])
        assert nw==16380
    if 'min4' in opts:
        for i,b in product(range(7),Q):F.atleast([X(i,a,c,b) for a,c in product(Q,repeat=2) if b not in (a,c)],4)
    if 'mask' in opts:
        # Optional previously proved domain (not used by the independent route unless needed).
        masks=set()
        for A,B in product(combinations(range(4),2),repeat=2):masks.add(sum(1<<(4*a+b) for a,b in product(A,B)))
        four=set(masks)
        for m in four:
            for j in range(16):masks.add(m|1<<j)
        reps=[61,62,91,94,107,109,124,279,283,327,345,369,372,433,440,465,468,472,1166,2190]
        for m in reps:
            for p in permutations(range(4)):
                for s in [False,True]:
                    masks.add(sum(1<<(4*(p[b] if s else p[a])+(p[a] if s else p[b])) for a,b in product(range(4),repeat=2) if m>>(4*a+b)&1))
        assert len(four)==36 and len([m for m in masks if m.bit_count()==5])==1152
        for i,b in product(range(7),Q):
            bits=[X(i,a,c,b) for a,c in product(Q,repeat=2) if b not in (a,c)]
            # only exclude forbidden masks <=5, allow all >=6, or <=3 if min4 omitted? no.
            for m in range(65536):
                if m.bit_count()<=5 and m not in masks:
                    F.add(*[-x if m>>j&1 else x for j,x in enumerate(bits)])
    if 'budget14' in opts:
        for i in range(7):
            hs=[F.threshold([X(i,a,c,b) for a,c in product(Q,repeat=2) if b not in (a,c)],5) for b in Q]
            for x,y in combinations(hs,2):F.add(x,y)
    if 'graph' in opts:
        bad=graph_tables();G=graphs(F)
    for i,a,b in product(range(7),Q,Q):
        if a==b:continue
        left=(i,b,a,-1);right=((i+1)%7,a,b,1)
        critical_constraints(F,left,right,rigid='rigid' in opts)
        if 'graph' in opts:graphcuts(F,G,bad,left,right)
        if case[0]=='u':
            p=F.threshold(hlist(*left),2);r=F.threshold(hlist(*right),2)
            F.add(p,r);F.add(-p,-r)
    for i,a,b,c in product(range(7),Q,Q,Q):
        if b in (a,c):continue
        left=((i-1)%7,b,a,-1);right=((i+1)%7,b,c,1);guard=(X(i,a,c,b),)
        critical_constraints(F,left,right,guard,triple=True,rigid='triplerigid' in opts)
        if 'graph' in opts:graphcuts(F,G,bad,left,right,True,guard)
    if case[0]=='u':
        Y={0,2} if case=='u0' else {2,3}
        for x in Q:
            if x!=0:F.add(-X(0,x,1,0))
            if x!=1:F.add(X(1,0,x,1) if x in Y else -X(1,0,x,1))
        # heavy two-per-row and two-per-column follows globally from complementary heavy counts
        for i,a in product(range(7),Q):
            for s in [-1,1]:
                hs=[F.threshold(hlist(i,a,b,s),2) for b in Q if b!=a]
                F.atleast(hs,2);F.atleast([-x for x in hs],2)
        if 'sparse' in opts:sparse(F,Y)
    else:
        x,y={'b0':(1,2),'b1':(2,2),'b2':(2,3)}[case]
        for u in Q:
            if u!=0:F.add(X(0,u,1,0) if u==x else -X(0,u,1,0))
            if u!=1:F.add(X(1,0,u,1) if u==y else -X(1,0,u,1))
    if 'factor' in opts:factors(F)
    return F

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('case',choices=['u0','u1','b0','b1','b2']);p.add_argument('opts',nargs='*');p.add_argument('--out');a=p.parse_args()
    F=build(a.case,set(a.opts));F.write(a.out or a.case+'_'+'_'.join(a.opts)+'.cnf')
