"""Exact finite certificate for incidence-12 cyclic closed cores.

Python 3 + SymPy. All pruning is by necessary conditions; all Smith
forms use exact integer arithmetic. See the accompanying manuscript.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
import sympy as sp
from sympy import ZZ
from sympy.matrices.normalforms import hermite_normal_form, smith_normal_form

def enumerate12():
    D=12
    T=list(combinations(range(D),3));index={t:i for i,t in enumerate(T)}
    E=list(combinations(range(D),2));ei={e:i for i,e in enumerate(E)}
    TE=[tuple(ei[e] for e in combinations(t,2)) for t in T]
    choices={}
    for n in range(3,D+1):
        choices[n,None]=[j for j,t in enumerate(T) if tuple(v for v in t if v>=n)==tuple(range(n,n+sum(v>=n for v in t)))]
        for e,(a,b) in enumerate(E):
            if b<n:
                choices[n,e]=[index[tuple(sorted((a,b,c)))] for c in range(min(n+1,D)) if c!=a and c!=b]
    dv=[0]*D;de=[0]*len(E);seen=set();found=[];sel=[index[(0,1,2)]]
    for v in (0,1,2):dv[v]=1
    for e in TE[sel[0]]:de[e]=1
    def rec(mask,n,k):
        if mask in seen:return
        seen.add(mask)
        bad=next((e for e,x in enumerate(de) if x==1),None)
        if bad is None:found.append(tuple(sorted(T[j] for j in sel)))
        if k==D or sum(max(0,3-dv[v]) for v in range(n))>3*(D-k):return
        for j in choices[n,bad]:
            bit=1<<j
            if mask&bit:continue
            t=T[j]
            for v in t:dv[v]+=1
            for e in TE[j]:de[e]+=1
            sel.append(j);rec(mask|bit,max(n,t[-1]+1),k+1);sel.pop()
            for v in t:dv[v]-=1
            for e in TE[j]:de[e]-=1
    rec(1<<sel[0],3,1)
    return found,len(seen)

def signature(T):
    E=Counter(e for t in T for e in combinations(t,2))
    d=Counter(v for t in T for v in t)
    prof=[]
    for v in d:
        prof.append((d[v],tuple(sorted(k for e,k in E.items() if v in e)),tuple(sorted(d[w] for e in E if v in e for w in e if w!=v))))
    return len(T),len(d),tuple(sorted(E.values())),tuple(sorted(prof))

def info(T):
    E=Counter(e for t in T for e in combinations(t,2));d=Counter(v for t in T for v in t)
    col={v:(d[v],tuple(sorted(k for e,k in E.items() if v in e)),tuple(sorted(d[w] for e in E if v in e for w in e if w!=v))) for v in d}
    return E,col,set(T)

def iso_info(A,B):
    E,c,T=A; F,d,U=B
    if len(c)!=len(d):return False
    cand={v:[w for w in d if d[w]==c[v]] for v in c}
    order=sorted(c,key=lambda v:len(cand[v]))
    def rec(k,M,used):
        if k==len(order):return True
        v=order[k]
        for w in cand[v]:
            if w in used:continue
            if any(E[tuple(sorted((v,x)))]!=F[tuple(sorted((w,y)))] for x,y in M.items()):continue
            if any((tuple(sorted((v,x,z))) in T)!=(tuple(sorted((w,M[x],M[z]))) in U) for x,z in combinations(M,2)):continue
            M[v]=w
            if rec(k+1,M,used|{w}):return True
            del M[v]
        return False
    return rec(0,{},set())

def graph(T,v):
    G=defaultdict(set)
    for t in T:
        if v in t:
            a,b=[x for x in t if x!=v]; G[a].add(b); G[b].add(a)
    return dict(G)

def gsig(G):
    return len(G),sum(map(len,G.values()))//2,tuple(sorted(map(len,G.values())))

def isomorphisms(H,G):
    order=sorted(H,key=lambda v:(-len(H[v]),v))
    def rec(k,M,used):
        if k==len(order):yield dict(M);return
        x=order[k]
        for y in sorted(set(G)-used):
            if len(H[x])!=len(G[y]):continue
            if any((z in H[x])!=(M[z] in G[y]) for z in M):continue
            M[x]=y
            yield from rec(k+1,M,used|{y})
            del M[x]
    yield from rec(0,{},set())

def inv_choices(Gs):
    V=sorted(Gs); sig={a:gsig(Gs[a]) for a in V}
    # Exact compatibility via graph isomorphism precomputed separately.
    def rec(remaining,I,fixed):
        if not remaining:
            yield I;return
        a=min(remaining)
        if not fixed:
            yield from rec(remaining-{a},I|{a:a},True)
        for b in sorted(remaining-{a}):
            if sig[a]==sig[b]:
                yield from rec(remaining-{a,b},I|{a:b,b:a},fixed)
    yield from rec(set(V),{},False)

def local_cyclic_patterns(T):
    V=sorted({v for t in T for v in t})
    Gs={v:graph(T,v) for v in V}
    maps={}
    for a in V:
        for b in V:
            if gsig(Gs[a])==gsig(Gs[b]):
                maps[a,b]=[M for M in isomorphisms(Gs[a],Gs[b]) if all(x!=y for x,y in M.items())]
    stats=Counter();matrices=set();admiss=[]
    # all triples of distinct vertices of rooted tetrahedron, plus root label -1
    triples=set()
    for t in T:
        triples.update(permutations((-1,)+t,3))
    def relation_summary(I,R):
        # choose one signed generator per inverse pair
        pp={};m=0;rows=[]
        for a in V:
            if a in pp:continue
            b=I[a];pp[a]=(m,1)
            if b==a:
                rr=[0]*(len(V)+1);rr[m]=2;rows.append(rr)
            else:pp[b]=(m,-1)
            m+=1
        for a,M in R.items():
            for b,c in M.items():
                rr=[0]*(len(V)+1)
                for x,s in [(b,1),(a,-1),(c,-1)]:
                    k,z=pp[x];rr[k]+=s*z
                rows.append(rr)
        A=set()
        for row in rows:
            rr=tuple(row[:m])
            if any(rr):
                if next(x for x in rr if x)<0:rr=tuple(-x for x in rr)
                A.add(rr)
        # Include pair labels to distinguish collision test.
        key=(tuple(sorted(A)),tuple(pp[v] for v in V))
        if key in matrices:return
        matrices.add(key)
        M=sp.Matrix(sorted(A)) if A else sp.zeros(0,m)
        H=hermite_normal_form(M.T)
        # Forced identifications via relation lattice.
        labs=[]
        for a in V:
            k,s=pp[a];q=[0]*m;q[k]=s;labs.append(sp.Matrix(q))
        labs.append(sp.zeros(m,1))
        if H.cols==m:
            inv=H.inv()
            residues=[tuple(x%1 for x in inv*v) for v in labs]
            if len(set(residues))!=len(labs):
                stats['collision']+=1;return
            D=smith_normal_form(H,domain=ZZ)
            exp=abs(int(D[m-1,m-1]))
            stats['finite']+=1;stats['exp'+str(exp)]+=1
            admiss.append((exp,I,R,H,pp))
        else:
            # HNF exact test for each difference.
            for a,b in combinations(labs,2):
                v=a-b
                try:sol=H.gauss_jordan_solve(v)[0]
                except ValueError:continue
                if all(x.q==1 for x in sol):
                    stats['collision']+=1;return
            stats['free']+=1;admiss.append((None,I,R,H,pp))
    def go(I):
        pairs=[];done=set()
        for a in V:
            if a in done:continue
            b=I[a];done|={a,b}
            choices=[]
            for M in maps.get((a,b),[]):
                if a==b:
                    if any(M.get(v)!=u for u,v in M.items()):continue
                    rows={a:M}
                else:rows={a:M,b:{v:u for u,v in M.items()}}
                choices.append(rows)
            if not choices:return
            pairs.append(choices)
        stats['inverse']+=1
        R={}
        def d(a,b):
            if a==-1:return b
            if b==-1:return I[a]
            if a==b:return -1
            return R.get(a,{}).get(b,None)
        def consistent():
            for a,M in R.items():
                for b,c in M.items():
                    z=d(b,a)
                    if z is not None and z!=I[c]:return False
            for a,b,c in triples:
                x,y,z=d(a,b),d(a,c),d(b,c)
                if x is None or y is None or z is None:continue
                w=d(x,y)
                if w is not None and w!=z:return False
            return True
        def rec(left):
            stats['nodes']+=1
            if not left:
                stats['patterns']+=1;relation_summary(I,dict(R));return
            best=None;opts=None
            for j in left:
                good=[]
                for rows in pairs[j]:
                    R.update(rows)
                    ok=consistent()
                    for a in rows:del R[a]
                    if ok:good.append(rows)
                if not good:return
                if opts is None or len(good)<len(opts):
                    best=j;opts=good
                    if len(opts)==1:break
            for rows in opts:
                R.update(rows)
                rec(left-{best})
                for a in rows:del R[a]
        rec(set(range(len(pairs))))
    for I in inv_choices(Gs):
        go(I)
    return stats,admiss

def canoncyc(q,n):
    return min(tuple(sorted((v-a)%n for v in q)) for a in q)

def cyc_data(n):
    reps=sorted({canoncyc((0,)+s,n) for s in combinations(range(1,n),3)})
    weights=[];contrib=[];idx=defaultdict(list)
    flen={}
    for i,q in enumerate(reps):
        l=len({tuple(sorted((v+a)%n for v in q)) for a in range(n)})
        w=4*l//n;weights.append(w)
        D=Counter(canoncyc(f,n) for f in combinations(q,3))
        A={}
        for f,c in D.items():
            if f not in flen:flen[f]=len({tuple(sorted((v+a)%n for v in f)) for a in range(n)})
            assert (l*c)%flen[f]==0
            A[f]=l*c//flen[f]
            idx[f].append(i)
        contrib.append(A)
    return reps,weights,contrib,idx

def closed_orbit_sets(n,D=12):
    reps,W,C,idx=cyc_data(n)
    out=set();nodes=0
    for root in range(len(reps)):
        seen=set()
        def rec(S,w,dc):
            nonlocal nodes
            key=tuple(sorted(S))
            if key in seen:return
            seen.add(key);nodes+=1
            single=[f for f,d in dc.items() if d==1]
            if single:
                opts={f:[j for j in idx[f] if j>root and j not in S and w+W[j]<=D] for f in single}
                f=min(single,key=lambda f:len(opts[f]))
                candidates=opts[f]
            else:
                out.add(key)
                candidates=[j for j in range(root+1,len(reps)) if j not in S and w+W[j]<=D]
            for j in candidates:
                D2=dc.copy()
                for f,d in C[j].items():D2[f]=D2.get(f,0)+d
                rec(S|{j},w+W[j],D2)
        rec({root},W[root],dict(C[root]))
    return reps,W,sorted(out),nodes

def tetboundary(T,F=None):
    if F is None:F=sorted({f for t in T for f in combinations(t,3)})
    return [[(-1)**next(i for i,v in enumerate(t) if v not in f) if set(f)<set(t) else 0 for t in T] for f in F]

def tets_from_orbits(reps,I,n):
    return sorted({tuple(sorted((v+a)%n for v in reps[j])) for j in I for a in range(n)})

def main():
    raw, visited = enumerate12()
    hist = Counter(map(len, raw))
    assert visited == 1049894
    assert hist == {4:1,6:3,7:5,8:34,9:66,10:481,11:1747,12:10134}
    buckets = defaultdict(list)
    types = []
    for T in raw:
        s = signature(T)
        A = info(T)
        if any(iso_info(A, B) for B in buckets[s]):
            continue
        buckets[s].append(A)
        types.append(T)
    assert Counter(map(len,types)) == {4:1,6:1,7:1,8:6,9:3,10:21,11:25,12:137}
    branch = [T for T in types if max(info(T)[0].values()) > 2]
    assert len(branch) == 139
    stats = Counter()
    nt = 0
    for T in branch:
        a, b = local_cyclic_patterns(T)
        stats.update(a)
        nt += bool(b)
    print("link census:", visited, dict(sorted(hist.items())), len(types), len(branch))
    print("cyclic patterns:", stats, "admissible link types:", nt)
    assert stats['patterns'] == 91 and stats['finite'] == 91
    assert stats['collision'] == stats['free'] == 0
    assert nt == 5
    assert {k:v for k,v in stats.items() if k.startswith('exp')} == {'exp6':64,'exp7':3,'exp30':24}
    expected = {5:{():1},6:{():3},7:{():7},10:{():6},15:{():3,(2,):4},30:{():19,(2,2):4}}
    for n, want in expected.items():
        reps,W,sets,nodes = closed_orbit_sets(n)
        hist = Counter()
        for I in sets:
            T = tets_from_orbits(reps,I,n)
            D = smith_normal_form(sp.Matrix(tetboundary(T)), domain=ZZ)
            fac = tuple(abs(int(D[i,i])) for i in range(min(D.shape)) if abs(D[i,i]) > 1)
            hist[fac] += 1
        print("order:", n, "orbits:", len(reps), "nodes:", nodes, "Smith histogram:", hist)
        assert hist == want
    print("PASS")

if __name__ == '__main__':
    main()
