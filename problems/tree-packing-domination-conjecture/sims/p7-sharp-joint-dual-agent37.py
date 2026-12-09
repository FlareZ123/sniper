"""Radius-seven exact rational three-budget geometry regression."""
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

def scalar7(Z,D,a,b,r):
    A=a+b
    assert 0<=D<=Z<=1 and 0<=r<=(A-Z-D)/2
    m=A-Z-D-r
    K=min(Z*(1-Z),(Z-D)*r+D*min(2*r,m))
    if D<=Z/2: assert K<=Z*(A-Z)/2
    else: assert K<=A*A/12
    t=2-A
    if t<=F(1,2): f=F(1,4)
    elif D>Z/2: f=A*A/12
    elif t<=F(2,3): f=t*(1-t)
    else: f=A*A/8
    assert K<=f
    for Q in (5,6,7,10,20,50):
        assert K<=F(Q,4*(Q-1))*(1-t/Q)**2
    return K

def geom7(edges,weights,rng,brute=False,loose=True,stress=True):
    N=len(weights); H=sum(w>0 for w in weights);S=sum(weights)
    assert H
    core=[[] for _ in weights]
    for a,b in edges:core[a].append(b);core[b].append(a)
    adj=[v.copy() for v in core]; proj=list(range(N))
    all_edges=list(edges)
    for h,w in enumerate(weights):
        if w:
            x=len(adj);y=x+1;adj.extend([[h,y],[x]]);adj[h].append(x);proj.extend([h,h])
            all_edges.extend([(h,x),(x,y)])
    par,depth=rooted(core);_,full_depth=rooted(adj)
    score={x:sum(weights[h] for h in ball(adj,x,2) if h<N) for x in range(len(adj))}
    centers=[x for x,c in score.items() if c]
    sub=[[] for _ in adj];mid={}
    for a,b in all_edges:
        v=len(sub);sub.append([a,b]);sub[a].append(v);sub[b].append(v)
        mid[a,b]=v;mid[b,a]=v
    W,z,p=dual(sub,centers,score,7)
    mono=[dual(adj,[x for x in centers if full_depth[x]%2==pi],score,3) for pi in range(2)]
    ws=[v[0] for v in mono]
    assert max(ws)<=W<=sum(ws)
    if brute:
        conflict={x:ball(adj,x,7) for x in centers}
        def mx(xs):
            if not xs:return 0
            x=xs[0]
            return max(mx(xs[1:]),score[x]+mx([y for y in xs[1:] if y not in conflict[x]]))
        assert mx(centers)==W
        for pi in range(2): assert mx([x for x in centers if full_depth[x]%2==pi])==ws[pi]
    mu=[z[v] for v in range(N)]
    for v in range(N,len(adj)):mu[proj[v]]+=z[v]
    for a,b in all_edges[len(edges):]:mu[proj[b]]+=z[mid[a,b]]
    lam={tuple(sorted((a,b))):z[mid[a,b]] for a,b in edges}
    assert sum(mu)+sum(lam.values())==W
    zpi=[]
    for pi in range(2):
        zz=mono[pi][1][:N]
        for x in range(N,len(adj)):zz[proj[x]]+=mono[pi][1][x]
        assert sum(zz)==ws[pi]
        zpi.append(zz)
    M=F(W) if not loose or rng.randrange(3)==0 else F(W)*F(rng.randrange(4,9),4)
    budgets=[F(v,M) for v in ws]
    if loose and rng.randrange(2)==0:
        budgets=[a+(1-a)*F(rng.randrange(5),4) for a in budgets]
    mu=[F(x,M) for x in mu]
    lam={e:F(x,M) for e,x in lam.items()}
    a=[mu[v]+sum(lam[tuple(sorted((v,g)))] for g in core[v]) for v in range(N)]
    Zpi=[[F(x,M) for x in zz] for zz in zpi]
    c=[min(a[v],Zpi[1-depth[v]%2][v]) for v in range(N)]
    U=[F(0)]*N;k=[0]*N
    for h,w in enumerate(weights):
        if w and h:
            v=par[h];k[v]+=1;U[v]+=min(F(w,M),c[v])
    assert F(S,M)-sum(U)<=2*F(W+sum(ws),M)
    for v in range(N):
        if k[v]:
            assert U[v]<=k[v]*c[v]
            assert U[v]<=sum(Zpi[depth[v]%2][g] for g in ball(core,v,3))<=budgets[depth[v]%2]
    def threshold(p):
        z=1
        while (z+1)**p<=H:z+=1
        return F(1,z)
    if stress:
        eps,eta,theta=(F(1,10),F(1,3),F(1,5)) if H<100 else (F(1,8),F(1,4),F(1,8))
    else:
        eps,eta,theta=threshold(6),threshold(4),threshold(12)
    A={v for v in range(N) if k[v] and a[v]<=eta and U[v]>=eps}
    small=sum(U[v] for v in range(N) if U[v]<eps)
    heavy=sum(U[v] for v in range(N) if a[v]>eta)
    assert small**2<=2*H*eps and heavy<=2/eta
    for v in range(N):assert sum(U[u] for u in ball(core,v,1))<=1
    e3=(1+2/eps)*eta+theta
    e4=(2+3/eps)*eta+2*theta
    good={v for v in A if sum(a[u] for u in ball(core,v,3)&A)<=e3
          and (par[v] not in A or sum(a[u] for u in ball(core,v,4)&A)<=e4)}
    assert len(A-good)<=4/(eps*theta)+6/(eps*eps*theta)
    Bs=[sum((c[v] for v in good if depth[v]%2==pi),F(0)) for pi in range(2)]
    assert Bs[0]<=budgets[1] and Bs[1]<=budgets[0]
    alpha=[c[v]/a[v] if v in good and a[v]>0 else F(0) for v in range(N)]
    doubles={}
    for u,v in edges:
        e=lam[tuple(sorted((u,v)))]*min(alpha[u],alpha[v])
        if e:doubles[u,v]=e
    D=sum(doubles.values(),F(0));Z=sum(Bs)-D
    assert 0<=D<=Z<=1
    Pmu=[alpha[v]*mu[v] for v in range(N)]
    Plam={e:x*max(alpha[e[0]],alpha[e[1]]) for e,x in lam.items()}
    assert sum(Pmu)+sum(Plam.values())==Z
    rem=[budgets[pi]-Bs[1-pi] for pi in range(2)]
    r=min(rem); R=max(rem); A_total=sum(budgets)
    assert r+R==A_total-Z-D
    err=e4+3*eta/eps
    for v in good:
        assert U[v]<=min(r,1-Z)+err
    for (u,v),amt in doubles.items():
        child=v if par[v]==u else u
        assert U[u]+U[v]<=min(1-Z,rem[depth[child]%2])+err
    Kactual=sum(c[v]*U[v] for v in good)
    K0=min(Z*(1-Z),(Z-D)*r+D*min(2*r,R))
    assert Kactual<=K0+2*err
    scalar7(Z,D,*budgets,r)
    assert sum(U[v] for v in good)**2<=H*Kactual
    return dict(H=H,W=W,W0=ws[0],W1=ws[1],D=D,Z=Z,K=Kactual,ratio=F(S*S,H*W*W),good=len(good),t=2-sum(budgets))

def height3(k,h):
    e=[];w=[0]
    def add(v,weight=0):
        x=len(w);w.append(weight);e.append((v,x));return x
    for _ in range(k):
        a=add(0)
        for _ in range(2):
            u=add(a)
            for _ in range(h):add(u,1)
    return e,w

if __name__=="__main__":
    rr=Random(0x737)
    for j in range(50000):
        a=F(rr.randrange(101),100); b=F(rr.randrange(101),100)
        Z=min(F(1),a+b)*F(rr.randrange(101),100)
        D=min(Z,a+b-Z)*F(rr.randrange(101),100)
        r=(a+b-Z-D)/2*F(rr.randrange(101),100)
        scalar7(Z,D,a,b,r)
    print("50000 scalar checks")
    for stress,N in ((True,600),(False,300)):
        rr=Random(0x730037);dd=gg=br=mh=0
        for j in range(N):
            n=rr.randrange(2,55);e=[(v,rr.randrange(v)) for v in range(1,n)]
            w=[rr.randrange(1,30) if rr.random()<.6 else 0 for _ in range(n)]
            w[rr.randrange(n)]+=1
            brute=j<200 and n<=12;br+=brute
            v=geom7(e,w,rr,brute=brute,stress=stress)
            dd+=v['D']>0;gg+=v['good']>0;mh=max(mh,v['H'])
        print("stress",stress,"random",N,"double",dd,"good",gg,"subset",br,"max H",mh)
    rr=Random(0x730037)
    for Q in [5,6,9,15]:
        for k in [8,16,24]:
            h=round((2-2/Q)*k)
            e,w=height3(k,h)
            v=geom7(e,w,rr,loose=False)
            assert v["W"]==max(2*h,h+2*(k-1),2*k)
            assert v["W0"]==max(h,k) and v["W1"]==v["W"]
            print(Q,k,h,v["H"],v["W"],v["W0"],v["good"],float(v["ratio"]/(1-v["t"]/Q)**2))
