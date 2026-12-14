"""Order-20 unbalanced cut-six replay modulo exact nine-shore automorphisms.

Every representative is checked by the existing integer residual certificate.
Raw graph counts are retained, together with the smaller tested orbit counts.
The only quotient uses explicit permutations preserving every missing edge,
the root, and the port degrees; no graph-isomorphism heuristic is trusted.
"""
from __future__ import annotations
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations,product
from pathlib import Path
import argparse,json,time
import numpy as np
import lowcut19 as q
import cap20_catalog as c
from cap20_cut2_unbalanced import cross_exact
from cap20_unbalanced_replay import Q,shore,components,scores,edges_from_lap
OUT_DIR=Path(__file__).resolve().parent

@lru_cache(None)
def port_group(missing,degree,rooted):
    ports=tuple(i for i,d in enumerate(degree) if d);groups={}
    for j,v in enumerate(ports):groups.setdefault((degree[v],rooted and v==0),[]).append(j)
    blocks=[groups[key] for key in sorted(groups)];E=set(missing);actions=[]
    for pp in product(*(permutations(B) for B in blocks)):
        perm=list(range(len(ports)))
        for B,P in zip(blocks,pp):
            for u,v in zip(B,P):perm[u]=v
        relabel=list(range(9))
        for u,v in enumerate(perm):relabel[ports[u]]=ports[v]
        if rooted and relabel[0]!=0:continue
        if {tuple(sorted((relabel[u],relabel[v]))) for u,v in E}==E:
            assert all(degree[relabel[v]]==degree[v] for v in range(9))
            assert len(set(relabel))==9
            actions.append(tuple(perm))
    assert tuple(range(len(ports))) in actions
    tables=[]
    for action in actions:
        tables.append(tuple(sum(1<<action[j] for j in range(len(ports)) if mask&(1<<j)) for mask in range(1<<len(ports))))
    return ports,tuple(actions),tuple(tables)

@lru_cache(None)
def crossing_orbits(missing,nine_degree,other_degrees,rooted):
    ports,actions,tables=port_group(missing,nine_degree,rooted)
    b=tuple(nine_degree[v] for v in ports)
    seen=set();representatives=[];raw=0
    for X in q.cross_graphs(other_degrees,b):
        raw+=1;rows=[0]*len(other_degrees)
        for u,v in X:rows[u]|=1<<v
        code=tuple(rows)
        if code in seen:continue
        representatives.append(tuple(X))
        for table in tables:seen.add(tuple(table[mask] for mask in code))
    assert len(seen)==raw
    return tuple(representatives),raw,len(actions)

def crossing_data(nr,R,rd,A,ad):
    if nr==9:nine,nd,other,rooted=R,rd,ad,True
    else:nine,nd,other,rooted=A,ad,rd,False
    otherports=tuple(sorted((i for i,d in enumerate(other) if d),key=lambda i:(-other[i],i)))
    otherdegrees=tuple(other[i] for i in otherports)
    representatives,raw,order=crossing_orbits(tuple(nine),tuple(nd),otherdegrees,rooted)
    nineports,_,_=port_group(tuple(nine),tuple(nd),rooted)
    if nr==9:
        X=[[(nineports[v],otherports[u]+9) for u,v in edges] for edges in representatives]
    else:
        X=[[(otherports[u],nineports[v]+11) for u,v in edges] for edges in representatives]
    return np.array(X,dtype=np.int64),raw,order

def catalogs():
    free11=c.free_eleven(6);data={}
    for k in (2,4,6):
        for nr in (9,11):
            roots=list(q.rooted_missing(9,k,6) if nr==9 else c.rooted_eleven(k,6))
            free=list(free11 if nr==9 else q.free_missing(9,6))
            data[k,nr]=(roots,free)
    return data

def estimate(data):
    counts={}
    for (k,nr),(roots,free) in data.items():
        raw=0;tested=0
        for R,rd in roots:
            for A,ad in free:
                X,count,_=crossing_data(nr,R,rd,A,ad)
                raw+=count;tested+=len(X)
        counts[f'{k},{nr}']=dict(raw=raw,representatives=tested,rooted_shapes=len(roots),free_shapes=len(free))
        print('ORBIT_ESTIMATE',k,nr,counts[f'{k},{nr}'],flush=True)
    return counts

def run(data,estimated,batch=384):
    start=time.time();counts={};exact=[];fallback={};failed=[]
    for (k,nr),(roots,free) in data.items():
        target=q.target(20,k);threshold=(target.numerator*Q*Q-1)//target.denominator
        rootdata=[]
        for R,rd in roots:
            lr=shore(nr,R);parts=components(lr)
            if len(parts)==1:connected=True
            else:
                assert len(parts)==2 and parts[0]=={0} and len(parts[1])==nr-1
                connected=(rd[0]>0 and sum(rd[1:])>0)
            rootdata.append((tuple(R),lr,tuple(rd),connected))
        freedata=[]
        for A,ad in free:
            la=shore(20-nr,A);assert len(components(la))==1
            freedata.append((tuple(A),la,tuple(ad)))
        tested=0;covered=0;bad=0;badraw=0;worst=-1;fallback_count=0
        print('START_ORBIT_REPLAY',k,nr,'seconds',time.time()-start,flush=True)
        for R,lr,rd,connected in rootdata:
            for A,la,ad in freedata:
                X,raw,order=crossing_data(nr,R,rd,A,ad)
                if not connected:bad+=len(X);badraw+=raw;continue
                covered+=raw
                base=np.zeros((20,20),dtype=np.int64);base[:nr,:nr]=lr;base[nr:,nr:]=la
                for off in range(0,len(X),batch):
                    xs=X[off:off+batch];z=np.arange(len(xs));full=np.repeat(base[None,:,:],len(xs),axis=0)
                    assert xs.shape==(len(xs),6,2)
                    for t in range(6):
                        u=xs[:,t,0];v=xs[:,t,1]
                        full[z,u,u]+=1;full[z,v,v]+=1;full[z,u,v]-=1;full[z,v,u]-=1
                    score=scores(full,k)
                    for j in np.flatnonzero(score>threshold):
                        E=edges_from_lap(full[j]);assert q.connected(20,E)
                        signature=c.canonical(20,E,(1,)+(0,)*19)
                        if signature not in fallback:
                            value,j0=cross_exact(20,E);margin=target-value
                            record=dict(k=k,nr=nr,J0=str(j0),Jcross=str(value),margin=str(margin),edges=E)
                            fallback[signature]=record;exact.append(record)
                            print('EXACT_ORBIT_FALLBACK',k,nr,margin,flush=True)
                            if margin<=0:failed.append(record)
                        assert F(fallback[signature]['margin'])>0
                        fallback_count+=1
                    worst=max(worst,int(np.max(score)));tested+=len(score)
        key=f'{k},{nr}'
        assert tested+bad==estimated[key]['representatives']
        assert covered+badraw==estimated[key]['raw']
        counts[key]=dict(tested_representatives=tested,covered_assemblies=covered,disconnected_representatives=bad,disconnected_raw=badraw,rooted_shapes=len(roots),free_shapes=len(free),minimum_J0_gap=str(target-F(worst,Q*Q)) if tested else None,exact_fallback_assemblies=fallback_count)
        print('DONE_ORBIT_REPLAY',k,nr,counts[key],'seconds',time.time()-start,flush=True)
        (OUT_DIR/'cap20_cut6_unbalanced_results.json').write_text(json.dumps(dict(complete=False,K=6,counts=counts,cross_certificates=exact,failures=failed,seconds=time.time()-start),indent=2)+'\n')
    result=dict(complete=True,K=6,counts=counts,cross_certificates=exact,failures=failed,seconds=time.time()-start)
    (OUT_DIR/'cap20_cut6_unbalanced_results.json').write_text(json.dumps(result,indent=2)+'\n')
    assert not failed
    print('PASS_UNBALANCED6',sum(x['tested_representatives'] for x in counts.values()),'covering',sum(x['covered_assemblies'] for x in counts.values()),'seconds',time.time()-start,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--estimate-only',action='store_true');p.add_argument('--auto-limit',type=int,default=10000000);p.add_argument('--batch',type=int,default=384);a=p.parse_args()
    start=time.time();data=catalogs();counts=estimate(data)
    total=sum(x['representatives'] for x in counts.values())
    (OUT_DIR/'cap20_cut6_orbit_estimate.json').write_text(json.dumps(dict(counts=counts,total_representatives=total,seconds=time.time()-start),indent=2)+'\n')
    print('TOTAL_ORBIT_ESTIMATE',total,'seconds',time.time()-start,flush=True)
    if not a.estimate_only:
        assert total<=a.auto_limit,('Configured replay budget exceeded',total,a.auto_limit)
        run(data,counts,a.batch)
