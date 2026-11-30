"""Fixed-first-fragment path automaton and required interface states."""
import sys
from functools import lru_cache
from pathlib import Path
rows=[line.split() for line in (Path(__file__).resolve().parents[1]/'profiles.txt').read_text().splitlines()]
rs=[int(row[0]) for row in rows]
S=[]
for row in rows:
    profiles=[tuple(map(int,v.split(','))) for v in row[1:]]
    S.append(tuple((p,tuple(d)) for p,*d in profiles if p<5))
M=3
F=int(sys.argv[1])
assert F in (1,2,3)
def sign(c):return 1-2*c
def delta(d,s,e,j=0,c=0):
    return tuple(x+s*y+(sign(c) if i==j else 0) for i,(x,y) in enumerate(zip(d,e),2))
def next_states(state,i):
    c,f,l,d=state
    for p,e in S[i]:
        if l+1<=4 and (f or l+1<F):
            g=delta(d,sign(1-c),e,p+1,1-c)
            if max(map(abs,g))<=M:yield (c,f,l+1,g)
        for s in (c,1-c):
            t=l+1+(p if s==c else 0);u=1+(p if s!=c else 0)
            if (t>5 if f else t!=F) or u>4:continue
            g=delta(d,sign(s),e,t if f else 0,c)
            if max(map(abs,g))<=M:yield (1-c,f or t,u,g)
states=[];index={}
def ident(x):
    if x not in index:index[x]=len(states);states.append(x)
    return index[x]
def bit(x):return 1<<ident(x)
@lru_cache(None)
def step(j,i):
    b=0
    for t in next_states(states[j],i):b|=bit(t)
    return b
def bits(b):
    while b:
        x=b&-b;b-=x;yield x.bit_length()-1
root=bit((0,0,0,(0,0,0,0)))
j=0
while j<len(states):
    for i in range(len(S)):step(j,i)
    j+=1
print(len(states),len(S));print(*rs);print(root.bit_count(),*bits(root))
u=(0,2,0,-1);v=(0,1,0,-1);w=(1,1,0,-1)
V=tuple(x-int(j==F+1) for j,x in enumerate(u,2))
D=[(0,0,0,0),(-1,1,1,-1),(-1,2,-1,0),(0,1,-2,1)]
for r in (0,2):
    targets=[]
    for c in ((0,1) if F==2 else (1,)):
        for t in ((-1,1) if r==0 else (0,)):
            for e in (D if F==2 and c==1 else [(0,0,0,0)]):
                d=tuple(x+sign(c)*y+t*z+a for x,y,z,a in zip(V,v,w,e))
                targets.append(index[(c,F,2,d)])
    print(len(targets),*targets)
for j in range(len(states)):
    for i in range(len(S)):
        z=step(j,i);print(z.bit_count(),*bits(z))
