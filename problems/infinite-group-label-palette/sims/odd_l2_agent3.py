"""Child-owned affine profiles for mixed ordinary L2 expansions.
Pure Python, standard library. See odd-l2-orientation-agent3.md.
"""
from collections import defaultdict, deque
from itertools import product
from math import gcd
from random import Random
R,B,G=range(3)

def edge(u,v):return tuple(sorted((u,v)))

def skeleton(root,children):
    a,b,c=root;es={edge(a,b),edge(a,c),edge(b,c)};seen=set(root)
    for v,u,w in children:
        assert v not in seen and edge(u,w) in es
        seen.add(v);es.update((edge(v,u),edge(v,w)))
    return es

def reroot(root,children,wanted):
    """Linear-size clique-tree rerooting; returns root and parent-pair order."""
    bags=[tuple(root)];adj=[[]];where={edge(u,v):0 for u,v in [(root[0],root[1]),(root[0],root[2]),(root[1],root[2])]}
    for v,u,w in children:
        j=len(bags);p=where[edge(u,w)];bags.append((v,u,w));adj.append([p]);adj[p].append(j)
        where[edge(v,u)]=where[edge(v,w)]=j
    j=where[edge(*wanted)];out=[];stack=[(j,-1)]
    while stack:
        i,p=stack.pop()
        if p>=0:
            shared=sorted(set(bags[i])&set(bags[p]));assert len(shared)==2
            v,=set(bags[i])-set(shared);out.append((v,*shared))
        stack.extend((k,i) for k in adj[i] if k!=p)
    return bags[j],out

def interp(n,x,y):
    assert n>=3
    z=[x]
    while len(z)<n-2:z.append(next(c for c in range(3) if c!=z[-1]))
    z.append(next(c for c in range(3) if c not in (z[-1],y)))
    return z+[y]

def neutral(L,arm=False):
    if arm:
        if L==1:return (R,)
        z=[R,G]
        while len(z)<L:z.append(next(c for c in range(3) if c!=z[-2]))
        return tuple(z)
    assert L>=4
    if L==4:return R,G,G,R
    if L==5:return R,B,G,G,R
    if L%2==0:a=interp(L//2,R,G);b=interp(L//2,G,R)
    else:a=interp((L+1)//2,R,R);b=interp((L-1)//2,G,G)
    return tuple((a if i%2==0 else b)[i//2] for i in range(L))

def odd_heads(mult,C):
    """Each extra piece indexed (u,v,i), 1<=i<m_uv. Heads are marker endpoints.
    E-E pieces may have a subset of both endpoints marked; here leave them red.
    """
    h={}
    for (u,v),m in mult.items():
        assert m%2==1
        if u in C or v in C:
            w=u if u in C else v
            for i in range(1,m):h[u,v,i]=(w,)
    return h

def parity_heads(mult,C):
    """No E contributions: orient all C-incident extras to C with even load.
    Returns None exactly when this restricted parity system is infeasible."""
    h={};load=defaultdict(int);adj=defaultdict(list)
    for (u,v),m in mult.items():
        for i in range(1,m):
            k=u,v,i
            if u in C and v in C:
                h[k]=(u,);load[u]^=1;adj[u].append((v,k));adj[v].append((u,k))
            elif u in C or v in C:
                w=u if u in C else v;h[k]=(w,);load[w]^=1
    seen=set()
    for root in sorted(C):
        if root in seen:continue
        seen.add(root);order=[root];par={}
        for v in order:
            for w,k in adj[v]:
                if w not in seen:seen.add(w);order.append(w);par[w]=(v,k)
        for v in reversed(order[1:]):
            if load[v]:
                w,k=par[v];h[k]=(w if h[k]==(v,) else v,);load[v]^=1;load[w]^=1
        if load[root]:return None
    assert not any(load.values());return h

def construct(root,children,mult,direct,C,heads=None,decor=()):
    """Construct the actual edge list and colors; verify all hypothesis counts.
    decor: (u,v,L) with v=None a private arm, else length>=4 (returns permitted).
    C is the pure/affine shore, complement E is mixed/affine. Root is rerooted
    so it contains a retained direct edge and exactly one C vertex.
    """
    es=skeleton(root,children);assert set(mult)==es and all(m>=1 for m in mult.values())
    n=len(children)+3;C=set(C);E=set(range(n))-C;direct={edge(*e) for e in direct}
    assert all((u in C)!=(v in C) for u,v in direct)
    root_direct=next((e for e in direct if set(e)<=set(root)),None);assert root_direct is not None
    assert len(set(root)&C)==1
    u,=set(root)&C;v=next(x for x in root_direct if x!=u);w,=set(root)-{u,v}
    assert v in E and w in E
    if heads is None:heads=odd_heads(mult,C)
    degree=[0]*n
    for (a,b),m in mult.items():degree[a]+=m;degree[b]+=m
    for a,b in direct:degree[a]+=1;degree[b]+=1
    for a,b,L in decor:
        assert L>=1 if b is None else L>=4
        degree[a]+=1
        if b is not None:degree[b]+=1
        if b is None and L==1 and a in C:assert degree[a]>=1 # check final below
    for a,b,L in decor:
        if b is None and L==1 and a in C:assert degree[a]%2==0
    baseline={}
    def setbase(a,b,x,y):baseline[edge(a,b)]=(x,y) if a<b else (y,x)
    setbase(u,v,B,R);setbase(v,w,G,G);setbase(w,u,B,R)
    for x,a,b in children:
        setbase(a,x,R,B);setbase(b,x,R,B if x in C else G)
    assert set(baseline)==es
    pieces=[];words=[];loads=[0]*n
    for a,b in sorted(direct):pieces.append((a,b,1));words.append((B if (a,b)==root_direct else R,))
    for (a,b),m in sorted(mult.items()):
        pieces.append((a,b,2));words.append(baseline[a,b])
        for i in range(1,m):
            h=tuple(heads.get((a,b,i),()));assert len(set(h))==len(h) and set(h)<={a,b}
            if a in C or b in C:
                assert len(h)<=1
                if not h:assert all(degree[x]%2==1 for x in (a,b) if x in C)
            for x in h:loads[x]+=1
            pieces.append((a,b,2));words.append((G if a in h else R,G if b in h else R))
    for x in C:assert loads[x]%2==0
    for x in E:assert gcd(degree[x]-2,1+loads[x])==1
    for a,b,L in decor:pieces.append((a,b,L));words.append(neutral(L,b is None))
    actual=[];cnt=defaultdict(lambda:[0,0,0]);fresh=n;seen=set()
    for (a,b,L),word in zip(pieces,words):
        assert len(word)==L;z=a
        for i,c in enumerate(word):
            if i==L-1 and b is not None:y=b
            else:y=fresh;fresh+=1
            e=edge(z,y);assert z!=y and e not in seen;seen.add(e);actual.append((z,y,c));cnt[z][c]+=1;cnt[y][c]+=1;z=y
    for x in range(n):assert cnt[x][B]==(2 if x in C else 1) and cnt[x][G]==loads[x]+(0 if x in C else 1) and sum(cnt[x])==degree[x]
    for a,b,_ in actual:assert gcd(*(x-y for x,y in zip(cnt[a],cnt[b])))==1
    return actual

def main():
    rng=Random(395421102);graphs=edges=parity_graphs=roots=0
    for m in range(1,7):
        es=[(0,1),(0,2),(1,2)];D=[e for i,e in enumerate(es) if m>>i&1]
        for C0 in [set(i for i in range(3) if p>>i&1) for p in range(1,7)]:
            if all((u in C0)!=(v in C0) for u,v in D):
                C=C0 if len(C0)==1 else set(range(3))-C0
                for ms in product((1,3,5),repeat=3):
                    ans=construct((0,1,2),[],dict(zip(es,ms)),D,C);roots+=1;edges+=len(ans)
    for _ in range(2000):
        n=rng.randrange(3,121);root=(0,1,2);children=[];es=[(0,1),(0,2),(1,2)]
        for v in range(3,n):
            a,b=rng.choice(es);children.append((v,a,b));es.extend((edge(v,a),edge(v,b)))
        C={x for x in range(n) if rng.random()<.5}
        D=[e for e in es if ((e[0] in C)!=(e[1] in C)) and rng.random()<.5]
        if not D:continue
        root,children=reroot(root,children,rng.choice(D))
        if len(set(root)&C)==2:C=set(range(n))-C
        mult={e:rng.choice((1,1,3,5,7)) for e in es}
        decor=[]
        for x in range(n):
            if rng.random()<.4:decor.append((x,None,rng.randrange(2,12)))
            if rng.random()<.2:decor.append((x,rng.randrange(n),rng.randrange(4,12)))
        ans=construct(root,children,mult,D,C,decor=decor);graphs+=1;edges+=len(ans)
        # Mixed parity: choose each edge extra count freely, then use exact parity orientation.
        mm={e:rng.randrange(1,6) for e in es};h=parity_heads(mm,C)
        if h is not None:
            ans=construct(root,children,mm,D,C,heads=h,decor=decor);parity_graphs+=1;edges+=len(ans)
    # Verify parity orientation iff component edge-load parity, independently brute for small extras.
    tests=0
    for _ in range(600):
        n=rng.randrange(2,7);C={x for x in range(n) if rng.random()<.6};mm={edge(u,v):rng.randrange(1,3) for u in range(n) for v in range(u+1,n) if rng.random()<.4}
        var=[(u,v,i) for (u,v),m in mm.items() for i in range(1,m) if u in C and v in C];fixed=[u if u in C else v for (u,v),m in mm.items() for i in range(1,m) if (u in C)!=(v in C)]
        want=False
        for orient in product(range(2),repeat=len(var)):
            z=defaultdict(int)
            for x in fixed:z[x]^=1
            for e,j in zip(var,orient):z[e[j]]^=1
            if not any(z.values()):want=True;break
        assert (parity_heads(mm,C) is not None)==want;tests+=1
    print('PASS roots',roots,'odd_graphs',graphs,'mixed_parity_graphs',parity_graphs,'literal_edges',edges,'brute_parity',tests)
if __name__=='__main__':main()
