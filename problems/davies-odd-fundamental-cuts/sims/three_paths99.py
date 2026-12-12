"""Constructive replay for the three-boundary-path extension theorem.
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
    require(npaths <= 3 and len(preset) == 2*npaths)
    mate = {a:b for a,b in matching for a,b in ((a,b),(b,a))}
    require(len(mate) == 2*len(matching))
    for a,b in matching: require(set(edges[a]).isdisjoint(edges[b]))
    for a,b in ends: require(preset[a] != preset[b])
    for i in range(npaths):
        for j in range(i):
            if len(rows[i])==len(rows[j])==1 and mate.get(rows[i][0])==rows[j][0]:
                require({preset[v] for v in ends[i]} != {preset[v] for v in ends[j]})
    if npaths==3:
        for i in range(3):
            j,k=[x for x in range(3) if x!=i]
            if len(rows[i])==2 and len(rows[j])==len(rows[k])==1 and {mate.get(e) for e in rows[i]}=={rows[j][0],rows[k][0]}:
                require(bool({preset[v] for v in ends[j]} & {preset[v] for v in ends[k]}))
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
                ts=[x for x in vs if x in preset]
                require(len(ts)<=2)
                isbad=(len(es)==len(vs) and len(es)%2) or (len(ts)==2 and len(es)%2!=(enc[preset[ts[0]]][1]^enc[preset[ts[1]]][1]))
                if isbad:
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
        # Only the at most three boundary specials need ever move. Try every
        # adjacent shift and retain those that preserve unpartnered specials.
        original=chosen.copy(); movable=[i for i in range(npaths) if i in chosen]
        opts=[]
        for i in movable:
            j=rows[i].index(chosen[i]);opts.append(rows[i][max(0,j-1):j+2])
        for vals in product(*opts):
            chosen.update(zip(movable,vals));special=set(chosen.values())
            if any(mate.get(e) in special for e in special):continue
            c=pass_once()
            if c is not None:break
        require(c is not None);shifted=True
    return c,shifted


def canonical(n,prefix=()):
    if len(prefix)==n: yield prefix; return
    for j in range(min(3,max(prefix,default=-1)+1)+1):yield from canonical(n,prefix+(j,))

def graph(parts,npaths):
    ed=[];n=0;ends=[];rows=[]
    for i,m in enumerate(parts):
        r=[]
        for j in range(n,n+m-1):r.append(len(ed));ed.append((j,j+1))
        if i>=npaths:r.append(len(ed));ed.append((n+m-1,n))
        else:ends += [n,n+m-1]
        rows.append(r);n+=m
    return ed,ends,rows

def patterns(rows,npaths,mat):
    mate={a:b for a,b in mat for a,b in ((a,b),(b,a))}
    for p in canonical(2*npaths):
        pairs=[set(p[2*i:2*i+2]) for i in range(npaths)]
        if any(len(s)!=2 for s in pairs):continue
        if not any(all(len(s&split)==1 for s in pairs)for split in ({0,1},{0,2},{0,3})):continue
        if any(len(rows[i])==len(rows[j])==1 and mate.get(rows[i][0])==rows[j][0] and pairs[i]==pairs[j] for i in range(npaths) for j in range(i)):continue
        if npaths==3:
            bad=False
            for i in range(3):
                j,k=[x for x in range(3) if x!=i]
                if len(rows[i])==2 and len(rows[j])==len(rows[k])==1 and {mate.get(e) for e in rows[i]}=={rows[j][0],rows[k][0]} and not (pairs[j]&pairs[k]):bad=True
            if bad:continue
        yield p

def matchings(ed,ids):
    if not ids:yield [];return
    a,*rest=ids
    yield from matchings(ed,rest)
    for b in rest:
        if set(ed[a]).isdisjoint(ed[b]):
            for m in matchings(ed,[x for x in rest if x!=b]):yield [(a,b)]+m

def test(trials=12000):
    r=random.Random(938422);shifts=0;checks=0
    for _ in range(trials):
        parts=[r.randrange(2,12) for _ in range(3)]+[r.randrange(2,10) for _ in range(r.randrange(4))]
        ed,ends,rows=graph(parts,3)
        ids=list(range(len(ed)));r.shuffle(ids);mat=[]
        while ids:
            a=ids.pop();b=next((x for x in ids if set(ed[a]).isdisjoint(ed[x])),None)
            if b is not None and r.randrange(5):mat.append((a,b));ids.remove(b)
        pats=list(patterns(rows,3,mat));r.shuffle(pats)
        for p in pats[:4]:
            _,s=solve(parts,3,mat,dict(zip(ends,p)));shifts+=s;checks+=1
    exact=0
    for parts in product(range(2,5),repeat=3):
        ed,ends,rows=graph(parts,3)
        for m in matchings(ed,list(range(len(ed)))):
            for p in patterns(rows,3,m):
                _,s=solve(parts,3,m,dict(zip(ends,p)));shifts+=s;exact+=1
    print('PASS random',checks,'exhaustive short',exact,'shift cases',shifts)
if __name__=='__main__':test()
