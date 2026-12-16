#!/usr/bin/env python3
from endpoint_roots30 import *
from collections import defaultdict
from itertools import combinations_with_replacement

def class_ep(q):return [tuple(S[s][i] for i in (0,4)) for s in VS[q]]
def endpoint_completions(qq,pp,known):
    g=defaultdict(list)
    for q,p in zip(qq,pp):
        for a,b in class_ep(q):g[a].append((b,p));g[b].append((a,p))
    z=dict(known)
    def dfs():
        v=next((v for v in g if v not in z),None)
        if v is None:
            if all(tuple(sorted((z[u],z[v])))==p for u in g for v,p in g[u]):yield dict(z)
            return
        for c in range(3):
            add={v:c};todo=[v];ok=True
            while todo and ok:
                u=todo.pop();a=add[u]
                for w,p in g[u]:
                    if a not in p:ok=False;break
                    b=p[1] if a==p[0] else p[0]
                    if w in z and z[w]!=b or w in add and add[w]!=b:ok=False;break
                    if w not in z and w not in add:add[w]=b;todo.append(w)
            if ok:
                z.update(add);yield from dfs()
                for u in add:del z[u]
    yield from dfs()

def anchored(rep,limit=None):
    a,b=[i for i in range(60) if masks[rep]>>i&1];qq=[Q[a],Q[b]];vv,cc,raw=cubes(a,b); ss=VS[qq[0]]+VS[qq[1]];ps=pairs(qq[0])+pairs(qq[1]);conf=[(i,j) for i,j in combinations(range(12),2) if set(S[ss[i]])&set(S[ss[j]])];out=[];counts=[];ep=sorted(set(v for q in qq for p in class_ep(q) for v in p));front=sorted(set(vv+qq+ep)); fi={v:i for i,v in enumerate(front)};stabilizer=[x for x in acts if {x[q] for q in qq}==set(qq)];maps=[[fi[x[v]] for v in front] for x in stabilizer]
    assert all(set(m)==set(range(len(front))) for m in maps)
    print('rep',rep,'front',len(front),'endpoint variables',len(ep),'stabilizer',len(maps),flush=True)
    for k,w in enumerate(cc):
        if limit is not None and k not in limit:continue
        fixed=dict(zip(vv,w));hists=[tuple(sum(fixed[x]==c for x in p) for c in range(3)) for p in ps];valid=0;epvalid=0;precan=0;confvalid=0;cu=[]
        for u,v in product(range(3),repeat=2):
            if qq[0] in fixed and fixed[qq[0]]!=u or qq[1] in fixed and fixed[qq[1]]!=v:continue
            known=fixed|{qq[0]:u,qq[1]:v}
            for e,f in product(list(combinations_with_replacement(range(3),2)),repeat=2):
                d=[tuple(int(c==u)+sum(i==c for i in e) for c in range(3)),tuple(int(c==v)+sum(i==c for i in f) for c in range(3))]
                hh=[h5[tuple(x+y for x,y in zip(d[j//6],hists[j]))] for j in range(12)]
                if any(hh[i]==hh[j] for i,j in conf):continue
                valid+=1
                for z in endpoint_completions(qq,[e,f],known):
                    epvalid+=1; t=tuple(z[v] for v in front)
                    # Reject any forced collision among all seats wholly colored by the anchor.
                    fully={s:h5[tuple(sum(z[v]==c for v in S[s]) for c in range(3))] for s in range(120) if all(v in z for v in S[s])}
                    if any(fully[a]==fully[b] and set(S[a])&set(S[b]) for a,b in combinations(fully,2)):continue
                    # Other classes cannot be forced constant already.
                    bad=False
                    for q in Q:
                        if q in qq:continue
                        epairs=class_ep(q)
                        if all(a in z and b in z for a,b in epairs) and len({tuple(sorted((z[a],z[b]))) for a,b in epairs})==1:bad=True;break
                    if bad:continue
                    confvalid+=1
                    # Keep canonical anchor assignment under cube-preserving group, not whole group
                    # (whole group could map to a different residual cube).
                    idx=[fi[v] for v in vv];canon=True
                    for m in maps:
                        for c in COL:
                            if any(c[t[m[i]]]!=t[i] for i in idx):continue
                            if tuple(c[t[j]] for j in m)<t:canon=False;break
                        if not canon:break
                    if not canon:continue
                    cu.append(t);out.append((k,list(zip(front,t)),list(zip(ss,hh))))
        assert len(set(cu))==len(cu),(rep,k,len(cu),len(set(cu)))
        print('cube',k,'valid base splits',valid,'ep assignments',epvalid,'forced-valid',confvalid,'canonical',len(cu),flush=True);counts.append((k,valid,epvalid,confvalid,len(cu)))
    return out,counts
if __name__=='__main__':
    import sys
    from itertools import combinations_with_replacement
    for rep in map(int,sys.argv[1:]):
        rr,cc=anchored(rep);print('TOTAL',rep,len(rr),flush=True)
        with open(f'anchored{rep}.txt','w') as f:
            for k,x,y in rr:f.write(' '.join(map(str,[k,0,0,len(x)]+[z for p in x for z in p]+[z for p in y for z in p]))+'\n')
