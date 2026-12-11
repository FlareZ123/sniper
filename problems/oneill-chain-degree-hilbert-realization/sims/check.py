from itertools import combinations
from functools import lru_cache
from random import Random
from math import gcd

@lru_cache(None)
def facts(g,n):
    if n<0:return ()
    if len(g)==1:return ((n//g[0],),) if n%g[0]==0 else ()
    return tuple((i,)+t for i in range(n//g[0]+1) for t in facts(g[1:],n-i*g[0]))

def mat(F):
    return [[max(sum(a),sum(b))-sum(min(x,y) for x,y in zip(a,b)) for b in F] for a in F]

def transitive(A):
    A=[row[:] for row in A]
    for k in range(len(A)):
      for i in range(len(A)):
        if A[i][k]:
          for j in range(len(A)):
            A[i][j]|=A[k][j]
    return A

def bfs(F,D,i,mode,N):
    lens=[sum(f) for f in F];t=lens[i]
    seen={i};Q=[i]
    for a in Q:
      for b in range(len(F)):
        if b not in seen and D[a][b]<=N and (mode=='ord' or (mode=='eq' and lens[a]==lens[b]) or (mode=='mon' and lens[a]<=lens[b])):
          seen.add(b);Q.append(b)
    return seen

def independent(F,D):
    n=len(F);lens=[sum(f) for f in F];v={m:0 for m in ['ord','eq','mon','hom','tame']}
    if not F:return v
    Nmax=max(map(max,D))
    for mode in ('ord','eq','mon'):
      for N in range(Nmax+1):
        if all(j in bfs(F,D,i,mode,N) for i in range(n) for j in range(n) if mode=='ord' or (mode=='eq' and lens[i]==lens[j]) or (mode=='mon' and lens[i]<=lens[j])):
          v[mode]=N;break
    for N in range(Nmax+1):
      ok=True
      for cap in sorted(set(lens)):
        I=[i for i in range(n) if lens[i]<=cap]
        if not I:continue
        seen={I[0]};Q=[I[0]]
        for i in Q:
          for j in I:
            if j not in seen and D[i][j]<=N:seen.add(j);Q.append(j)
        if len(seen)!=len(I):ok=False;break
      if ok:v['hom']=N;break
    v['tame']=max((min(D[i][j] for j in range(n) if F[j][a]) for a in range(len(F[0])) if any(f[a] for f in F) for i in range(n)),default=0)
    return v

def witness(F,D):
    n=len(F);lens=[sum(f) for f in F];v={m:0 for m in ['ord','eq','mon','hom','tame']}
    if not F:return v
    for d in sorted({D[i][j] for i in range(n) for j in range(n)}-{0}):
      G=[[D[i][j]<d for j in range(n)] for i in range(n)]
      for mode in ('ord','eq','mon'):
        R=transitive([[G[i][j] and (mode=='ord' or (mode=='eq' and lens[i]==lens[j]) or (mode=='mon' and lens[i]<=lens[j])) for j in range(n)] for i in range(n)])
        if any(D[i][j]==d and not R[i][j] for i in range(n) for j in range(n) if mode=='ord' or (mode=='eq' and lens[i]==lens[j]) or (mode=='mon' and lens[i]<=lens[j])):v[mode]=d
      for cap in set(lens):
        I=[i for i in range(n) if lens[i]<=cap]
        R=transitive([[G[i][j] for j in I] for i in I])
        if any(D[i][j]==d and not R[a][b] and max(lens[i],lens[j])==cap for a,i in enumerate(I) for b,j in enumerate(I)):v['hom']=d
      if any(D[i][j]==d and F[j][a] and all(not G[i][l] for l in range(n) if F[l][a]) for i in range(n) for j in range(n) for a in range(len(F[0]))):v['tame']=d
    return v

# Direct finite monomial generator formula for local tame obstruction.
def tame_by_short_moves(g,n,F,D):
    if not F:return 0
    B=max(map(max,D));k=len(g)
    moves=[[] for _ in range(k)]
    for s in range(B*max(g)+1):
        H=[a for a in facts(g,s) if sum(a)<=B]
        for a,b in combinations(H,2):
            if any(x and y for x,y in zip(a,b)):continue
            j=max(sum(a),sum(b))
            for i in range(k):
                if b[i]:moves[i].append((a,j))
                if a[i]:moves[i].append((b,j))
    M=0
    for z in F:
      for i in range(k):
        if z[i] or not any(y[i] for y in F):continue
        v=min(j for a,j in moves[i] if all(x<=y for x,y in zip(a,z)))
        M=max(M,v)
    return M

if __name__=='__main__':
    rng=Random(68068);count=0;direct_count=0
    for g in [(3,5),(4,6,9),(5,7,9),(5,8,11),(6,9,20),(6,7,10,11),(7,8,10,13),(9,14,15,17)]:
      for n in range(0,100,2):
        F=facts(g,n);D=mat(F)
        assert independent(F,D)==witness(F,D),(g,n,F,independent(F,D),witness(F,D))
        count+=1
        if len(F)>1 and n%10==0:
            assert tame_by_short_moves(g,n,F,D)==independent(F,D)['tame'];direct_count+=1
    for _ in range(150):
        a=rng.randrange(4,13);k=rng.randrange(2,5);g=tuple(sorted({a}|set(rng.sample(range(a+1,2*a),min(k-1,a-1)))))
        if gcd(*g)!=1:continue
        n=rng.randrange(0,100);F=facts(g,n);D=mat(F)
        assert independent(F,D)==witness(F,D),(g,n)
        count+=1
    print('independent invariant/witness cases',count,'explicit tame move cases',direct_count)
