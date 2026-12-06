#!/usr/bin/env python3
"""Independent exact regression for signed two-order layer cut theorem.
Standard library only.  Test network construction by literal subset oracle,
then sharpness examples and high-band interval criterion by explicit cuts.
"""
from itertools import accumulate, permutations, product
from collections import deque
from random import Random

def heights(C, sig):
    return [0]+list(accumulate(sig[x] for x in C))

def oracle(R,B,sig,b):
    m=len(R); delta=sum(sig); a=b+delta
    if not (0<=b<=sig.count(-1)): return False
    for mask in range(1<<m):
        if sum(sig[x] for x in R if mask>>x&1)!=a: continue
        for C in R,B:
            h=heights(C,sig); f=0
            for j,x in enumerate(C,1):
                f+=sig[x]*(mask>>x&1)
                if not max(0,h[j])<=f<=min(a,h[j]+b): break
            else: continue
            break
        else: return True
    return False

def cutgraph(R,B,sig,b):
    m=len(R); delta=sum(sig)
    H=[heights(C,sig) for C in (R,B)]
    clip=lambda x: min(delta,max(0,x))
    D=max(abs(x-clip(x)) for h in H for x in h)
    if b<D or b>sig.count(-1): return None
    E=[]; eta=[]; pos=[{x:j for j,x in enumerate(C)} for C in (R,B)]
    for i,h in enumerate(H):
        for j in range(1,m): E.append((i*m+j-1,i*m+j,b-abs(h[j]-clip(h[j]))))
        for j in range(m):
            v=clip(h[j+1])-clip(h[j])+b*((j==0)+(j==m-1))
            eta.append(v if i==0 else -v)
    for x in R: E.append((pos[0][x],m+pos[1][x],1))
    assert sum(eta)==0
    return E,eta,D

def undirected_solution(R,B,sig,b):
    G=cutgraph(R,B,sig,b)
    if G is None: return None
    E,eta,_=G; n=len(eta); src=n;sink=n+1
    cap=[[0]*(n+2) for _ in range(n+2)]
    for u,v,w in E: cap[u][v]+=w;cap[v][u]+=w
    for u,v in enumerate(eta):
        if v>0: cap[src][u]=v
        elif v<0: cap[u][sink]=-v
    target=sum(max(v,0) for v in eta); flow=0
    while flow<target:
        par=[-1]*(n+2);par[src]=src;Q=deque([src])
        while Q and par[sink]<0:
            u=Q.popleft()
            for v,w in enumerate(cap[u]):
                if w and par[v]<0: par[v]=u;Q.append(v)
        if par[sink]<0:return None
        v=sink; k=target-flow
        while v!=src:k=min(k,cap[par[v]][v]);v=par[v]
        v=sink
        while v!=src:
            u=par[v];cap[u][v]-=k;cap[v][u]+=k;v=u
        flow+=k
    # Negate transshipment; centered flow in stored edge orientations.
    g=[cap[u][v]-w for u,v,w in E]
    bad=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E):
        if (g[i]-w)%2:bad[u].append((i,v));bad[v].append((i,u))
    assert all(len(a)%2==0 for a in bad)
    used=set()
    for start in range(n):
        while bad[start]:
            v=start
            while True:
                while bad[v] and bad[v][-1][0] in used:bad[v].pop()
                if not bad[v]:break
                i,u=bad[v].pop();used.add(i)
                g[i]+=1 if E[i][0]==v else -1;v=u
            assert v==start
    assert all(-w<=x<=w and (x-w)%2==0 for x,(_,_,w) in zip(g,E))
    div=[0]*n
    for x,(u,v,w) in zip(g,E):div[u]+=x;div[v]-=x
    assert div==[-x for x in eta]
    m=len(R);a=b+sum(sig);selected=set()
    for x,z in zip(R,g[2*(m-1):]):
        # Stored orientation red->blue; original label arc is reversed iff +.
        f=(1-sig[x]*z)//2
        assert f in (0,1)
        if f:selected.add(x)
    for C in R,B:
        h=heights(C,sig);f=0
        for j,x in enumerate(C,1):
            f+=sig[x]*(x in selected)
            assert max(0,h[j])<=f<=min(a,h[j]+b)
        assert f==a
    return selected

def undirected_feasible(R,B,sig,b):
    return undirected_solution(R,B,sig,b) is not None

def high_score(R,B,sig):
    m=len(R); HR,HB=(heights(C,sig) for C in (R,B));best=0
    for i in range(1,m-1):
        I=set()
        for j in range(i+1,m):
            I.add(R[j-1]);W=[0]+list(accumulate(1-2*(x in I) for x in B))
            hi=-10*m
            for q in range(1,m):
                best=max(best,abs(HR[i])+abs(HR[j])-m+len(I)+hi+abs(HB[q])+W[q])
                hi=max(hi,abs(HB[q])-W[q])
    return best

def narrow_pairing(R,B,sig):
    m=len(R);adj=[[] for _ in range(2*m)]
    E,eta,D=cutgraph(R,B,sig,1);assert D==1 and sum(sig)==0
    for u,v,w in E:
        if w:adj[u].append(v);adj[v].append(u)
    visited={0};Q=[0]
    for u in Q:
        for v in adj[u]:
            if v not in visited:visited.add(v);Q.append(v)
    return m-1 not in visited

def sharp(D,m,delta):
    # m is total size including delta; choose 2D negatives if possible.
    minus=(m-delta)//2; assert D<=minus
    e=min(D,minus-D);extra=minus-D-e
    A=list(range(D));B=list(range(D,2*D));C=list(range(2*D,2*D+e+delta));F=list(range(2*D+e+delta,2*D+2*e+delta));
    sig=[1]*D+[-1]*D+[1]*(e+delta)+[-1]*e
    U=[]
    for i in range(extra): U += [len(sig),len(sig)+1];sig += [1,-1]
    R=A+B+U+C+F;Q=U+B+A+F+C
    return R,Q,sig

def main():
    tests=0;high=0;narrow=0
    def compare(R,B,sig):
        nonlocal tests,high,narrow
        delta=sum(sig);m=len(sig)
        if delta<0:return
        clip=lambda x:min(delta,max(0,x))
        D=max(abs(x-clip(x)) for C in (R,B) for x in heights(C,sig))
        bound=min(2*D,sig.count(-1));assert undirected_feasible(R,B,sig,bound)
        for b in range(sig.count(-1)+1):
            v=oracle(R,B,sig,b);assert v==undirected_feasible(R,B,sig,b),(R,B,sig,b)
            tests+=1
            if delta==0 and 2*b>=3*D and b>=D:
                assert v==(2*b>=high_score(R,B,sig));high+=1
            if delta==0 and D==1 and b==1:
                assert v==narrow_pairing(R,B,sig);narrow+=1
    for m in range(1,6):
        R=list(range(m))
        for sig0 in product((-1,1),repeat=m):
            sig=list(sig0)
            for B in permutations(R):compare(R,list(B),sig)
    rng=Random(601)
    for m in range(6,11):
        for _ in range(150):
            sig=[rng.choice([-1,1]) for _ in range(m)];R=list(range(m));B=R[:];rng.shuffle(R);rng.shuffle(B);compare(R,B,sig)
    sharpn=0
    for D in range(1,9):
        for delta in range(5):
            for minus in range(D,3*D+1):
                m=2*minus+delta;R,B,sig=sharp(D,m,delta)
                # For m>4D+delta, extra neutral pairs preserve the extremal cut.
                H=[heights(C,sig) for C in (R,B)];assert max(max(0,-x,x-delta) for h in H for x in h)==D
                b=min(2*D,minus);assert undirected_feasible(R,B,sig,b);assert not undirected_feasible(R,B,sig,b-1),(D,m,delta)
                sharpn+=1
    print('PASS',tests,'literal subset / undirected flow;',high,'high-band interval;',narrow,'narrow pairing;',sharpn,'sharp constructions')
if __name__=='__main__':main()
