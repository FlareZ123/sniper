#!/usr/bin/env python3
"""Independent literal good-face checks for counted-cut discount, seed 81207."""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations
from random import Random


def data(w, edges, n, R):
    m=len(w); M=sum(w); adj=[[] for _ in w]; out=[0]*m
    for k,(a,b) in enumerate(edges):
        adj[a].append((b,k)); adj[b].append((a,k)); out[a]+=1
    E=[w[i]+M*(n-1)*(1-out[i]) for i in range(m)]
    counted=[]
    for k,(a,b) in enumerate(edges):
        stack=[a]; seen={a}; mass=0
        while stack:
            v=stack.pop(); mass+=w[v]
            for u,j in adj[v]:
                if j!=k and u not in seen:
                    seen.add(u); stack.append(u)
        counted.append(mass%R==0)
    U={i for i in range(m) if len(adj[i])>=2}
    active=set(); old=set()
    for i in U:
        leaves=[(v,k) for v,k in adj[i] if v not in U]
        inner=[k for v,k in adj[i] if v in U]
        # Literal subsets independently verify the residue DP.
        for mask in range(1<<len(leaves)):
            inc=[(v,k) for j,(v,k) in enumerate(leaves) if mask>>j&1]
            omit=[k for j,(v,k) in enumerate(leaves) if not(mask>>j&1)]
            if (E[i]+sum(E[v] for v,k in inc))%R: continue
            if len(inner)+len(omit)>=2: old.add(i)
            if sum(not counted[k] for k in inner+omit)>=2: active.add(i)
        states={(E[i]%R,min(2,sum(not counted[k] for k in inner)))}
        for v,k in leaves:
            states={( (r+E[v])%R,a) for r,a in states}|{(r,min(2,a+int(not counted[k]))) for r,a in states}
        assert ((0,2) in states)==(i in active)
    return E,adj,counted,U,active,old


def check(w, edges, n, R):
    m=len(w); E,adj,ct,U,A,old=data(w,edges,n,R); e=sum(ct)
    if not U: return 0,0,0,0
    inner=[(a,b) for a,b in edges if a in U and b in U]
    covers=[]; ul=sorted(U)
    for mask in range(1,1<<len(ul)):
        J={u for j,u in enumerate(ul) if mask>>j&1}
        if all(a in J or b in J for a,b in inner): covers.append(J)
    bound=min(len(J)-1+len(A-J) for J in covers)
    oldbound=min(len(J)-1+len(old-J) for J in covers)
    assert bound<=oldbound
    cnt=0; face_max=-1
    for zmask in range(1<<m):
        z={i for i in range(m) if zmask>>i&1}
        if any(a in z and b not in z for a,b in edges): continue
        pp=[k for k,(a,b) in enumerate(edges) if a not in z and b not in z]
        for eq in range(1<<len(pp)):
            parent=list(range(m))
            def find(x):
                while parent[x]!=x:
                    x=parent[x]
                return x
            def union(a,b): parent[find(a)]=find(b)
            for a,b in edges:
                if a in z and b in z: union(a,b)
            for j,k in enumerate(pp):
                if eq>>j&1: union(*edges[k])
            B=defaultdict(list)
            for i in range(m): B[find(i)].append(i)
            zero={i for i,v in B.items() if v[0] in z}
            good=set(B)-zero
            if any(sum(E[v] for v in B[i])%R for i in good): continue
            cnt+=1; g=len(good); face_max=max(face_max,g)
            assert g-1-e<=bound
            if len(zero)<=1:
                assert g-1-e<=0
                continue
            adjB={i:{} for i in B}
            for k,(a,b) in enumerate(edges):
                a,b=find(a),find(b)
                if a!=b: adjB[a][b]=k; adjB[b][a]=k
            keep=set(B); todo=deque(i for i in good if len(adjB[i])<=1)
            while todo:
                i=todo.popleft()
                if i not in keep or i in zero: continue
                nei=[j for j in adjB[i] if j in keep]
                if len(nei)>1: continue
                keep.remove(i)
                for j in nei:
                    if j in good: todo.append(j)
            h=len(good&keep)
            hullct=sum(ct[k] for i in keep for j,k in adjB[i].items() if j in keep and i<j)
            assert e>=g-h+hullct
            for J in covers:
                bad=0
                for i in good&keep:
                    vs=B[i]
                    if not(set(vs)&J):
                        ui=set(vs)&U; assert len(ui)==1
                        v=next(iter(ui))
                        if v not in A: bad+=1
                assert hullct>=bad
                assert g-1-e<=len(J)-1+len(A-J)
    return cnt, int(bound<oldbound), oldbound-bound, face_max


def sample(rng):
    h=rng.randint(1,4); edges=[]; deg=[0]*h
    for i in range(1,h):
        j=rng.randrange(i); deg[i]+=1; deg[j]+=1
        edges.append((i,j) if rng.randrange(2) else (j,i))
    w=[rng.randint(1,9) for _ in range(h)]
    for i in range(h):
        for _ in range(max(0,2-deg[i])+rng.randrange(2)):
            edges.append((i,len(w))); w.append(rng.randint(1,9))
    return w,edges


def discount_checks():
    rng=Random(81207); total=0
    for _ in range(1000):
        u=rng.randint(1,6); g=rng.choice([1,2,4,5,7]); M=g*3**u
        a=rng.randrange(1,M); b=rng.randrange(1,M); incoming=rng.randrange(2)
        costs=[M//3**j for j in range(1,u+1)]
        act=[s for s in costs if a%s==0 and a//s%2==incoming]
        bad=[s for s in act if b%s==0 and b//s%2==1]
        d=max(act,default=0); beta=max((s for s in costs if b%s==0 and b//s%2==1),default=0)
        assert max(bad,default=0)==min(d,beta)
        omega=lambda j: Fraction(1,3**j) if j<u else Fraction(1,2*3**(u-1))
        assert sum((omega(j) for j,s in enumerate(costs,1) if s in act and s not in bad),Fraction())==Fraction(3*(d-min(d,beta)),2*M)
        total+=1
    return total

if __name__=='__main__':
    rng=Random(81207); checks=faces=strict=gap=0
    for _ in range(180):
        w,edges=sample(rng)
        if len(w)>9: continue
        n=rng.choice([2,3,4]); M=sum(w)
        # Any proper divisor modulus is legitimate for the combinatorial lemma.
        for R in range(2,min(25,M*n)):
            if M*n%R or R%M==0: continue
            f,a,b,_=check(w,edges,n,R); checks+=1; faces+=f; strict+=a; gap+=b
    print('PASS',checks,'moduli,',faces,'literal good faces,',strict,'strict improvements,',gap,'total cap reduction,',discount_checks(),'weighted-tail checks')
