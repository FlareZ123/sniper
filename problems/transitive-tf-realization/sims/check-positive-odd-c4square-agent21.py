#!/usr/bin/env python3
"""105 exact missing certificates in the positive-odd theorem, B=C4^2."""
from itertools import product
from pathlib import Path

B=list(product(range(4),repeat=2)); I=tuple(range(16)); E=set(I)
add=[[4*((x+a)%4)+(y+b)%4 for a,b in B] for x,y in B]
neg=tuple(4*(-x%4)+(-y%4) for x,y in B)
GL=[tuple(4*((a*x+b*y)%4)+(c*x+d*y)%4 for x,y in B)
    for a,b,c,d in product(range(4),repeat=4) if (a*d-b*c)%2]
assert len(set(GL))==96
inverse={g:tuple(g.index(i) for i in I) for g in GL}
invols=[g for g in GL if all(g[g[i]]==i for i in I)]
remaining={(g,c,v) for g in invols for c in I if add[c][c]==0 and g[c]==c
           for v in I if add[g[v]][v]==0}
assert len(invols)==28 and len(remaining)==544
classes=[]
while remaining:
    g,c,v=min(remaining);orbit=set()
    for h in GL:
        b=tuple(h[g[inverse[h][i]]] for i in I)
        for u in I:orbit.add((b,h[c],add[h[v]][add[u][neg[b[u]]]]))
    assert orbit<=remaining;remaining-=orbit;classes.append((g,c,v,len(orbit)))
assert len(classes)==38 and sum(s for _,_,_,s in classes)==544
positive={j for j,(g,c,v,s) in enumerate(classes) if g!=I or v==c}
assert len(positive)==35

MASKS={}
for line in Path(__file__).with_name('positive-odd-c4square-masks-agent21.txt').read_text().splitlines():
    mod,body=line.split();mod=tuple(map(int,mod.split('.')));rows=[p.split(':') for p in body.split(',')]
    assert mod not in MASKS
    MASKS[mod]={int(j):(int(r,16),int(w,16)) for j,r,w in rows}
    assert len(MASKS[mod])==len(rows) and set(MASKS[mod])==positive
assert set(MASKS)=={(3,),(5,),(3,3)}

for mod,ms in MASKS.items():
    P=list(product(*(range(m) for m in mod)));p=len(P);idx={x:i for i,x in enumerate(P)};n=16*p;H=2*n
    A=[[16*idx[tuple((a+b)%m for a,b,m in zip(x,y,mod))]+add[i][j]
        for y in P for j in I] for x in P for i in I]
    N=[16*idx[tuple(-a%m for a,m in zip(x,mod))]+neg[i] for x in P for i in I]
    E=set(range(n))
    for j,(rm,wm) in sorted(ms.items()):
        g,c,v,_=classes[j]; alpha=[16*q+g[x] for q in range(p) for x in I]
        D={A[alpha[x]][N[x]] for x in E};L=D|{A[v][d] for d in D}
        psi=[N[alpha[x]] for x in range(n)];theta=[A[alpha[x]][A[v][c]] for x in range(n)]
        assert 0<=rm<1<<n and 0<=wm<1<<n
        R={x for x in E if rm>>x&1};W={x for x in E if wm>>x&1};F=E-W
        assert not R&L and {psi[x] for x in R}==R and {theta[x] for x in W}==W
        def mul(x,y):
            e,z=divmod(x,n);f,w=divmod(y,n)
            return (e^f)*n+A[A[z][N[w] if e else w]][c if e and f else 0]
        G=[[mul(x,y) for y in range(H)] for x in range(H)];inv=[row.index(0) for row in G]
        sig=alpha+[n+A[alpha[x]][v] for x in range(n)]
        assert all(sig[sig[x]]==x for x in range(H))
        assert all(sig[G[x][y]]==G[sig[x]][sig[y]] for x in range(H) for y in range(H))
        T=R|{n+x for x in F};M=[[G[y][inv[x]] in T for y in range(H)] for x in range(H)]
        X=[[M[x][sig[y]] for y in range(H)] for x in range(H)]
        assert all(not X[x][x] for x in range(H))
        assert all(X[x][y]==X[y][x] for x in range(H) for y in range(H))
        assert len({tuple(row) for row in X})==H
        assert len({tuple(X[x][y] or x==y for y in range(H)) for x in range(H)})==H
        adj=[[] for _ in range(2*H)]
        for x in range(H):
            for y in range(H):
                if M[x][y]:adj[x].append(H+y);adj[H+y].append(x)
        seen={0};todo=[0]
        while todo:
            for y in adj[todo.pop()]:
                if y not in seen:seen.add(y);todo.append(y)
        assert len(seen)==2*H
        colors=[2]+[0]*(H-1)+[1]*H;prev=0
        while len(set(colors))!=2*H:
            k=len(set(colors));assert k>prev;prev=k
            d={};keys=[(colors[i],tuple(sorted(colors[z] for z in adj[i]))) for i in range(2*H)]
            colors=[d.setdefault(s,len(d)) for s in keys]
        print(mod,j,'PASS',len(seen),'cover vertices',sum(X[0]),'degree')
    print('PASS',mod,len(ms),'all admissible classes')
print('PASS: 105 exact missing positive-odd C4-square certificates')
