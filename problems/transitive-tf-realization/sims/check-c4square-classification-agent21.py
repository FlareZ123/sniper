#!/usr/bin/env python3
"""Exact standard-library certificate, Bychawski Q10.15 for B=C4^2."""
from itertools import product

P=list(product(range(4),repeat=2)); n=16; I=tuple(range(n)); E=set(I)
add=[[4*((x+a)%4)+(y+b)%4 for a,b in P] for x,y in P]
neg=tuple(4*(-x%4)+(-y%4) for x,y in P)
GL=[tuple(4*((a*x+b*y)%4)+(c*x+d*y)%4 for x,y in P)
    for a,b,c,d in product(range(4),repeat=4) if (a*d-b*c)%2]
assert len(set(GL))==96
inverse={g:tuple(g.index(i) for i in I) for g in GL}
invols=[g for g in GL if all(g[g[i]]==i for i in I)]
remaining={(g,c,v) for g in invols for c in I if add[c][c]==0 and g[c]==c
           for v in I if add[g[v]][v]==0}
assert len(invols)==28 and len(remaining)==544
classes=[]
while remaining:
    g,c,v=min(remaining); orbit=set()
    for h in GL:
        b=tuple(h[g[inverse[h][i]]] for i in I)
        for u in I:
            orbit.add((b,h[c],add[h[v]][add[u][neg[b[u]]]]))
    assert orbit<=remaining
    remaining-=orbit; classes.append((g,c,v,len(orbit)))
assert len(classes)==38 and sum(s for _,_,_,s in classes)==544

# Index of the canonical class -> (rotation R mask, missing cross W mask).
POS={
 0:(0x802a,0x3da2),3:(0x010a,0xb136),5:(0x4110,0x53a8),
 7:(0xc19a,0x4fea),9:(0x94ca,0xce3e),11:(0xf44a,0x0304),
 13:(0x0a44,0xdd11),14:(0xe45a,0xc03a),15:(0x5ab0,0x343a),
 16:(0x4ea0,0x28eb),17:(0x5a4e,0x5191),19:(0xee40,0xc88c),
 20:(0x5e10,0xf6a9),21:(0x10fa,0x4969),22:(0xaee0,0xd3c7),
 23:(0x0590,0xd0e8),24:(0xf06a,0x8715),25:(0x9a58,0x2f8e),
 26:(0x1060,0xb370),27:(0x9aa0,0xe7b5),28:(0x4030,0x891f),
 29:(0x82a0,0x559c),30:(0xa25a,0x91ce),32:(0xa008,0x60cd),
 34:(0x5af2,0x0c76),37:(0x2278,0x62ed)}
NEG={1,2,4,6,8,10,12,18,31,33,35,36}
assert set(POS).isdisjoint(NEG) and set(POS)|NEG==set(range(38))

def params(g,c,v):
    D={add[g[x]][neg[x]] for x in I}; L=D|{add[v][d] for d in D}
    K={x for x in I if add[g[x]][x]==0}; p=tuple(neg[g[x]] for x in I)
    t=tuple(add[g[x]][add[v][c]] for x in I)
    return D,L,K,p,t

def orbits(S,*maps):
    S=set(S); out=[]
    while S:
        x=min(S); o={x}; todo=[x]
        while todo:
            y=todo.pop()
            for f in maps:
                z=f[y]
                if z not in o:o.add(z);todo.append(z)
        assert o<=S; S-=o;out.append(o)
    return out

def verify_positive(g,c,v,rm,wm):
    D,L,K,p,t=params(g,c,v)
    R={x for x in I if rm>>x&1}; W={x for x in I if wm>>x&1}; F=E-W
    assert {p[x] for x in R}==R and not R&L and {t[x] for x in W}==W
    H=2*n; T=R|{n+x for x in F}
    def mul(x,y):
        e,z=divmod(x,n);f,w=divmod(y,n)
        r=add[z][w if not e else neg[w]]
        if e and f:r=add[r][c]
        return (e^f)*n+r
    def inv(x):
        e,z=divmod(x,n);return e*n+(add[z][c] if e else neg[z])
    def sig(x):
        e,z=divmod(x,n);return e*n+add[g[z]][v if e else 0]
    M=[[mul(y,inv(x)) in T for y in range(H)] for x in range(H)]
    X=[[M[x][sig(y)] for y in range(H)] for x in range(H)]
    assert all(sig(sig(x))==x for x in range(H))
    assert all(sig(mul(x,y))==mul(sig(x),sig(y)) for x in range(H) for y in range(H))
    assert all(not X[x][x] for x in range(H))
    assert all(X[x][y]==X[y][x] and M[x][y]==M[sig(y)][sig(x)] for x in range(H) for y in range(H))
    assert len({tuple(row) for row in X})==H
    assert len({tuple(X[x][y] or x==y for y in range(H)) for x in range(H)})==H
    assert all(M[mul(x,a)][mul(y,a)]==M[x][y] for x in range(H) for y in range(H) for a in range(H))
    adj=[[] for _ in range(2*H)]
    for x in range(H):
        for y in range(H):
            if M[x][y]:adj[x].append(H+y);adj[H+y].append(x)
    seen={0};todo=[0]
    while todo:
        for y in adj[todo.pop()]:
            if y not in seen:seen.add(y);todo.append(y)
    assert len(seen)==2*H
    colors=[2]+[0]*(H-1)+[1]*H; prev=0
    while len(set(colors))!=2*H:
        k=len(set(colors));assert k>prev;prev=k
        d={};keys=[(colors[i],tuple(sorted(colors[j] for j in adj[i]))) for i in range(2*H)]
        colors=[d.setdefault(s,len(d)) for s in keys]
    return sum(X[0])

# Bit i represents the i-th union of the prescribed orbits. For every x,
# bits[x] records all unions containing x; points outside the orbits are zero.
def union_bits(O):
    m=1<<len(O); full=(1<<m)-1; bits=[0]*n
    for i,o in enumerate(O):
        b=sum(1<<j for j in range(m) if j>>i&1)
        for x in o:bits[x]=b
    return m,full,bits

def fixed_unions(h,q,U):
    m,full,bits=U; ok=full
    for x in I:ok&=full^(bits[x]^bits[add[h[x]][q]])
    return ok

def verify_regular_negative(g,c,v):
    D,L,K,p,t=params(g,c,v)
    U=union_bits(orbits(E-L,p)); V=union_bits(orbits(E,t))
    cover=[0]*U[0]
    for h in GL:
        if h[c]!=c:continue
        rr=[fixed_unions(h,q,U) for q in I]; ww=[fixed_unions(h,a,V) for a in I]
        for q in I:
            # For nonidentity h or nonzero q, every a is nontrivial;
            # otherwise exclude a=0, the identity on the rooted cover.
            w=0
            for a in I:
                if h!=I or q or a:w|=ww[a]
            r=rr[q]
            while r:
                b=r&-r; r-=b;cover[b.bit_length()-1]|=w
    assert all(x==V[1] for x in cover)
    return U[0]*V[0]

# Explicit universal extra affine maps for natural actions. The common linear
# part is h(x,y)=(x,-y), neither identity nor the stabilizer reflection -id.
NAT={1:{2:0},6:{8:0,10:2},12:{2:0,10:0},
     31:{1:0,3:0,9:0,11:0},36:{0:0,2:2,8:2,10:2}}
h=tuple(4*x+(-y%4) for x,y in P)
assert h in GL and h!=I and h!=neg

def verify_natural_negative(j,g,c,v):
    assert c==0
    D,L,K,p,t=params(g,c,v); shifts={add[v][d] for d in D}
    assert set(NAT[j])==shifts
    for vp in shifts:
        f=tuple(add[g[vp]][neg[x]] for x in I)
        O=orbits(E-L,p,f); a=NAT[j][vp]
        assert {add[h[x]][a] for x in L}==L
        assert all({add[h[x]][a] for x in o}==o for o in O)
    return len(shifts)

pairs=natural=0
for j,(g,c,v,s) in enumerate(classes):
    if j in POS:
        result='YES degree '+str(verify_positive(g,c,v,*POS[j]))
    else:
        count=verify_regular_negative(g,c,v); pairs+=count
        result='NO '+str(count)+' regular binary pairs'
        if c==0:
            k=verify_natural_negative(j,g,c,v);natural+=k
            result+='; '+str(k)+' natural shifts'
    print(j,g[4],g[1],c,v,s,result)
assert {j for j in NEG if classes[j][1]==0}==set(NAT)
print('PASS: 38 classes; 26 positive, 12 negative; regular pairs',pairs,'natural shifts',natural)
