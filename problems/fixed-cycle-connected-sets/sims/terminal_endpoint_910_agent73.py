#!/usr/bin/env python3
"""D9/10 exact endpoint DP, using the D<=8 Pareto-state implementation.
Run the companion C++ census with D=10, cap=12, rmax=40 first.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
import argparse
import terminal_deficit_678 as ear
import terminal_endpoint_dp_agent73 as dp

# Final (D,P) profiles consist of three diamonds, two diamonds plus a
# two-series-cycle atom, or one six-path D9 atom. Bound every partial
# marker cost by the final P minus the minimum cost of the missing atoms.
COMBINATIONS=((3,0,0),(2,1,0),(0,0,1))
LIMITS={}
for i,j,k in COMBINATIONS:
    P=4*i+4*j+6*k
    for a in range(i+1):
        for b in range(j+1):
            for c in range(k+1):
                d,p=3*a+4*b+9*c,4*a+4*b+6*c
                M=P-2*(i-a)-3*(j-b)-3*(k-c)
                LIMITS[d,p]=max(LIMITS.get((d,p),-1),M)


def allowed(key,m):
    return m<=LIMITS.get(key[:2],-1)


def irreducible(a):
    n=len(a)
    if n<3 or sum(a[0])<2 or sum(a[1])<2 or a[0][1]:return False
    seen={2};todo=[2]
    while todo:
        u=todo.pop()
        for v in range(2,n):
            if a[u][v] and v not in seen:seen.add(v);todo.append(v)
    return len(seen)==n-2


def atom_tables(path):
    out=[defaultdict(dict) for _ in range(13)]
    count=Counter();raw=defaultdict(list)
    def add(d,p,adj,label):
        r=len(adj)-2
        assert allowed((d,p),r)
        state=dp.atom_state(adj)
        dp.put(out[r][d,p,0],state,('atom',d,p,label))
        count[d,p,r]+=1
        if d==9:raw[d,p,r].append((state,label))
    diamond=[(0,2),(0,3),(1,2),(1,3),(2,3)]
    for r in range(2,LIMITS[3,4]+1):
        for ls in ear.comp(r-2+5,5):
            add(3,4,dp.adjacency(dp.expanded_edges(diamond,ls)),('diamond',ls))
    for connector in (0,1):
        base=[(0,2),(0,2),(1,2+connector),(1,2+connector)]
        if connector:base.append((2,3))
        b=1+connector
        for r in range(3+connector,LIMITS[4,4]+1):
            for ls in ear.comp(r-b+len(base),len(base)):
                if ls[0]>ls[1] or ls[2]>ls[3] or ls[0]+ls[1]<3 or ls[2]+ls[3]<3:continue
                add(4,4,dp.adjacency(dp.expanded_edges(base,ls)),('series',connector,ls))
    old=Counter((d,p) for p,d,a in ear.census() if irreducible(a))
    assert old==Counter({(8,6):2}),old
    print('old irreducible skeletons',sorted(old.items()),flush=True)
    census=Counter();skel=Counter();seen=set()
    with open(path) as source:
        for line in source:
            p,d,rmin,n,raw_edges=line.strip().split('\t');p,d,rmin,n=map(int,(p,d,rmin,n))
            es=tuple(tuple(map(int,x.split(','))) for x in raw_edges.split(';') if x)
            a=ear.matrix(es)
            assert len(a)==n and (p,d,a) not in seen
            seen.add((p,d,a));census[d,p]+=1
            if not irreducible(a):continue
            # Cross-check every retained irreducible skeleton by the independent
            # Python path-mask/deficit routine, not just the C++ profile.
            paths=ear.path_masks(a,12)
            assert len(paths)==p and ear.profile(a,paths)[:2]==(d,p)
            skel[d,p,rmin]+=1
            assert (d,p)==(9,6),(d,p,a)
            m=len(es)
            for r in range(rmin,LIMITS[d,p]+1):
                for ls in ear.comp(r-(n-2)+m,m):
                    if any(es[k]==es[k-1] and ls[k]<ls[k-1] for k in range(1,m)):continue
                    direct=[e for e,l in zip(es,ls) if l==1]
                    if len(set(direct))!=len(direct):continue
                    add(d,p,ear.subdiv(a,ls),('ear',es,ls))
    assert census==Counter({(9,6):44,(9,12):560,(10,12):2816}),census
    assert skel==Counter({(9,6,3):3,(9,6,4):5,(9,6,5):3}),skel
    print('complete skeletons',sorted(census.items()),'irreducible',sorted(skel.items()),flush=True)
    print('atom subdivision cases',sum(count.values()),flush=True)
    for k in sorted(count):print('atom',k,count[k],flush=True)
    return out,raw


def trim(table,cost):
    return defaultdict(dict,{key:f for key,f in table.items() if allowed(key,cost)})


def join(dst,a,b,cost):
    for (d,p,t),af in a.items():
        for (D,P,T),bf in b.items():
            if not allowed((d+D,p+P),cost):continue
            for x,wx in af.items():
                for y,wy in bf.items():
                    dp.put(dst[d+D,p+P,t|T],dp.parallel(x,y),('parallel',wx,wy))


def compute(path):
    atoms,raw=atom_tables(path)
    aggregates=[defaultdict(dict) for _ in range(13)]
    branches=[defaultdict(dict) for _ in range(13)]
    direct=[defaultdict(dict) for _ in range(13)]
    missing=[defaultdict(dict) for _ in range(13)]
    aggregates[0][0,0,0][dp.EMPTY]=('empty',)
    direct[0]=dp.root_table(aggregates[0],1,True)
    for m in range(1,13):
        missing[m]=trim(dp.root_table(aggregates[m-1],0,m==1),m)
        mtails=dp.tail_table(missing[m])
        multi=defaultdict(dict)
        for k in range(1,m):join(multi,branches[k],aggregates[m-k],m)
        permitted=defaultdict(dict)
        for t in (multi,atoms[m],mtails):dp.merge_into(permitted,t)
        direct[m]=trim(dp.root_table(permitted,1),m)
        for t in (atoms[m],mtails,dp.tail_table(direct[m])):dp.merge_into(branches[m],t)
        for t in (multi,branches[m]):dp.merge_into(aggregates[m],t)
        print('marker',m,'missing',sum(map(len,missing[m].values())),'direct',sum(map(len,direct[m].values())),'aggregate',sum(map(len,aggregates[m].values())),flush=True)
    return (direct,missing,aggregates),raw


def optimum(tables,D,s,tailflag=None,pathsum=None):
    direct,missing,_=tables;best=None
    for M in range(13):
        P=M+s
        if pathsum is not None and P!=pathsum:continue
        for tab in (direct[M],missing[M]):
            for t in (0,1):
                if tailflag is not None and t!=tailflag:continue
                for a,wit in tab.get((D,P,t),{}).items():
                    score=Q(a[0]+a[2],dp.ONE)+Q(a[1],dp.ONE*(1<<s))
                    if best is None or score>best[0]:best=score,wit
    return best


def literal_check():
    from upper_endpoints_agent73 import adjacency,connected_count,simple_cycles,twins
    e=[(0,4),(4,2),(0,3),(1,2),(1,5),(5,3),(1,6),(6,3),(2,3)]
    for C in range(6,13):
        ee=e[:];twins(ee,0,1,7,C-4);g=adjacency(C+3,ee)
        assert simple_cycles(g)==C*(C+1)//2+C-8
        assert connected_count(g)==74*2**(C-4)+C-1
    print('7 literal whole-graph comparisons PASS')


def main(path):
    tables,raw=compute(path)
    expected={9:['37/16','9/4','35/16','67/32','65/32','65/32','129/64'],
              10:['115/64']*5+['227/128']}
    for d,values in expected.items():
        for s in range(7):
            best=optimum(tables,d,s)
            if s>=len(values):assert best is None;continue
            assert best[0]==Q(values[s]),best
            print('LIMIT',d,s,best[0],best[1],flush=True)
    active=optimum(tables,9,0,1)
    triple=optimum(tables,9,0,0,12)
    assert active[0]==Q(9,4) and triple[0]==Q(3621,2048)
    print('D9 s0 active tail maximum',active[0],'three-diamond no-tail maximum',triple[0])
    for r,count,target in [(3,3,Q(11,4)),(4,23,Q(41,16)),(5,98,Q(37,16)),(6,312,Q(2))]:
        data=raw[9,6,r]
        scores=[(Q(sum(a[:3]),dp.ONE),wit,tuple(str(Q(x,dp.ONE)) for x in a)) for a,wit in data]
        best=max(x[0] for x in scores);winners=[x[1:] for x in scores if x[0]==best]
        assert len(data)==count and best==target and len(winners)==2
        print('RAW D9',r,count,best,len(winners),winners,flush=True)
    literal_check()


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('atoms');args=ap.parse_args();main(args.atoms)
