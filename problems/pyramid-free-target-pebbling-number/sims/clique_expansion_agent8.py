"""Exact target pebbling on clique expansions of block graphs (q=2).
modules[i] = nonnegative target counts on nonempty clique i;
blocks = lists of adjacent modules forming base graph's maximal cliques.
The base block-module incidence graph must be a tree.
"""
from functools import lru_cache
import random


def capacity(C,D,I):
    a=[c-d for c,d in zip(C,D)]
    P=sum(max(0,x)//2 for x in a);N=sum(max(0,-x) for x in a)
    return min(P-N+I,(sum(a)+I)//2)


def local_modes(D):
    d=sum(D);z=D.count(0);delta=min(D)
    # (supply, baseline storage reward, incoming gain, storage reward)
    return ((d-delta-1,z if z else delta+1,1,2),(d-1,0,2,1))


def incidence(h,blocks):
    N=h+len(blocks); adj=[[] for _ in range(N)]
    for i,B in enumerate(blocks,h):
        assert len(B)>=2 and len(B)==len(set(B))
        for v in B:
            assert 0<=v<h
            adj[i].append(v);adj[v].append(i)
    parent=[-2]*N;parent[0]=-1;order=[0]
    for u in order:
        for v in adj[u]:
            if v==parent[u]:continue
            assert parent[v]==-2
            parent[v]=u;order.append(v)
    assert len(order)==N and sum(map(len,adj))==2*(N-1)
    return adj,parent,order


def solve(modules,blocks):
    h=len(modules);assert h and all(D and min(D)>=0 for D in modules)
    if not any(map(sum,modules)):return 0,None
    adj,parent,order=incidence(h,blocks);N=len(adj)
    children=[[v for v in adj[u] if parent[v] == u] for u in range(N)]
    inside=[[False]*N for _ in range(N)]
    for u in reversed(order):
        inside[u][u]=True
        for v in children[u]:
            for k in range(N):inside[u][k]|=inside[v][k]
    modes=[local_modes(D) for D in modules]
    dp=[{} for _ in range(N)];histories=[{} for _ in range(N)]
    bestinside=[[None,None] for _ in range(N)]
    # State: terminal label l, weighted-gain exponent e, local mode mu,
    # parent reserve flag a. A=0, B=1; block has unique mode 0.
    for u in reversed(order):
        for l in range(N):
            real=l<h
            for mu in range(2 if u<h else 1):
                for e in range(h+2 if real else 1):
                    if u==l and real and e!=int(mu==0):continue
                    w=1<<e if real else 0
                    for a in range(2 if parent[u]>=0 else 1):
                        key=(l,e,mu,a)
                        if u<h:
                            b,c,g,r=modes[u][mu]
                            required=int(b==-1)
                            if a>required:continue
                            b2=g-1 if required else b
                            if not real and b2:continue
                            initial=a;initialscore=c+b2*w
                        else:
                            initial=(1-a) if parent[u]>=0 else 0
                            initialscore=(len(adj[u])-1-a)*w
                        cur={initial:(initialscore,None)}
                        for v in children[u]:
                            nxt={}
                            for f in (0,1):
                                if f and u<h and inside[v][l]:continue
                                candidate=None
                                if not(f and v<h and not inside[v][l]):
                                    for mv in range(2 if v<h else 1):
                                        if not real:ev=0
                                        elif inside[v][l]:ev=e-int(u>=h and mv==1)
                                        else:ev=e+int(v>=h and mu==1)
                                        kv=(l,ev,mv,f);z=dp[v].get(kv)
                                        if z is not None and (candidate is None or z>candidate[0]):candidate=z,kv
                                if not inside[v][l]:
                                    z=bestinside[v][f]
                                    if z is not None and (candidate is None or z[0]>candidate[0]):candidate=z
                                if candidate is None:continue
                                val,kv=candidate
                                for state,(sc,hist) in cur.items():
                                    if u<h:
                                        s2=state+f
                                        if s2>required:continue
                                        local=0
                                    else:
                                        s2=state+1-f
                                        if real:s2=min(s2,1)
                                        elif s2>1:continue
                                        local=-f*w
                                    score=sc+val+local
                                    if s2 not in nxt or score>nxt[s2][0]:nxt[s2]=score,(hist,(v,kv))
                            cur=nxt
                            if not cur:break
                        target=required if u<h else 1
                        if target in cur:dp[u][key],histories[u][key]=cur[target]
        for key,z in dp[u].items():
            l,e,mu,a=key
            if inside[u][l] and (bestinside[u][a] is None or z>bestinside[u][a][0]):bestinside[u][a]=z,key
    optimum,key=max((z,key) for key,z in dp[0].items() if key[-1]==0)
    labels=[None]*N;mus=[None]*N;exps=[None]*N;rho={};stack=[(0,key)]
    while stack:
        u,key=stack.pop();l,e,mu,a=key
        labels[u]=l;mus[u]=mu;exps[u]=e
        if parent[u]>=0:rho[tuple(sorted((u,parent[u])))]=a
        hist=histories[u][key]
        while hist:
            hist,child=hist;stack.append(child)
    x=dict(rho)
    def hop(u,l):
        if not inside[u][l]:return parent[u]
        return next(v for v in children[u] if inside[v][l])
    for u,l in enumerate(labels):
        if u<h:
            b,c,g,r=modes[u][mus[u]]
            assert sum(rho[u,v] for v in adj[u])==int(b==-1)
            if b==-1:b=g-1
        else:b=len(adj[u])-1-sum(rho[v,u] for v in adj[u])
        assert b>=0
        if l>=h:assert b==0
        v=u
        while v!=l:
            w=hop(v,l);assert labels[w]==l
            if v<h:
                assert not rho[v,w];x[v,w]-=b
                if l<h:assert exps[v]==exps[w]
            else:
                x[w,v]+=b;g=modes[w][mus[w]][2];b*=g
                if l<h:assert exps[v]==exps[w]+int(g==2)
            v=w
    C=[]
    for u,D in enumerate(modules):
        b,c,g,r=modes[u][mus[u]]
        U=b+sum(z if z<0 else g*z for v in adj[u] for z in [x[u,v]])
        assert U>=0
        A=[0]*len(D)
        if mus[u]==0:
            if 0 in D:
                A=[int(d==0) for d in D];A[D.index(0)]+=2*U
            else:
                j=D.index(min(D));A[j]=D[j]+1+2*U
        else:A[0]=U
        assert sum(A)==c+r*U
        I=sum(max(0,-x[u,v]) for v in adj[u]);O=sum(max(0,x[u,v]) for v in adj[u])
        assert capacity(A,D,I)<=O-1
        C.append(A)
    assert all(sum(x[v,B] for v in adj[B])==len(adj[B])-1 for B in range(h,N))
    assert sum(map(sum,C))==optimum
    return optimum+1,C


def balances(C,D,blocks):
    h=len(D);adj,_,_=incidence(h,blocks)
    @lru_cache(None)
    def msg(v,p):
        if v>=h:return sum(msg(w,v) for w in adj[v] if w!=p)
        m=[msg(w,v) for w in adj[v] if w!=p]
        I=sum(max(z,0) for z in m);O=sum(max(-z,0) for z in m)
        f=capacity(C[v],D[v],I)
        if p<0:return f-O
        if f>=O:return f-O
        # min J>=1 satisfying both capacity terms
        a=[c-d for c,d in zip(C[v],D[v])]
        P=sum(max(0,z)//2 for z in a);N=sum(max(0,-z) for z in a)
        return -max(O-P+N-I,2*O-sum(a)-I)
    return [msg(v,-1) for v in range(h)]


def literal_solver(D,blocks):
    h=len(D);M=[];d=[];n=0
    for a in D:M.append(list(range(n,n+len(a))));n+=len(a);d+=a
    es=set()
    for m in M:es.update((u,v) for u in m for v in m if u!=v)
    for B in blocks:
        es.update((u,v) for i in B for j in B if i!=j for u in M[i] for v in M[j])
    @lru_cache(None)
    def win(C):
        if all(c>=z for c,z in zip(C,d)):return True
        if sum(C)<sum(d):return False
        for u,v in es:
            if C[u]>=2:
                x=list(C);x[u]-=2;x[v]+=1
                if win(tuple(x)):return True
        return False
    return win


def comps(s,n):
    if n==1:yield (s,);return
    for a in range(s+1):
        for z in comps(s-a,n-1):yield (a,)+z


def test():
    rng=random.Random(801726);cases=boundary=states=checks=0
    shapes=[[],[[0,1]],[[0,1],[1,2]],[[0,1,2],[2,3]],[[0,1],[1,2],[2,3]],[[0,1],[0,2],[0,3]],[[0,1,2]]]
    for B in shapes:
        h=max((max(b) for b in B),default=0)+1
        for _ in range(25):
            D=[[rng.randrange(3) for _ in range(rng.randint(1,2))] for i in range(h)]
            if not any(map(sum,D)):D[0][0]=1
            p,C=solve(D,B);assert all(x<0 for x in balances(C,D,B));cases+=1
            n=sum(map(len,D));win=literal_solver(D,B)
            if n<=5 and p<=17:
                assert not win(tuple(sum(C,[])))
                for c in comps(p,n):assert win(c);boundary+=1
                states+=win.cache_info().currsize
            for _ in range(20):
                C=[[rng.randrange(4) for x in d] for d in D]
                assert (balances(C,D,B)[0]>=0)==win(tuple(sum(C,[])));checks+=1
    for _ in range(200):
        B=[];h=1;target=rng.randint(2,10)
        while h<target:
            k=rng.randint(1,3);B.append([rng.randrange(h),*range(h,h+k)]);h+=k
        D=[[rng.choice([0,1,rng.randrange(10**100)]) for _ in range(rng.randint(1,4))] for i in range(h)]
        if not any(map(sum,D)):D[0][0]=1
        p,C=solve(D,B);assert all(x==-1 for x in balances(C,D,B));cases+=1
    print('PASS',cases,'target instances;',boundary,'exhaustive boundary configurations;',states,'literal states;',checks,'random direct-vs-message checks')

if __name__=='__main__':test()
