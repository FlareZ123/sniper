#!/usr/bin/env python3
"""Exact finite coefficient-independent profile minimum for zero clone slope.

Proof: im-results/six-run-zero-slope-gate-agent13.md.
Reject unless the minimum is 0, conditional on homogeneous slope >=0.
The attaining repaired literal word is independently checked. No third-party deps.
"""
from functools import lru_cache
from itertools import product
from collections import Counter
import argparse, sys
from carrier_pole_agent13 import ORDERS,T,E,LA,LB,RA,RB,typ,homogeneous,score,reversed_negative,word,literal_features,trace
from rank_run_transfer_agent124 import anchor_events
from critical_pump_agent13 import clone, stats, evts
from pump_seed_search_agent13 import prefixes, slope_parts, PIV

LEFT=[(2,),(3,),(4,)]+[(1,k) for k in (1,2,3,4)]
RIGHT=[(2,),(3,),(4,)]+[(k,1) for k in (1,2,3,4)]

def Hvector(o,gaps):
    a,b,c,d=(100*o.index(i)+50 for i in range(4))
    ys=[100*g+j for j,g in enumerate(gaps)]
    v=[0]*50
    for y in ys:
        v[E+typ(a,y,d)]+=1
        v[LA+typ(a,b,y)]+=1
        v[RA+typ(y,c,d)]+=1
    for x,y in zip(ys,ys[1:]+ys[:1]):
        v[LB+typ(a,x,y)]+=1
        v[RB+typ(x,y,d)]+=1
    v[T]+=len(ys)-2
    v[T+typ(2,3,1)]+=1
    v[T+typ(3,1,2)]+=1
    return tuple(v)

def profiles_shape(o,mask,sh,i):
    """Minimum marked pair cost plus left ascent penalty, per free gap tuple.

    State: (mandatory phase, saved comparison tag if phase 2 of shape 4).
    Store a representative rank sequence for each exact minimum.
    """
    r=len(sh);roles=anchor_events(sh);pos=[o.index(j) for j in range(4)]
    av=[2*t+1 for t in pos]
    a,b,c,d=av
    tags=[(x>a)*2+(x>d) for x in range(9)]
    B=[homogeneous(o,g)[0] for g in range(5)]
    @lru_cache(None)
    def info(s):
        at=tuple(x[0] for x in s)
        g=sum(at[j]>=stage for j,stage in roles)
        if not (mask>>g&1):return at,g,0
        U=at.count(0);A=0;ws={}
        for j,(p,tag) in enumerate(s):
            if sh[j]==4 and p==2 and tag==tags[2*g]:
                w=U+A-B[g]
                assert w>=0,(o,sh,s,g,j,w)
                assert w not in ws
                ws[w]=j
            A+=int(0<p<sh[j])
        e=0;pref=0
        while e in ws:pref|=1<<ws[e];e+=1
        return at,g,pref

    @lru_cache(None)
    def walk(s):
        at,g,P=info(s)
        if at==sh:return {():(0,())}
        ans={}
        for j,(p,tag) in enumerate(s):
            if p==sh[j] or (at[i]==3 and j!=i):continue
            for bulk in ((False,True) if sh[j]==4 and p==2 else (False,)):
                q=p+int(not bulk)
                marker=None if bulk else roles.get((j,q))
                if marker is not None:
                    if g==4 or o[g]!=marker:continue
                    newtag=tags[2*g+1]
                else:newtag=tags[2*g]
                if bulk and newtag==tag:continue
                if q==sh[j] and j+1<r and j!=i-1 and at[j+1]==0:continue
                v=s[:j]+((q,newtag if sh[j]==4 and q==2 else -1),)+s[j+1:]
                if j==i:
                    assert marker is None
                    if p==1 or bulk:
                        if info(v)[2].bit_count()<=P.bit_count():continue
                    if p==2 and not bulk and not (P>>i&1):continue
                    C=sum(at[k]<sh[k] for k in range(i))+sum(at[k]==0 for k in range(i+1,r))
                    G=P.bit_count()-(P>>i&1) if p else 0
                else:
                    C=int(at[i]==0) if j<i else int(at[i]<sh[i])
                    G=P>>i&1
                cost=C-G+int(j==i-1 and q==sh[j] and at[i]==0)
                for gaps,(d0,tail) in walk(v).items():
                    gs=((g,)+gaps) if j==i else gaps
                    val=(cost+d0,(j,)+tail)
                    if gs not in ans or val<ans[gs]:ans[gs]=val
        return ans
    out=walk(tuple((0,-1) for _ in sh))
    walk.cache_clear();info.cache_clear()
    return out

@lru_cache(None)
def profiles(o,mask):
    ans={}
    if not mask:return ans
    for L,R in product(LEFT,RIGHT):
        if (len(L)==1)!=(o.index(0)<o.index(1)):continue
        if (len(R)==1)!=(o.index(2)<o.index(3)):continue
        i=len(L);sh=L+(4,)+R
        for gaps,(d,path) in profiles_shape(o,mask,sh,i).items():
            val=d,sh,i,path
            if gaps not in ans or val<ans[gaps]:ans[gaps]=val
    return {g:(Hvector(o,g),*v) for g,v in ans.items()}

def abstract_rows(sh,path):
    rows=[[] for _ in sh]
    for k,j in enumerate(path,1):rows[j].append(k)
    return rows

def repair(rows,i):
    if rows[i-1][-1]>rows[i][0]:return rows,i
    # Rank keys are (old rank, subslot); insert first below b-row's last,
    # then duplicate opening events just before i and closing pair before P_i.
    from carrier_pole_agent13 import standardize
    rs=[[(x,0) for x in row] for row in rows]
    R=rows[i]
    k=[(rows[i-1][-1],-1)]+[(x,-1) for x in R[1:-2]]+[(R[-2],-2),(R[-2],-1)]
    rs.insert(i,k);p=iter(standardize([x for row in rs for x in row]))
    new=[[next(p) for x in row] for row in rs]
    assert all(a[-1]>b[0] for a,b in zip(new,new[1:]))
    return new,i+1

def independent_cost(rows,i,W):
    ev,ps=prefixes(rows,W)
    d=0
    for j in range(len(rows)):
        if j==i:continue
        a,b=sorted((i,j))
        d+=sum(x<rows[b][0] for x in rows[a])+sum(x<rows[a][-1] for x in rows[b])
        d-=sum(r==j and i in P for (_,r,t),P in zip(ev,ps))
        d-=sum(r==i and t>0 and j in P for (_,r,t),P in zip(ev,ps))
    return d+int(rows[i-1][-1]<rows[i][0])

def check_witness(W,o,gaps,record,value):
    H,d,sh,i,path=record
    rows=abstract_rows(sh,path)
    assert d==independent_cost(rows,i,W),(o,gaps,record,rows)
    rows,i=repair(rows,i)
    es,Ws=trace(rows,W)
    _,P=prefixes(rows,W)
    pos={(j,k):s for s,(_,j,k) in enumerate(evts(rows))}
    l=len(rows[i]);assert 4<=l<=6
    assert all(es[pos[i,j]+1]>es[pos[i,j]] for j in range(1,l-2))
    assert i in P[pos[i,l-2]] and pos[i,l-1]==pos[i,l-2]+1
    h,parts=slope_parts(rows,i,W)
    assert h==sum(a*b for a,b in zip(H,W))
    slope=h+sum(t for _,t in parts)
    assert slope<=value,(rows,i,value,slope)
    # Choose n sufficiently large that the maximum lies on the growing branch.
    n=len(rows)+2
    a=stats(clone(rows,i,n),W);b=stats(clone(rows,i,n+1),W)
    assert b[2]==a[2]+1 and b[-1]-a[-1]==slope,(rows,i,slope,a,b)
    return rows,i,slope

def minimum(W,verify=True):
    best=None
    for o in ORDERS:
        ss=[score(homogeneous(o,g),W) for g in range(5)]
        if min(ss)<0:return ("negative homogeneous",o,ss),None
        mask=sum(1<<g for g,v in enumerate(ss) if v==0)
        for gaps,rec in profiles(o,mask).items():
            H,d,*_=rec
            value=d+sum(a*b for a,b in zip(H,W))
            if best is None or value<best[0]:best=value,o,gaps,rec
    if best is None:return float("inf"),None
    value,o,gaps,rec=best
    wit=check_witness(W,o,gaps,rec,value) if verify else None
    return value,wit

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--vector",nargs=50,type=int)
    ap.add_argument("--catalogue",action="store_true")
    ap.add_argument("--shard",type=int,default=0)
    ap.add_argument("--shards",type=int,default=1)
    args=ap.parse_args()
    if args.vector is not None:
        print(minimum(args.vector),flush=True);return
    if args.shard==0:
        value,wit=minimum([0]*50)
        assert value==0 and wit[-1]==0
        print("PASS pure MAK six-run gate",wit,flush=True)
    if not args.catalogue:return
    rows=[line.strip().split("|") for line in sys.stdin if line.strip()]
    assert len(rows)==186
    rows += [("A67:G*","dcccccaceac9cdecccdbccbabbccdcccbc"),("A67:G","cdbcddabdac9dddcdccbcdbbbbcdcccdab")]
    counts=Counter()
    for k,(label,code) in enumerate(rows):
        if k%args.shards!=args.shard:continue
        assert len(code)==34
        W=[0]*50
        for j,x in zip(PIV,code):W[j]=int(x,36)-12
        for tail,V in enumerate((W,reversed_negative(W))):
            value,wit=minimum(V)
            assert value==0 and wit[-1]==0,(label,tail,value,wit)
            counts[len(wit[0])]+=1
        if k%16==args.shard:print("progress",label,k,counts,profiles.cache_info(),flush=True)
    print("PASS six-run profile minimum catalogue shard",args.shard,dict(counts),profiles.cache_info(),flush=True)

if __name__=="__main__":main()
