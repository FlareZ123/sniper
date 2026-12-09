"""Standalone exact PSL2(64) certificate for the 360 x 728 split."""
q=64
N=q*(q*q-1)
def field(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&q: a^=67
    return z
m=[[field(a,b) for b in range(q)] for a in range(q)]
assert all(1 in m[a] for a in range(1,q))
inv=[0]+[m[a].index(1) for a in range(1,q)]
def pack(a,b,c,d): return a<<18|b<<12|c<<6|d
def unpack(x): return x>>18,x>>12&63,x>>6&63,x&63
def mul(x,y):
    a,b,c,d=unpack(x);e,f,g,h=unpack(y)
    return pack(m[a][e]^m[b][g],m[a][f]^m[b][h],m[c][e]^m[d][g],m[c][f]^m[d][h])
def det(x):
    a,b,c,d=unpack(x);return m[a][d]^m[b][c]
I=pack(1,0,0,1)
def powers(x,n):
    z=[I]
    for _ in range(n-1):z.append(mul(z[-1],x))
    assert len(set(z))==n and mul(z[-1],x)==I
    return z
T=powers(pack(2,0,0,inv[2]),63)
H=T[::7];K=[mul(pack(1,u,0,1),v) for u in range(q) for v in T[::9]]
X=[254150,811070,2119589,1245790,2255996]
Y=[4160,254144,176448,262209,265857,265921,786686,787326,787390,1311083,1311915,1312235,262145]
L=[262145,503809,499713,266241]
t=16259
assert all(det(x)==1 for x in H+K+X+Y+L+[t])
assert I in L and len(set(L))==4 and all(mul(x,y) in L for x in L for y in L)
A={mul(h,x) for h in H for x in X}; B={mul(y,k) for y in Y for k in K}
assert len(A)==45 and len(B)==5824
orbit={b:min(mul(l,b) for l in L) for b in B}
assert all(mul(l,b) in B for l in L for b in B)
reps=sorted(set(orbit.values()));index={r:i for i,r in enumerate(reps)}
ids={b:index[r] for b,r in orbit.items()}
adj=[set() for _ in reps];witness={}
for b in sorted(B):
    c=mul(t,b)
    if c in B and ids[c]!=ids[b]:
        i,j=ids[b],ids[c];adj[i].add(j);adj[j].add(i)
        witness[tuple(sorted((i,j)))]=b
adj=[sorted(z) for z in adj]
# Standard blossom augmentations, with independent checks of final matching.
def perfect_matching(adj):
    n=len(adj);match=[-1]*n
    for v in range(n):
        if match[v]<0:
            for u in adj[v]:
                if match[u]<0:
                    match[u]=v;match[v]=u;break
    for root in range(n):
        if match[root]>=0: continue
        p=[-1]*n;base=list(range(n));used=[False]*n
        queue=[root];used[root]=True;end=-1
        def lca(a,b):
            seen=set()
            while True:
                a=base[a];seen.add(a)
                if match[a]<0: break
                a=p[match[a]]
            while base[b] not in seen: b=base[p[match[b]]]
            return base[b]
        for v in queue:
            for u in adj[v]:
                if base[v]==base[u] or match[v]==u: continue
                if u==root or (match[u]>=0 and p[match[u]]>=0):
                    b=lca(v,u);marked=set()
                    def mark(x,child):
                        while base[x]!=b:
                            marked.update((base[x],base[match[x]]));p[x]=child
                            child=match[x];x=p[match[x]]
                    mark(v,u);mark(u,v)
                    for i in range(n):
                        if base[i] in marked:
                            base[i]=b
                            if not used[i]: used[i]=True;queue.append(i)
                elif p[u]<0:
                    p[u]=v
                    if match[u]<0: end=u;break
                    u=match[u];used[u]=True;queue.append(u)
            if end>=0:break
        assert end>=0
        while end>=0:
            v=p[end];nxt=match[v];match[v]=end;match[end]=v;end=nxt
    assert all(match[v] in adj[v] and match[match[v]]==v for v in range(n))
    return match
match=perfect_matching(adj)
D={witness[i,j] for i,j in enumerate(match) if i<j}
assert len(D)==728
assert len({ids[mul(u,d)] for u in (I,t) for d in D})==len(reps)==1456
Ap={mul(mul(a,l),u) for a in A for l in L for u in (I,t)}
assert len(Ap)==360 and len(Ap)*len(D)==N
seen=set()
for a in Ap:
    for d in D:
        z=mul(a,d);assert det(z)==1 and z not in seen;seen.add(z)
assert len(seen)==N
order=1;z=t
while z!=I:
    z=mul(z,t);order+=1
assert order!=2
print('t order',order,'orbit vertices',len(reps),'degree histogram', {d:sum(len(a)==d for a in adj) for d in sorted(set(map(len,adj)))})
print(len(Ap),len(D),len(seen),'exact products verified')
