#!/usr/bin/env python3
"""Minimum opposite-double connector-pair expansion, exact discovery/replay.

Choose two first-hit connectors from opposite occupied copies of a doubled
group to singleton interiors, minimizing total length over all such pairs.
Their interiors lie in distinct components of H minus singleton interiors.
Their union meets at most one copy of any other double (otherwise truncate
both to those copies). Thus the entire split-track graph below has actual
simultaneously avoiding copies; every simple augmented cycle gives a row.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product,combinations
from pathlib import Path
import argparse,gzip,json
import uniform_connector101 as core
from projected_frontier101 import Model,Proof,compress,FRONTIER

FRONTIER=[w for w in FRONTIER if w not in ('012436587','012437856')]

@lru_cache(None)
def expanded(M,d,g,h,p_side,q_side):
    n=M.n;F=M.F;z=M.z;rv=M.rv;s=M.s;zero=(0,)*4
    E=[]
    def add(a,b,A=z,B=zero,c=0):E.append((a,b,A,B,c))
    def coord(i,sgn=1):return tuple(sgn if j==i else 0 for j in range(4))
    for i,(a,b) in enumerate(M.es):
        if i not in (d,g,h):add(a,b,s[i],zero,1)
    def fragment(k,i,side):
        a,b=M.es[i]
        if side==1:a,b=b,a
        add(a,n+k,z,coord(k),0);add(b,n+k,s[i],coord(k,-1),1)
    # F source: one ordinary blue and one signed red copy. Relax both
    # to the selected positive side (safe for the ordinary blue copy).
    fragment(0,d,p_side if d==F else 0);fragment(1,d,q_side if d==F else 0)
    if g!=h:
        fragment(2,g,p_side if g==F else 0);fragment(3,h,q_side if h==F else 0)
    else:
        assert g==F and p_side!=q_side
        a,b=M.es[F]
        if p_side==1:a,b=b,a
        add(a,n+2,z,coord(2),0);add(b,n+3,z,coord(3),0)
        add(n+2,n+3,s[F],core.add(coord(2,-1),coord(3,-1)),1)
    add(n,n+2,z,zero,1);add(n+1,n+3,z,zero,1)
    adj=[[] for _ in range(n+4)]
    for i,(a,b,*_) in enumerate(E):adj[a].append((b,i));adj[b].append((a,i))
    cyc=set()
    for start in range(n+4):
        def dfs(v,seen,mask):
            for w,i in adj[v]:
                if w==start and seen.bit_count()>=3:cyc.add(mask|1<<i)
                if w>start and not seen>>w&1:dfs(w,seen|1<<w,mask|1<<i)
        dfs(start,1<<start,0)
    R=[]
    for mask in sorted(cyc):
        A=z;B=zero;c=0
        for i,(_,_,a,b,v) in enumerate(E):
            if mask>>i&1:A=core.add(A,a);B=core.add(B,b);c+=v
        R.append((core.sub(A,rv)+B,n-c))
    for k,i in enumerate((d,d,g,h)):
        R.append((z+coord(k,-1),-1))
        if i!=F:R.append((core.mul(-1,s[i])+coord(k),0))
    return compress(R)

@lru_cache(None)
def joint_project(M,d,g,h,p_side,q_side):
    # Every row is either a coordinate-free literal cycle inequality or
    # the sum of two literal rows with exactly opposite coordinate vectors.
    groups=defaultdict(list)
    for a,b in expanded(M,d,g,h,p_side,q_side):groups[a[-4:]].append((a[:-4],b))
    z=(0,)*4;R=list(groups.get(z,()))
    for D,P in sorted(groups.items()):
        E=core.mul(-1,D)
        if D==z or D>E or E not in groups:continue
        for (a,b),(c,d0) in product(P,groups[E]):R.append((core.add(a,c),b+d0))
    return compress(R)

def close(M):
    st=M.stats
    # Exhaustive alternative: every ordinary doubled weight is one. An
    # exceptional red F tail can still be occupied when its blue copy is unit.
    if not M.solve(initial_units=M.doub):st['unit_survivor']+=1;return False
    st['unit_closed']+=1
    for d in M.doub:
        pos={g:P for g in M.sing if (P:=M.options(d,g,(),(d,),(),()))}
        ways=[(g,h,p,q) for (g,P),(h,Q) in combinations(pos.items(),2) for p,q in product(P,Q)]
        if M.F in pos and M.F in M.sing:
            ways.extend((M.F,M.F,p,q) for p,q in combinations(pos[M.F],2) if p[3]!=q[3])
        for g,h,p,q in ways:
            st['joint_cases']+=1
            X=expanded(M,d,g,h,p[3],q[3])
            R=compress([(a+(0,)*4,b) for a,b in M.base]+[(core.mul(-1,M.s[d])+(0,)*4,-1)]+list(X))
            if M.proof.reject((M.tag,'joint',d,g,h,p[3],q[3]),R,(),[],M.d+4):
                st['joint_expanded_closed']+=1;continue
            R=joint_project(M,d,g,h,p[3],q[3])
            if not M.solve(initial_heavy=(d,),initial_pairs=tuple(sorted((p,q))),initial_extra=R):
                st['joint_survivor']+=1;return False
            st['joint_conditional_closed']+=1
    return True

def run(a):
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%a.shard)
    certs=json.load(gzip.open(cp,'rt')) if a.mode=='replay' else None
    proof=Proof(a.mode=='replay',certs);records=[]
    for ix,w in enumerate(FRONTIER):
        if ix%a.shards!=a.shard:continue
        q=tuple(map(int,w));base,_,rr=core.solve(q,return_residual=True);es=core.setup(q)[0]
        wanted=sorted(core.edges(tuple(range(9))))
        assert all(not base[e] for e in wanted)
        for e in wanted:
            F=es.index(e);branches=[C for f,C in rr if f==F];assert branches
            ok=all(close(Model(q,F,C,proof,a.limit)) for C in branches)
            records.append([w,''.join(map(str,e)),ok]);print(w,e,ok,flush=True)
    if a.mode=='discover':
        with gzip.open(cp,'wt') as f:json.dump(proof.certs,f,separators=(',',':'))
    else:
        expected=json.loads((out/('discover-%d.json'%a.shard)).read_text())
        assert records==expected,'discovery/replay branch mismatch'
    (out/('%s-%d.json'%(a.mode,a.shard))).write_text(json.dumps(records,separators=(',',':')))
    print(a.mode,'shard',a.shard,'closed',sum(x[2] for x in records),'of',len(records),'stats',dict(proof.stats))

def summarize(a):
    rows=sum([json.loads((Path(a.out)/('replay-%d.json'%i)).read_text()) for i in range(a.shards)],[])
    assert len(rows)==117 and len({(w,e) for w,e,_ in rows})==117
    gain=sum(x[2] for x in rows)
    print('EXACT PAIRED EXPANSION REPLAY placements',gain,'of',len(rows))
    print('UNRESOLVED',[(w,e) for w,e,ok in rows if not ok])
    print('PASS solver-free exact joint certificate and branch replay')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('discover','replay','summarize'));p.add_argument('--out',default='paired-proof');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);p.add_argument('--limit',type=int,default=5000);a=p.parse_args()
    if a.mode=='summarize':summarize(a)
    else:run(a)
