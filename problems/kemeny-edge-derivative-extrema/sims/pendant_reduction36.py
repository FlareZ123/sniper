#!/usr/bin/env python3
"""Exact finite obligations for Agent36's all-order pendant-edge reduction.

No floating-point calculations and no external dependencies. The analytic
arguments reduce k>=16 and t>=100 to a monotone path-prefix bound.
For smaller k,t the degree-profile relaxation bounds every 2-connected block.
The remaining orders are enumerated as all labelled simple graphs.
"""
from fractions import Fraction as Q
from itertools import combinations

def prefix(k, t):
    l = k - 1
    q = t + 2*l
    return 2*sum((1-Q(2*j-1,q))**2 for j in range(1,l+1)) - 2 + Q(3,q)

def lollipop_best(n):
    return max(prefix(n-k+1,k*(k-1)) +
               Q(2*(k-1)**3, (k*(k-1)+2*(n-k))**2)
               for k in range(1,n))

def resistance_upper(k,d,e,adj):
    common = max(0,d+e-k+2*(1-adj))
    denom = 2*adj+common
    return min(Q(k,4),Q(2,denom)) if denom else Q(k,4)

def degree_dp(k,d):
    # Fix root degree d and classify the other k-1 vertices into d neighbors
    # and k-1-d nonneighbors. Enumerate all permitted degree lists by DP.
    states = {0:Q(0)}
    for adj in [1]*d + [0]*(k-1-d):
        nxt = {}
        for total,value in states.items():
            for e in range(2,k-1+adj):  # nonneighbor <= k-2, neighbor <= k-1
                new = total+e
                w = value+e*resistance_upper(k,d,e,adj)
                if new not in nxt or w > nxt[new]:
                    nxt[new] = w
        states=nxt
    return states

def upper(k,s,t,tables):
    q=s+t
    cap=Q(k,4)
    vals=[]
    for d,dp in tables.items():
        if s-d not in dp:
            continue
        # F_a <= (1-p_a) sum_{v != a} p_v R(a,v), also
        # F_a <= (1-p_a)^2 max R(a,v); p_a >= d/q.
        vals.append(min(Q(q-d,q*q)*(dp[s-d]+t*cap),
                        cap*Q(q-d,q)**2))
    if not vals:
        return None
    # Rayleigh: R(x,y)>=2/k; energy <=2 V gives V>=1/k.
    return 2*max(vals)-Q(1,k)

def connected_after_delete(adj, deleted):
    n=len(adj)
    allowed=((1<<n)-1) ^ (0 if deleted is None else 1<<deleted)
    seed=allowed & -allowed
    seen=seed
    todo=seed
    while todo:
        bit=todo & -todo
        todo-=bit
        v=bit.bit_length()-1
        new=adj[v]&allowed&~seen
        seen|=new
        todo|=new
    return seen==allowed

def all_biconnected(k):
    edges=list(combinations(range(k),2))
    for mask in range(1<<len(edges)):
        adj=[0]*k
        for bit,(i,j) in enumerate(edges):
            if (mask>>bit)&1:
                adj[i]|=1<<j
                adj[j]|=1<<i
        d=[a.bit_count() for a in adj]
        if min(d)<2 or not connected_after_delete(adj,None):
            continue
        if not all(connected_after_delete(adj,i) for i in range(k)):
            continue
        yield adj,d

def grounded_inverse(adj,d):
    n=len(adj); m=n-1
    a=[[Q(d[i] if i==j else -((adj[i]>>j)&1))
        for j in range(m)]+[Q(int(i==j)) for j in range(m)]
       for i in range(m)]
    for j in range(m):
        pivot=next(i for i in range(j,m) if a[i][j])
        a[j],a[pivot]=a[pivot],a[j]
        p=a[j][j]
        a[j]=[z/p for z in a[j]]
        for i in range(m):
            if i==j: continue
            p=a[i][j]
            if p: a[i]=[x-p*y for x,y in zip(a[i],a[j])]
    inv=[row[m:]+[Q(0)] for row in a]+[[Q(0)]*n]
    return inv

def scores(M,d,t,c):
    k=len(d)
    w=d[:]
    w[c]+=t
    q=sum(w)
    Mw=[sum(M[i][j]*w[j] for j in range(k)) for i in range(k)]
    wMw=sum(w[i]*Mw[i] for i in range(k))
    F=[M[i][i]-2*Mw[i]/q+wMw/(q*q) for i in range(k)]
    for x,y in combinations(range(k),2):
        phi=[M[i][x]-M[i][y] for i in range(k)]
        V=sum(w[i]*phi[i]**2 for i in range(k))-sum(
            w[i]*phi[i] for i in range(k))**2/q
        yield F[x]+F[y]-V

def main():
    scalar=0
    min_margin=None
    for k in range(3,16):
        # P is increasing for q>=2(k-1), so t>=100 is automatic.
        assert prefix(k,100)>Q(k,2), k
        if k<5:
            continue
        tables={d:degree_dp(k,d) for d in range(2,k)}
        for s in range(2*k,k*(k-1)+1,2):
            for t in range(0,100,2):
                if t==0 and k<=6: continue
                ub=upper(k,s,t,tables)
                if ub is None: continue
                target=prefix(k,t) if t else lollipop_best(k)
                margin=target-ub
                assert margin>0,(k,s,t,ub,target)
                scalar+=1
                if min_margin is None or margin<min_margin: min_margin=margin
    print("PASS scalar degree-profile inequalities:",scalar,"minimum strict margin",min_margin,flush=True)
    graphs=0; scores_checked=0; per_order={}
    for k in range(3,7):
        ng=0; ns=0; best=None; best_l=lollipop_best(k)
        for adj,d in all_biconnected(k):
            ng+=1
            M=grounded_inverse(adj,d)
            for value in scores(M,d,0,0):
                assert value<=best_l,(k,adj,value,best_l)
                ns+=1
                if best is None or value>best: best=value
            if k<=4:
                for t in range(2,100,2):
                    for c in range(k):
                        for value in scores(M,d,t,c):
                            assert value<=prefix(k,t),(k,adj,t,c,value,prefix(k,t))
                            ns+=1
        graphs+=ng; scores_checked+=ns
        per_order[k]=(ng,ns,str(best),str(best_l))
        print("PASS labelled biconnected graphs",k,per_order[k],flush=True)
    print("PASS all-order pendant reduction finite obligations:",
          graphs,"graphs,",scores_checked,"exact scores",flush=True)

if __name__=="__main__":
    main()
