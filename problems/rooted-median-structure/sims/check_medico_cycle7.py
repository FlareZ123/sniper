"""Exhaustive normalized Boolean families through dimension 4 (Python 3)."""
from itertools import combinations

def isometric(F,d):
    for a in F:
        q=[a]; dist={a:0}
        for x in q:
            for i in range(d):
                y=x^(1<<i)
                if y in F and y not in dist:
                    dist[y]=dist[x]+1; q.append(y)
        if len(dist)!=len(F) or any(t!=(a^b).bit_count() for b,t in dist.items()):
            return False
    return True

def interval(F,a,b):
    return {x for x in F if (x^a)&~(a^b)==0}

def components(F,a,b,d):
    todo={1<<i for i in range(d) if (a^b)>>i&1 and a^(1<<i) in F}
    out=[]
    while todo:
        q=[todo.pop()]
        for i in q:
            new={j for j in todo if a^i^j in F}
            todo-=new; q.extend(new)
        out.append(set(q))
    return out

def cycles(F,d):
    out=[]
    for a,b in combinations(F,2):
        H=interval(F,a,b)
        if len(H)>=6 and all(sum(x^(1<<i) in H for i in range(d))==2 for x in H):
            out.append(H)
    return out

def punctures(F,d):
    out=[]
    for J in combinations(range(d),3):
        mask=sum(1<<i for i in J)
        for outside in {x&~mask for x in F}:
            missing=[x for x in range(1<<d) if x&~mask==outside and x not in F]
            if len(missing)==1:
                out.append((mask,missing[0]))
    return out

def medico(F,r):
    return all((r&x)|(r&y)|(x&y) in F for x in F for y in F)

for d in range(1,5):
    ni=nl=nr=nbad=0
    for mask in range(1,1<<(1<<d),2):
        F={x for x in range(1<<d) if mask>>x&1}
        if not isometric(F,d): continue
        ni+=1
        C=cycles(F,d); P=punctures(F,d)
        roots={r for r in F if medico(F,r)}
        if roots: nr+=1
        bad=False
        for a in F:
            for b in F:
                L=components(F,a,b,d)
                if len(L)<=1: continue
                bad=True; nbad+=1
                H=interval(F,a,b)
                assert any(a in K and K<=H and sum(bool({a^x for x in K}&L0) for L0 in L)>=2 for K in C), (F,a,b,L)
        assert bad==bool(C), F
        if not bad: nl+=1
        pred=set() if C else {r for r in F if all(((r^z)&m).bit_count()>=2 for m,z in P)}
        assert roots==pred, (F,roots,pred)
        # Every nonroot has a local obstruction containing the terminal of a principal interval.
        for r in F-roots:
            ok=False
            for v in F:
                H=interval(F,r,v)
                if any(v in K and K<=H for K in C): ok=True; break
                for m,z in P:
                    K={x for x in F if x&~m==z&~m}
                    if v in K and K<=H and ((r^z)&m).bit_count()<2:
                        ok=True; break
                if ok: break
            assert ok, (F,r)
    print(d,ni,nl,nr,nbad,flush=True)
