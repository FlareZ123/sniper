"""Export the bounded-imbalance arbitrary-cycle transducer using the 16 families."""
from functools import lru_cache
from pathlib import Path

rows = [line.split() for line in (Path(__file__).resolve().parents[1]/'profiles.txt').read_text().splitlines()]
rs = [int(row[0]) for row in rows]
S = []
for row in rows:
    family = [tuple(map(int, v.split(','))) for v in row[1:]]
    S.append(tuple((p, tuple(d)) for p,*d in family if p < 5))
F = [frozenset(A) for A in S]
M = 3

# State: (first color, incoming color, first completed run weight or 0,
# current run weight, signed closed-component counts).
# Red=0, blue=1. Root counted in first run, but not yet in final run.
def sign(c): return 1-2*c

def delta(d,s,e,j=0,c=0):
    return tuple(x+s*y+(sign(c) if i==j else 0)
                 for i,(x,y) in enumerate(zip(d,e),2))

def next_states(state,i):
    a,c,f,l,d=state
    for p,e in S[i]:
        # Same cycle color: close the oppositely colored child at this vertex.
        if l+1<=4:
            g=delta(d,sign(1-c),e,p+1,1-c)
            if max(map(abs,g))<=M: yield (a,c,f,l+1,g)
        # Switch cycle color: extend either the old or new run by the child.
        for s in (c,1-c):
            t=l+1+(p if s==c else 0)
            u=1+(p if s!=c else 0)
            if t>5 or u>4: continue
            g=delta(d,sign(s),e,t if f else 0,c)
            if max(map(abs,g))<=M: yield (a,1-c,f or t,u,g)

def finish(state):
    a,c,f,l,d=state
    if not f: return None  # monochromatic cycle
    if a==c:
        if a==0 or f+l>5: return None
        return (1,tuple(x-(j==f+l) for j,x in enumerate(d,2)))
    if l+1>5: return None
    p=f if a==0 else l+1
    q=l+1 if a==0 else f
    return p,tuple(x-(j==q) for j,x in enumerate(d,2))

states=[]; index={}; out=[]
def ident(x):
    if x not in index:
        index[x]=len(states); states.append(x); out.append(finish(x))
    return index[x]

def bit(x): return 1<<ident(x)

@lru_cache(None)
def step(j,i):
    b=0
    for t in next_states(states[j],i): b|=bit(t)
    return b

def bits(b):
    while b:
        x=b&-b; b-=x
        yield x.bit_length()-1

root=bit((0,0,0,1,(0,0,0,0)))|bit((1,1,0,1,(0,0,0,0)))
j=0
while j<len(states):
    for i in range(len(S)): step(j,i)
    j+=1
print(len(states),len(S))
print(*rs)
print(*[len(f) for f in F])
for f in F:
    print(*[y for p,d in sorted(f) for y in (p,*d)])
print(root.bit_count(),*bits(root))
for j in range(len(states)):
    print(*((0,0,0,0,0) if out[j] is None else (out[j][0],*out[j][1])))
    for i in range(len(S)):
        z=step(j,i); print(z.bit_count(),*bits(z))
