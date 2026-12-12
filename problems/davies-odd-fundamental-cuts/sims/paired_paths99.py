"""Constructive replay for the paired-path local extension theorem.
H consists of paths/cycles; paired edges are disjoint, with no edge paired twice.
Use canonical lists of vertices per component. No external dependencies.
"""
from collections import defaultdict, deque
from itertools import product
import random


def require(ok):
    if not ok:
        raise AssertionError('local theorem invariant')


def solve(parts, npaths, matching, preset):
    edges, rows, ends, n = [], [], [], 0
    for i, size in enumerate(parts):
        seq = list(range(n, n+size)); n += size
        row = []
        for a,b in zip(seq,seq[1:]):
            row.append(len(edges)); edges.append((a,b))
        if i >= npaths:
            row.append(len(edges)); edges.append((seq[-1],seq[0]))
        else:
            ends.append((seq[0],seq[-1]))
        rows.append(row)
    require(npaths <= 2 and len(preset) == 2*npaths)
    mate = {a:b for a,b in matching for a,b in ((a,b),(b,a))}
    require(len(mate) == 2*len(matching))
    for a,b in matching: require(set(edges[a]).isdisjoint(edges[b]))
    for a,b in ends: require(preset[a] != preset[b])
    if npaths == 2: require({preset[v] for v in ends[0]} != {preset[v] for v in ends[1]})
    split = next((s for s in ({0,1},{0,2},{0,3}) if all((preset[a] in s)!=(preset[b] in s) for a,b in ends)),None)
    require(split is not None)
    pal = [sorted(split), sorted(set(range(4))-split)]
    enc = {c:(b,j) for b in range(2) for j,c in enumerate(pal[b])}
    # Hall matching: one special edge per even path or odd cycle, distinct slots.
    groups = [i for i,row in enumerate(rows) if len(row)%2 == (0 if i<npaths else 1)]
    owner, chosen = {}, {}
    def slot(e): return min(e,mate.get(e,e))
    def augment(i,seen):
        for e in rows[i]:
            k=slot(e)
            if k in seen: continue
            seen.add(k)
            if k not in owner or augment(owner[k],seen):
                owner[k]=i; chosen[i]=e; return True
        return False
    for i in groups: require(augment(i,set()))
    def pass_once():
        special = set(chosen.values()); first=[None]*n
        require(all(mate.get(e,-1) not in special for e in special))
        for i,row in enumerate(rows):
            v=edges[row[0]][0]; first[v]=enc[preset[v]][0] if i<npaths else 0
            for e in row:
                a,b=edges[e]; value=first[a]^(e not in special)
                if first[b] is not None: require(first[b]==value)
                first[b]=value
        require(all(first[v]==enc[c][0] for v,c in preset.items()))
        # M_b edges have endpoints, desired difference and optional-pair key.
        cons=[[],[]]
        for e in special:
            a,b=edges[e]; require(first[a]==first[b]); cons[first[a]].append((a,b,1,None))
        for p,(e,f) in enumerate(matching):
            if e in special or f in special: continue
            ae,af=sorted(edges[e],key=lambda v:first[v]),sorted(edges[f],key=lambda v:first[v])
            for b in (0,1): cons[b].append((ae[b],af[b],1,p))
        terminals=[[v for v in preset if first[v]==b] for b in (0,1)]
        for b in (0,1):
            if len(terminals[b])==2:
                a,c=terminals[b];cons[b].append((a,c,enc[preset[a]][1]^enc[preset[c]][1],None))
        bad=[]; incidence=[]; components=[]
        for b in (0,1):
            adj=defaultdict(list)
            for i,(a,c,d,p) in enumerate(cons[b]): adj[a].append((c,i));adj[c].append((a,i))
            require(all(len(l)<=2 for l in adj.values()))
            seen=set()
            for v in range(n):
                if first[v]!=b or v in seen:continue
                q=[v];seen.add(v);vs=[];es=set()
                for x in q:
                    vs.append(x)
                    for y,i in adj[x]:
                        es.add(i)
                        if y not in seen:seen.add(y);q.append(y)
                components.append((b,vs,es,adj))
                if len(es)==len(vs) and sum(cons[b][i][2] for i in es)%2:
                    opts=[cons[b][i][3] for i in es if cons[b][i][3] is not None]
                    require(bool(opts));bad.append(opts);incidence.append((b,vs,es))
        # Distinct representative selection for bad cycles.
        own, defect={},{}
        def aug(i,seen):
            for p in bad[i]:
                if p in seen:continue
                seen.add(p)
                if p not in own or aug(own[p],seen):own[p]=i;defect[i]=p;return True
            return False
        for i in range(len(bad)):
            if not aug(i,set()): return None
        flipped={(incidence[i][0],p) for i,p in defect.items()}
        second=[None]*n
        for b,vs,es,adj in components:
            v=next((v for v in vs if v in preset),vs[0]);second[v]=enc[preset[v]][1] if v in preset else 0
            q=[v]
            for x in q:
                for y,i in adj[x]:
                    _,_,d,p=cons[b][i]; val=second[x]^d^((b,p) in flipped)
                    if second[y] is None:second[y]=val;q.append(y)
                    else:require(second[y]==val)
        c=[pal[b][j] for b,j in zip(first,second)]
        require(all(c[v]==d for v,d in preset.items()))
        require(all(c[a]!=c[b] for a,b in edges))
        require(all({c[v] for v in edges[e]}!={c[v] for v in edges[f]} for e,f in matching))
        return c
    c=pass_once();shifted=False
    if c is None:
        # The proof identifies a ladder spanning both paths. Move any boundary
        # special to an adjacent cross edge. It has a cross mate on the other path.
        require(npaths==2)
        i=next((i for i in range(npaths) if i in chosen),None);require(i is not None)
        j=rows[i].index(chosen[i]); e=rows[i][j-1 if j else 1]
        require(mate.get(e) in rows[1-i]);require(mate[e] not in chosen.values())
        chosen[i]=e; shifted=True;c=pass_once();require(c is not None)
    return c,shifted


def test(trials=20000):
    r=random.Random(938421);shifts=0;checks=0
    for _ in range(trials):
        npaths=r.randrange(3);parts=[r.randrange(2,10) for _ in range(npaths)]
        parts += [r.randrange(2,10) for _ in range(r.randrange(6))]
        if not parts:parts=[2]
        ed=[];n=0;ends=[]
        for i,m in enumerate(parts):
            ed += [(j,j+1) for j in range(n,n+m-1)]
            if i>=npaths:ed.append((n+m-1,n))
            else:ends += [n,n+m-1]
            n+=m
        ids=list(range(len(ed)));r.shuffle(ids);mat=[]
        while ids:
            a=ids.pop();b=next((x for x in ids if set(ed[a]).isdisjoint(ed[x])),None)
            if b is not None and r.randrange(5):mat.append((a,b));ids.remove(b)
        pats=[()] if npaths==0 else [(0,1)] if npaths==1 else [(0,1,2,3),(0,1,0,2),(0,1,2,0),(0,1,1,2),(0,1,2,1)]
        for p in pats:
            _,s=solve(parts,npaths,mat,dict(zip(ends,p)));shifts+=s;checks+=1
    # Exhaust every edge pairing (including incomplete matchings) for short two-path systems.
    def matchings(ed,ids):
        if not ids:yield [];return
        a,*rest=ids
        yield from matchings(ed,rest)
        for b in rest:
            if set(ed[a]).isdisjoint(ed[b]):
                for m in matchings(ed,[x for x in rest if x!=b]):yield [(a,b)]+m
    exact=0
    for p,q in product(range(2,6),repeat=2):
        ed=[(i,i+1) for i in range(p-1)]+[(i,i+1) for i in range(p,p+q-1)]
        for m in matchings(ed,list(range(len(ed)))):
            for pat in [(0,1,2,3),(0,1,0,2),(0,1,2,0),(0,1,1,2),(0,1,2,1)]:
                _,s=solve([p,q],2,m,dict(zip([0,p-1,p,p+q-1],pat)));shifts+=s;exact+=1
    print('PASS random',checks,'exhaustive short',exact,'ladder shifts',shifts)
if __name__=='__main__':test()
