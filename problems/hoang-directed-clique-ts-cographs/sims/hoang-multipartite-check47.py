from itertools import product
from collections import deque
from random import Random
P,R,S=range(3)
# order A1,A2,B1,B2
start=(P,P,R,S); end=(R,S,P,P)
cycles=((S,P,R), (S,P,R), (R,S,P), (R,S,P))
# tuples index P,R,S -> successor
A=(S,P,R); B=(R,S,P)

def valid(x): return x.count(R)<=1 and x.count(S)<=1

def full(x,b): return x[2*b:2*b+2]==(P,P)

def safe(x): return full(x,0) or full(x,1)

def local(x):
    for i,p in enumerate(x):
        y=x[:i]+((A if i<2 else B)[p],)+x[i+1:]
        if valid(y):yield y

def closure(s,adj):
    seen={s};q=deque([s])
    while q:
        for y in adj(q.popleft()):
            if y not in seen:seen.add(y);q.append(y)
    return seen

states=[x for x in product(range(3),repeat=4) if valid(x)]
trap_edges=[(x,y) for x in states if safe(x) for y in local(x) if not safe(y)]
assert trap_edges and all(not list(local(y)) for x,y in trap_edges)
assert end in closure(start,local) and start in closure(end,local)
forward=[start,(P,P,R,P),(P,P,S,P),(P,P,P,P),(S,P,P,P),(R,P,P,P),end]
backward=[end,(P,S,P,P),(P,R,P,P),(P,P,P,P),(P,P,P,R),(P,P,P,S),start]
for path in [forward,backward]:
    assert all(y in local(x) for x,y in zip(path,path[1:]))
print('binary local:',len(states),'valid states;',len(trap_edges),'safe-to-unsafe edges, all traps; 6 slides each way')

# Global independent test: randomly pair incidences into shared link resources.
# Full identity-preserving graph states: binary position tuple or triangle (state,copy).
rng=Random(4712)

def tnext(x):
    s,c=x
    for t in range(3):
        if t==s:continue
        # L0 -> H0 -> L1 -> H1 -> L0
        yield (t,c if s<t else 1-c)

def canonical(k,s):return (start,end)[s] if k==2 else (s,0)

cases=pairs=0
for _ in range(100):
    kinds=rng.choice([(2,2),(2,3),(3,3),(2,3,3),(2,2,3),(3,3,3)])
    incid=[(i,s,j) for i,k in enumerate(kinds) for s in range(k) for j in range(2 if k==2 else 1)]
    parts={a:n for n,a in enumerate(incid)};unused=incid[:];rng.shuffle(unused)
    while unused:
        a=unused.pop(); choices=[b for b in unused if a[0]!=b[0]]
        if choices and rng.random()<.8:
            b=rng.choice(choices);unused.remove(b);parts[b]=parts[a]
    def sourceports(i,s):return {parts[i,s,j] for j in range(2 if kinds[i]==2 else 1)}
    def targetports(i,x):
        if kinds[i]==3:return sourceports(i,x[0])
        return {parts[i,j//2,j%2] for j in range(4) if x[j]==P}
    def compatible(xs,ports):
        used=set()
        for i,x in enumerate(xs):
            p=ports(i,x)
            if used&p:return False
            used|=p
        return True
    source=[x for x in product(*(range(k) for k in kinds)) if compatible(x,sourceports)]
    def sadd(x):
        for i,k in enumerate(kinds):
            for s in range(k):
                y=x[:i]+(s,)+x[i+1:]
                if s!=x[i] and compatible(y,sourceports):yield y
    def tadd(x):
        for i,k in enumerate(kinds):
            for z in (local(x[i]) if k==2 else tnext(x[i])):
                y=x[:i]+(z,)+x[i+1:]
                if compatible(y,targetports):yield y
    # independent source/target searches from every canonical endpoint
    can={x:tuple(canonical(k,s) for k,s in zip(kinds,x)) for x in source}
    for x in source:
        sreach=closure(x,sadd);treach=closure(can[x],tadd)
        assert all((y in sreach)==(can[y] in treach) for y in source)
        pairs+=len(source)
    cases+=1
print('global:',cases,'random restricted instances;',pairs,'ordered endpoint pairs; exact BFS agrees')
