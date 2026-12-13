#!/usr/bin/env python3
"""Exact signed-lift feasibility of projected near-critical C122 geometry.
Input: signedhull18.cpp lines (decimal bit masks, profile, parity split).
Requires python-sat. Every UNSAT is a finite SAT exclusion; SAT checked
against the original group operations, never counted as an exclusion.
"""
import argparse, hashlib, json, sys
from pysat.formula import CNF, IDPool
from pysat.card import CardEnc, EncType
from pysat.solvers import Solver
P=61
def positions(mask): return [x for x in range(P) if mask>>x&1]
def plus(x,y): return ((x[0]+y[0])%P,x[1]^y[1])
def exact_row(row, solver_name):
    am,bm,b,c,s,d,fb,fc,m,fu,b0,b1,c0,c1,s0,s1=row
    A=positions(am); B=positions(bm); C=positions(am&~bm)
    assert m==0 and set(B)<=set(A) and len(B)==b-fb and len(C)==c-fc
    Q=sorted({(x+y)%P for x in A for y in B})
    assert len(Q)==P-fu and s<2*len(Q)
    assert b0+b1==b and c0+c1==c and s0+s1==s
    pool=IDPool(); cnf=CNF()
    bv={(x,i):pool.id(('B',x,i)) for x in B for i in range(2)}
    cv={(x,i):pool.id(('C',x,i)) for x in C for i in range(2)}
    av={**bv,**cv}
    sv={(x,i):pool.id(('S',x,i)) for x in Q for i in range(2)}
    def add(*clause): cnf.append(list(clause))
    def card(lits,bound,kind='equals',gate=None):
        # Impossible bounds are handled explicitly rather than silently
        # relying on an external encoder's edge-case conventions.
        lits=list(lits)
        if (bound<0 and kind=='equals') or bound>len(lits):
            cnf.append([] if gate is None else [-gate]); return
        if kind=='atleast' and bound<=0: return
        if bound==0:
            cs=[[-l] for l in lits]
        elif bound==len(lits):
            cs=[[l] for l in lits]
        else:
            cs=getattr(CardEnc,kind)(lits=lits,bound=bound,vpool=pool,
                                     encoding=EncType.seqcounter).clauses
        cnf.extend(cs if gate is None else [[-gate]+cl for cl in cs])
    for xs,vs,ns in [(B,bv,(b0,b1)),(C,cv,(c0,c1)),(Q,sv,(s0,s1))]:
        for x in xs:add(vs[x,0],vs[x,1])
        for i in range(2):card((vs[x,i] for x in xs),ns[i])
    # Exact S=A+B: each distinct unordered variable pair represents its label.
    reps={z:[] for z in sv}
    seen=set()
    for x,xb in bv.items():
        for y,ya in av.items():
            pair=tuple(sorted((xb,ya)))
            if pair in seen:continue
            seen.add(pair)
            z=plus(x,y)
            if xb==ya:
                t=xb
            else:
                t=pool.id(('sumrep',*pair))
                add(-t,xb);add(-t,ya);add(t,-xb,-ya)
            add(-t,sv[z]);reps[z].append(t)
    for z,ls in reps.items():add(-sv[z],*ls)
    # Exact ordinary graph: no self-edge. Edges over projected
    # non-S labels have no forbidden parity; remaining edges are gated
    # by the actual S sign. All edges require both occupied endpoints.
    adj={x:[] for x in cv}
    verts=list(cv)
    for j,x in enumerate(verts):
        for y in verts[j+1:]:
            g=pool.id(('edge',x,y));z=plus(x,y);vx,vy=cv[x],cv[y]
            add(-g,vx);add(-g,vy)
            if z in sv:
                add(-g,-sv[z]);add(g,-vx,-vy,sv[z])
            else:add(g,-vx,-vy)
            adj[x].append(g);adj[y].append(g)
    for x,ls in adj.items():card(ls,d,'atleast',cv[x])
    with Solver(name=solver_name,bootstrap_with=cnf.clauses) as so:
        if not so.solve():return None
        pos=set(v for v in so.get_model() if v>0)
    bb={x for x,v in bv.items() if v in pos}
    cc={x for x,v in cv.items() if v in pos}
    ss={plus(x,y) for x in bb for y in bb|cc}
    dd=min(sum(x!=y and plus(x,y) not in ss for y in cc) for x in cc)
    assert len(bb)==b and len(cc)==c and len(ss)==s and dd>=d
    assert ss=={x for x,v in sv.items() if v in pos}
    assert all(sum(x[1]==i for x in bb)==(b0,b1)[i] for i in range(2))
    assert all(sum(x[1]==i for x in cc)==(c0,c1)[i] for i in range(2))
    assert all(sum(x[1]==i for x in ss)==(s0,s1)[i] for i in range(2))
    assert 43*b*dd>=234*s
    assert all({plus(x,h) for x in ss}!=ss for h in [(1,0),(0,1)])
    return {'row':row,'B':sorted(bb),'C':sorted(cc),'S':sorted(ss),'d':dd}
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--solver',default='cadical195')
    ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0)
    args=ap.parse_args()
    assert 0<=args.shard<args.shards
    rows=set(); raw=0; h=hashlib.sha256()
    for line in sys.stdin:
        h.update(line.encode());raw+=1
        row=tuple(map(int,line.split()));assert len(row)==16
        # Translating both B,C by (0,1) leaves S unchanged.
        am,bm,b,c,s,d,fb,fc,m,fu,b0,b1,c0,c1,s0,s1=row
        rows.add(min(row,row[:10]+(b1,b0,c1,c0,s0,s1)))
    rows=sorted(rows)
    print('INPUT',raw,'canonical',len(rows),'sha256',h.hexdigest(),flush=True)
    tested=sat=0; closed=set()
    for k,row in enumerate(rows):
        if k%args.shards!=args.shard:continue
        w=exact_row(row,args.solver);tested+=1
        if w is not None:
            sat+=1;print('WITNESS',json.dumps(w,separators=(',',':')),flush=True)
        else:closed.add(row[2:10])
        if tested%100==0:print('PROGRESS',tested,'SAT',sat,flush=True)
    print('COMPLETE',tested,'SAT',sat,'UNSAT',tested-sat,'shard',args.shard,'of',args.shards,flush=True)
    if sat:sys.exit(2)
if __name__=='__main__':main()
