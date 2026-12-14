#!/usr/bin/env python3
"""Exact standard-library replay of Agent147 eight-site partial certificates.
The graph-theoretic premises are proved in the accompanying manuscripts.
No numerical solver, floating arithmetic, or unverified LP verdict is used.
"""
import itertools as I
import gzip, json, pathlib, sys
from collections import Counter
from functools import lru_cache

N=8
CMIN=18
RED=tuple(range(N))
def edge(a,b):return tuple(sorted((a,b)))
def edges(word):return [edge(word[i],word[(i+1)%N]) for i in range(N)]
def canon(b):
    return min(seq[i:]+seq[:i] for s in (1,-1) for t in range(N)
               for z in (1,-1) for seq in [tuple((s*x+t)%N for x in b[::z])]
               for i in [seq.index(0)])
@lru_cache(None)
def paths(es,a,b):
    if a==b:return ((),)
    adj={i:[] for i in range(N)}
    for u,v in es:adj[u].append(v);adj[v].append(u)
    out=[]
    def dfs(x,seen,p):
        if x==b:out.append(tuple(p));return
        for y in adj[x]:
            if y not in seen:dfs(y,seen|{y},p+[edge(x,y)])
    dfs(a,{a},[])
    return tuple(out)

def data(b,cmin=18):
    re,be=edges(RED),edges(b); es=tuple(sorted(set(re+be)))
    m=len(es); ix={e:i for i,e in enumerate(es)}
    def vec(ls):
        c=Counter(ls);return tuple(c[e] for e in es)
    rv,bv=vec(re),vec(be); total=vec(re+be)
    sing=[e for e in es if total[ix[e]]==1]
    doub=[e for e in es if total[ix[e]]==2]
    unit={e:tuple(int(g==e) for g in es) for e in es}
    sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
    neg=lambda a:tuple(-x for x in a)
    base={(sub(rv,bv),0),(sub(bv,rv),0),(neg(rv),-cmin)}
    for e in es:
        if e in doub:base.add((sub(tuple(2*v for v in unit[e]),rv),0))
        a,d=e
        for p in paths(tuple(g for g in es if g!=e),a,d):
            base.add((sub(vec(p+(e,)),rv),0))
    wlo={e:(neg(unit[e]),-1) for e in es}
    wocc={e:(neg(unit[e]),-2) for e in es}
    whi={e:(unit[e],1) for e in es}
    allrows=base|set(wlo.values())|set(wocc.values())|set(whi.values())
    raw={}
    for e,f in I.combinations(es,2):
        av=tuple(g for g in es if total[ix[g]]>(e==g)+(f==g))
        a,b=e;c,d=f
        rr=set()
        for x,y,z,w in ((a,c,b,d),(a,d,b,c)):
            for p in paths(av,x,y):
                for q in paths(av,z,w):
                    rr.add((sub(vec(p+q+(e,f)),tuple(2*v for v in rv)),-2))
        raw[e,f]=rr;allrows|=rr
    rows=sorted(allrows);ridx={r:i for i,r in enumerate(rows)}
    ids=lambda rr:frozenset(ridx[r] for r in rr)
    return re,be,es,sing,doub,rows,ids(base),{e:ridx[r] for e,r in wlo.items()},{e:ridx[r] for e,r in wocc.items()},{e:ridx[r] for e,r in whi.items()},{k:ids(v) for k,v in raw.items()}

def extend_rows(record,re,be,es,sing,doub,rows):
    """Regenerate every extra row from finite data; never trust supplied rows."""
    wgap={};sg={};ss={};degree={};equality=[]
    if record.get('gap_r') is not None:
        assert record['gap_r']==1 and record.get('k',9)==9
        for e in es:
            row=(tuple(int(e==f) for f in es),-2)
            if row not in rows:rows.append(row)
            wgap[e]=rows.index(row)
    if record['kind'] not in ('site','advanced','positive','side'):return wgap,sg,ss,degree,equality
    assert wgap and record['k']==9
    rv=Counter(re);new=set()
    for v in range(N):
        for e in sing:
            a,b=e;av=tuple(g for g in es if g!=e);rs=set()
            for p in paths(av,a,v):
                for q in paths(av,b,v):
                    count=Counter(p+q+(e,))
                    rs.add((tuple(count[g]-2*rv[g] for g in es),-2))
            sg[v,e]=rs;new|=rs
    for v,w in I.combinations(range(N),2):
        rs=set()
        for p in paths(es,v,w):
            count=Counter(p);rs.add((tuple(count[g]-rv[g] for g in es),-1))
        ss[v,w]=rs;new|=rs
    for bits in I.product((0,1),repeat=len(sing)):
        groups=tuple(e for e,bit in zip(sing,bits) if bit)
        a=tuple(-int(e in groups) for e in es)
        for d in range(N):
            row=(a,d-9-len(groups));degree[groups,d]=row;new.add(row)
    rows.extend(sorted(new-set(rows)));ix={row:i for i,row in enumerate(rows)}
    sg={key:frozenset(ix[row] for row in rs) for key,rs in sg.items()}
    ss={key:frozenset(ix[row] for row in rs) for key,rs in ss.items()}
    degree={key:ix[row] for key,row in degree.items()}
    if record['kind'] in ('advanced','positive','side'):
        cycles=set();new=set();records=[]
        for e in es:
            for p in paths(tuple(g for g in es if g!=e),*e):
                if len(p)>=2:cycles.add(tuple(sorted(p+(e,))))
        for cy in sorted(cycles):
            cv=Counter(cy);sites={v for e in cy for v in e}
            strict=(tuple(cv[e]-rv[e] for e in es),-1);sides=[]
            for color in (re,be):
                selected=tuple(e for e in cy if e in sing and e in color)
                count=(tuple(-int(e in selected) for e in es),len(sites)-N-len(selected))
                sides.append(count);new.add(count)
            new.add(strict);records.append((cy,strict,*sides))
        rows.extend(sorted(new-set(rows)));ix={row:i for i,row in enumerate(rows)}
        equality=[(cy,ix[s],ix[c],ix[p]) for cy,s,c,p in records]
    return wgap,sg,ss,degree,equality

def fragment_rows(record,re,be,es,sing,rows):
    pairs={};sites={};tails={};sides={}
    if record['kind'] not in ('positive','side'):return pairs,sites,tails,sides
    rv=Counter(re);mult=Counter(re+be);new=set()
    def pathrows(av,starts,ends,rhs):
        rs=set()
        for a,b in I.product(starts,ends):
            for p in paths(av,a,b):
                cv=Counter(p);rs.add((tuple(cv[e]-rv[e] for e in es),rhs))
        return rs
    for e,f in I.combinations(es,2):
        av=tuple(g for g in es if mult[g]>(g==e)+(g==f))
        rs=pathrows(av,e,f,-3);pairs[e,f]=rs;new|=rs
    for v in range(N):
        for e in sing:
            av=tuple(g for g in es if g!=e)
            rs=pathrows(av,e,(v,),-2);sites[v,e]=rs;new|=rs
    for fe in re:
        for g in es:
            if g==fe:continue
            av=tuple(e for e in es if mult[e]>(e==fe)+(e==g))
            for a in fe:
                rs=pathrows(av,(a,),g,-3)
                for p in paths(av,a,g[0]):
                    for q in paths(av,a,g[1]):
                        cv=Counter(p+q+(g,))
                        rs.add((tuple(cv[e]-2*rv[e] for e in es),-4))
                tails[fe,g,a]=rs;new|=rs
    # All masked paths are a subset of these full-pair paths, so they add no
    # new row to this deterministic union.
    rows.extend(sorted(new-set(rows)));ix={row:i for i,row in enumerate(rows)}
    pairs={key:frozenset(ix[row] for row in rs) for key,rs in pairs.items()}
    sites={key:frozenset(ix[row] for row in rs) for key,rs in sites.items()}
    tails={key:frozenset(ix[row] for row in rs) for key,rs in tails.items()}
    if record['kind']=='side':
        new=set()
        for e,f in I.permutations(es,2):
            av=tuple(g for g in es if mult[g]>(g==e)+(g==f));rs=set()
            for a in e:
                for p in paths(av,a,f[0]):
                    for q in paths(av,a,f[1]):
                        cv=Counter(p+q+(f,))
                        rs.add((tuple(cv[g]-2*rv[g] for g in es),-4))
            sides[e,f]=rs;new|=rs
        rows.extend(sorted(new-set(rows)));ix={row:i for i,row in enumerate(rows)}
        sides={key:frozenset(ix[row] for row in rs) for key,rs in sides.items()}
    return pairs,sites,tails,sides

def ham(es):
    assert len(es)==N and len(set(es))==N
    assert all(sum(v in e for e in es)==2 for v in range(N))
    seen={0}
    for _ in range(N):
        for e in es:
            if set(e)&seen:seen|=set(e)
    return seen==set(range(N))

def validate_partition(P,re,be,sing,doub):
    assert set(P)=={"parts","bad_pairs"}
    parts=[[[tuple(e) for e in side] for side in p] for p in P["parts"]]
    assert all(len(p)==2 and all(side for side in p) for p in parts)
    assert Counter(e for p in parts for e in p[0])==Counter(e for e in sing if e in re)
    assert Counter(e for p in parts for e in p[1])==Counter(e for e in sing if e in be)
    for bits in I.product((0,1),repeat=len(parts)):
        assert ham(tuple(doub)+tuple(e for p,bit in zip(parts,bits) for e in p[bit]))
    bad=sorted({(e,f) for p in parts for e in p[0] for f in p[1] if not set(e)&set(f)})
    assert bad==[(tuple(e),tuple(f)) for e,f in P["bad_pairs"]]
    return parts,bad

def mask_cases(P,re,be,es,sing,doub,rows):
    parts,bad=validate_partition(P,re,be,sing,doub)
    ridx={r:i for i,r in enumerate(rows)};rv=Counter(re);cases=[]
    for selected,part in enumerate(parts):
        for e in part[0]:
            for f in part[1]:
                if set(e)&set(f):continue
                for bits in I.product((0,1),repeat=len(parts)-1):
                    av=set(doub)|set(part[0])|set(part[1]);bb=iter(bits)
                    for j,p in enumerate(parts):
                        if j!=selected:av.update(p[next(bb)])
                    av-={e,f};av=tuple(sorted(av));r=set()
                    a,b=e;c,d=f
                    for x,y,z,w in ((a,c,b,d),(a,d,b,c)):
                        for p in paths(av,x,y):
                            for q in paths(av,z,w):
                                count=Counter(p+q+(e,f))
                                row=(tuple(count[g]-2*rv[g] for g in es),-2)
                                assert row in ridx
                                r.add(ridx[row])
                    cases.append((e,f,frozenset(r)))
    return cases

def extended_mask_cases(P,re,be,es,sing,doub,rows,fragment=False,side=False):
    original=mask_cases(P,re,be,es,sing,doub,rows)
    if not fragment:return [(e,f,r,frozenset(),{}) for e,f,r in original]
    parts,_=validate_partition(P,re,be,sing,doub);rv=Counter(re);ix={row:i for i,row in enumerate(rows)}
    out=[];ci=0
    for selected,part in enumerate(parts):
        for e in part[0]:
            for f in part[1]:
                if set(e)&set(f):continue
                for bits in I.product((0,1),repeat=len(parts)-1):
                    av=set(doub)|set(part[0])|set(part[1]);bb=iter(bits)
                    for j,p in enumerate(parts):
                        if j!=selected:av.update(p[next(bb)])
                    av=tuple(sorted(av-{e,f}));individual=set();source={}
                    for a,b in I.product(e,f):
                        for p in paths(av,a,b):
                            cv=Counter(p);row=(tuple(cv[g]-rv[g] for g in es),-3)
                            individual.add(ix[row])
                    if side:
                        for g,h in ((e,f),(f,e)):
                            rs=set()
                            for a in g:
                                for p in paths(av,a,h[0]):
                                    for q in paths(av,a,h[1]):
                                        cv=Counter(p+q+(h,));row=(tuple(cv[z]-2*rv[z] for z in es),-4)
                                        rs.add(ix[row])
                            source[g]=frozenset(rs)
                    oe,of,r=original[ci];assert (oe,of)==(e,f);ci+=1
                    out.append((e,f,r,frozenset(individual),source))
    assert ci==len(original)
    return out

def verify_record(record):
    word=tuple(record["word"])
    assert sorted(word)==list(range(N)) and canon(word)==word
    cmin=record.get('cmin',18);assert cmin in (18,20)
    re,be,es,sing,doub,rows,base,wlo,wocc,whi,raw=data(word,cmin)
    if record["status"]=="switch":
        _,bad=validate_partition(record["partition"],re,be,sing,doub)
        assert not bad
        return {"full":1,"F":8,"certificates":0,"uses":0,"nodes":0,"switch":1}
    wgap,sg,ss,degree,equality=extend_rows(record,re,be,es,sing,doub,rows)
    individual_pairs,individual_sites,tail_rows,source_sides=fragment_rows(record,re,be,es,sing,rows)
    certs=record["certificates"];supports=[]
    for cert in certs:
        assert cert and len({i for i,v in cert})==len(cert)
        assert all(type(i)==type(v)==int and 0<=i<len(rows) and v>0 for i,v in cert)
        assert all(sum(rows[i][0][j]*v for i,v in cert)==0 for j in range(len(es)))
        assert sum(rows[i][1]*v for i,v in cert)<0
        supports.append(frozenset(i for i,v in cert))
    uses=0;nodes=0
    def reject(k,rr):
        nonlocal uses
        assert type(k)==int and 0<=k<len(supports) and supports[k]<=rr
        uses+=1
    proven=[]
    for proof in record["proofs"]:
        fe=tuple(proof["F"]);assert fe in re and fe not in proven;proven.append(fe)
        root=base|{wlo[e] for e in es if e!=fe or e in doub}
        def adj(e,f):
            r=set(raw[tuple(sorted((e,f)))])
            if e!=fe or e in doub:r.add(wocc[e])
            if f!=fe or f in doub:r.add(wocc[f])
            if individual_pairs and fe not in (e,f):r.update(individual_pairs[tuple(sorted((e,f)))])
            if source_sides:
                if e!=fe:r.update(source_sides[e,f])
                if f!=fe:r.update(source_sides[f,e])
            return frozenset(r)
        if record["kind"]=="masked":
            cases=extended_mask_cases(proof["partition"],re,be,es,sing,doub,rows)
            assert len(cases)==len(proof["certificates"])
            for (e,f,r,_,__),cert in zip(cases,proof["certificates"]):
                rr=root|r|{wocc[g] for g in (e,f) if g!=fe}
                reject(cert,rr)
            continue
        assert record["kind"] in ("deep","site","advanced","positive","side")
        allcases=[extended_mask_cases(P,re,be,es,sing,doub,rows,bool(individual_pairs),bool(source_sides)) for P in record["parts"]]
        def walk(p,rr,dd,forced,f_empty=False):
            nonlocal nodes
            nodes+=1
            assert isinstance(p,list) and p
            tag=p[0]
            if tag=="F":
                assert len(p)==2
                reject(p[1],rr)
            elif tag=="M":
                assert len(p)==3 and type(p[1])==int and 0<=p[1]<len(allcases)
                cases=allcases[p[1]]
                assert len(p[2])==len(cases)
                for (e,f,r,individual,source),child in zip(cases,p[2]):
                    r2=rr|r|{wocc[g] for g in (e,f) if g!=fe}
                    if fe not in (e,f):r2|=individual
                    for g,rs in source.items():
                        if g!=fe:r2|=rs
                    walk(child,r2,dd,forced|{e,f},f_empty)
            elif tag=="D":
                assert len(p)==4 and type(p[1])==int and 0<=p[1]<len(doub)
                d=doub[p[1]];assert d in dd
                remaining=dd-{d}
                walk(p[2],rr|{whi[d]},remaining,forced,f_empty)
                pairs=[(s,t) for s,t in I.combinations_with_replacement(sing,2) if s!=t or s==fe]
                assert len(p[3])==len(pairs)
                for (s,t),child in zip(pairs,p[3]):
                    walk(child,rr|adj(d,s)|adj(d,t),remaining,forced|{s,t},f_empty)
            elif tag=="O":
                assert len(p)==2 and not dd
                pairs=[(s,t) for s in sing if s in re for t in sing if t in be]
                assert len(p[1])==len(pairs)
                for (s,t),child in zip(pairs,p[1]):
                    walk(child,rr|adj(s,t),dd,forced|{s,t},f_empty)
            elif tag in ("C","X"):
                assert not dd and len(p)==(4 if tag=="C" else 3)
                assert p[1] and len(set(p[1]))==len(p[1])
                assert all(type(j)==int and 0<=j<len(sing) for j in p[1])
                comp={sing[j] for j in p[1]}
                assert comp&forced
                cut=[(e,f) for e,f in I.combinations(sing,2) if (e in comp)!=(f in comp)]
                assert len(p[2])==len(cut)
                for (e,f),cert in zip(cut,p[2]):reject(cert,rr|adj(e,f))
                if tag=="X":assert forced-comp
                else:
                    assert forced<=comp
                    r2=rr|{whi[e] for e in sing if e not in comp}
                    empty=f_empty or (fe in sing and fe not in comp)
                    if wgap and fe in sing and fe not in comp:
                        r2|={wgap[fe]}
                        if record.get('empty_f_endpoint_rows'):
                            r2|={whi[e] for e in be if set(e)&set(fe)}
                    walk(p[3],r2,dd,forced,empty)
            elif tag=='G':
                assert len(p)==6 and sg and type(p[1])==int and 0<=p[1]<N
                v=p[1];badss=p[2];badsg=p[3]
                assert len({w for w,_ in badss})==len(badss)
                assert len({j for j,_ in badsg})==len(badsg)
                for w,cert in badss:
                    assert type(w)==int and 0<=w<N and w!=v
                    reject(cert,rr|ss[tuple(sorted((v,w)))])
                for j,cert in badsg:
                    assert type(j)==int and 0<=j<len(sing)
                    e=sing[j];r=sg[v,e]
                    if e!=fe:
                        r=r|{wocc[e]}
                        if individual_sites:r|=individual_sites[v,e]
                    reject(cert,rr|r)
                assert type(p[4])==bool and p[4]==(f_empty and fe in sing)
                denied={j for j,_ in badsg}
                allowed=tuple(e for j,e in enumerate(sing) if j not in denied and not (e==fe and p[4]))
                assert fe not in allowed
                row=degree[allowed,N-1-len(badss)]
                walk(p[5],rr|{row},dd,forced,f_empty)
            elif tag=='H':
                assert record['kind']=='advanced' and len(p)==2 and len(p[1])==len(es)
                emptyrows={wgap[fe]}
                if record.get('empty_f_endpoint_rows'):
                    emptyrows|={whi[e] for e in be if set(e)&set(fe)}
                walk(p[1][0],rr|emptyrows,dd,forced,True)
                others=[g for g in es if g!=fe]
                for g,child in zip(others,p[1][1:]):
                    r2=rr|raw[tuple(sorted((fe,g)))]|{wocc[g]}
                    f2=forced|({fe} if fe in sing else set())|({g} if g in sing else set())
                    walk(child,r2,dd,f2,f_empty)
            elif tag=='T':
                assert record['kind'] in ('advanced','positive','side') and len(p)==5
                assert type(p[1])==int and 0<=p[1]<len(equality)
                cy,strict,crow,prow=equality[p[1]]
                if p[2]=='C':assert fe not in cy or fe in doub;row=crow
                else:assert p[2]=='P' and fe in cy;row=prow
                walk(p[3],rr|{strict},dd,forced,f_empty)
                walk(p[4],rr|{row},dd,forced,f_empty)
            elif tag=='J':
                assert record['kind'] in ('positive','side') and len(p)==2 and len(p[1])==1+2*(len(es)-1)
                emptyrows={wgap[fe]}|{whi[e] for e in be if set(e)&set(fe)}
                walk(p[1][0],rr|emptyrows,dd,forced,True)
                branches=[(g,a) for g in es if g!=fe for a in fe]
                for (g,a),child in zip(branches,p[1][1:]):
                    r2=rr|raw[tuple(sorted((fe,g)))]|{wocc[g]}|tail_rows[fe,g,a]
                    if source_sides:r2|=source_sides[g,fe]
                    f2=forced|({fe} if fe in sing else set())|({g} if g in sing else set())
                    walk(child,r2,dd,f2,f_empty)
            else:raise AssertionError(("Unknown proof tag",tag))
        walk(proof["proof"],root,set(doub),set())
    missing={tuple(e) for e in record.get("unresolved_F",[])}
    assert len(missing)==len(record.get("unresolved_F",[]))
    assert set(proven).isdisjoint(missing) and set(proven)|missing==set(re)
    assert (record["status"]=="excluded")==not_missing(missing)
    return {"full":int(not missing),"F":len(proven),"certificates":len(certs),
            "uses":uses,"nodes":nodes,"switch":0}

def not_missing(missing):return not missing

def main():
    global N,RED,CMIN
    path=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path(__file__).with_name("eight_site_certificates147.json.gz")
    with gzip.open(path,"rt") as stream:packet=json.load(stream)
    assert packet["version"] in (1,2) and packet["sites"]==8
    normalized=[(0,)+tail for tail in I.permutations(range(1,N)) if tail[0]<tail[-1]]
    orbits={canon(word) for word in normalized}
    assert len(normalized)==2520 and len(orbits)==202
    records=packet["records"]
    assert len(records)==202 and {tuple(r["word"]) for r in records}==orbits
    totals=Counter()
    for r in records:
        totals.update(verify_record(r));paths.cache_clear()
    assert totals["switch"]==10
    if packet['version']==1:assert totals['full']==198
    print(json.dumps({"status":"PASS","normalized_orders":2520,"orbits":202,
                      "totals":dict(totals),"remaining_orbits":
                      ["".join(map(str,r["word"])) for r in records if r["status"]=="unresolved"]},sort_keys=True))
if __name__=="__main__":main()

