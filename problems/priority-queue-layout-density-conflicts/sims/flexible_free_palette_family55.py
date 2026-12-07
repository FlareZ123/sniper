"""Strict separation for optimized vs canonical-minimum free-palette cover."""
from flexible_free_palette55 import reach_formula
from multi_palette_stack55 import overlap_edges, tracks, shared_count, INF
import heapq

def box_data(A,E):
    n=len(A); S={c:[i for i in range(n) if c in A[i]] for c in set.union(*A)}
    box={};hs={}
    for c,V in S.items():
        L={i:max([i]+[j for j in V if i<j and (i,j) in E]) for i in V}
        adj={i:[] for i in V};d={i:0 for i in V}
        for i in V:
            for j in V:
                if i<j<=L[i]:
                    a,b=(i,j) if (i,j) in E else (j,i)
                    adj[a].append(b);d[b]+=1
        Q=[-i for i in V if d[i]==0];heapq.heapify(Q);h={}
        while Q:
            i=-heapq.heappop(Q);h[i]=len(h)
            for j in adj[i]:
                d[j]-=1
                if d[j]==0:heapq.heappush(Q,-j)
        assert len(h)==len(V)
        for i in V:
            U=min([n-1]+[j-1 for j in V if i<j and (i,j) not in E and h[i]<h[j]])
            assert L[i]<=U
            box[i,c]=(L[i],U);hs[i,c]=h[i]
    return box,hs

def canonical(n,box):
    M=[max(l for (j,c),(l,u) in box.items() if i==j) for i in range(n)]
    R=list(range(n))
    for i in range(n-1,-1,-1):R[i]=max(R[i:M[i]+1])
    par=list(range(n))
    def root(i):
        while par[i]!=i:
            i=par[i]
        return i
    for (i,c),(l,u) in box.items():
        for j in range(i+1,l+1):
            if R[j]>u:par[root(j)]=root(i)
    Cs={}
    for i in range(n):Cs.setdefault(root(i),[]).append(i)
    Cs=list(Cs.values());span=[(min(C),R[min(C)]) for C in Cs]
    B={};CP={}
    for C,(a,e) in zip(Cs,span):
        G=set(range(a,e+1))
        for d,f in span:
            if a<d<=f<=e:G-=set(range(d,f))
        assert all(i in G for i in C)
        for i in C:
            CP[i]=tuple(C)
            for j,c in box:
                if j==i:
                    l,u=box[i,c];D=[x for x in G if l<=x<=u];assert D
                    B[i,c]=(min(D),max(D))
    return B,CP

def family(m,s,t):
    order=[f'H{i}' for i in range(t)]+['R']+[f'C{i}' for i in range(s)]+['A','Z']+[f'U{i}' for i in range(m,0,-1)]+['P','B']
    order += [f'{a}{i}' for i in range(1,m+1) for a in ('V','T')]
    order += ['a']+[f'u{i}' for i in range(m,0,-1)]+['b']
    order += [f'{a}{i}' for i in range(1,m+1) for a in ('v','t')]
    ix={a:i for i,a in enumerate(order)}
    height_order=[f'H{i}' for i in range(t-1,-1,-1)]+['R','A','Z']+[f'C{i}' for i in range(s-1,-1,-1)]
    height_order += [f'{a}{i}' for i in range(1,m+1) for a in ('U','V','T')]
    height_order += ['B','a','P']+[f'{a}{i}' for i in range(1,m+1) for a in ('u','v','t')]+['b']
    h={a:i for i,a in enumerate(height_order)};end={a:ix[a] for a in order};L={a:{0,1,2} for a in order}
    for a in order[:t]:end[a]=len(order)-1
    end['R']=ix['A'];L['R']={0,1,2};L['Z']={0,2}
    for i in range(s):end[f'C{i}']=ix['U1'];L[f'C{i}']={1,2}
    end['A']=ix['U1'];end['a']=ix['u1'];end['P']=ix[f'u{m}'];L['P']=L['B']={0,2};L['b']={1,2}
    for i in range(1,m+1):
        for a,b,c,f in [('U','V','T',0),('u','v','t',1)]:
            A,B,C=a+str(i),b+str(i),c+str(i)
            L[A]={0,1};L[B]={f,2};end[A]=ix[B];end[B]=ix[C]
            if a=='u' and i==m:L[A]={0,1,2}
    E={(ix[a],ix[b]) for a in order for b in order if ix[a]<ix[b]<=end[a] and h[a]<h[b]}
    expected=set()
    def edge(a,b):expected.add(tuple(sorted((ix[a],ix[b]))))
    for j in range(t):
        for a in order[t:]:edge(f'H{j}',a)
    for i in range(s):
        edge('R',f'C{i}')
        for j in range(1,m+1):edge(f'C{i}',f'U{j}')
    edge('R','A');edge('A','Z')
    for i in range(1,m+1):
        for a,b,u,v,w in [('A','B','U','V','T'),('a','b','u','v','t')]:
            for x,y in [(a,u+str(i)),(b,u+str(i)),(u+str(i),v+str(i)),(v+str(i),w+str(i))]:edge(x,y)
        edge('P',f'U{i}')
    edge('P',f'u{m}')
    assert E==expected,(set((order[i],order[j]) for i,j in E-expected),set((order[i],order[j]) for i,j in expected-E))
    assert all(L[order[i]]&L[order[j]] for i,j in E)
    A=[L[a] for a in order];box,hs=box_data(A,E);B,CP=canonical(len(A),box)
    C=CP[ix['A']]
    assert all(CP[ix[f'C{i}']]==C for i in range(s))
    assert all(CP[ix[f'U{i}']]==C and CP[ix[f'u{i}']]==C for i in range(1,m+1))
    V={i:{c:(hs[i,c],B[i,c][0]) for c in A[i]} for i in C}
    EE=overlap_edges(V,{0,1}); assert all(((ix[f'C{i}'],1),(ix[f'U{j}'],0)) in EE for i in range(s) for j in range(1,m+1))
    # The same small exception set as before + both free copies of R; extension
    # of each C_i is necessary but achievable.  Try least closure directly.
    X0={(ix['A'],1),(ix['a'],0),(ix['P'],0),(ix['R'],1),(ix['R'],0)}
    copies=sorted((i,c) for i in C for c in A[i] if c in (0,1))
    BB=[(i,c,*B[i,c]) for i,c in copies];X={copies.index(v) for v in X0}
    e=reach_formula(BB,X)
    assert e is not None
    W={i:dict(v) for i,v in V.items()}
    for (i,c),d in zip(copies,e):W[i][c]=(hs[i,c],d)
    assert all(u in X0 or v in X0 for u,v in overlap_edges(W,{0,1}))
    assert all(B[i,c][0]<=d<=B[i,c][1] for (i,c),d in zip(copies,e))
    assert all((i,j) in E if W[i][c][0]<W[j][c][0] and j<=W[i][c][1] else (i,j) not in E for i in C for j in C if i<j for c in A[i]&A[j])
    tr,slots=tracks(W,{0,1});q=len(slots)
    assert q <= 4
    assert len(X0) == 5
    assert len(EE) >= s*m
    return order,A,E,B,CP,hs,W,X0

if __name__ == '__main__':
    for m in range(2,31):
        family(m,m,m)
    print('canonical forced component, unbounded minimal cover, five-copy optimized cover: 29 family tests PASS',flush=True)
    for m,s,t in [(2,2,1),(3,3,2),(4,4,2)]:
        order,A,E,B,CP,hs,W,X=family(m,s,t)
        V={i:{c:(hs[i,c],W.get(i,{}).get(c,(0,B[i,c][0]))[1]) for c in A[i]} for i in range(len(order))}
        assert all(a in X or b in X for a,b in overlap_edges(V,{0,1}))
        weights={(i,c):1 for i in V for c in V[i]}
        count=shared_count(V,3,weights,(INF,)*3,{}, {0,1},X)
        assert count==1
        print('optimized full shared-stack count',len(order),count,flush=True)
    print('PASS',flush=True)
