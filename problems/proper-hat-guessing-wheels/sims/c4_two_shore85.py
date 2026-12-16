#!/usr/bin/env python3
"""Exact selected-colour (both shores) + repeated-pair C4 projection.

Usage: python c4_two_shore85.py FILE.cnf --overlap 0|1|2
       python c4_two_shore85.py FILE.cnf --overlap N --decode SOLVER.log
Requires only standard-library Python. Player views use canonical opposite-shore
order (a,c) or (b,d), independently of physical left/right ordering.
"""
import argparse,itertools,json
Q=range(8); T=0
PAIRS=list(itertools.product(Q,repeat=2))
class CNF:
    def __init__(self):self.n=0;self.cl=[]
    def var(self):self.n+=1;return self.n
    def add(self,*lits):self.cl.append(tuple(lits))
    def andeq(self,out,lits):
        for l in lits:self.add(-out,l)
        self.add(out,*[-l for l in lits])
    def small(self,lits,lo,hi):
        for c in itertools.combinations(lits,hi+1):self.add(*[-x for x in c])
        for c in itertools.combinations(lits,len(lits)-lo+1):self.add(*c)
    def merge(self,L,R,cap):
        O=[self.var() for _ in range(min(len(L)+len(R),cap))]
        # Forward and backward unary totalizer; index zero is a true threshold.
        for i in range(len(L)+1):
            for j in range(len(R)+1):
                k=i+j
                if 1<=k<=len(O):
                    self.add(*([-L[i-1]] if i else []),*([-R[j-1]] if j else []),O[k-1])
                if 1<=k+1<=len(O):
                    self.add(*([L[i]] if i<len(L) else []),*([R[j]] if j<len(R) else []),-O[k])
        # Monotonicity is implied, but explicit clauses improve propagation.
        for a,b in zip(O,O[1:]):self.add(-b,a)
        return O
    def total(self,lits,cap):
        if len(lits)<=1:return list(lits)
        k=len(lits)//2
        return self.merge(self.total(lits[:k],cap),self.total(lits[k:],cap),cap)
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cl),file=f)
            for c in self.cl:print(*c,0,file=f)

def build(overlap, budget=64, extra=True):
    C=CNF(); K={}; projected=[]
    for i in Q[:4]:
        for v in PAIRS:
            legal=[a for a in Q if a not in v]
            keep=0 in v or v[0]==v[1]
            for a in (legal if keep else [0]):K[i,v,a]=C.var()
            if not keep:projected.append((i,v))
    primary=C.n
    for i in Q[:4]:
        for v in PAIRS:
            if (i,v) not in projected:
                C.small([K[i,v,a] for a in Q if a not in v],2,2)
    # Fix one pair of repeated-neighbour lists at (0,0), by simultaneous
    # permutation of the seven nonzero colours; all three overlaps are tried.
    if overlap is not None:
        l={1,2}; r=({3,4},{1,3},{1,2})[overlap]
        for i,S in [(0,l),(2,r)]:
            for a in Q[1:]:C.add(K[i,(0,0),a] if a in S else -K[i,(0,0),a])
    # World clauses only when all four relevant bits have been retained.
    world_count=direct=0
    for a,b,c,d in itertools.product(Q,repeat=4):
        if {a,c}&{b,d}:continue
        if 0 not in (a,b,c,d) and a!=c and b!=d:continue
        world_count+=1
        keys=[(0,(b,d),a),(1,(a,c),b),(2,(b,d),c),(3,(a,c),d)]
        if all(k in K for k in keys):
            C.add(*(K[k] for k in keys));direct+=1
    # Every remaining required world belongs to exactly one omitted view on
    # one shore. Its opposite rules are fully retained.
    records=[]
    for i,j,k,l in [(0,2,1,3),(1,3,0,2)]:
        for b,d in PAIRS:
            if b==d or 0 in (b,d):continue
            v=(b,d);u,w=K[i,v,0],K[j,v,0]
            L=[a for a in Q[1:] if a not in v]
            # a,c are the true colours of players i,j. Opposite true colours
            # b,d belong to k,l respectively.
            C.add(u,w,K[k,(0,0),b],K[l,(0,0),d])
            P=[];R=[];Z=[]
            for a in L:
                p,r,z=C.var(),C.var(),C.var()
                C.andeq(p,[-w,-K[k,(a,0),b],-K[l,(a,0),d]])
                C.andeq(r,[-u,-K[k,(0,a),b],-K[l,(0,a),d]])
                C.andeq(z,[-p,-r,-K[k,(a,a),b],-K[l,(a,a),d]])
                P.append(p);R.append(r);Z.append(z)
            C.small([u]+P,0,2);C.small([w]+R,0,2)
            # At most 4 of 17 bits; use a truncated totalizer rather than
            # all 6188 length-five clauses.
            C.add(-C.total([u,w]+P+R+Z,5)[4])
            records.append((i,j,v,L,u,w,P,R,Z))
    # Sum of 4*49 t-memberships. Rotate to the shore costing <=budget//2.
    counts=[]
    for i in Q[:4]:
        t=[K[i,v,0] for v in PAIRS if 0 not in v]
        counts.append(C.total(t,49))
        if extra:C.add(counts[-1][13]) # exact single-player minimum 14 (A92)
    e=C.merge(counts[0],counts[2],min(98,budget+1));o=C.merge(counts[1],counts[3],min(98,budget+1))
    if extra:C.add(e[29]);C.add(o[29]) # exact A2 singleton shore lower 30
    C.add(-e[budget//2]); C.add(-o[budget-30] if extra else -o[budget])
    g=C.merge(e,o,budget+1);C.add(-g[budget])
    print('primary',primary,'required worlds',world_count,'direct',direct,'projected views',len(records),'vars',C.n,'clauses',len(C.cl))
    return C,K,records

def decode(log,C,K,records,budget):
    true=set()
    for line in open(log):
        if line.startswith('v '):true.update(int(x) for x in line.split()[1:] if int(x)>0)
    assert true,'no model'
    assert all(any((lit>0)==(abs(lit) in true) for lit in c) for c in C.cl),'invalid model'
    rules={(i,v):set(a for a in Q if K.get((i,v,a),-1) in true) for i in Q[:4] for v in PAIRS}
    for i,j,v,L,u,w,P,R,Z in records:
        a,b=rules[i,v],rules[j,v]
        a.update(x for x,p in zip(L,P) if p in true)
        b.update(x for x,r in zip(L,R) if r in true)
        for x,z in zip(L,Z):
            if z in true:
                (a if len(a)<2 else b).add(x)
        assert len(a)<=2 and len(b)<=2
        # Any padding can avoid the selected colour.
        for S in (a,b):
            S.update(list(x for x in Q[1:] if x not in v and x not in S)[:2-len(S)])
    assert all(len(S)==2 and not S.intersection(v) for (i,v),S in rules.items())
    n=0
    for a,b,c,d in itertools.product(Q,repeat=4):
        if {a,c}&{b,d} or (0 not in (a,b,c,d) and a!=c and b!=d):continue
        assert a in rules[0,(b,d)] or b in rules[1,(a,c)] or c in rules[2,(b,d)] or d in rules[3,(a,c)]
        n+=1
    costs=[sum(0 in rules[i,v] for v in PAIRS) for i in Q[:4]]
    assert sum(costs)<=budget
    print('PASS literal worlds',n,'selected costs',costs)
    print(json.dumps([[sum(1<<a for a in rules[i,v]) for v in PAIRS] for i in Q[:4]]))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('cnf');p.add_argument('--overlap',type=int,choices=[0,1,2]);p.add_argument('--budget',type=int,default=64);p.add_argument('--decode');p.add_argument('--no-prior-cuts',action='store_true');p.add_argument('--fix-witness');p.add_argument('--free',type=int,default=25);p.add_argument('--seed',type=int,default=85);args=p.parse_args()
    assert 60<=args.budget<=90
    C,K,R=build(args.overlap,args.budget,not args.no_prior_cuts)
    if args.fix_witness:
        import random
        values=list(map(int,open(args.fix_witness).read().split()))[2:]
        rng=random.Random(args.seed)
        full=[(i,v) for i in Q[:4] for v in PAIRS if 0 in v or v[0]==v[1]]
        free=set(rng.sample(full,args.free))
        for i,v in full:
            if (i,v) in free:continue
            mask=values[64*i+8*v[0]+v[1]]
            for a in Q:
                if a not in v:C.add(K[i,v,a] if mask>>a&1 else -K[i,v,a])
        print('fixed full lists',len(full)-len(free),'free',len(free))
    if args.decode:decode(args.decode,C,K,R,args.budget)
    else:C.write(args.cnf)
