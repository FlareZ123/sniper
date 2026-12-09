"""Finite diagnostics only; the all-length theorem is analytic."""
from itertools import product, combinations, combinations_with_replacement
P = 1000003

def rank_mod(rows):
    a = [[x % P for x in row] for row in rows]
    r = 0
    for j in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        inv = pow(a[r][j], -1, P)
        a[r] = [(x * inv) % P for x in a[r]]
        for k in range(r+1, len(a)):
            c = a[k][j]
            if c:
                a[k] = [(x-c*y) % P for x,y in zip(a[k],a[r])]
        r += 1
    return r

def matrix(n, v):
    d = (n-1)//2
    g = [0]*n
    for i,x in enumerate(v,1):
        g[i], g[n-i] = x,-x
    G = [sum(g[:i+1]) for i in range(n)]
    cols = []
    for j in range(1,d+1):
        H = [int(i==j or i==n-1-j) for i in range(n)]
        cols.append([G[i]*H[i]-sum(g[t]*H[i-t] for t in range(i+1))
                     for i in range(n)])
    return list(zip(*cols)),sum(G[i]!=0 for i in range(1,d+1))

cases=0
for n in range(3,19):
    d=(n-1)//2
    minimum=d
    for v in product((-1,0,1), repeat=d):
        if next((x for x in v if x),0)!=1:
            continue
        M,s=matrix(n,v)
        r=rank_mod(M)
        assert r>=max(s,d-s),(n,v,r,s)
        minimum=min(minimum,r)
        cases+=1
    print('n',n,'minimum modular rank',minimum,'bound',(d+1)//2)
print('rank PASS',cases)
# Integer-weight distributions: check every pair of witness edges (including equal).
# In the concentrated case one edge is the pair of two heaviest letters.
checks=[0,0]
for k in range(2,7):
    total=9
    for bars in combinations(range(1,total),k-1):
        w=tuple(b-a for a,b in zip((0,)+bars,bars+(total,)))
        order=sorted(range(k),key=lambda i:(-w[i],i))
        delta=total-w[order[0]]
        if 2*(w[order[0]]+w[order[1]])<=2*total-delta:
            mode=0
        else:
            mode=1
        edges=list(combinations(range(k),2))
        top=tuple(sorted(order[:2]))
        pairs=(combinations_with_replacement(edges,2) if mode==0 else
               ((top,e) for e in edges))
        colors=list(product((0,1),repeat=k))
        masses=[sum(x*y for x,y in zip(w,c)) for c in colors]
        for e,f in pairs:
            good=sum(c[e[0]]!=c[e[1]] and c[f[0]]!=c[f[1]] and
                     16*m*(total-m)>=delta*total for c,m in zip(colors,masses))
            if mode==0:
                assert 16*total*good>=delta*2**k,(w,e,f,good)
            else:
                assert 4*good>=2**k,(w,e,f,good)
            checks[mode]+=1
print('cut PASS',checks)
