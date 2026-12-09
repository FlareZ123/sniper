#!/usr/bin/env python3
"""Literal constructive diagnostics for perfect Cartesian clique enlargement.
Run next to perfect_blowup_agent3.py. Python 3, stdlib only. Agent 3.
"""
import argparse
import random
from perfect_blowup_agent3 import routes, base_cycle, hamming, sample


def clear(adj, cycle, p, initial):
    n = len(adj)
    N = n*p
    c = list(initial)
    assert len(c) == N and min(c) >= 0 and sum(c) == N+1
    root = next(v//p for v,x in enumerate(c) if x >= 2)
    par, order = routes(adj,root)
    depth = [0]*n
    for u in order[1:]: depth[u] = depth[par[u]]+1
    dbase = max(depth)
    D = dbase+1
    assert p >= 2**(2*D+6)
    d0 = c.count(0)
    occupied = [j for j in range(p) if c[root*p+j]]
    dense_root = 2*len(occupied) >= p
    choices = occupied if dense_root else range(p)
    j = min(choices,key=lambda j:sum(c[i*p+j]==0 for i in range(n)))
    gs = [i*p+j for i in range(n)]
    h = gs[root]
    E = sum(c[g]==0 for g in gs)
    assert E*p <= 2*d0
    moves = 0

    def move(u,v,k=1):
        nonlocal moves
        assert u!=v and k>=0 and c[u]>=2*k,(u,v,k,c[u])
        assert u//p==v//p or (v//p in adj[u//p] and u%p==v%p)
        c[u]-=2*k
        c[v]+=k
        moves+=k

    for i in reversed(order):
        g=gs[i]
        for v in range(i*p,(i+1)*p):
            if v!=g and c[v]>=2:
                move(v,g,c[v]//2)
        if i!=root and c[g]>=2:
            move(g,gs[par[i]],c[g]//2)
    H=c[h]
    assert H>=1 and max(x for v,x in enumerate(c) if v!=h)<=1
    d=c.count(0)
    assert d0<=d+moves and d+2==H+moves
    assert d+2<=2**(dbase+1)*(H+E)
    assert H*2**(D+1)>=d and H>=2

    def path_to_h(v):
        assert v!=h
        path=[v]
        i=v//p
        if v!=gs[i]: path.append(gs[i])
        while i!=root:
            i=par[i]
            path.append(gs[i])
        assert path[-1]==h and len(path)<=D+1
        return path

    def deliver(path):
        for i in range(len(path)-1):
            move(path[i],path[i+1],2**(len(path)-2-i))

    def excursion(run):
        before=c[h]
        deliver(path_to_h(run[0])[::-1])
        for u,v in zip(run,run[1:]): move(u,v)
        path=path_to_h(run[-1])
        for i,(u,v) in enumerate(zip(path,path[1:])):
            if i: deliver(path[i:][::-1])
            move(u,v)
        assert all(c[v]==0 for v in run)
        assert 0<before-c[h]<=2**(D+1)

    k=cycle.index(root)
    cyc=cycle[k:]+cycle[:k]
    sets={i:{j for j in range(p) if i*p+j!=h and c[i*p+j]==1} for i in cyc}
    good=lambda i:len(sets[i])>=(p+1)//2+2
    e=sum(not good(i) for i in cyc)

    def assemble(cells,closed=False):
        # Distinct transition columns at every internal cell.
        cols=[]
        pairs=list(zip(cells,cells[1:]))
        if closed:pairs.append((cells[-1],cells[0]))
        for a,b in pairs:
            allowed=sets[a]&sets[b]
            if cols:allowed.discard(cols[-1])
            if closed and len(cols)==len(pairs)-1:allowed.discard(cols[0])
            assert allowed
            cols.append(min(allowed))
        run=[]
        for k,i in enumerate(cells):
            ent=cols[k-1] if (k or closed) else None
            out=cols[k] if k<len(cols) else None
            assert ent is None or out is None or ent!=out
            middle=sets[i]-{ent,out}
            run.extend(i*p+j for j in (([ent] if ent is not None else [])+sorted(middle)+([out] if out is not None else [])))
        return run

    if e:
        runs=[]
        pending=[]
        for i in cyc:
            if good(i):pending.append(i)
            else:
                if pending:runs.append(assemble(pending));pending=[]
                if sets[i]:runs.append([i*p+j for j in sorted(sets[i])])
        if pending:runs.append(assemble(pending))
        assert len(runs)<=2*e+1 and 4*d>=p*e
        assert H>=len(runs)*2**(D+1)+4
        for run in runs:excursion(run)
        assert c[h]>=4 and sum(c)==c[h]
    else:
        run=assemble(cyc,True)
        # Cut an internal edge in root cell, making both endpoints hub-neighbours.
        assert run[0]//p==run[1]//p==root
        run=run[1:]+run[:1]
        move(h,run[0])
        for u,v in zip(run,run[1:]): move(u,v)
        if H==4:
            v=run[-1]
            w=next(x for x in range(root*p,(root+1)*p) if x not in (h,v))
            move(v,w);move(h,w);move(w,h)
        else:move(run[-1],h)
    assert sum(c)==c[h] and c[h] in (1,2) or (sum(c)==c[h] and c[h]>=4)
    u,w=[v for v in range(root*p,(root+1)*p) if v!=h][:2]
    while c[h]>=7:move(h,u,2);move(u,h)
    if c[h]==6:move(h,u,2);move(u,w);move(h,w);move(w,u)
    elif c[h]==5:move(h,u,2);move(u,h);move(h,u)
    elif c[h]==4:move(h,u,2);move(u,w)
    elif c[h]==2:move(h,u)
    assert sum(c)==1 and moves==N
    return moves,e,H,E,dense_root


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--tests',type=int,default=21);args=ap.parse_args()
    rng=random.Random(30122027)
    total=cases=bad=exception=non_dense=0
    bases=[base_cycle(i) for i in (3,4,5,6)]+[hamming(4,2)]
    for adj,cyc in bases:
        n=len(adj);D=1
        for i in range(n):
            par,order=routes(adj,i);dep=[0]*n
            for u in order[1:]:dep[u]=dep[par[u]]+1
            D=max(D,max(dep)+1)
        p=2**(2*D+6)
        for k in range(args.tests):
            m,e,H,E,dense=clear(adj,cyc,p,sample(n,p,k%7,rng))
            total+=m;cases+=1;bad+=bool(e);exception+=H==4 and not e;non_dense+=not dense
        print('PASS base',n,'diameter',D,'p',p,'N',n*p,'cases',args.tests)
    print('PASS',cases,'configurations;',total,'literal moves;',bad,'bad-cell cases;',non_dense,'sparse-root cases;',exception,'triangle exceptions')

if __name__=='__main__':main()
