"""Exact rational diagnostics for universal harmonic-cut tree surgery.
Analytic proof, not a census. Loops denote simple cycles through a single
retained vertex, with >=2 suppressed vertices. Other edges are labelled paths;
subdivided=1 represents one suppressed vertex. Uses no external dependencies.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter, defaultdict
from math import prod
from random import Random


def components(n, edges):
    adj = [[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    seen=set(); out=[]
    for u in range(n):
        if u in seen: continue
        cc=[u]; seen.add(u)
        for v in cc:
            for w in adj[v]:
                if w not in seen: seen.add(w); cc.append(w)
        out.append(frozenset(cc))
    return out


def energy(n, E, z, t):
    """Independent exact Laplacian energy, positive resistance network."""
    vs = [v for v in range(n) if v != t]; I = {v: i for i,v in enumerate(vs)}
    A = [[F(0) for _ in range(n)] for _ in vs]
    for i,v in enumerate(vs): A[i][-1] = z[v]
    for u,v,r in E:
        c = 1/r
        if u != t: A[I[u]][I[u]] += c
        if v != t: A[I[v]][I[v]] += c
        if u != t and v != t: A[I[u]][I[v]] -= c; A[I[v]][I[u]] -= c
    for i in range(n-1):
        j = next(j for j in range(i,n-1) if A[j][i])
        A[i],A[j] = A[j],A[i]
        a = A[i][i]; A[i] = [x/a for x in A[i]]
        for j in range(n-1):
            if i != j and A[j][i]:
                a = A[j][i]; A[j] = [x-a*y for x,y in zip(A[j],A[i])]
    p = [F(0)]*n
    for i,v in enumerate(vs): p[v]=A[i][-1]
    return sum(a*b for a,b in zip(z,p)), p


def P(d): return F(d-2,6)-F(1,2)+F(1,d)
def g(d,delta): return F(1,delta)-F(1,d)-(F(1,3) if delta==1 else 0)


def degrees(n, pairs, loops, xs):
    beta=list(map(len,xs)); d=beta.copy()
    for u,v in pairs: d[u]+=1; d[v]+=1
    for v,l in enumerate(loops): d[v]+=2*l
    assert min(d)>=3 and sum(beta)>=4
    return beta,d,[F(1,2)-F(1,t) for t in d]


def cut_data(n, pairs, cond, ids, mu):
    T=[pairs[i] for i in ids]; selected=set(ids); rows=[]
    for j,i in enumerate(ids):
        u,v=pairs[i]; cc=components(n,T[:j]+T[j+1:]); assert len(cc)==2
        U=next(c for c in cc if u in c); V=next(c for c in cc if v in c)
        s=sum(mu[k] for k in U); w=2*s*(1-s); z=F(1,2)-w
        A=[]; B=[]
        for f,(a,b) in enumerate(pairs):
            if f in selected: continue
            if (a in U)==(b in U): continue
            if u in (a,b): A.append(f)
            if v in (a,b): B.append(f)
        a=len(A);b=len(B)
        csum=sum(cond[f] for f in A+B)/cond[i]
        c=csum/(2+csum)
        if a+b: assert c>F(a+b,a+b+4)
        else: assert c==0
        rows.append((i,u,v,s,w,z,a,b,c,A,B))
    return rows


def actual_U(n, pairs, ids, xs):
    """Literal tree upper cost before portless leaf pruning/degree-2 suppression."""
    mu=list(map(sum,xs)); T=[pairs[i] for i in ids]
    d=list(map(len,xs)); sq=[sum(x*x for x in r) for r in xs]
    for j,(u,v) in enumerate(T):
        d[u]+=1;d[v]+=1
        U,V=components(n,T[:j]+T[j+1:]); su=sum(mu[k] for k in (U if u in U else V))
        sq[u]+=(1-su)**2;sq[v]+=su**2
    return sum(1-sq[v]+P(d[v]) for v in range(n) if d[v]>=3)


def contract_tree(n,pairs,ids,S,xs):
    cc=components(n,[pairs[i] for i in S]); M={v:i for i,C in enumerate(cc) for v in C}
    X=[sum((xs[v] for v in C),[]) for C in cc]
    E=[(M[u],M[v]) for i in ids if i not in S for u,v in [pairs[i]]]
    assert all(u!=v for u,v in E)
    return len(cc), E, X


def prune_tree(n, E, xs):
    """Explicit labelled-leaf tree, then prune and suppress internal low degrees."""
    adj={v:set() for v in range(n)}; port={}; p=n
    for u,v in E: adj[u].add(v);adj[v].add(u)
    for v,X in enumerate(xs):
        for x in X:
            adj[p]={v};adj[v].add(p);port[p]=x;p+=1
    assert len(port)>=4
    while True:
        v=next((v for v,N in adj.items() if v not in port and len(N)<=2),None)
        if v is None: break
        N=list(adj.pop(v)); assert 1<=len(N)<=2
        for w in N:adj[w].remove(v)
        if len(N)==2: u,w=N;adj[u].add(w);adj[w].add(u)
    out=F(0)
    for v,N in adj.items():
        if v in port: continue
        sq=F(0)
        for u in N:
            Q=[u];seen={v,u}
            for k in Q:
                for w in adj[k]:
                    if w not in seen:seen.add(w);Q.append(w)
            sq+=sum(port.get(k,0) for k in Q)**2
        out+=1-sq+P(len(N))
    return out


def pointwise(n,pairs,loops,xs,ids,cond=None):
    beta,d,rho=degrees(n,pairs,loops,xs); mu=list(map(sum,xs));
    if cond is None: cond=[1/(rho[u]+rho[v]) for u,v in pairs]
    T=[pairs[i] for i in ids]; delta=beta.copy()
    for u,v in T:delta[u]+=1;delta[v]+=1
    O=[d[v]-delta[v] for v in range(n)];
    rows=cut_data(n,pairs,cond,ids,mu); om=[0]*n
    for i,u,v,s,w,z,a,b,c,A,B in rows:om[u]+=a;om[v]+=b
    assert all(om[v]+2*loops[v]==O[v] for v in range(n))
    Rtot=F(0); Qparallel=F(0); S=set(); data={}; J2=F(0); htot=F(0)
    suppressed_loop_credit=sum(1 for L in loops if L)
    unused_J2=F(0)
    for i,u,v,s,w,z,a,b,c,A,B in rows:
        R=c*(1-w);Rtot+=R
        r1=F(a,O[u]) if O[u] and not loops[u] else F(0)
        r2=F(b,O[v]) if O[v] and not loops[v] else F(0)
        h1=r1*g(d[u],delta[u]);h2=r2*g(d[v],delta[v]);htot+=h1+h2
        rsmall=(r1 if delta[u]==2 else 0)+(r2 if delta[v]==2 else 0)
        J2+=rsmall*w;h=h1+h2; pc=F(0)
        if min(delta[u],delta[v])==1:
            assert w==0 and max(delta[u],delta[v])>=2
            if delta[v]==1:u,v=v,u;a,b=b,a;r1,r2=r2,r1;h1,h2=h2,h1
            assert a==om[u]
            # Every crossing alternative at v is parallel to the selected edge.
            assert b==sum(1 for f,(j,k) in enumerate(pairs) if f!=i and {j,k}=={u,v})
            pc=F(7*b,32); Qparallel+=pc
            assert R+pc>=h
            if a+b:assert R+pc>h
        elif min(delta[u],delta[v])==2:
            assert R+rsmall*w>=h
            if a+b:assert R+rsmall*w>h
        elif a+b and h>=R:
            S.add(i)
            assert a>=1 and b>=1 and not loops[u] and not loops[v]
            assert R-z+r1/d[u]+r2/d[v]>F(1,delta[u]+delta[v]-2)
        else:
            assert R>=h
            if a+b:assert R>h
        data[i]=(u,v,R,z,r1,r2,h)
    assert htot==sum(g(d[v],delta[v]) for v in range(n) if not loops[v])
    assert Qparallel<=F(7,32)*sum(k-1 for k in Counter(tuple(sorted(e)) for e in pairs).values())
    B=sum(g(d[v],delta[v]) for v in range(n)); assert suppressed_loop_credit>=B-htot
    U=actual_U(n,pairs,ids,xs); nn,EE,XX=contract_tree(n,pairs,ids,S,xs)
    Uc=actual_U(nn,EE,tuple(range(len(EE))),XX)
    cc=components(n,[pairs[i] for i in S]); max_cluster=max(map(len,cc))
    saving=F(0)
    for C in cc:
        if len(C)==1:continue
        es=[i for i in S if set(pairs[i])<=C]
        D=2+sum(delta[v]-2 for v in C); sv=sum(F(1,delta[v]) for v in C)-F(1,D)-sum(data[i][3] for i in es)
        saving+=sv
        assert sv>sum(data[i][6]-data[i][2] for i in es)
    assert U-Uc==saving
    # Check every step including explicit final tree cost.
    margin=Rtot+J2+suppressed_loop_credit+Qparallel-B+saving
    assert margin>0
    final=prune_tree(nn,EE,XX);assert final<=Uc
    return Rtot,J2,suppressed_loop_credit,Qparallel,B,U,Uc,final,margin,len(S),max_cluster,rows


def check(n,E,loops,xs):
    pairs=[(u,v) for u,v,_ in E]; E0=[(u,v) for u,v,s in E if not s]
    assert len(set(tuple(sorted(e)) for e in E0))==len(E0)
    assert len(components(n,pairs))==1 and all(len(components(n,pairs[:i]+pairs[i+1:]))==1 for i in range(len(E)))
    beta,d,rho=degrees(n,pairs,loops,xs);mu=list(map(sum,xs));assert sum(mu)==1
    cond=[1/(rho[u]+rho[v]) for u,v in pairs];KE=[(u,v,1/c) for (u,v),c in zip(pairs,cond)]
    trees=[];Z=F(0)
    for ids in combinations(range(len(E)),n-1):
        if len(components(n,[pairs[i] for i in ids]))==1:
            w=prod(cond[i] for i in ids);trees.append((ids,w));Z+=w
    # Enumerate literal two-forests, independently of the selected-tree formula.
    fs=[]
    for ids in combinations(range(len(E)),n-2):
        cc=components(n,[pairs[i] for i in ids])
        if len(cc)==2:fs.append((cc,prod(cond[i] for i in ids)))
    means=defaultdict(F); seconds=defaultdict(F); weightedR=defaultdict(F)
    weighted_margin=F(0);expected_U=F(0);expected_final=F(0);contracts=0;max_cluster=1
    for ids,w in trees:
        pr=w/Z
        R,J2,lc,pc,B,U,Uc,final,margin,N,S,rows=pointwise(n,pairs,loops,xs,ids,cond)
        weighted_margin+=pr*margin;expected_U+=pr*U;expected_final+=pr*final
        contracts+=N;max_cluster=max(max_cluster,S)
        for i,u,v,s,w,z,a,b,c,A,B in rows:
            for v,s in [(u,1-s),(v,s)]:means[v,i]+=pr*s;seconds[v,i]+=pr*s*s
            weightedR[i]+=pr*c*(1-w)
    for i,(u,v) in enumerate(pairs):
        Zu=Zv=F(0); m1=m2=m3=m4=F(0); condvar=F(0)
        for (U,V),wt in fs:
            if (u in U)==(v in U):continue
            Cu=sum(c for (a,b),c in zip(pairs,cond) if (a in U)!=(b in U) and u in (a,b))
            Cv=sum(c for (a,b),c in zip(pairs,cond) if (a in U)!=(b in U) and v in (a,b))
            Zu+=wt*Cu;Zv+=wt*Cv; W=(Cu+Cv)/2
            p=cond[i]/W;assert 0<p<=1
            su=sum(mu[j] for j in (U if u in U else V));sv=1-su
            m1+=wt*W/Z*p*sv;m2+=wt*W/Z*p*su
            m3+=wt*W/Z*p*sv*sv;m4+=wt*W/Z*p*su*su
            condvar+=wt*W/Z*p*(1-p)*(su*su+sv*sv)
        assert Zu==Zv==Z
        assert (m1,m2,m3,m4)==(means[u,i],means[v,i],seconds[u,i],seconds[v,i])
        assert condvar==weightedR[i]
        assert condvar<=m3-m1*m1+m4-m2*m2
    # Independently solve full local energies for every retained target and
    # each nonloop suppressed target. Loop target cost uses two equal arms
    # (one arm may be subdivided by another zero edge before perturbation).
    ns=sum(s for _,_,s in E)+2*sum(loops)
    x2=sum(x*x for X in xs for x in X)
    CH=F(n,2)+ns+sum(F(1,t) for t in d)-x2+F(sum(beta)-2,6)
    for v in range(n):
        z=mu.copy();z[v]-=1
        base,p=energy(n,KE,z,v)
        for i,(a,b) in enumerate(pairs):
            if v==a:assert means[a,i]==(p[b]-p[a])*cond[i]
            if v==b:assert means[b,i]==(p[a]-p[b])*cond[i]
        pert=[(a,b,r+(F(1,d[v]) if v in (a,b) else 0)) for a,b,r in KE]
        ep,_=energy(n,pert,z,v);CH-=d[v]*(ep-base)
    for i,(u,v,s) in enumerate(E):
        if not s:continue
        A=KE[:i]+KE[i+1:]+[(u,n,rho[u]),(v,n,rho[v])]; z=mu+[-F(1)]
        base,p=energy(n+1,A,z,n);pu=p[u]/rho[u];pv=p[v]/rho[v];assert pu+pv==1
        B=A[:-2]+[(u,n,rho[u]+F(1,2)),(v,n,rho[v]+F(1,2))]
        ep,_=energy(n+1,B,z,n);f=1-2*(ep-base);assert f>=2*pu*pv
        CH-=2*(ep-base)
    # A loop through v is a 3-cycle v-a-b-v with base (rho,0,rho).
    # The source reaches v; the perturbed target energy is the parallel
    # resistance of (rho+1/2) and (rho+1/2), minus base rho/2.
    # Therefore D=1/4 at each suppressed vertex, so f=1/2 exactly.
    CH-=sum(loops) # two vertices per loop, each 2D=1/2
    assert CH-expected_final>=weighted_margin>0
    return len(trees),len(fs),contracts,max_cluster,CH-expected_final


def make_xs(beta,rng,mode):
    t=sum(beta);raw=[1]*t if mode==0 else ([rng.randrange(10) for _ in range(t)] if mode==1 else [int(i==0) for i in range(t)])
    if not sum(raw):raw[0]=1
    x=[F(a,sum(raw)) for a in raw];out=[];j=0
    for b in beta:out.append(x[j:j+b]);j+=b
    return out


def main():
    rng=Random(8221);configs=[]
    configs.append((6,[(u,v,0) for u,v in combinations(range(6),2)],[0]*6,[0,0,0,0,2,2]))
    configs.append((5,[(u,v,int((u+v)%2==0)) for u,v in combinations(range(5),2)],[0]*5,[0,0,0,2,2]))
    configs.append((4,[(u,(u+1)%4,s) for u in range(4) for s in [0,1,1]],[1,0,0,1],[0,2,0,2]))
    for _ in range(16):
        n=rng.randrange(3,6); E=[(i,(i+1)%n,rng.randrange(2)) for i in range(n)]
        for _ in range(rng.randrange(1,6)):
            u,v=rng.sample(range(n),2);E.append((u,v,1))
        deg=Counter(v for u,w,s in E for v in (u,w));loops=[int(rng.random()<.25) for _ in range(n)]
        beta=[max(0,3-deg[v]-2*loops[v])+rng.randrange(3) for v in range(n)]
        if sum(beta)<4: beta[0]+=4
        configs.append((n,E,loops,beta))
    nt=nf=nc=cases=0;maxcl=1;mingap=None
    for n,E,loops,beta in configs:
        for mode in range(3):
            xs=make_xs(beta,rng,mode);t,f,c,s,gap=check(n,E,loops,xs)
            nt+=t;nf+=f;nc+=c;maxcl=max(maxcl,s);cases+=1;mingap=gap if mingap is None else min(mingap,gap)
    # Dense direct-edge kernels: targeted spanning trees, not a census.
    # Two centers with two same-side branches each, both sides of 15 vertices,
    # four ports split evenly. All omitted center incidences cross the cut.
    n=30
    E=[(0,15),(0,1),(0,8),(15,16),(15,23)]
    for a,b in [(1,7),(8,14),(16,22),(23,29)]:E.extend((i,i+1) for i in range(a,b))
    assert len(E)==n-1
    pairs=E+[(0,v) for v in range(16,30)]+[(v,15) for v in range(1,15)]
    ids=tuple(range(len(E)));beta=[0]*n;beta[7]=beta[14]=beta[22]=beta[29]=1
    target=pointwise(n,pairs,[0]*n,make_xs(beta,rng,0),ids);assert target[9]>=1
    nc+=target[9];maxcl=max(maxcl,target[10])
    # Random spanning trees with chords and arbitrary loops on 6--35 vertices.
    visits=0
    for _ in range(1500):
        n=rng.randrange(6,36); E=[(rng.randrange(v),v) for v in range(1,n)]
        pairs=E.copy(); seen={tuple(sorted(e)) for e in E}
        # Add a ring, ensuring all tree edges lie in a cycle.
        for v in range(n):
            e=tuple(sorted((v,(v+1)%n)))
            if e not in seen:pairs.append(e);seen.add(e)
        for _ in range(rng.randrange(n,4*n)):
            e=tuple(sorted(rng.sample(range(n),2)))
            if e not in seen or rng.random()<.2:pairs.append(e);seen.add(e)
        loops=[int(rng.random()<.08) for _ in range(n)];deg=Counter(v for e in pairs for v in e)
        beta=[max(0,3-deg[v]-2*loops[v])+int(rng.random()<.2) for v in range(n)]
        if sum(beta)<4:beta[0]+=4
        xs=make_xs(beta,rng,rng.randrange(3));out=pointwise(n,pairs,loops,xs,tuple(range(n-1)))
        visits+=1;nc+=out[9];maxcl=max(maxcl,out[10])
    print('PASS',len(configs),'kernels;',cases,'mixtures;',nt,'weighted tree visits;',nf,'weighted two-forest visits;',visits+1,'targeted/random pointwise trees;',nc,'contracted-edge visits; max cluster',maxcl,'; minimum exact full comparison gap',mingap)

if __name__=='__main__':main()
