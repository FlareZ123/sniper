#!/usr/bin/env python3
"""Independent set-based replay of the cap-nine double-center certificates.
The constructor is not imported. Anonymous point labels are local to each
endpoint; only labels 0..11 are known common points. No path-search claim is used.
"""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import gzip, sys
A,B,C,D,X,Y,U,V,S,T,W1,W2=range(12)
MARKED=frozenset(range(12))
F=frozenset

def mask_to_set(n):return F(i for i in range(n.bit_length()) if n>>i&1)
def set_to_mask(s):return sum(1<<i for i in s)

def force(world, points, forbidden=F(), tags=F(), mutual=True):
    """Return a new consistent forced-line world, or None for a contradiction."""
    lines,bases=world
    points,forbidden,tags=F(points),F(forbidden),F(tags)
    rest=list(lines)
    while True:
        merged=False
        for i,(p,f,t) in enumerate(rest):
            if len(p&points)>=2:
                points=points|p;forbidden=forbidden|f;tags=tags|t
                del rest[i];merged=True;break
        if not merged:break
    if len(points)>9 or points&forbidden or ({'K','H'}<=tags and not mutual):return None
    if any(b<=points for b in bases):return None
    return tuple(rest+[(points,forbidden,tags)]),bases

def sync(wx,wy,mutual):
    """Propagate only common marked subsets and bases to a fixed point."""
    worlds=[wx,wy]
    while True:
        changed=False
        for i in (0,1):
            src=worlds[i];dst=worlds[1-i]
            for b in src[1]:
                if b<=MARKED and b not in dst[1]:
                    if any(b<=p for p,_,_ in dst[0]):return None
                    dst=(dst[0],dst[1]|{b});changed=True
            for p,f,t in src[0]:
                p=p&MARKED;f=f&MARKED
                if len(p)<2:continue
                if any(p<=q and f<=g and t<=u for q,g,u in dst[0]):continue
                dst=force(dst,p,f,t,mutual)
                if dst is None:return None
                changed=True
            worlds[1-i]=dst
        if not changed:return tuple(worlds)

def make_root(fp,g,di,dj,pi,pj):
    # Four free-donor patterns and three target donor-group patterns.
    ax=iter(range(12,40));ay=iter(range(12,40))
    def fill_x(p):
        p=set(p)
        while len(p)<3:p.add(next(ax))
        return F(p)
    def fill_y(p):
        p=set(p)
        while len(p)<3:p.add(next(ay))
        return F(p)
    xi,xj=F((A,B,X)),F((C,D,Y))
    yi,yj=F((Y,U,S)),F((X,V,T))
    ps,qs={U},{V}
    if fp==0:ps|={S,T}
    if fp==1:ps.add(S);qs.add(T)
    if fp==2:ps.add(T);qs.add(S)
    if fp in (3,5):ps.add(S)
    if fp in (4,6):qs.add(S)
    px,qx=fill_x(ps),fill_x(qs)
    xx=[xi,xj,px,qx]
    if 3<=fp<=6:xx.append(fill_x((T,)))
    elif fp in (7,9):xx.append(fill_x((S,T)))
    elif fp in (8,10):xx.extend((fill_x((S,)),fill_x((T,))))
    xx.extend((fill_x((W1,)),fill_x((W2,))))
    groups=[[(A,),(B,),(C,),(D,)],[(A,C),(B,),(D,)],[(A,C),(B,D)]][g]
    yy=[yi,yj]+[fill_y(z) for z in groups]+[fill_y((W1,)),fill_y((W2,))]
    assert len(set.union(*(set(r) for r in xx)))==3*len(xx)
    assert len(set.union(*(set(r) for r in yy)))==3*len(yy)
    lx=F((A,B,C,D))|(px-{U})|(qx-{V});assert len(lx)==8
    if fp in (5,6):lx=lx|{T}
    if fp in (9,10):lx=lx|{S}
    ly=lx&MARKED
    # C++ pair index is the point omitted in increasing label order.
    src=(xi,xj);tar=(yi,yj)
    dem=(xi-{sorted(xi)[di]},xj-{sorted(xj)[dj]})
    sel=(yi-{sorted(yi)[pi]},yj-{sorted(yj)[pj]})
    normal_d=(F((A,B)),F((C,D)));normal_p=(F((Y,U)),F((X,V)))
    matching=tuple(dem[i]==normal_d[i] and sel[i]==normal_p[i] for i in range(2))
    mutual=bool(dem[0]&(yj-sel[1])) and bool(dem[1]&(yi-sel[0]))
    wx=force(((),F(xx)),lx,tags={'L'},mutual=mutual)
    wy=force(((),F(yy)),ly,MARKED-ly,{'L'},mutual)
    if wx is None or wy is None:return None,'line'
    for i in range(2):
        if tar[i]&ly and not matching[i]:return None,'mixed'
        a,b=sorted(dem[i]);ra=next(r for r in yy if a in r);rb=next(r for r in yy if b in r)
        if ra==rb or ra==tar[i] or rb==tar[i]:return None,'donor'
        line=sel[i]|(ra-{a})|(rb-{b})
        if len(line)!=6:return None,'line'
        forbid=normal_d[i]|dem[i]
        if not matching[i]:forbid=forbid|src[i]
        tag={'K' if i==0 else 'H'}
        wy=force(wy,line,forbid,tag,mutual)
        wx=force(wx,line&MARKED,forbid&MARKED,tag,mutual)
        if wy is None or wx is None:return None,'line'
    both=sync(wx,wy,mutual)
    if both is None:return None,'sync'
    return (xx,yy,both,mutual),'ok'

class Replay:
    def __init__(self,lines):
        self.lines=iter(lines);self.stats=Counter();self.depth=0
    def get(self):
        s=next(self.lines).split();assert s,'empty record';return s
    def node(self,root,worlds,depth=0):
        xx,yy,_,mutual=root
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
            for r in (rows[i],rows[j]):
                assert not any(r<=p for p,_,_ in worlds[side][0]),(side,r,worlds[side])
                triples.append((side,r))
        for i in ((goal,) if goal<2 else (0,1)):
            assert state[0][i]==state[1][i] and state[0][i]<=MARKED
        prefix=list(worlds);children=0
        for side,r in triples:
            if r in prefix[side][1]:continue
            child=force(prefix[side],r,mutual=mutual)
            if child is not None:
                ws=list(prefix);ws[side]=child;ws=sync(*ws,mutual)
                if ws is not None:
                    rec=self.get();assert rec==['B',str(side),str(set_to_mask(r))],rec
                    self.stats['branches']+=1;children+=1
                    self.node(root,ws,depth+1)
            prefix[side]=(prefix[side][0],prefix[side][1]|{r})
            prefix=list(sync(*prefix,mutual))
        assert self.get()==['E']
        if not children:self.stats['leaves']+=1
    def root(self,ix,params,root):
        assert self.get()==['R',str(ix),*(str(x) for x in params)]
        self.node(root,root[2]);assert self.get()==['Z','1']
    def eof(self):assert next(self.lines,None) is None,'extra certificate records'

def read(path):
    p=Path(path)
    return (gzip.decompress(p.read_bytes()).decode() if p.suffix=='.gz' else p.read_text()).splitlines()

def main(paths):
    replay=Replay(line for p in paths for line in read(p));ix=0;excluded=Counter();patterns=Counter()
    for params in product(range(11),range(3),range(3),range(3),range(3),range(3)):
        root,why=make_root(*params)
        if root is None:excluded[why]+=1;continue
        replay.root(ix,params,root);patterns[params[0]]+=1;ix+=1
    replay.eof()
    print('roots',ix,'excluded',sum(excluded.values()),dict(excluded),'patterns',dict(patterns))
    print('stats',dict(replay.stats),'maximum depth',replay.depth)
    assert ix==188 and sum(excluded.values())==2485
    assert replay.stats['nodes']==4532 and replay.stats['branches']==4344
    print('all roots, moves, dependent branches and EOF verified')
if __name__=='__main__':main(sys.argv[1:])
