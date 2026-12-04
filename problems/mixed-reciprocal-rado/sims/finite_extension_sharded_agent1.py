#!/usr/bin/env python3
"""Disjoint least-red b shards for Agent54's finite-extension proof.
Run 50:4:37, 50:38:40, 50:41:43, 50:44:46, 50:47:47,
50:48:48, 50:49:49, 50:50:50. Each shard prints a JSON certificate.
Merge raw unresolved branches against all lower repairs; no shard alone claims a row.
"""
import json,sys,time
import agent54_finite_extension as ext
import finite_extension_mitm_agent54 as mitm
b=ext.b
f=ext.f

def shard(ell,first,last):
    assert ell>=3 and 3<=first<=last<=ell
    start=time.monotonic()
    bands=b.bands(ell,b.maxima(ell))
    print("BANDS",ell,bands,flush=True)
    total=left=0;bad=[];repairs={};extensions=[];covered=[]
    for bb in range(first,last+1):
        ss=None
        for lo,hi,a in bands:
            if hi is None or bb<=a:continue
            if ss is None:ss=f.fullseeds(ell,bb)
            total+=hi-lo+1
            aps,num,_=b.symbolic(ell,a,bb,lo,hi,ss)
            covered.append((lo,hi,a,bb,num))
            print("BRANCH",ell,a,bb,lo,hi,num,flush=True)
            if num>100000:
                L=min(x[0] for x in aps);U=max(x[1] for x in aps)
                if ext.extension_cert(ell,a,bb,L,U):
                    extensions.append((L,U,a,bb,num));continue
                bad.append((L,U,a,bb,"extension failed"));continue
            left+=num
            for L,U,m in aps:
                for k in range(L,U+1,m):
                    ok,why=b.boundary(k,ell,a,bb)
                    if ok:continue
                    N=k*ell*a;Q=k*bb;g=max(x for x in ss if x<=N)-Q
                    if 0<g<=20 and g<=k:
                        ok,cert=f.gap_upper(k,ell,a,bb,g)
                        if ok:
                            print("GAP UPPER",k,ell,a,bb,g,cert,flush=True);continue
                        for G in b.semigaps(g):
                            ok,cert=b.repair(k,ell,bb,G)
                            if ok:
                                assert G in b.semigaps(max(G))
                                repairs[k]=max(repairs.get(k,a),bb)
                                print("LOWER REPAIR",k,ell,bb,G,cert,flush=True);break
                        if ok:continue
                    if ext.extension_cert(ell,a,bb,k,k):
                        extensions.append((k,k,a,bb,1));continue
                    bad.append((k,k,a,bb,why));print("UNRESOLVED",bad[-1],flush=True)
    print("SHARD_JSON",json.dumps(dict(ell=ell,first=first,last=last,bands=bands,branches=total,boundary=left,covered=covered,repairs=repairs,extensions=extensions,unresolved=bad,seconds=round(time.monotonic()-start,2)),default=str,separators=(",",":")),flush=True)

def merge(rows):
    assert rows
    ell=rows[0]["ell"];bands=rows[0]["bands"]
    assert all(x["ell"]==ell and x["bands"]==bands for x in rows)
    # b=3 cannot exceed a, since a>=3 for this row.
    assert min(a for _,_,a in bands)>=3
    assert sorted(bb for x in rows for bb in range(x["first"],x["last"]+1))==list(range(4,ell+1))
    expected={(lo,hi,a,bb) for lo,hi,a in bands if hi is not None for bb in range(a+1,ell+1)}
    seen=[tuple(q[:4]) for x in rows for q in x["covered"]]
    assert len(seen)==len(set(seen)) and set(seen)==expected
    total=sum(x["branches"] for x in rows)
    assert total==sum(hi-lo+1 for lo,hi,a,bb in expected)
    repairs={}
    for x in rows:
        for k,bv in x["repairs"].items():repairs[int(k)]=max(repairs.get(int(k),0),bv)
    bad=[q for x in rows for q in x["unresolved"] if q[0]!=q[1] or q[3]>repairs.get(q[0],q[2])]
    print("ROW",ell,"canonical",bands,"repairs",repairs,"extensions",[q for x in rows for q in x["extensions"]],"branches",total,"boundary",sum(x["boundary"] for x in rows),"unresolved",bad,flush=True)
    assert not bad
if __name__=="__main__":
    if sys.argv[1]=="merge":
        rows=[]
        for path in sys.argv[2:]:
            with open(path) as f:
                rows.extend(json.loads(line.split("SHARD_JSON ",1)[1]) for line in f if "SHARD_JSON " in line)
        merge(rows)
    else:
        shard(*map(int,sys.argv[1].split(":")))
