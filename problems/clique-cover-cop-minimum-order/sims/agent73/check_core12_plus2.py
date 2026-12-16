"""Exhaustive two-vertex extensions of the two forced order-12 core types.

Labels are 0..3,4..7,8..11 in the three original cliques; new vertices12,13.
Only true graph symmetries and explicit surviving dominating-pair exclusions
reduce extension cases. The full graph, not merely its core, is solved.
"""
from collections import Counter
from itertools import combinations,combinations_with_replacement
import json,time,sys
from check_core_small import dominating_pairs

def core(kind):
    n=12;adj=[1<<i for i in range(n)]
    for group in (range(4),range(4,8),range(8,12)):
        mask=sum(1<<i for i in group)
        for i in group:adj[i]|=mask
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    if kind==0:
        bits=[(a,b) for a in range(2) for b in range(2)]
        for i,(x,y) in enumerate(bits):
            for j,(xx,z) in enumerate(bits):
                if x==xx:edge(i,4+j)
            for j,(yy,z) in enumerate(bits):
                if y==yy:edge(i,8+j)
        for i,(x,z) in enumerate(bits):
            for j,(y,zz) in enumerate(bits):
                if z==zz:edge(4+i,8+j)
    else:
        for i in range(4):
            for j in range(4):
                if i in (j,(j+1)%4):edge(i,4+j)
            for p in range(2):
                for q in range(2):
                    if i%2==p:edge(i,8+2*p+q)
                    if i%2==q:edge(4+i,8+2*p+q)
    return adj

def extend(base,parts,masks,join):
    adj=base[:]+[1<<12,1<<13]
    for a,(p,mask) in enumerate(zip(parts,masks),12):
        own=15<<(4*p)
        for i in range(12):
            if (own|mask)>>i&1:adj[a]|=1<<i;adj[i]|=1<<a
    if parts[0]==parts[1] or join:adj[12]|=1<<13;adj[13]|=1<<12
    return adj

def mask_choices(indices):
    return [sum(((m>>j)&1)<<i for j,i in enumerate(indices)) for m in range(1<<len(indices))]

def two_turn(adj):
    n=len(adj)
    for a,b in combinations_with_replacement(range(n),2):
        unsafe=adj[a]|adj[b]
        safe=[r for r in range(n) if not(unsafe>>r&1)]
        if not safe:return (a,b),{}
        reacha=[i for i in range(n) if adj[a]>>i&1]
        reachb=[i for i in range(n) if adj[b]>>i&1]
        options=[(adj[x]|adj[y],x,y) for x in reacha for y in reachb]
        strat={}
        for r in safe:
            move=next(((x,y) for mask,x,y in options if adj[r]&~mask==0),None)
            if move is None:break
            strat[r]=move
        else:return (a,b),strat
    return None

def verify_two_turn_certificate(adj,cert):
    if cert is None:raise ValueError('missing two-turn certificate')
    (a,b),moves=cert;n=len(adj)
    if not (0<=a<n and 0<=b<n):raise ValueError('bad initial placement')
    neighborhoods=[{v for v in range(n) if mask>>v&1} for mask in adj]
    safe=set(range(n))-neighborhoods[a]-neighborhoods[b]
    if set(moves)!=safe:raise ValueError('incomplete robber-start coverage')
    for r,(x,y) in moves.items():
        if x not in neighborhoods[a] or y not in neighborhoods[b]:raise ValueError('illegal cop move')
        if not neighborhoods[r]<=neighborhoods[x]|neighborhoods[y]:raise ValueError('uncovered robber response')
    return True

def run(which):
    spec={
      'zero_different':(0,(0,1),list(range(8,12)),list(range(8,12))),
      'one_same_endpoint':(1,(0,0),list(range(4,12)),list(range(4,12))),
      'one_two_endpoints':(1,(0,1),list(range(4,12)),list(range(4))+list(range(8,12))),
      'one_endpoint_opposite':(1,(0,2),list(range(4,8)),list(range(8))),
    }
    kind,parts,ia,ib=spec[which];base=core(kind);counts=Counter();examples=[]
    dom=dominating_pairs(base);start=time.monotonic()
    for ma in mask_choices(ia):
        for mb in mask_choices(ib):
            for join in ([False] if parts[0]==parts[1] else [False,True]):
                counts['extensions']+=1
                adj=extend(base,parts,(ma,mb),join)
                if any((adj[u]|adj[v])==16383 for u,v in dom):counts['core_dominating_pair']+=1;continue
                if dominating_pairs(adj):counts['other_dominating_pair']+=1;continue
                cert=two_turn(adj)
                if cert:
                    verify_two_turn_certificate(adj,cert)
                    counts['two_turn']+=1;continue
                raise ValueError(('no two-turn certificate',which,ma,mb,join,adj))
                if counts['extensions']%8192==0:print(json.dumps({'progress':which,'counts':dict(counts),'seconds':time.monotonic()-start}),flush=True)
    return {'case':which,'counts':dict(counts),'examples':examples,'seconds':time.monotonic()-start}

if __name__=='__main__':print(json.dumps(run(sys.argv[1]),sort_keys=True))
