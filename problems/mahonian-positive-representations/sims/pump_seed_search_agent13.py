#!/usr/bin/env python3
"""Find small critical pumping seeds with one ordinary run and marked boundary rows.

Exact restricted rank-DAG shortest path: minimize delta + duplication slope,
with one maximum containing the productive ordinary run. Search failure is
NOT a Mahonian rejection. Successful witnesses are literal exact seeds.
"""
from functools import lru_cache
from itertools import product
from collections import Counter
import argparse, sys
from rank_run_transfer_agent124 import Automaton, ORDERS, T, TYPE, homogeneous_slopes
from carrier_pole_agent13 import analysis, packed, reversed_negative, word, literal_features, score, homogeneous, trace
from critical_pump_agent13 import clone, stats, ranks, evts, repair_seed, forced_W

PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]

def prefixes(rows,W):
    """Literal prefix row sets; independent of the DAG slope accumulation."""
    E=evts(rows);w=[x for row in rows for x in row]
    marks=(w[0],w[1],w[-2],w[-1]);o=tuple(sorted(range(4),key=marks.__getitem__))
    es,Ws=trace(rows,W)
    tags=lambda y:(y>marks[0],y>marks[3])
    out=[]
    for k,(x,i,j) in enumerate(E):
        g=sum(z<x for z in marks);u=sum(row[0]>=x for row in rows)
        hv=homogeneous(o,g);h=score(hv,W)-hv[0]
        A=0;z=set()
        for r,row in enumerate(rows):
            at=sum(y<x for y in row)
            if (len(row)>=4 and 2<=at<=len(row)-2 and
                tags(row[at-1])==(o.index(0)<g,o.index(3)<g) and 0<=h+u+A<es[k]):
                z.add(r)
            A+=int(0<at<len(row))
        assert len(z)==es[k],(rows,k,z,es[k])
        out.append(z)
    return E,out

def slope_parts(rows,i,W):
    E,P=prefixes(rows,W);v0=literal_features(word(rows));v1=literal_features(word(clone(rows,i,2)))
    h=sum((a-b)*w for a,b,w in zip(v1[1:],v0[1:],W))
    pieces=[]
    for j in range(len(rows)):
        if j==i:continue
        a,b=sorted((i,j))
        C=sum(x<rows[b][0] for x in rows[a])+sum(x<rows[a][-1] for x in rows[b])
        Q=sum(r==j and i in pi for (_,r,t),pi in zip(E,P))
        G=sum(r==i and t>0 and j in pi for (_,r,t),pi in zip(E,P))
        pieces.append((j,C-Q-G))
    return h,pieces

def witness(rows,i,W,delta0=True):
    rows=ranks(rows)
    es,Ws=trace(rows,W);E,P=prefixes(rows,W)
    M=max(es);peak=es.index(M)
    assert M>=1 and es.count(M)==1 and i in P[peak]
    pos={(r,j):k for k,(_,r,j) in enumerate(E)}
    l=len(rows[i]);assert 4<=l<=6
    assert all(es[pos[i,j]+1]>es[pos[i,j]] for j in range(1,l-2))
    assert i in P[pos[i,l-2]] and pos[i,l-1]==pos[i,l-2]+1
    v=stats(rows,W);v2=stats(clone(rows,i,2),W)
    h,parts=slope_parts(rows,i,W)
    slope=v2[-1]-v[-1]
    assert slope==h+sum(t for _,t in parts),(rows,i,slope,h,parts)
    if delta0:assert v[-1]==slope==0,(rows,i,v,v2,h,parts)
    for n in (2,3,4):
        z=stats(clone(rows,i,n),W)
        assert z[2]==M+n-1 and z[3]==1
        assert z[-1]==v[-1]+(n-1)*slope
    w=[x for row in rows for x in row];marked={w[0],w[1],w[-2],w[-1]}
    assert all(t>=0 for j,t in parts if not marked.intersection(rows[j]))
    return rows,i,M,l,v[-1],slope

def search_shape(sh,order,i,W):
    A=Automaton(sh,order,W);r=len(sh)
    @lru_cache(None)
    def succ(s):return tuple(A.successors(s))
    @lru_cache(None)
    def info(s):
        loops={w:j for v,w,j,bulk in succ(s) if v==s}
        ell=0
        while ell in loops:ell+=1
        return ell,frozenset(loops[k] for k in range(ell)),min(loops,default=0)>=0
    @lru_cache(None)
    def edges(s):
        ell,P,ok=info(s)
        if not ok:return ()
        at=[x[0] for x in s]
        seen=sum(at[j]>=stage for j,stage in A.roles)
        out=[]
        for v,w,j,bulk in succ(s):
            if v==s:continue
            if at[i]==3 and j!=i:continue # ordinary penultimate/last consecutive
            hh=0
            if j==i:
                if bulk or at[i]==1:
                    if info(v)[0]<=ell:continue
                if at[i]==2 and not bulk and i not in P:continue
                tag=A.tags[2*seen]
                hh=A.unary[2*seen]
                if at[i]>=1:hh+=A.pair[s[i][2],tag,True]
                if at[i]>=2:hh+=W[T]
                if at[i]==3:
                    hh+=A.pair[tag,s[i][1],False]+W[T+TYPE[(2,3,1)]]+W[T+TYPE[(3,1,2)]]
                C=sum(at[k]<sh[k] for k in range(i))+sum(at[k]==0 for k in range(i+1,r))
                G=len(P)-int(i in P) if at[i]>0 else 0
            else:
                C=int(at[i]==0) if j<i else int(at[i]<sh[i])
                G=int(i in P)
            out.append((v,w-ell+C-G+hh,j))
        return tuple(out)
    # A maximum must occur once, and must contain i. All costs are exact
    # integers even for signed tables. Acyclic, so negative edges are safe.
    for M in range(1,sum(x==4 for x in sh)+1):
        @lru_cache(None)
        def walk(s,need):
            if A.terminal(s):return (0,()) if need==0 else None
            ell,P,ok=info(s)
            if not ok or ell>M:return None
            if ell==M:
                if need==0 or i not in P:return None
                need=0
            best=None
            for v,w,j in edges(s):
                tail=walk(v,need)
                if tail is None:continue
                z=(w+tail[0],(j,)+tail[1])
                if best is None or z<best:best=z
            return best
        res=walk(A.start,1)
        walk.cache_clear()
        if res is None:continue
        value=A.const+M+res[0]
        if value>0:continue
        rows=[[] for _ in sh]
        for x,j in enumerate(res[1],1):rows[j].append(x)
        wit=witness(rows,i,W,delta0=False)
        assert value==wit[-2]+wit[-1],(sh,order,value,wit)
        if value<0 or wit[-2]<0 or wit[-1]<0:
            raise ValueError(("negative defect or slope witness",sh,order,value,wit))
        assert wit[-2]==wit[-1]==0
        return wit
    return None

def find_seed(W,force=False):
    bad,zero,_=analysis(W)
    if bad:raise ValueError(bad)
    if zero and not force:
        t,x=zero[0];rows,_,_=packed(*t,(x,))
        w=[v for row in rows for v in row];marks={w[0],w[1],w[-2],w[-1]}
        # The sentinel gap may differ from the zero-slope variable gap.
        # Clone the variable row, never assume that the sentinel pumps.
        i=max(j for j,row in enumerate(rows) if not marks.intersection(row))
        return "carrier",witness(rows,i,W)
    left=[(k,) for k in (2,3,4)]+[(1,k) for k in (1,2,3,4)]
    right=[(k,) for k in (2,3,4)]+[(k,1) for k in (1,2,3,4)]
    slopes=homogeneous_slopes(W);orders={o for o,g,t in slopes if t==0}
    assert min(t for o,g,t in slopes)>=0
    shapes=sorted(product(left,right),key=lambda ab:(sum(ab[0])+sum(ab[1]),ab))
    for L,R in shapes:
        i=len(L);sh=L+(4,)+R
        for o in ORDERS:
            if o not in orders:continue
            if (o.index(0)<o.index(1))!=(len(L)==1):continue
            if (o.index(2)<o.index(3))!=(len(R)==1):continue
            wit=search_shape(sh,o,i,W)
            if wit is not None:return "dag",wit
    return "uncovered",None

def selftest():
    W=[0]*50
    kind,z=find_seed(W,True)
    assert kind=="dag" and z[-2:]==(0,0)
    print("PASS pure MAK exact restricted shortest path",z,flush=True)
    for u in (1,2):
        rows,i=repair_seed(u);W=forced_W()
        z=witness(rows,i,W,delta0=False)
        print("PASS local pair decomposition",u,z[-2:],flush=True)

def main():
    a=argparse.ArgumentParser()
    a.add_argument("--catalogue",action="store_true")
    a.add_argument("--shard",type=int,default=0)
    a.add_argument("--shards",type=int,default=1)
    args=a.parse_args()
    assert 0<=args.shard<args.shards
    if args.shard==0:selftest()
    if not args.catalogue:return
    counts=Counter();uncovered=[]
    for k,line in enumerate(x for x in sys.stdin if x.strip()):
        if k%args.shards!=args.shard:continue
        label,code=line.strip().split("|");W=[0]*50
        for i,c in zip(PIV,code):W[i]=int(c,36)-12
        for tail,V in enumerate((W,reversed_negative(W))):
            kind,z=find_seed(V)
            if z is None:
                uncovered.append((label,tail));counts[(tail,kind,0)]+=1
                print("UNCOVERED",label,tail,flush=True)
            else:
                rows,i,m,l,_,_=z
                counts[(tail,kind,l)]+=1
                if kind=="dag":
                    print("SEED",label,tail,"m",m,"l",l,"i",i,"rows",rows,flush=True)
    print("SUMMARY shard",args.shard,"counts",sorted(counts.items()),"uncovered",uncovered,flush=True)

if __name__=="__main__":main()
