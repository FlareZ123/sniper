from collections import deque
from itertools import combinations_with_replacement
import json,sys,time

def graph(k,q):
    vertices=[(i,a,b) for i in range(k) for a in range(q) for b in range(q)]
    n=len(vertices)
    adj=[{v} for v in range(n)]
    for v,(i,a,b) in enumerate(vertices):
        for w in range(v):
            j,x,y=vertices[w]
            if i==j or (b+y-a*x-i*x*x-j*a*a)%q==0:
                adj[v].add(w);adj[w].add(v)
    return vertices,[sorted(s) for s in adj]

def solve2(adj):
    n=len(adj)
    pairs=list(combinations_with_replacement(range(n),2))
    pairid={p:i for i,p in enumerate(pairs)}
    moves=[]
    for a,b in pairs:
        moves.append(sorted({pairid[tuple(sorted((x,y)))] for x in adj[a] for y in adj[b]}))
    total=len(pairs)*n
    wins=[bytearray(total),bytearray(total)]
    rem=[len(adj[r]) for p in pairs for r in range(n)]
    todo=deque()
    for p,(a,b) in enumerate(pairs):
        for r in {a,b}:
            for t in (0,1):
                s=p*n+r;wins[t][s]=1;todo.append((t,s))
    while todo:
        t,s=todo.popleft();p,r=divmod(s,n)
        if t==0:
            for rp in adj[r]:
                sp=p*n+rp
                if wins[1][sp]: continue
                rem[sp]-=1
                if rem[sp]==0:
                    wins[1][sp]=1;todo.append((1,sp))
        else:
            for pp in moves[p]:
                sp=pp*n+r
                if not wins[0][sp]:
                    wins[0][sp]=1;todo.append((0,sp))
    winning=[list(pairs[p]) for p in range(len(pairs)) if all(wins[0][p*n:(p+1)*n])]
    return {'order':n,'two_cop_win':bool(winning),'winning_placements':len(winning),
            'losing_cop_turn_states':total-sum(wins[0]),'losing_robber_turn_states':total-sum(wins[1])}

if __name__=='__main__':
    k,q=map(int,sys.argv[1:]);vs,adj=graph(k,q)
    start=time.monotonic();result=solve2(adj);result.update(k=k,q=q,seconds=time.monotonic()-start)
    print(json.dumps(result,sort_keys=True))
