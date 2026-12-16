"""Finite repeated-stratum and promotion certificates for mixed (3,2) decks.
All computations are exact; no external solver. Lean witnesses optional.
"""
from itertools import product, combinations
from functools import lru_cache
from collections import defaultdict, deque
from pathlib import Path
import sys
TYPES=[(1,0),(0,2),(1,2),(2,0),(2,3)]
UNMARKED=[m for m in TYPES if 1 not in m]

def profiles(m):
    p=[1+2*(m[0]==j)+(m[1]==j) for j in range(4)]
    # Old triple (shared), old pair (split into two Q-classes), new pair,
    # P-marked free slots, two placeholders for Q-marked other free slots.
    r=[(p[0],1),(p[1],2),(2,1)]+[(p[j],1) for j in (2,3) if p[j]>1]+[(1,1)]*2
    for i in range(len(r)):
        for j in range(len(r)):
            if i==j and r[i][1]<2:continue
            v=tuple(sorted((a,b+2*(x==i)+(x==j)) for x,(a,b) in enumerate(r) if (a,b+2*(x==i)+(x==j))!=(1,1)))
            yield v

@lru_cache(None)
def comps(n,k):
    if n<0:return ()
    if k==1:return ((n,),)
    return tuple((a,)+b for a in range(n+1) for b in comps(n-a,k-1))

@lru_cache(None)
def assignments(h,p):
    return tuple(product(range(p),repeat=h))

def graph(profile,p,T):
    W=sum(a for a,b in profile);C=T-W;e=T-2*p
    assert C>=0 and e>=0
    V=[tuple(x+2 for x in c) for c in comps(e,p)]; I={v:i for i,v in enumerate(V)}
    par=list(range(len(V))); rem=len(V);edges=defaultdict(list)
    def root(x):
        while par[x]!=x:par[x]=par[par[x]];x=par[x]
        return x
    def join(x,y,u,v):
        nonlocal rem
        a,b=root(x),root(y)
        if a!=b:
            par[a]=b;rem-=1;edges[x].append((y,u,v));edges[y].append((x,v,u))
    keys={}
    for w in assignments(len(profile),p):
        X=[0]*p;Y=[0]*p;pos=[-1]*p
        for i,(l,(a,b)) in enumerate(zip(w,profile)):
            X[l]+=a;Y[l]+=b
            if b==1:pos[l]=i
        mins=[max(0,2-x) for x in X]; c=C-sum(mins)
        if c<0:continue
        XX=[x+u for x,u in zip(X,mins)];YY=[y+u for y,u in zip(Y,mins)]
        for z in comps(c,p):
            M=tuple(x+u for x,u in zip(XX,z));N=tuple(y+u for y,u in zip(YY,z))
            K=(N,tuple(pos[l] if v==1 else -1 for l,v in enumerate(N)))
            assert all(v!=1 or pos[l]>=0 for l,v in enumerate(N))
            i=I[M]; word=w+tuple(l for l in range(p) for _ in range(mins[l]+z[l]))
            old,ow=keys.setdefault(K,(i,word));join(i,old,word,ow)
            if rem==1:break
        if rem==1:break
    assert rem==1,(profile,p,T,rem)
    # Order spanning-tree edges from a root. Each carries two literal labelings
    # with identical right content and identical physical right singleton slots.
    todo=deque([0]);seen={0};certificate=[]
    while todo:
        a=todo.popleft()
        for b,u,v in edges[a]:
            if b in seen:continue
            seen.add(b);todo.append(b);certificate.append((u,v))
    assert len(seen)==len(V)
    return certificate

@lru_cache(None)
def cost(v,p):
    # Partition nonempty special classes into <=p groups; unused labels need 2 units.
    if not v:return (0,())
    if p==0:return (1000,())
    ans=(1000,())
    for mask in range(1,1<<len(v),2):
        group=tuple(x for i,x in enumerate(v) if mask>>i&1)
        rest=tuple(x for i,x in enumerate(v) if not(mask>>i&1))
        a=sum(x for x,y in group);b=sum(y for x,y in group)
        c=a+max(0,2-min(a,b))-2
        d,gs=cost(rest,p-1)
        ans=min(ans,(c+d,(group,)+gs))
    return ans

def promotion(v,p):
    return min((c,i,gs) for i,(a,b) in enumerate(v) if a==1 and b>1 for c,gs in [cost(tuple(x for j,x in enumerate(v) if j!=i),p)])

def lean(v):
    if isinstance(v,int):return str(v)
    if isinstance(v,tuple) and len(v)==2 and all(isinstance(x,int) for x in v):return '('+str(v[0])+','+str(v[1])+')'
    return '['+','.join(lean(x) for x in v)+']'

def encode(word,p):
    # List of digits, most significant first.
    c=0
    for a in word:c=c*p+a
    return c

def run():
    vs=sorted(set(v for m in TYPES for v in profiles(m)))
    us=sorted(set(v for m in UNMARKED for v in profiles(m)))
    assert len(vs)==21 and len(us)==15
    checks=[];total=0
    for v in vs:
        assert sum(a for a,b in v)==sum(b for a,b in v)<=10
        for p in range(2,6):
            T=max(2*p+3,10);cert=graph(v,p,T);total+=len(cert)
            checks.append((v,p,T,[(encode(u,p),encode(w,p)) for u,w in cert]))
    print('profiles',len(vs),'core graphs',len(checks),'tree edges',total,'PASS')
    promotions=[]
    for v in us:
        for p,b in [(1,7),(2,5),(3,4)]:
            c,i,gs=promotion(v,p);assert c<=b,(v,p,c)
            promotions.append((v,p,b,i,gs))
    print('unmarked-pair profiles',len(us),'promotion partitions',len(promotions),'PASS')
    if '--lean' in sys.argv:
        # Lean data split into one theorem per profile (4 graphs), and promotion checks.
        out=[]
        for i,v in enumerate(vs):
            data=[(p,T,es) for w,p,T,es in checks if w==v]
            out.append(f'def profile{i} : List (Nat × Nat) := {lean(v)}')
            for j,(p,T,es) in enumerate(data):
                out.append(f'def edges{i}_{j} : List (Nat × Nat) := {lean(es)}')
                out.append(f'theorem graph{i}_{j} : checkGraph profile{i} {p} {T} edges{i}_{j} = true := by decide')
                out.append(f'#print axioms graph{i}_{j}')
        for i,(v,p,b,j,gs) in enumerate(promotions):
            out.append(f'theorem promo{i} : checkPromotion {lean(v)} {p} {b} {j} {lean(gs)} = true := by decide')
            out.append(f'#print axioms promo{i}')
        Path('PairReplacement6Data.lean').write_text('\n'.join(out)+'\n')
if __name__=='__main__':run()
