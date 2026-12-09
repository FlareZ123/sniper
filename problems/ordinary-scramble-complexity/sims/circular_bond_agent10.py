#!/usr/bin/env python3
"""Small exact checks for circular cheap-bond recognition and window shuffles."""
from itertools import combinations, permutations
from random import Random
import argparse
from outerplanar_window_agent10 import (prepare, components, exact_generic,
    interval_masks, arc, shuffles, crossing)


def bonds(full,adj,cuts):
    return [s for s in cuts if len(components(s,adj))==len(components(full^s,adj))==1]


def order_for_bonds(n,full,bb):
    # Brute small-n recognition (the theorem uses a polynomial PQ-tree test).
    rows=[full^s if s&1 else s for s in bb]
    for tail in permutations(range(1,n)):
        order=(0,)+tail
        def interval(row):
            at=[j for j,v in enumerate(order) if row&(1<<v)]
            return at[-1]-at[0]+1==len(at)
        if all(map(interval,rows)):
            return order
    return None


def split_data(n,edges,a,b,r,cost,bb):
    p,q=arc(a,b,n,1),arc(a,b,n,-1)
    ip,iq={v:i for i,v in enumerate(p)},{v:i for i,v in enumerate(q)}
    cp,cq=[0]*(len(p)-1),[0]*(len(q)-1)
    cross=[]; cab=0
    for u,v,w in edges:
        if {u,v}=={a,b}:
            cab+=w
        elif u in ip and v in ip:
            for i in range(min(ip[u],ip[v]),max(ip[u],ip[v])):cp[i]+=w
        elif u in iq and v in iq:
            for j in range(min(iq[u],iq[v]),max(iq[u],iq[v])):cq[j]+=w
        else:
            if u not in ip:u,v=v,u
            cross.append((ip[u],iq[v],w,u,v))
    al=[sum(w for i,j,w,u,v in cross if i<=x) for x in range(len(cp))]
    be=[sum(w for i,j,w,u,v in cross if j<=y) for y in range(len(cq))]
    full=(1<<n)-1; cells=[]; bb=set(bb)
    for i in range(len(cp)):
        for j in range(len(cq)):
            s=sum(1<<v for v in p[:i+1])|sum(1<<v for v in q[:j+1])
            sym=sum(w for x,y,w,u,v in cross if (x<=i)!=(y<=j))
            c=cp[i]+cq[j]+cab+sym
            assert c==cost[s] and abs(al[i]-be[j])<=sym
            if s in bb or full^s in bb:
                assert c<r
                cells.append((i,j,s))
    return p,q,cp,cq,al,be,cross,cells


def orientations(n,edges,a,b,r,cost,bb,stats):
    p,q,cp,cq,al,be,cross,cells=split_data(n,edges,a,b,r,cost,bb)
    d=r-1; yield cells,0
    for t in sorted({al[i] for i,j,s in cells}):
        ps=[i for i in range(len(cp)) if cp[i]<=d and t<=al[i]<=t+2*d]
        qs=[j for j in range(len(cq)) if cq[j]<=d and t-d<=be[j]<=t+3*d]
        if not ps or not qs:continue
        pm=set(p[ps[0]+1:ps[-1]+1]); qm=set(q[qs[0]+1:qs[-1]+1])
        assert sum(w for i,j,w,u,v in cross if u in pm or v in qm)<=6*d
        pext=sum(w for u,v,w in edges if u in p and v in p and ((u in pm)!=(v in pm)))
        qext=sum(w for u,v,w in edges if u in q and v in q and ((u in qm)!=(v in qm)))
        assert pext<=2*d and qext<=2*d
        lo=next(i for i,x in enumerate(al) if x>=t)
        hi=next((i for i,x in enumerate(al) if x>t+2*d),len(p)-1)
        for i,j,s in cells:
            assert bool(s&(1<<p[lo]))==(al[i]>=t)
            assert bool(s&(1<<p[hi]))==(al[i]>t+2*d)
            if t<=al[i]<=t+2*d:
                assert [z for z in ps if s&(1<<p[z]) and not s&(1<<p[z+1])]==[i]
                assert [z for z in qs if s&(1<<q[z]) and not s&(1<<q[z+1])]==[j]
        for seq in shuffles(ps,qs[::-1]):
            pos={x:i for i,x in enumerate(seq)}
            mask=0
            for z,(i,j,s) in enumerate(cells):
                yes=bool(s&(1<<p[hi])) or (bool(s&(1<<p[lo])) and pos[(1,j)]<pos[(0,i)])
                mask|=yes<<z
            stats['shuffles']+=1
            yield cells,mask


def solve(n,edges,full,cost,opts,r,bb,stats):
    def check(shores):return all(any(all(c&s for s in shores) for c in row) for row in opts)
    for a in range(n):
        if check([s if s&(1<<a) else full^s for s in bb]):return True
    for a,b in combinations(range(n),2):
        common=[s if s&(1<<a) else full^s for s in bb if bool(s&(1<<a))==bool(s&(1<<b))]
        for cells,mask in orientations(n,edges,a,b,r,cost,bb,stats):
            if check(common+[s if (mask>>z)&1 else full^s for z,(i,j,s) in enumerate(cells)]):return True
    return False


def all_monotone(n,edges,r,cost,bb,stats):
    for a,b in combinations(range(n),2):
        *_,cells=split_data(n,edges,a,b,r,cost,bb)
        if len(cells)>15:continue
        represented={mask for cells,mask in orientations(n,edges,a,b,r,cost,bb,stats)}
        relations=[(i,j) for i,(x,y,_) in enumerate(cells) for j,(u,v,_) in enumerate(cells) if x<=u and y<=v]
        for m in range(1<<len(cells)):
            if all(not((m>>i)&1) or ((m>>j)&1) for i,j in relations):
                assert m in represented
                stats['monotone']+=1


def random_graph(n,rng):
    edges={tuple(sorted((v,rng.randrange(v)))) for v in range(1,n)}
    for u,v in combinations(range(n),2):
        if rng.random()<.30:edges.add((u,v))
    return [(u,v,rng.choice([1,1,1,2,3,5])) for u,v in sorted(edges)]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=800);args=ap.parse_args()
    rng=Random(101542);stats={'decisions':0,'noncircular':0,'crossing_orders':0,'bonds':0,'shuffles':0,'monotone':0,'yes':0,'disconnected_classes':0}
    for tr in range(args.trials):
        n=rng.randrange(3,9);edges=random_graph(n,rng)
        if tr%20==0: # disconnected r-edge class {0,1} in K_{2,r}
            r=rng.randrange(3,6);n=r+2;h=r
            edges=[(u,v,1) for u in (0,1) for v in range(2,n)]
        else:
            h=rng.randrange(1,n+1);r=rng.randrange(1,h+1)
        roots=rng.randrange(1,1<<n) if tr%3==0 else (1<<n)-1
        full,adj,cost,cuts,opts=prepare(n,edges,h,r,roots)
        bb=bonds(full,adj,cuts)
        classes={}
        for v in range(n):
            signature=tuple(bool(s&(1<<v)) for s in cuts)
            classes[signature]=classes.get(signature,0)|(1<<v)
        if any(len(components(c,adj))>1 for c in classes.values()):stats['disconnected_classes']+=1
        order=order_for_bonds(n,full,bb)
        if order is None:stats['noncircular']+=1;continue
        pos={v:i for i,v in enumerate(order)}
        newedges=[(*sorted((pos[u],pos[v])),w) for u,v,w in edges]
        newroots=sum(1<<pos[v] for v in range(n) if roots&(1<<v))
        f,a,c,cc,o=prepare(n,newedges,h,r,newroots);b=bonds(f,a,cc)
        assert set(b)<=interval_masks(n)
        if any(crossing((u,v),(x,y)) for (u,v,w),(x,y,z) in combinations(newedges,2)):
            stats['crossing_orders']+=1
        ans=exact_generic(full,cuts,opts)
        assert solve(n,newedges,f,c,o,r,b,stats)==ans,(n,edges,h,r,roots,order)
        stats['decisions']+=1;stats['bonds']+=len(b);stats['yes']+=ans
        if tr<100:all_monotone(n,newedges,r,c,b,stats)
    print('PASS',stats)

if __name__=='__main__':main()
