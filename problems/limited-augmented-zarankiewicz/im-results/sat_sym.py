from itertools import combinations,permutations
from pathlib import Path
R,C=9,7
X=(3,4,5,6)
rows=list(combinations(range(3),2))
for i,j in enumerate(X[1:]):
    p,q=[v for v in X if v not in (X[0],j)]
    rows += [(i,X[0],j),(i,p,q)]
rows=[frozenset(r) for r in rows]
B={(i,j) for i,row in enumerate(rows) for j in row}
U=sorted(set((i,j) for i in range(R) for j in range(C))-B)
idx={u:i for i,u in enumerate(U)}
P=[]; fs=[]; ends=[]
for e in combinations(U,2):
    (i,j),(p,q)=e
    patterns=[]
    if i!=p and j!=q:patterns.append({(i,q),(p,j)})
    for k in range(R):
        if k in (i,p):continue
        for l in range(C):
            if l in (j,q):continue
            patterns.append({(k,l),(k,j),(k,q),(i,l),(p,l)})
    patterns={sum(1<<idx[u] for u in pat-B-set(e)) for pat in patterns}
    if 0 in patterns:continue
    F=[]
    for f in sorted(patterns,key=lambda x:(x.bit_count(),x)):
        if not any(f&g==g for g in F):F.append(f)
    P.append(e);fs.append(F);ends.append(sum(1<<idx[u] for u in e))
N=len(U); M=len(P)
assert N==39 and M==438
occ={u:i+1 for i,u in enumerate(U)}
clauses=[]; nvars=N+M
for a,e in enumerate(P):
    x=N+a+1
    for u in e:clauses.append([-x,occ[u]])
    for f in fs[a]:clauses.append([-x]+[-(i+1) for i in range(N) if f>>i&1])
for u in U:
    es=[N+i+1 for i,e in enumerate(P) if u in e]
    clauses.append([-occ[u]]+es)
for a,b in combinations(range(M),2):
    if ends[a]&ends[b] or any(f&ends[b]==f for f in fs[a]) or any(f&ends[a]==f for f in fs[b]):
        clauses.append([-(N+a+1),-(N+b+1)])
def fresh():
    global nvars
    nvars+=1
    return nvars
def add(*ls):
    if any(x is True for x in ls):return
    clauses.append([x for x in ls if x is not False])
def neg(x):return not x if type(x)==bool else -x
K=18;s=[True]+[False]*K
for y in occ.values():
    z=[True]+[fresh() for _ in range(K)]
    for j in range(1,K+1):
        a,b,c=s[j],s[j-1],z[j]
        add(neg(a),c);add(-y,neg(b),c);add(-c,a,y);add(-c,a,b)
    s=z
add(s[K])
# Lex leader among the S4 orbit of every occupancy; earlier set bits preferred.
for perm in permutations(X):
    cmap=dict(zip(X,perm))
    for i in range(3):
        edge={cmap[v] for v in rows[3+2*i] if v>=3}
        j=next(j for j in range(3) if any(edge==rows[3+2*j+k]-{j} for k in (0,1)))
        cmap[i]=j
    rmap={i:rows.index(frozenset(cmap[v] for v in row)) for i,row in enumerate(rows)}
    inv={occ[(rmap[i],cmap[j])]:occ[(i,j)] for i,j in U}
    eq=True
    for x in range(1,N+1):
        y=inv[x]
        if x==y:continue
        add(neg(eq),x,-y)
        z=fresh()
        add(-z,eq);add(-z,-x,y);add(-z,x,-y)
        add(neg(eq),x,y,z);add(neg(eq),-x,-y,z)
        eq=z
clauses=sorted(set(tuple(sorted(set(c))) for c in clauses))
Path('fano_sym.cnf').write_text(f'p cnf {nvars} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in clauses))
print('pairs',M,'patterns',sum(map(len,fs)),'variables',nvars,'clauses',len(clauses))
