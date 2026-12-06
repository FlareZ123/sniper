"""Exact lower-invariant extension to arbitrary generalized theta blocks."""
import itertools,json,re
from pathlib import Path
from functools import lru_cache
source=Path(__file__).with_name("SignedCactusPalette54.lean").read_text()
def tables(name):
    m=re.search(r"def "+name+r" : Array Table := #(\[.*?\]\])",source,re.S)
    return [tuple(x) for x in json.loads(m.group(1))]
R,T,P=map(tables,("roots","trs","walks"))
W=range(-2,3);X=(-1,0,1);L=4
states=list(itertools.product(X,W));pi={p:i for i,p in enumerate(states)}
pairs=list(itertools.product(range(-L,L+1),repeat=2));idx={p:i for i,p in enumerate(pairs)}
weights=list(itertools.product(W,repeat=2));wi={p:i for i,p in enumerate(weights)}
def bits(x):
    while x:
        b=x&-x;x-=b;yield b.bit_length()-1
def or_all(xs):
    a=0
    for x in xs:a|=x
    return a
def subset(a,b):return all(x&~y==0 for x,y in zip(a,b))
def insert_min(A,x):
    if any(subset(y,x) for y in A):return False
    A[:]=[y for y in A if not subset(x,y)];A.append(x);return True
@lru_cache(None)
def add(a,b):
    return or_all(1<<idx[x+u,y+v] for i in bits(a) for j in bits(b) for x,y in [pairs[i]] for u,v in [pairs[j]] if abs(x+u)<=L and abs(y+v)<=L)
def comb(A,B):return tuple(add(a,b) for a,b in zip(A,B))
def path(A):
    return tuple(or_all(1<<idx[x,y] for x in X for j in bits(A[pi[x,w]]) for y,z in [states[j]] if (z-t)%3) for w,t in weights)
D=tuple(or_all(1<<idx[x,x] for x in X) if (w-t)%3 else 0 for w,t in weights)
P0=[]
for A in T+P:insert_min(P0,path(A))
Q=[];queue=[]
def ins(A):
    if insert_min(Q,A):queue.append(A)
for A,B in itertools.product(P0,repeat=2):ins(comb(A,B))
for A in queue:
    if A in Q:
        for B in P0:ins(comb(A,B))
assert len(P0)==6 and len(Q)==15
for A,B in itertools.chain(itertools.product(P0,repeat=2),itertools.product(Q,P0)):
    assert any(subset(C,comb(A,B)) for C in Q)
checks=0
for A in Q:
    for C in (A,comb(A,D)):
        for F in R:
            for w in W:
                for c in (-1,1):
                    assert any(abs(t-y)<=4 and F[t+2]>>(t-y+4)&1 for t in W for j in bits(C[wi[w,t]]) for x,y in [pairs[j]] if x==c)
                    checks+=1
assert checks==1800
Par=Q+[comb(A,D) for A in Q+P0]
Pmin=[]
for A in Par:insert_min(Pmin,A)
assert len(Pmin)==18
Pside=P0+[D]
@lru_cache(None)
def pmask(F,G,t,u,a,b):
    return or_all(1<<l for l,(k1,k2) in enumerate(pairs) if -4<=t-a-k1<=4 and -4<=u-b-k2<=4 and F[t+2]>>(t-a-k1+4)&1 and G[u+2]>>(u-b-k2+4)&1)
@lru_cache(None)
def side_pairs(U,V,w,c,t,u):
    return tuple(set((a,b) for j in bits(U[wi[w,t]]) for x,a in [pairs[j]] for k in bits(V[wi[w,u]]) for y,b in [pairs[k]] if x+y==c))
checks=0
for U,V in itertools.product(Pside,repeat=2):
    for F,G in itertools.product(R,repeat=2):
        for w in W:
            for c in (-1,1):
                masks=[or_all(pmask(F,G,t,u,a,b) for a,b in side_pairs(U,V,w,c,t,u)) for t,u in weights]
                for A in Pmin:
                    assert any(x&y for x,y in zip(A,masks))
                    checks+=1
assert checks==317520
print("PASS path=6 parallel=15 remaining=18 terminal=1800 internal=317520")
