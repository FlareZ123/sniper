#!/usr/bin/env python3
"""Independent set replay of the cap-free two-demand cofree-arc certificate."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

A,B,C,D,E,F,S,T,Z,G,H,J=range(12)
MARKED=frozenset(range(12))
fs=frozenset

def mask(s): return sum(1<<p for p in s)
def pairs(s): return [s-{p} for p in sorted(s)]
def row_of(rows,p): return next(r for r in rows if p in r)

def force(world, points, forbidden=fs()):
    p,f=fs(points),fs(forbidden)
    lines,bases=world
    rest=list(lines)
    while True:
        hit=next((i for i,(q,g) in enumerate(rest) if len(p&q)>=2),None)
        if hit is None: break
        q,g=rest.pop(hit);p=p|q;f=f|g
    if p&f or any(b<=p for b in bases): return None
    return tuple(rest+[(p,f)]),bases

def legal(world,triple): return not any(triple<=p for p,_ in world[0])

def sync(wx,wy):
    w=[wx,wy]
    while True:
        changed=False
        for i in (0,1):
            lines,bases=w[i]; dst=w[1-i]
            for b in bases:
                if b<=MARKED and b not in dst[1]:
                    if not legal(dst,b): return None
                    dst=(dst[0],dst[1]|{b});changed=True
            for p,f in lines:
                p=p&MARKED;f=f&MARKED
                if len(p)<2 or any(p<=q and f<=g for q,g in dst[0]):continue
                dst=force(dst,p,f)
                if dst is None:return None
                changed=True
            w[1-i]=dst
        if not changed:return tuple(w)

def reverse_j(root,worlds):
    xx,yy,dp,rp=root
    xi,yi=xx[1],yy[1];ai=fs((G,H));di=fs((A,F))
    hit=any(ai<=p and p&yi for p,_ in worlds[0][0])
    for q in pairs(xi):
        for p in pairs(yi):
            if hit and (q!=ai or p!=di):continue
            u,v=sorted(q);ru,rv=row_of(yy,u),row_of(yy,v)
            if ru==rv or ru==yi or rv==yi:continue
            forbidden=ai|q
            if q!=ai or p!=di:forbidden|=xi
            new=force(worlds[1],p|(ru-{u})|(rv-{v}),forbidden)
            if new is not None and sync(worlds[0],new) is not None:return True
    return False

def checks(root,worlds):
    xx,yy,dp,rp=root
    for p,_ in worlds[0][0]:
        for demand in (fs((D,E)),fs((A,F))):
            if demand<=p and all(len(p&row_of(xx,u))>=2 for u in demand):return False
        if fs((G,H,S,Z))<=p:return False
        if dp!=2 and fs((A,B,S))<=p:return False
    return reverse_j(root,worlds)

def groupings(marks=(B,C,Z,G,H,J)):
    # Restricted-growth labels; every set partition into blocks of size <=3.
    if not marks:
        yield ();return
    # To match the constructor ordering, use prefix recursion.
    def extend(i,blocks):
        if i==len(marks):yield tuple(blocks);return
        for j,g in enumerate(blocks):
            if len(g)<3:yield from extend(i+1,blocks[:j]+[g|{marks[i]}]+blocks[j+1:])
        yield from extend(i+1,blocks+[fs((marks[i],))])
    yield from extend(0,[])

def make_root(groups,dp,rp):
    ax,ay=iter(range(12,40)),iter(range(12,40))
    def fill(g,anon):
        p=set(g)
        while len(p)<3:p.add(next(anon))
        return fs(p)
    xi,xj=fs((A,B,C)),fs((G,H,J));yi,yj=fs((D,E,S)),fs((A,F,T))
    xd,xe,xf=[fill((p,),ax) for p in (D,E,F)]
    xx=[xi,xj,xd,xe,xf,fs((S,T,Z))]
    yy=[yi,yj]+[fill(g,ay) for g in groups]
    root=(xx,yy,dp,rp)
    wx,wy=((),fs(xx)),((),fs(yy))
    for p,f in ((fs((A,B))|(xd-{D})|(xe-{E}),fs((C,D,E))),
                (fs((B,C,G,H))|(xf-{F}),fs((A,F,J))),
                (fs((D,E,F,T)),fs((A,S))),
                (fs((T,Z)),fs((B,S)))):
        wx=force(wx,p,f)
        if wx is None:return None
    q=pairs(xi)[dp];u,v=sorted(q);ru,rv=row_of(yy,u),row_of(yy,v)
    if ru==rv or ru==yi or rv==yi:return None
    f=fs((A,B))|q
    if q!=fs((A,B)):f|=xi
    wy=force(wy,fs((D,E))|(ru-{u})|(rv-{v}),f)
    if wy is None:return None
    rz=row_of(yy,Z)
    wy=force(wy,(fs((A,F)) if rp else fs((D,E)))|(rz-{Z}),fs((T,Z) if rp else (S,Z)))
    if wy is None:return None
    if rp:
        wy=force(wy,fs((A,F)),fs((D,E,T,Z)))
        if wy is None:return None
    worlds=sync(wx,wy)
    if worlds is None or not checks(root,worlds):return None
    return root,worlds

class Replay:
    def __init__(self,lines): self.lines=iter(lines);self.stats=Counter();self.depth=0
    def get(self):
        s=next(self.lines).split();assert s,'empty record';return s
    def node(self,root,worlds,depth=0):
        xx,yy,dp,rp=root
        self.stats['nodes']+=1;self.depth=max(self.depth,depth)
        rec=self.get();assert rec[0]=='P',rec
        goal,n=map(int,rec[1:3]);moves=list(map(int,rec[3:]));assert goal in (0,1,2)
        assert 0<=n<=(3 if goal<2 else 6) and len(moves)==5*n
        self.stats['goal'+str(goal)]+=1;self.stats['length'+str(n)]+=1
        state=[list(xx),list(yy)];triples=[]
        for side,i,j,a,b in zip(*(iter(moves),)*5):
            assert side in (0,1) and 0<=i<j<len(state[side])
            rows=state[side];assert a in rows[i] and b in rows[j]
            rows[i]=(rows[i]-{a})|{b};rows[j]=(rows[j]-{b})|{a}
            assert len(rows[i])==len(rows[j])==3
            for tr in (rows[i],rows[j]):
                assert legal(worlds[side],tr),(side,tr,worlds[side]);triples.append((side,tr))
        for i in ((goal,) if goal<2 else (0,1)):
            assert state[0][i]==state[1][i] and state[0][i]<=MARKED
        prefix=list(worlds);children=0
        for side,tr in triples:
            if tr in prefix[side][1]:continue
            new=force(prefix[side],tr)
            if new is not None:
                ws=list(prefix);ws[side]=new;ws=sync(*ws)
                if ws is not None and checks(root,ws):
                    rec=self.get();assert rec==['B',str(side),str(mask(tr))],rec
                    self.stats['branches']+=1;children+=1;self.node(root,ws,depth+1)
            prefix[side]=(prefix[side][0],prefix[side][1]|{tr})
            prefix=list(sync(*prefix))
        assert self.get()==['E']
        if not children:self.stats['leaves']+=1
    def root(self,ix,params,root,worlds):
        assert self.get()==['R',str(ix),*(str(x) for x in params)]
        self.node(root,worlds);assert self.get()==['Z','1']

def main(path):
    replay=Replay(Path(path).read_text().splitlines());ix=excluded=0
    gs=list(groupings());assert len(gs)==166
    assert len({fs(fs(g) for g in x) for x in gs})==166
    for gp,groups in enumerate(gs):
        for dp in range(3):
            for rp in range(2):
                result=make_root(groups,dp,rp)
                if result is None:excluded+=1;continue
                replay.root(ix,(gp,dp,rp),*result);ix+=1
    assert next(replay.lines,None) is None,'extra certificate records'
    print('roots',ix,'excluded',excluded,'stats',dict(replay.stats),'depth',replay.depth)
    assert (ix,excluded,replay.stats['nodes'],replay.stats['branches'],replay.stats['leaves'],replay.depth)==(167,829,12531,12364,4344,13)
    print('PASS: all roots, literal paths, first-failure branches and EOF verified')
if __name__=='__main__':main(sys.argv[1])
