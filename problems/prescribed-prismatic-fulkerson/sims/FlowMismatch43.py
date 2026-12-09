"""Special mismatch target U=odd(X) xor {p,q}: 3SAT reduction and witnesses."""
from collections import defaultdict
from itertools import product
from random import Random
from FlowHardness43 import value, odd, sat3

def nae(*a):return 0<sum(a)<len(a)
def regular(F,n):
    g=n+1;h=n+2;k=h;E=[];chains=[]
    for a,b,c in F:
        k+=1;z=k;k+=1;t=k
        C=[(a,b,z),(-z,c,t),(-t,g,h)];W=[]
        for A in C:k+=1;W.append(k);E.append((*A,k))
        chains.append((z,t,W,C))
    # Always satisfied; after baseline clause splitting they connect all variable gadgets.
    for x in range(1,k+1):
        if x!=g:E.append((x,-x,g,-g))
    return E,k,g,h,chains

def assignment(n,k,g,h,chains,xs,gv,hv):
    b=[0]*k;b[:n]=xs;b[g-1]=gv;b[h-1]=hv
    for z,t,W,C in chains:
        for zv,tv in product((0,1),repeat=2):
            b[z-1]=zv;b[t-1]=tv
            if all(nae(*(value(l,b) for l in A)) for A in C):break
        else:return None
        for w,A in zip(W,C):b[w-1]=2-sum(value(l,b) for l in A)
    return b

def build(E,k,g,h):
    C=[(g,g,h,h),(-g,-g,-h,-h)]+[tuple(s*l for l in A) for A in E for s in (1,-1) for _ in range(4)]
    occ=defaultdict(list)
    for i,A in enumerate(C):
        for j,l in enumerate(A):occ[l].append(i)
    edges=[];pure={};N=len(C)
    for x in range(1,k+1):
        q=len(occ[x]);assert q==len(occ[-x]) and q>=4 and q%2==0
        off=N;N+=2*q
        for layer in (0,1):
            for i in range(q):
                v=off+layer*q+i;pure[v]=(x,(layer+i)%2==0);edges.append((v,off+layer*q+(i+1)%q))
                if layer==0:edges.append((v,v+q))
        for s in (1,-1):
            ports=[v for v in range(off,N) if pure[v][1]==(s==1)]
            edges.extend(zip(ports,occ[s*x]))
    deg=[0]*N
    for u,v in edges:assert u!=v;deg[u]+=1;deg[v]+=1
    assert all(d==4 for d in deg) and len({tuple(sorted(e)) for e in edges})==len(edges)
    return C,edges,pure,N

def orient(edges,pure,b):
    source={v for v,(x,pos) in pure.items() if bool(b[x-1])==pos};out=[]
    for u,v in edges:
        assert u in pure or v in pure
        if u in pure and v in pure:assert (u in source)!=(v in source)
        out.append((u,v) if u in source or v in pure and v not in source else (v,u))
    return out

def baseline_word(C,edges,pure,N,b):
    B=orient(edges,pure,b);K=len(C);H=[];proj=list(range(N))+list(range(K))
    # Clause source port = c, sink port = N+c; pure gadget vertices unchanged.
    for u,v in B:H.append((u,N+v if v<K else v))
    adj=[[] for _ in proj]
    for i,(u,v) in enumerate(H):adj[u].append((v,i));adj[v].append((u,i))
    assert all(len(adj[v])==(4 if v in pure else 2) for v in range(len(proj)))
    seen=set();st=[(0,None)];out=[]
    while st:
        u,_=st[-1]
        while adj[u] and adj[u][-1][1] in seen:adj[u].pop()
        if adj[u]:v,i=adj[u].pop();seen.add(i);st.append((v,i))
        else:out.append(st.pop())
    assert len(seen)==len(edges);out.reverse()
    w=[proj[u] for u,_ in out[:-1]];ids=[i for _,i in out[1:]]
    assert len(w)==2*N and all(w.count(i)==2 for i in range(N))
    assert odd(w,set(range(N)))==set(pure)
    return w,ids

def target_witness(C,edges,pure,N,b,w,ids):
    B=orient(edges,pure,b);ind=[0]*N
    for u,v in B:ind[v]+=1
    U=set(pure)|{0,1}
    assert all(ind[v] in ((0,4) if v in U else (2,)) for v in range(N))
    z=[B[e]!=(w[i],w[(i+1)%len(w)]) for i,e in enumerate(ids)]
    W={v for i,v in enumerate(w) if z[i]!=z[i-1]}
    assert odd(w,W)==U
    return len(W)

if __name__=='__main__':
    for a,b,c,g,h in product((0,1),repeat=5):
        assert nae(a,b,c,g,h)==any(nae(a,b,z) and nae(1-z,c,t) and nae(1-t,g,h) for z,t in product((0,1),repeat=2))
    rng=Random(43);Fs=[]
    for j in range(20):Fs.append([tuple(s*x for s,x in zip([rng.choice((-1,1)) for _ in range(3)],rng.sample(range(1,4),3))) for _ in range(rng.randrange(1,4))])
    Fs.append([tuple(s*x for s,x in zip(signs,(1,2,3))) for signs in product((-1,1),repeat=3)])
    sat=unsat=0
    for F in Fs:
        n=3;E,k,g,h,chains=regular(F,n);C,edges,pure,N=build(E,k,g,h)
        b0=assignment(n,k,g,h,chains,[0]*n,0,1);assert b0 is not None
        assert all(sum(value(l,b0) for l in A)==2 for A in C)
        w,ids=baseline_word(C,edges,pure,N,b0)
        sol=None
        for b in product((0,1),repeat=n):
            bt=assignment(n,k,g,h,chains,b,0,0)
            assert (bt is not None)==sat3(F,b)
            if bt is not None:sol=bt
        if sol is not None:target_witness(C,edges,pure,N,sol,w,ids);sat+=1
        else:unsat+=1
    print('baseline Euler-word O(X) exact:',len(Fs),'SAT target witnesses:',sat,'UNSAT reductions:',unsat)
