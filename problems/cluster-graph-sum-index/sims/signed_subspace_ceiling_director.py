from itertools import combinations
from functools import lru_cache

# Nullspace basis: signed disjoint blocks; zero entries are forced zero.
def partitions(n):
    if n == 0:
        yield ()
    else:
        for a in partitions(n-1):
            k=max(map(abs,a),default=0)
            for x in range(-k,k+2):
                yield a+(x,)

def orbit(a):
    return tuple(sorted(tuple(sorted((a.count(i),a.count(-i))))
                        for i in range(1,max(map(abs,a),default=0)+1)))

# Values listed in lexicographic orbit order, in units of log(N)/22.
A=list(partitions(5)); table=dict(zip(sorted({orbit(a) for a in A if 0 not in a}),
   [0,14,8,20,16,18,18,22,13,20,18,20,20,22,22,18,22,20]))
H={a:(22 if 0 in a else table[orbit(a)]) for a in A}
assert len(A)==648 and len(table)==18
atoms=[(i,j,s) for i in range(5) for j in range(i+1,5) for s in (-1,1)]+[(i,i,0) for i in range(5)]
def mask(a):
    return sum(1<<l for l,(i,j,s) in enumerate(atoms)
        if (a[i]==0 if i==j else a[i]==a[j]==0 or a[i]!=0 and a[i]==-s*a[j]))
M={mask(a):a for a in A}; assert len(M)==648
@lru_cache(None)
def join(m):
    a=[None]*5; g=[[] for _ in a]; z=set()
    for l,(i,j,s) in enumerate(atoms):
        if m>>l&1:
            if i==j: z.add(i)
            else: g[i].append((j,-s)); g[j].append((i,-s))
    k=0
    for i in range(5):
        if a[i] is not None: continue
        k+=1; a[i]=k; stack=[i]; comp=[]; bad=False
        while stack:
            u=stack.pop(); comp.append(u); bad |= u in z
            for v,s in g[u]:
                if a[v] is None: a[v]=s*a[u]; stack.append(v)
                elif a[v]!=s*a[u]: bad=True
        if bad:
            for u in comp: a[u]=0
            k-=1
    a=tuple(a); assert a in H and mask(a)&m==m
    return a

def null(a):
    return [[int(x==k)-int(x==-k) for x in a]
            for k in range(1,max(map(abs,a))+1)]

pairs=mono=one=two=0
for i,m in enumerate(M):
    a=M[m]; assert 0<=H[a]<=22
    for n in list(M)[i:]:
        b=M[n]; u=join(m|n); meet=M[m&n]; pairs+=1
        gap=H[a]+H[b]-H[u]
        assert gap>=H[meet], (a,b,u,meet)
        if m&n==m: assert H[a]<=H[b]; mono+=1
        if m&n==n: assert H[b]<=H[a]; mono+=1
        if 0 in a or 0 in b: continue
        # Recover coordinate via true meet plus one or two sums.
        cols=list(zip(*(null(a)+null(b))))
        sums=[tuple(x+y for x,y in zip(cols[j],cols[k])) for j,k in combinations(range(5),2)]
        hit=False
        for x in cols:
            r=next(i for i,t in enumerate(x) if t)
            if any(y[r] and all(c*y[r]==d*x[r] for c,d in zip(x,y)) for y in sums):
                hit=True; break
        if hit:
            assert gap>=14,(a,b); one+=1
        elif gap<6:
            for y,z in combinations(sums,2):
                p=next(((r,s) for r,s in combinations(range(len(y)),2) if y[r]*z[s]!=y[s]*z[r]),None)
                if p is None: continue
                r,s=p; d=y[r]*z[s]-y[s]*z[r]
                for x in cols:
                    c=x[r]*z[s]-x[s]*z[r]; e=y[r]*x[s]-y[s]*x[r]
                    assert any(d*v!=c*w+e*t for v,w,t in zip(x,y,z)),(a,b)
            two+=1
assert H[(1,-1,2,3,4)]==8 and H[(1,2,3,4,5)]==0
print('PASS',len(A),len(table),pairs,mono,one,two)
