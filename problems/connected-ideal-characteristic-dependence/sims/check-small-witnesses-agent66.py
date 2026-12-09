#!/usr/bin/env python3
"""Independent Agent66 graph, boundary and group checks (stdlib only)."""
from itertools import combinations
from collections import Counter, deque
ADJ = '''1 10 11 15 16 17 19 24
0 4 11 16 18 19 23
6 15 17 18 20 21 22
8 13 14 16 20 24
1 5 6 9 14 16 18
4 6 7 9 10 12
2 4 5 7 17 18
5 6 8 12 13 17 19
3 7 13 19 20 23
4 5 10 14 15 21
0 5 9 11 12 15
0 1 10 12 13 18 22
5 7 10 11 13
3 7 8 11 12 14 21 22
3 4 9 13 16 21
0 2 9 10 17 20 21 24
0 1 3 4 14 24
0 2 6 7 15 19
1 2 4 6 11 20 22 23
0 1 7 8 17 23
2 3 8 15 18 23 24
2 9 13 14 15 22
2 11 13 18 21
1 8 18 19 20
0 3 15 16 20'''
N0=[set(map(int,r.split())) for r in ADJ.splitlines()]
def mask(N): return tuple(sum(1<<j for j in v) for v in N)
S0=mask(N0)
def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l
def edge(S,u,v):return (S[u]>>v)&1
def edges(S):return [(u,v) for u,nu in enumerate(S) for v in bits(nu>>(u+1)) for v in [v+u+1]]
def check(S):
    n=len(S)
    for u in range(n):
        if S[u]>>u&1:return False
        for v in range(u+1,n):
            if edge(S,u,v)!=edge(S,v,u):return False
            c=S[u]&S[v]
            if edge(S,u,v):
                if any(c&S[w] for w in bits(c)):return False
            else:
                for w in bits(c):
                    if c&~(S[w]|(1<<w)):return False
    return True
def relators(S):
    n=len(S);seen={0};tree=set();q=deque([0])
    while q:
        u=q.popleft()
        for v in bits(S[u]):
            if v not in seen:seen.add(v);tree.add(tuple(sorted((u,v))));q.append(v)
    assert len(seen)==n
    es=edges(S);gens={e:i+1 for i,e in enumerate(e for e in es if e not in tree)}
    def symbol(a,b):return gens.get((min(a,b),max(a,b)),0)*(1 if a<b else -1)
    def reduce(w):
        s=[]
        for x in w:
            if not x:continue
            if s and s[-1]==-x:s.pop()
            else:s.append(x)
        while len(s)>1 and s[0]==-s[-1]:s=s[1:-1]
        return s
    tris=[(a,b,c) for a,b in es for c in bits(S[a]&S[b]) if b<c]
    R=[reduce([symbol(a,b),symbol(b,c),symbol(c,a)]) for a,b,c in tris];R=[r for r in R if r]
    active=set(gens.values());steps=0
    while True:
        opt=[]
        for i,r in enumerate(R):
            cnt=Counter(map(abs,r))
            for k,x in enumerate(r):
                if cnt[abs(x)]==1:opt.append((len(r),i,k,x))
        if not opt:break
        _,i,k,x=min(opt);r=R.pop(i);rest=r[k+1:]+r[:k]
        inv=lambda w:[-z for z in reversed(w)]
        word=inv(rest) if x>0 else rest
        pos=abs(x);neg=inv(word)
        R=[reduce([z for y in r for z in (word if y==pos else neg if y==-pos else [y])]) for r in R]
        R=[r for r in R if r];active.remove(pos);steps+=1
    return len(es),len(tris),steps,active,R
def boundary_rank(S):
    E=edges(S); T=[(a,b,c) for a,b in E for c in bits(S[a]&S[b]) if b<c]
    ei={e:i for i,e in enumerate(E)}
    rows=[[0]*len(T) for _ in E]
    for i,(a,b,c) in enumerate(T):
        rows[ei[a,b]][i]=1; rows[ei[b,c]][i]=1; rows[ei[a,c]][i]=-1
    p=0;cols=set(range(len(T)))
    while True:
        q=next(((r,c) for r in range(p,len(rows)) for c in sorted(cols) if abs(rows[r][c])==1),None)
        if q is None:break
        r,c=q;rows[p],rows[r]=rows[r],rows[p]
        if rows[p][c]==-1:rows[p]=[-x for x in rows[p]]
        for r in range(p+1,len(rows)):
            a=rows[r][c]
            if a:rows[r]=[x-a*y for x,y in zip(rows[r],rows[p])]
        cols.remove(c);p+=1
    residue=[(r,c,rows[r][c]) for r in range(p,len(rows)) for c in cols if rows[r][c]]
    return len(E),len(T),p,residue
assert check(S0)
assert boundary_rank(S0)==(80,55,55,[])
assert relators(S0)==(80,55,54,{29,42},[[42,29,42,29,-42,-29]])
print('25-vertex strict companion PASS: 80 edges, 55 faces, 55 integral unit pivots; alternative Tietze word x y x y x^-1 y^-1')
P=list(combinations(range(1,6),2)); label={''.join(map(str,p)):i for i,p in enumerate(P)}
N=[set() for _ in range(16)]
def join(i,j):N[i].add(j);N[j].add(i)
for i,j in combinations(range(10),2):
    if not set(P[i])&set(P[j]):join(i,j)
for i,neigh in enumerate(['12 13 25 34 45','12 14 23 35 45','12 15 24 34 35','14 15 23 25 34','13 14 24 25 35','13 15 23 24 45'],10):
    for v in neigh.split():join(i,label[v])
S=mask(N);assert check(S)
E=edges(S);T=[(a,b,c) for a,b in E for c in bits(S[a]&S[b]) if b<c]
assert (len(E),len(T))==(45,30)
for i in range(16):
    link=N[i];assert len(link) in (5,6)
    assert all(len(N[j]&link)==2 for j in link)
    q=[next(iter(link))];seen=set(q)
    for j in q:
        for k in N[j]&link:
            if k not in seen:seen.add(k);q.append(k)
    assert seen==link
rank=boundary_rank(S); print('16-vertex boundary',rank)
assert rank[:3]==(45,30,29) and len(rank[3])>=1 and {abs(v) for _,_,v in rank[3]}=={2}
print('16-vertex RP2 companion PASS: 29 unit pivots, residual nonzero entries all +/-2; links cycles')
