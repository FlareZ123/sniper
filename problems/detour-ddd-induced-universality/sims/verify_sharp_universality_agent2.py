from functools import lru_cache
from itertools import combinations

# Exact path enumeration on a literal adjacency graph; mandatory edges tracked
# separately as bits, never by bonus scores.
def graph(n, edges):
    a=[[] for _ in range(n)]
    for i,j in {tuple(sorted(e)) for e in edges}:
        a[i].append(j); a[j].append(i)
    return a

def deficits(n,edges,start,end,mandatory=(),forbidden=()):
    a=graph(n,edges)
    em={tuple(sorted(e)):1<<i for i,e in enumerate(mandatory)}
    need=(1<<len(mandatory))-1
    block=sum(1<<v for v in forbidden)
    @lru_cache(None)
    def dfs(v,seen,used):
        if v==end: return seen.bit_count()-len(forbidden) if used==need else -10000
        best=-10000
        for w in a[v]:
            if seen>>w&1: continue
            best=max(best,dfs(w,seen|1<<w,used|em.get(tuple(sorted((v,w))),0)))
        return best
    best=dfs(start,block|1<<start,0)
    assert best>=0,(n,start,end,mandatory,forbidden)
    return n-len(forbidden)-best

# u1..u9=0..8, q=9, A=10, B=11; all centers connect to q.
u=tuple(range(9)); Q,A,B=9,10,11

def special(n):
    return list(zip((A,)+u,u+(B,)))+[(Q,2),(Q,3)]+[(Q,c) for c in range(A,n)]

FA=tuple(deficits(12,special(12),w,B,forbidden=(A,)) for w in range(10))
FB=tuple(deficits(12,special(12),w,A,forbidden=(B,)) for w in range(10))
assert FA==(0,1,2,4,5,5,4,3,2,2)
assert FB==(5,6,7,5,4,3,2,1,0,5)

# Selected-target contractions: one or two required chains; all optional
# relevant edges, no bonus weights, all 10 starts. Exhaust singleton and nonsingleton.
E=(0,1,1,0,0,1,2,2,1,0)
num_selected=0
for singleton in (False,True):
  for mask in range(4):
    vals={}
    for direction in ('before','after'):
      O,T=(B,A) if direction=='before' else (A,B)
      n=13 if singleton else 14
      x=O if singleton else 12; t=n-1
      chains=[(T,t)] if singleton else [(O,x),(T,t)]
      opts=([(A,B)] if mask&1 else [])+([(x,T)] if mask&2 and not singleton else [])
      e=special(n)+chains+opts
      vals[direction]=tuple(deficits(n,e,w,t,chains) for w in range(10))
      num_selected+=10
      if direction=='after': assert vals[direction]==(1,0,0,5,4,3,2,1,0,0)
      elif singleton: assert vals[direction]==(0,1,2,0,0,1,2,2,1,0)
      elif mask: assert vals[direction]==(0,1,2,0,0,1,2,3,2,0)
      else: assert vals[direction]==(0,1,2,0,0,1,2,3,4,0)
    assert tuple(min(a,1+b) for a,b in zip(vals['before'],vals['after']))==E
assert all(FA[w]!=FB[w] and 7+E[w]>max(FA[w],FB[w]) for w in range(10))

# Special-to-ordinary terminal contractions. Each direction has mandatory
# edge bits; add either 0 or 1 for the terminal-to-internal suffix.
L,R=12,13
XL=(1,0,0,1,1,2,2,1,0,0)
XR=(0,1,1,0,0,1,2,2,1,0)
chains=[(B,L),(A,R)]
options=[(A,B),(A,L),(B,R),(L,R)]
num_pair=0
for mask in range(16):
    e=special(14)+chains+[e for i,e in enumerate(options) if mask>>i&1]
    ds=[tuple(deficits(14,e,w,t,chains) for w in range(10)) for t in (L,R)]
    assert tuple(min(a,b+1) for a,b in zip(*ds))==XL
    assert tuple(min(a+1,b) for a,b in zip(*ds))==XR
    num_pair+=20

# Special-special exact deficits; verify closure by a different generic
# saturation algorithm from each of the 10 special seeds, plus ordinary seed.
mat={}
for a,b in combinations(range(10),2):
    z=deficits(12,special(12)+[(A,B)],a,b,[(A,B)])
    assert 0<=z<=4
    mat[a,b]=mat[b,a]=z
# Both witnesses have selected deficits 0,1,2 or 3 at L,R,A. We don't
# need to encode the other ordinary vertices, all of which are forced by one.
# Once they are present, repeatedly add any special row with two equal
# deficits to included centers/witnesses/special vertices.
for seed in range(-1,10):
    if seed>=0: assert XL[seed] in (0,1,2)
    T=set() if seed<0 else {seed}
    while True:
        add=set()
        for w in range(10):
            if w in T: continue
            vals=[FA[w],FB[w],XL[w],XR[w]]+[mat[w,t] for t in T]
            if len(vals)!=len(set(vals)): add.add(w)
        if not add: break
        T|=add
    assert len(T)==10,(seed,T)

# Local G1, G2, G3 independently by exact path DP, deleting terminal edge.
def local(g):
    A,B=g,g+1
    if g%2==0:
        k=g//2; E=[(a,b) for a in list(range(k))+[A] for b in list(range(k,g))+[B] if (a,b)!=(A,B)]
    else:
        assert g>=7
        E=[(i,(i+1)%g) for i in range(g)]+[((A,B)[i%2],i) for i in range(g-2)]
    assert deficits(g+2,E,A,B)==0
    kinds=[]
    for w in range(g):
        dA=deficits(g+2,E,w,A,forbidden=(B,))
        dB=deficits(g+2,E,w,B,forbidden=(A,))
        assert sorted((dA,dB))==[0,1]
        good=A if dA==0 else B
        assert deficits(g+2,E,w,good)>0
        kinds.append(good)
    assert set(kinds)=={A,B}
    return g
local_count=sum(local(g) for g in (2,4,6,8,10,7,9,11,13))
print(f'PASS: 20 selected terminal entries, {num_selected} contracted selected entries, {num_pair} two-chain terminal entries, {len(mat)} directed special pair entries, 11 fixed-point closure seeds, {local_count} local G2/G3 rows')
