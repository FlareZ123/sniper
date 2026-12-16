#!/usr/bin/env python3
"""Necessary-condition exhaustion for concentrated E_J=2, internal rank 2.
All B ports are single, charged, and assigned injectively to anchor leaves.
Rank-two connector has minimum degree two, kernel theta/figure-eight/dumbbell.
Enumerate all subdivisions through n=14 (b<=4, c<=2b+2).
"""
from itertools import combinations, product, permutations
from collections import Counter

def comps(n,k,lo=1):
    if k==1:
        if n>=lo: yield (n,)
        return
    for a in range(lo,n-lo*(k-1)+1):
        for tail in comps(n-a,k-1,lo): yield (a,)+tail

def build(branches,paths):
    edges=[]; nxt=branches
    for u,v,length in paths:
        seq=[u]+list(range(nxt,nxt+length-1))+[v]
        nxt+=length-1
        for x,y in zip(seq,seq[1:]):
            if x==y or (min(x,y),max(x,y)) in edges: return None
            edges.append((min(x,y),max(x,y)))
    g=[set() for _ in range(nxt)]
    for u,v in edges: g[u].add(v);g[v].add(u)
    return g

def shapes():
    for n in range(4,15):
        # E=n+1; theta suppresses to 3 parallel links, figure eight to 2 loops,
        # dumbbell to 2 loops joined by one edge.
        for l in comps(n+1,3):
            if l!=tuple(sorted(l)) or l[1]==1:continue
            g=build(2,[(0,1,x) for x in l])
            if g is not None: yield 'theta',l,g
        for l in comps(n+1,2,3):
            if l[0]>l[1]:continue
            g=build(1,[(0,0,x) for x in l])
            if g is not None:yield 'eight',l,g
        for l in comps(n+1,3):
            a,b,c=l
            if a<3 or b<3 or a>b:continue
            g=build(2,[(0,0,a),(1,1,b),(0,1,c)])
            if g is not None:yield 'barbell',l,g

def path(g,a,b,k):
    def dfs(v,d,seen):
        if d==0:return v==b
        if v==b:return False
        if d==1:return b in g[v] and b not in seen
        return any(dfs(w,d-1,seen|{w}) for w in g[v]-seen)
    return dfs(a,k,{a})

def add(g,u,v):g[u].add(v);g[v].add(u)

def masks(g,source,maxlen):
    # all literal simple path endpoint masks, for exact path checks
    out=[set() for _ in range(maxlen+1)]
    def dfs(v,d,seen):
        out[d].add(v)
        if d==maxlen:return
        for w in g[v]-seen:dfs(w,d+1,seen|{w})
    dfs(source,0,{source});return out

def main():
    cnt=Counter(); survivors=[]
    for kind,lens,J in shapes():
        cnt['shapes']+=1
        n=len(J)
        if any(path(J,u,v,5) for u in range(n) for v in J[u] if u<v):
            cnt['J_C6']+=1;continue
        for b in range(1,5):
            if n>3*b+2:continue
            for B0 in combinations(range(n),b):
                B=set(B0);C=set(range(n))-B
                if any(not (J[v]&B) for v in C):continue
                if any(len(J[v]&B)>1 for v in B):continue
                # A B-C edge must be on a square. All B are bare single-port;
                # no b0 high port, hence no b0-B-B-C escape.
                if any(not path(J,u,v,3) for u in B for v in J[u]&C):continue
                cnt['BC_colorings']+=1
                for hue in product((0,1),repeat=b):
                    X={u for u,k in zip(B0,hue) if k==0};Y=B-X
                    if len(X)>2 or len(Y)>2:continue
                    if len(X)==2 and not X<=J[min(X)]|{min(X)}:continue
                    if any((J[u]&Y) for u in X):continue
                    if any(len(J[c]&X)>1 or len(J[c]&Y)>1 for c in C):continue
                    cnt['hue_colorings']+=1
                    # For small Y l=1/2 or large l>=3, actual anchor sizes
                    # bounded by q_A<=Q<=11. a+l<=11 suffices.
                    for a in range(max(2,len(X)),11):
                        for ell in range(max(1,len(Y)),12-a):
                            if ell>=2 and any(J[u]&Y for u in Y):continue
                            cnt['anchor_cases']+=1
                            # J=0..n-1, hubs x,y, anchor center c, X marks, Y marks
                            x,y,c=n,n+1,n+2
                            xs=list(range(n+3,n+3+a));ys=list(range(n+3+a,n+3+a+ell))
                            g=[set(z) for z in J]+[set() for _ in range(3+a+ell)]
                            add(g,x,y);add(g,y,c)
                            for v in xs:add(g,x,v);add(g,c,v)
                            for v in ys:add(g,y,v);add(g,c,v)
                            ports={}
                            for u,v in zip(sorted(X),xs):ports[u]=v;add(g,u,v)
                            for u,v in zip(sorted(Y),ys):ports[u]=v;add(g,u,v)
                            # All local required paths are necessary in this base.
                            # First reject actual C6, including anchor/hubs.
                            p=[masks(g,u,5) for u in range(len(g))]
                            if any(g[u]&p[u][5] for u in range(len(g))):
                                cnt['base_C6']+=1;continue
                            if any(v not in p[u][3] for u,v in combinations(ports.values(),2)):
                                cnt['support3_fail']+=1;continue
                            if any(w not in p[m][4] for m in ports.values() for w in range(n)):
                                # All core vertices distinct from support need 4-path,
                                # even its neighbor: support's leaf to neighbor is nonedge.
                                cnt['support4_fail']+=1;continue
                            if any(v not in p[u][5] for u,v in combinations(range(n),2) if v not in g[u]):
                                cnt['internal5_fail']+=1;continue
                            cnt['survivors']+=1
                            survivors.append((kind,lens,B0,hue,a,ell))
    print(dict(cnt));print('survivors:',survivors[:30]);print('total',len(survivors))
if __name__=='__main__':main()
