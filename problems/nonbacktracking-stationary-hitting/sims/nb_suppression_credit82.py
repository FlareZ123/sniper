"""Exact diagnostics of suppression-credit theorem (no dependencies).
Analytic proof, not a census. Edges listed as (u,v,subdivided), at most one
unsubdivided path per unordered endpoint pair. No loops in these tests.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter, defaultdict
from math import prod
from random import Random


def solve(n, E, z, t):
    """Ground t, solve Laplacian with rational zero-sum injection z."""
    vs = [v for v in range(n) if v != t]
    I = {v: i for i,v in enumerate(vs)}
    A = [[F(0) for _ in range(n)] for _ in vs]
    for i,v in enumerate(vs): A[i][-1] = z[v]
    for u,v,r in E:
        c = 1/r
        if u != t: A[I[u]][I[u]] += c
        if v != t: A[I[v]][I[v]] += c
        if u != t and v != t:
            A[I[u]][I[v]] -= c; A[I[v]][I[u]] -= c
    for i in range(n-1):
        j = next(j for j in range(i,n-1) if A[j][i])
        A[i],A[j] = A[j],A[i]
        a = A[i][i]; A[i] = [x/a for x in A[i]]
        for j in range(n-1):
            if i != j and A[j][i]:
                a = A[j][i]; A[j] = [x-a*y for x,y in zip(A[j],A[i])]
    pot = [F(0)]*n
    for i,v in enumerate(vs): pot[v] = A[i][-1]
    return sum(a*b for a,b in zip(z,pot)),pot


def comps(n, E, omit=-1):
    adj = [[] for _ in range(n)]
    for u,v in E:
        if u!=omit and v!=omit: adj[u].append(v);adj[v].append(u)
    seen={omit}; out=[]
    for v in range(n):
        if v in seen: continue
        cc=[v];seen.add(v)
        for u in cc:
            for w in adj[u]:
                if w not in seen: seen.add(w);cc.append(w)
        out.append(cc)
    return out


def L(d): return 1 if d<=4 else 2 if d==5 else 3 if d<=7 else 4 if d<=105 else 5

def k(delta): return F(7,12) if delta==1 else F(5,12) if delta==2 else F(35,144)

def C(d): return F(9,8) if d<=4 else F(13,12) if d==5 else F(16,15)

def P(d): return F((d-2)*(d-3),6*d)


def check(n, E, beta, xs):
    pairs=[(u,v) for u,v,_ in E]; E0=[(u,v) for u,v,s in E if not s]
    assert len(set(tuple(sorted(e)) for e in E0))==len(E0)
    assert len(comps(n,pairs))==1 and all(len(comps(n,pairs[:i]+pairs[i+1:]))==1 for i in range(len(E)))
    d=beta.copy()
    for u,v in pairs: d[u]+=1;d[v]+=1
    assert min(d)>=3 and sum(beta)>=4
    rho=[F(1,2)-F(1,dv) for dv in d]
    R=[rho[u]+rho[v] for u,v in pairs]
    KE=[(u,v,r) for (u,v),r in zip(pairs,R)]
    trees=[]; Z=F(0)
    for ids in combinations(range(len(E)),n-1):
        T=[pairs[i] for i in ids]
        if len(comps(n,T))==1:
            w=prod(1/R[i] for i in ids); trees.append((ids,T,w));Z+=w
    q=[F(1)]*len(E);bad=[F(0)]*n; om=[F(0)]*n
    for ids,T,w in trees:
        pr=w/Z;deg=Counter(v for e in T for v in e)
        for i in ids: q[i]-=pr
        for v in range(n):
            delta=deg[v]+beta[v];O=d[v]-delta
            if delta<L(d[v]): bad[v]+=pr
            if O: om[v]+=pr
    # Verify exact weighted-tree omission against an independent Laplacian.
    for i,(u,v) in enumerate(pairs):
        z=[F(0)]*n;z[u]=1;z[v]=-1
        resistance,_=solve(n,KE,z,v)
        assert 1-resistance/R[i]==q[i]
    Q=[sum(q[i] for i,(u,v,s) in enumerate(E) if s and j in (u,v)) for j in range(n)]
    assert all(Q[v]>=bad[v]/2 for v in range(n))
    mu=[sum(row) for row in xs];assert sum(mu)==1
    x2=sum(x*x for row in xs for x in row)
    # Full exact limiting component deficit via independent perturbed energies.
    ns=sum(s for _,_,s in E);CH=F(n,2)+ns+sum(F(1,dv) for dv in d)-x2+F(sum(beta)-2,6)
    fsum=F(0); credit=[F(0)]*n
    for v in range(n):
        z=mu.copy();z[v]-=1
        b,_=solve(n,KE,z,v)
        pert=[(a,b,r+(F(1,d[v]) if v in (a,b) else 0)) for a,b,r in KE]
        p,_=solve(n,pert,z,v);CH-=d[v]*(p-b)
    for i,(u,v,s) in enumerate(E):
        if not s: continue
        A=KE[:i]+KE[i+1:]+[(u,n,rho[u]),(v,n,rho[v])]
        z=mu+[-F(1)]
        b,pot=solve(n+1,A,z,n);a=pot[u]/rho[u]
        assert a+pot[v]/rho[v]==1 and q[i]/4<=a<=1-q[i]/4
        B=A[:-2]+[(u,n,rho[u]+F(1,2)),(v,n,rho[v]+F(1,2))]
        p,_=solve(n+1,B,z,n); f=1-2*(p-b)
        assert f>=2*a*(1-a)>=3*q[i]/8
        if q[i]>=F(1,2): assert f>=F(7,32)
        CH-=2*(p-b);fsum+=f
        credit[u]+=f/2;credit[v]+=f/2
    # Compare against a literal tree-gadget upper cost without using the
    # conditional-forest proof: prune/suppress can only lower this value.
    upper=F(0); scalar=[F(0)]*n
    for ids,T,w in trees:
        pr=w/Z
        for v in range(n):
            cc=comps(n,T,v);delta=len(cc)+beta[v];O=d[v]-delta
            J=1-sum(x*x for x in xs[v])-sum(sum(mu[u] for u in c)**2 for c in cc)
            if delta>=3:upper+=pr*(J+P(delta))
            if O:
                g=F(1,delta)-F(1,d[v])-(F(1,3) if delta==1 else 0)
                r=k(delta)*(1-C(d[v])/(O+1))
                assert g-r<=F(13,144)
                if delta>=L(d[v]):assert r>g
                scalar[v]+=pr*(r-g)
    assert all(scalar[v]+credit[v]>=0 for v in range(n))
    assert sum(scalar)+fsum>0 and CH-upper>=sum(scalar)+fsum
    return len(trees),ns,CH-upper,any(bad)


def main():
    rng=Random(8217);configs=[]
    # Noncactus, high-degree, all ports concentrated at one vertex.
    configs.append((6,[(u,v,1) for u,v in combinations(range(6),2)],[6,0,0,0,0,0]))
    # High internal degrees via a parallel ring, only extra copies subdivided.
    configs.append((4,[(u,(u+1)%4,s) for u in range(4) for s in [0,1,1]], [6,0,0,0]))
    # K6 with a partially subdivided edge set; direct maximum degree <=3.
    configs.append((6,[(u,v,int((v-u)%6 in [2,3,4])) for u,v in combinations(range(6),2)],[0,2,0,0,4,0]))
    for _ in range(14):
        n=rng.randrange(3,6); E=[(i,(i+1)%n,1) for i in range(n)]
        for _ in range(rng.randrange(2,7)):
            u,v=rng.sample(range(n),2);E.append((u,v,1))
        deg=Counter(v for u,w,s in E for v in (u,w))
        beta=[max(0,3-deg[v])+rng.randrange(3) for v in range(n)]
        if sum(beta)<4: beta[0]+=4
        configs.append((n,E,beta))
    visits=targets=cases=badcases=0;mingap=None
    for n,E,beta in configs:
        for mode in range(2):
            t=sum(beta);raw=[1]*t if mode==0 else [rng.randrange(9) for _ in range(t)]
            if not sum(raw): raw[0]=1
            x=[F(a,sum(raw)) for a in raw];xs=[];j=0
            for b in beta: xs.append(x[j:j+b]);j+=b
            nt,ns,gap,bad=check(n,E,beta,xs);visits+=nt;targets+=ns;cases+=1;badcases+=bad
            mingap=gap if mingap is None else min(mingap,gap)
    print('PASS',len(configs),'kernels;',cases,'mixtures;',visits,'weighted trees;',targets,'suppressed target energy checks;',badcases,'mixtures with old criterion failure; min exact comparison gap',mingap)

if __name__=='__main__':main()
