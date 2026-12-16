"""Exact finite regression checks for the rank/triangle-compression proof.
No random arithmetic inference is used in the theorem. Python stdlib only.
"""
from fractions import Fraction
from itertools import combinations
from random import Random


def rank(mat, ncols):
    a = [list(map(Fraction, row)) for row in mat]
    r = 0
    for j in range(ncols):
        p = next((i for i in range(r, len(a)) if a[i][j]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        v = a[r][j]
        a[r] = [x / v for x in a[r]]
        for i in range(r+1, len(a)):
            v = a[i][j]
            if v:
                a[i] = [x-v*y for x,y in zip(a[i],a[r])]
        r += 1
    return r


def hall2(rows):
    return all(len(set().union(*map(set, s))) >= len(s)+2
               for i in range(1,len(rows)+1) for s in combinations(rows,i))


def rank_formula(rows, unknown):
    u = set(unknown)
    adj = {v: {i for i,row in enumerate(rows) if v in row} for v in u}
    near = set().union(*adj.values()) if adj else set()
    count = len(near)
    # Unknown isolated variables have no row and are irrelevant.
    todo = set(near)
    while todo:
        comp = {todo.pop()}
        vs = set()
        while True:
            newv = set().union(*(set(rows[i]) & u for i in comp))
            newc = set().union(*(adj[v] for v in newv))
            if newc == comp:
                vs = newv
                break
            comp = newc
        todo -= comp
        if all(len(adj[v])==3 for v in vs):
            count -= 1
    return count


def mat(rows, unknown):
    cols = {v: i for i,v in enumerate(unknown)}
    ans = []
    for row in rows:
        r=[0]*(2*len(cols))
        for c,v in enumerate(row):
            if v not in cols: continue
            i=2*cols[v]
            if c==0: r[i]+=1
            elif c==1: r[i+1]+=1
            else: r[i]-=1; r[i+1]-=1
        ans.append(r)
    return ans


def twin(rows):
    vs=set().union(*map(set, rows)) if rows else set()
    adj={v:tuple(i for i,row in enumerate(rows) if v in row) for v in vs}
    return next(((u,v,adj[u]) for u,v in combinations(sorted(vs),2)
                 if len(adj[u])==3 and adj[u]==adj[v]), None)


def compress(rows):
    u,v,js=twin(rows)
    out=[None]*3
    for j in js:
        for c,w in enumerate(rows[j]):
            if w not in (u,v):
                assert out[c] is None
                out[c]=w
    assert None not in out and len(set(out))==3
    return [row for i,row in enumerate(rows) if i not in js]+[tuple(out)]


def forcing(rows, l, seeds):
    """Use arbitrary seed order and immediate closure; no triple twins."""
    known=set()
    h=0; f=0
    for seed in seeds:
        if seed in known: continue
        before=set(known)
        assert all(len(set(row)-known)!=1 for row in rows)
        known.add(seed)
        forced=0
        while True:
            row=next((set(row)-known for row in rows if len(set(row)-known)==1),None)
            if row is None: break
            known.update(row); forced+=1
        done=[row for row in rows if set(row)<=known and not set(row)<=before]
        assert all(len(set(row)-before)>=2 for row in done)
        assert 2*len(done)<=3*(forced+1)
        assert len(done)<=2*forced
        h+=len(done); f+=forced
    assert len(known)==l and h==len(rows) and h<=2*f


def matching_exists(rows,U):
    mt={}
    def dfs(i,seen):
        for v in rows[i]:
            if v not in U or v in seen: continue
            seen.add(v)
            if v not in mt or dfs(mt[v],seen):
                mt[v]=i; return True
        return False
    return all(dfs(i,set()) for i in range(len(rows)))


def run():
    rng=Random(2104100)
    rank_tests=hall_tests=force_tests=compression_tests=0
    # An explicit twin triple; Hall-2 and literal color incidences are exact.
    example=[(0,1,2),(3,0,1),(1,4,0)]
    assert hall2(example)
    assert compress(example)==[(3,4,2)]
    compression_tests+=1
    for _ in range(3500):
        l=rng.randrange(3,10)
        h=rng.randrange(1,l+1)
        # Each column is injective, so each variable appears at most once per color.
        rows=list(zip(*(rng.sample(range(l),h) for _ in range(3))))
        if any(len(set(row))!=3 for row in rows): continue
        for _ in range(4):
            U=sorted(rng.sample(range(l),rng.randrange(l+1)))
            assert rank(mat(rows,U),2*len(U))==rank_formula(rows,U)
            rank_tests+=1
        if not hall2(rows): continue
        if h<=l-2:
            U=set(next(u for u in combinations(range(l),h) if matching_exists(rows,set(u))))
            for k in range(len(U)+1):
                for W in combinations(sorted(U),k):
                    assert rank_formula(rows,W)>=len(W)
                    hall_tests+=1
        while twin(rows):
            rows=compress(rows)
            assert hall2(rows)
            assert all(len({row[c] for row in rows})==len(rows) for c in range(3))
            compression_tests+=1
        for _ in range(4):
            seeds=rng.sample(range(l),l)
            forcing(rows,l,seeds)
            force_tests+=1
    print(f'rank={rank_tests} Hall_subsets={hall_tests} forcing={force_tests} compressions={compression_tests}')


if __name__=='__main__': run()


def local_blocks():
    """Exhaust all properly colored local blocks of 2--4 variables.
    -1 denotes a coordinate already known before the seed block.
    Test each possible root; no assumptions on outside label values.
    """
    from itertools import permutations
    total=discounted=0
    for b in (2,3,4):
        rows=[]
        for p in (2,3):
            for colors in combinations(range(3),p):
                for vs in permutations(range(b),p):
                    row=[-1]*3
                    for c,v in zip(colors,vs): row[c]=v
                    mask=sum(1<<(3*v+c) for c,v in enumerate(row) if v>=0)
                    u=sum(1<<v for v in vs)
                    rows.append((mask,u))
        def visit(start,used,rs):
            nonlocal total,discounted
            h=len(rs); f=b-1
            if h>=f:
                adj=[tuple(i for i,(_,u) in enumerate(rs) if u>>v&1) for v in range(b)]
                if not any(len(adj[u])==3 and adj[u]==adj[v] for u,v in combinations(range(b),2)):
                    pairs=[u for _,u in rs if u.bit_count()==2]
                    for v in range(b):
                        known=1<<v
                        while True:
                            new=known
                            for _,u in rs:
                                if (u&~known).bit_count()==1: new|=u
                            if new==known: break
                            known=new
                        if known!=(1<<b)-1: continue
                        total+=1
                        d=h-f
                        required=(b==2 and d>=1) or (b==3 and d>=1) or (b==4 and d>=2)
                        comp=1<<v
                        while True:
                            new=comp
                            for u in pairs:
                                if u&comp: new|=u
                            if new==comp: break
                            comp=new
                        pcomp=sum((u&~comp)==0 for u in pairs)
                        assert 2*h<=3*b and h<=2*f
                        if required:
                            assert comp==(1<<b)-1 or pcomp>=comp.bit_count()
                            discounted+=1
                        else:
                            assert d<=f-1
            for i in range(start,len(rows)):
                mask,u=rows[i]
                if mask&used==0: visit(i+1,used|mask,rs+[rows[i]])
        visit(0,0,[])
    print(f'local rooted blocks={total}; required discounts={discounted}')


if __name__=='__main__': local_blocks()
