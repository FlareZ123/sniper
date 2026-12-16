"""Exact radius-five joint dual regression. No third-party dependencies."""
from fractions import Fraction as F
from random import Random

def ball(adj,x,r):
    seen={x};front=[x]
    for _ in range(r):
        front=[y for v in front for y in adj[v] if y not in seen]
        seen.update(front)
    return seen

def rooted(adj,root=0):
    par=[-2]*len(adj);depth=[0]*len(adj);par[root]=-1;q=[root]
    for v in q:
        for w in adj[v]:
            if par[w]==-2:
                par[w]=v;depth[w]=depth[v]+1;q.append(w)
    return par,depth

def dual(adj,centers,weights,radius):
    _,depth=rooted(adj)
    balls=[(x,ball(adj,x,radius),weights[x]) for x in centers]
    tops=[min(A,key=lambda v:depth[v]) for _,A,_ in balls]
    order=sorted(range(len(balls)),key=lambda i:-depth[tops[i]])
    z=[0]*len(adj);inc={}
    for i in order:
        _,A,c=balls[i]
        inc[i]=max(0,c-sum(z[v] for v in A))
        z[tops[i]]+=inc[i]
    used=set();pack=[];W=0
    for i in reversed(order):
        x,A,c=balls[i]
        if inc[i] and not used&A:
            used|=A;pack.append(x);W+=c
    assert W==sum(z)
    assert all(sum(z[v] for v in A)>=c for _,A,c in balls)
    return W,z,pack

def geom_instance(edges,weights,rng,brute=False,loose=True):
    N=len(weights); H=sum(w>0 for w in weights);S=sum(weights)
    assert H
    core=[[] for _ in weights]
    for a,b in edges:core[a].append(b);core[b].append(a)
    adj=[v.copy() for v in core]; proj=list(range(N))
    all_edges=list(edges)
    for h,w in enumerate(weights):
        if w:
            x=len(adj);adj.append([h]);adj[h].append(x);proj.append(h)
            all_edges.append((h,x))
    par,depth=rooted(core);_,full_depth=rooted(adj)
    score={x:sum(weights[h] for h in ball(adj,x,1) if h<N) for x in range(len(adj))}
    centers=[x for x,c in score.items() if c]
    sub=[[] for _ in adj];mid={}
    for a,b in all_edges:
        v=len(sub);sub.append([a,b]);sub[a].append(v);sub[b].append(v)
        mid[a,b]=v;mid[b,a]=v
    W,z,p=dual(sub,centers,score,5)
    mono=[dual(adj,[x for x in centers if full_depth[x]%2==pi],score,2) for pi in range(2)]
    ws=[v[0] for v in mono]
    assert max(ws)<=W<=sum(ws)
    if brute:
        conflict={x:ball(adj,x,5) for x in centers}
        def mx(xs):
            if not xs:return 0
            x=xs[0]
            return max(mx(xs[1:]),score[x]+mx([y for y in xs[1:] if y not in conflict[x]]))
        assert mx(centers)==W
        for pi in range(2): assert mx([x for x in centers if full_depth[x]%2==pi])==ws[pi]
    mu=[z[v] for v in range(N)]
    for h,x in all_edges[len(edges):]:mu[h]+=z[x]+z[mid[h,x]]
    lam={tuple(sorted((a,b))):z[mid[a,b]] for a,b in edges}
    assert sum(mu)+sum(lam.values())==W
    zpi=[]
    for pi in range(2):
        zz=mono[pi][1][:N]
        for x in range(N,len(adj)):zz[proj[x]]+=mono[pi][1][x]
        assert sum(zz)==ws[pi]
        zpi.append(zz)
    M=F(W) if not loose or rng.randrange(3)==0 else F(W)*F(rng.randrange(4,9),4)
    wpi=[F(v,M) for v in ws]
    if loose and rng.randrange(2)==0:
        wpi=[a+(1-a)*F(rng.randrange(5),4) for a in wpi]
    b=[F(mu[v]+sum(lam[tuple(sorted((v,g)))] for g in core[v]),M) for v in range(N)]
    Z=[[F(x,M) for x in zz] for zz in zpi]
    c=[min(b[v],Z[depth[v]%2][v]) for v in range(N)]
    U=[F(0)]*N;k=[0]*N
    for h,w in enumerate(weights):
        if w and h:
            v=par[h];k[v]+=1;U[v]+=min(F(w,M),c[v])
    assert F(S,M)-sum(U)<=2*F(W+sum(ws),M)
    for v in range(N):
        if k[v]:
            pi=depth[v]%2
            assert U[v]<=k[v]*c[v] and U[v]<=sum(Z[pi][g] for g in ball(core,v,2))<=wpi[pi]
    root4=1
    while (root4+1)**4<=H:root4+=1
    eta=F(1,root4)
    A={v for v in range(N) if k[v] and b[v]<=eta}
    heavy=sum(U[v] for v in range(N) if v not in A)
    assert heavy<=2/eta
    Bs=[sum((c[v] for v in A if depth[v]%2==pi),F(0)) for pi in range(2)]
    assert all(Bs[pi]<=wpi[pi] for pi in range(2))
    alpha=[c[v]/b[v] if v in A and b[v]>0 else F(0) for v in range(N)]
    ds=[F(0)]*2;err=F(0)
    for child in range(1,N):
        u=par[child];v=child
        e=F(lam[tuple(sorted((u,v)))],M)*min(alpha[u],alpha[v])
        if e:
            pi=depth[v]%2
            ds[pi]+=e
            local=sum((c[g] for g in ball(core,v,2) if g in A and depth[g]%2==pi),F(0))
            assert U[v]<=wpi[pi]-Bs[pi]+local
            err+=e*local
    D=sum(ds);Bsum=sum(Bs)
    assert D<=min(Bs) and Bsum<=F(W,M)+D<=1+D
    assert err<=2*eta*D+2*eta*Bsum<=6*eta
    Kactual=sum(c[v]*U[v] for v in A)
    bound=sum(Bs[pi]*(wpi[pi]-ds[pi]) for pi in range(2))+err
    assert Kactual<=bound
    Krel=sum(Bs[pi]*wpi[pi] for pi in range(2))-min(Bs)*max(F(0),Bsum-1)
    assert bound<=Krel+err
    a,beta=sorted(wpi,reverse=True);t=2-a-beta
    Kfine=a*a+(beta+1-a)**2/4 if a+beta>=1 else a*a+beta*beta
    Ksimple=1+(1-t)**2/4 if t<=1 else (2-t)**2
    assert Krel<=Kfine<=Ksimple
    assert sum(U[v] for v in A)**2<=H*Kactual
    for Q in range(4,31):
        C2=max(F(5,4),F(Q,Q-1)**2)
        assert Ksimple<=C2*(1-t/Q)**2
    return dict(H=H,W=W,W0=ws[0],W1=ws[1],D=D,ratio=F(S*S,H*W*W),K=Krel,Kfine=Kfine)

def mixedcore(k):
    e=[];w=[0]
    def add(v,weight=0):
        x=len(w);w.append(weight);e.append((v,x));return x
    for _ in range(k):
        u=add(0);v=add(u)
        for _ in range(2*k):add(u,1)
        for _ in range(k):add(v,1)
    for _ in range(k):
        u=add(0)
        for _ in range(2*k):add(u,1)
    return e,w

if __name__=="__main__":
    rng=Random(0x503737);doublecases=maxH=brutecases=0
    for j in range(1000):
        n=rng.randrange(2,50);e=[(v,rng.randrange(v)) for v in range(1,n)]
        w=[rng.randrange(1,30) if rng.random()<.6 else 0 for _ in range(n)]
        w[rng.randrange(n)]+=1
        brute=j<150 and n<=12; brutecases+=brute
        r=geom_instance(e,w,rng,brute=brute)
        doublecases+=r['D']>0;maxH=max(maxH,r['H'])
    print("Random",1000,"double",doublecases,"max H",maxH,"subset oracle",brutecases)
    rng=Random(0x503737)
    for k in range(1,31):
        e,w=mixedcore(k);r=geom_instance(e,w,rng,loose=False)
        assert r['W']==2*k and max(r['W0'],r['W1'])==2*k
    print("30 sharp mixed-depth families; final",r)
