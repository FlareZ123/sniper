#!/usr/bin/env python3
"""Finite diagnostics of merged pruning and protection; not a proof premise."""
from itertools import combinations,product
from collections import Counter
from random import Random

def bits(m):
    while m:
        t=m&-m;yield t.bit_length()-1;m^=t

def mask(xs):return sum(1<<x for x in set(xs))

def check(pred,rng):
    n=len(pred);V=set(range(n));N=(1<<n)-1
    assert all(p and not(p>>x&1) for x,p in enumerate(pred))
    tr=lambda S,x:pred[x]&S
    I=lambda S:{x for x in bits(S) if tr(S,x)}
    P=lambda S:{p.bit_length()-1 for x in bits(N^S) if (p:=tr(S,x)) and p&(p-1)==0}
    W=lambda S,x:[v for v in bits(S) if tr(S,v)==1<<x]
    dom=lambda S:all(tr(S,v) for v in bits(N^S))
    arc=lambda x,y:pred[y]>>x&1
    for g in range(n+1):
        mins=[S for c in combinations(range(n),g) if dom(S:=mask(c))]
        if mins:break
    q=max(map(lambda S:len(P(S)),mins));i=max(map(lambda S:len(I(S)),mins))
    best={S for S in mins if len(I(S))==i};s=2*q-g;a=q-i;b=i+q-g
    tau=sum(pred[x]==1<<z and pred[y]==1<<x and pred[z]==1<<y for x in V for y in range(x+1,n) for z in range(x+1,n) if y!=z)
    assert min(a,b,s)>=0 and a+b==s and tau>=g-q-17*s-6*b and 24*g<=47*q+tau
    if min(p.bit_count() for p in pred)>=2:assert 17*g<=33*q
    cnt=Counter()
    def rot(S,req):
        req=dict(req);done={};T=S
        assert all(x in set(bits(S))-I(S) and arc(y,x) for x,y in req.values())
        while True:
            cand=[k for k,(x,y) in req.items() if x not in P(T) and len(W(T,x))==1]
            if not cand:break
            k=rng.choice(cand);x,y=req.pop(k);w,=W(T,x)
            assert T>>x&1 and not(T>>y&1) and x not in I(T)
            U=(T^(1<<x))|(1<<y)
            assert U in best and w not in I(U) and not arc(y,w)
            assert (set(bits(T))-I(T)-{x}).isdisjoint(I(U))
            done[k]=(x,y);T=U
        assert len(req)<=s and all(T>>x&1 for x,y in req.values())
        cnt['rotations']+=1
        return T,done
    def matching(M,edge):
        M=list(M);rng.shuffle(M);E=[];D=set()
        for j,k in combinations(M,2):
            if j not in D and k not in D and (e:=edge(j,k)) is not None:E.append(e);D|={j,k}
        assert all(edge(j,k) is None for j,k in combinations(set(M)-D,2))
        return E,D
    def protect(T,H):
        Z={z for x,w,z,f in H.values()}
        assert len({v for x,w,z,f in H.values() for v in (x,w,z)})==3*len(H)
        for x,w,z,f in H.values():
            assert x in set(bits(T))-I(T) and T>>w&1 and not(T>>z&1) and tr(T,w)==1<<x and pred[z]==1<<w and f not in Z and arc(f,x)
        def edge(j,k):
            for u,v in [(j,k),(k,j)]:
                if arc(H[u][3],H[v][1]):return u,v
        E,D=matching(H,edge);U,J=rot(T,{j:(H[j][0],H[j][3]) for j,k in E})
        for j,k in E:
            if j in J:assert tr(U,H[k][1]).bit_count()>=2
        assert len(E)<=s+b
        U,J=rot(T,{j:(x,f) for j,(x,w,z,f) in H.items() if j not in D})
        for j in J:
            x,w,z,f=H[j];assert w not in I(U) and w in P(U) and tr(U,z)==1<<w
        assert len(J)<=a and len(H)<=4*s+b
        cnt['protected_families']+=1;cnt['protected_vertices']+=len(H)
    opt=list(best) if n<=5 or len(best)<=4 else rng.sample(sorted(best),4)
    for S in opt:
        B=[x for x in bits(S) if x not in P(S) and len(W(S,x))==1]
        C=[W(S,x)[0] for x in B];Y=[list(bits(pred[x])) for x in B];m=len(B)
        assert m>=g-q-b and i-m<=2*b and len(set(C))==m and len({y for ys in Y for y in ys})==sum(map(len,Y))
        def edgeA(j,k):
            for u,v in [(j,k),(k,j)]:
                for y in Y[u]:
                    if arc(y,C[v]):return u,v,y
        M=set(range(m));E,D=matching(M,edgeA);T,J=rot(S,{j:(B[j],y) for j,k,y in E})
        for j,k,y in E:
            if j in J:assert tr(T,C[k]).bit_count()>=2
        assert len(E)<=s+b;M-=D;L0=a+i-m
        def good(T,J):
            G={y for j,(x,y) in J.items() if tr(T,y) in {1<<C[k] for k in J}}
            assert len(G)>=len(J)-L0
            return G
        # Ordinary directed-triangle packing: only Stage A is required.
        H={j for j in M if not any(arc(C[j],y) for y in Y[j])}
        dy={j:(Y[j][0],next(d for d in bits(tr(S,Y[j][0])) if d!=B[j])) for j in H}
        owner={v:j for j in H for v in (B[j],C[j])}
        adj={j:set() for j in H}
        for j,(y,d) in dy.items():
            if d in owner:
                k=owner[d];assert k!=j;adj[j].add(k);adj[k].add(j)
        remain=set(H);order=[]
        while remain:
            j=min(remain,key=lambda j:len(adj[j]&remain));assert len(adj[j]&remain)<=2
            order.append(j);remain.remove(j)
        col={}
        for j in reversed(order):col[j]=next(c for c in range(3) if c not in {col[k] for k in adj[j] if k in col})
        R=max(({j for j in H if col[j]==c} for c in range(3)),key=len)
        T,J=rot(S,{j:(B[j],dy[j][0]) for j in R});assert not good(T,J)
        assert len(H)<=3*(s+L0)
        packed=[(B[j],C[j],next(y for y in Y[j] if arc(C[j],y))) for j in M-H]
        assert len({v for tri in packed for v in tri})==3*len(packed)
        assert all(arc(x,y) and arc(y,z) and arc(z,x) for x,y,z in packed)
        assert len(packed)>=g-q-8*s-6*b and 15*g<=29*q+len(packed)
        cnt['ordinary_packed']+=len(packed)
        def edgeB(j,k):
            for u,v in [(j,k),(k,j)]:
                for y in Y[u]:
                    if arc(B[v],y) or arc(C[v],y):return 1,u,v,y,None
            for u,v in [(j,k),(k,j)]:
                for y in Y[u]:
                    for z in Y[v]:
                        if arc(y,z):return 2,u,v,y,z
        E,D=matching(M,edgeB);req={}
        for typ,j,k,y,z in E:
            req[j]=(B[j],y)
            if typ==2:req[k]=(B[k],z)
        T,J=rot(S,req);G=good(T,J)
        for typ,j,k,y,z in E:
            if j in J and (typ==1 or k in J):assert (y if typ==1 else z) not in G
        assert len(E)<=s+L0;M-=D
        pairs=mask(v for j in M for v in (B[j],C[j]));bad={}
        for j in M:
            for y in Y[j]:
                if tr(S,y)&~pairs:bad[j]=(B[j],y);break
        T,J=rot(S,bad);assert not(set(y for x,y in J.values()) & good(T,J)) and len(bad)<=s+L0;M-=bad.keys()
        for j in M:assert all(tr(S,y)&(1<<C[j]) and not tr(S,y)&~mask([B[j],C[j]]) for y in Y[j])
        bad={};z={};typ1=set()
        for j in M:
            if (ys:=[y for y in Y[j] if arc(B[j],y)]):bad[j]=(B[j],ys[0]);typ1.add(j)
            elif len(Y[j])>1:bad[j]=(B[j],Y[j][0]);z[j]=Y[j][1]
        T,J=rot(S,bad);U,K=rot(T,{j:(C[j],B[j]) for j in J})
        assert set(K).isdisjoint(typ1)
        for j in K:
            y=J[j][1];assert y not in I(U) and y in P(U) and tr(U,z[j])==1<<y
        assert len(bad)<=2*s+a;M-=bad.keys();assert m-len(M)<=11*s+4*b
        for j in M:assert len(Y[j])==1 and tr(S,Y[j][0])==1<<C[j]
        Cbad={j for j in M if pred[C[j]].bit_count()>1}
        Ybad={j for j in M-Cbad if pred[Y[j][0]].bit_count()>1}
        bad=Cbad|Ybad
        T,J=rot(S,{j:(B[j],Y[j][0]) for j in bad})
        U,K=rot(T,{j:(C[j],B[j]) for j in J if j in Ybad})
        H={j:(C[j],y,B[j],next(f for f in bits(pred[C[j]]) if f!=B[j])) for j,(x,y) in J.items() if j in Cbad}
        H.update({j:(J[j][1],B[j],C[j],next(f for f in bits(pred[J[j][1]]) if f!=C[j])) for j in K})
        assert all(not S>>f&1 and S>>z&1 for x,w,z,f in H.values())
        protect(U,H);assert len(bad)<=len(H)+2*s<=6*s+b
        for j in M-bad:assert pred[B[j]]==1<<Y[j][0] and pred[C[j]]==1<<B[j] and pred[Y[j][0]]==1<<C[j]
        assert tau>=len(M-bad)>=g-q-17*s-6*b
        cnt['optima']+=1;cnt['surviving_triangles']+=len(M)
    return cnt,g,q,tau

def main():
    rng=Random(8220261207);sums=Counter();ngraphs=0;tight=[]
    def run(pred):
        nonlocal ngraphs
        counts,g,q,tau=check(pred,rng);sums.update(counts);ngraphs+=1
        if not tau and g and q<g:tight.append((q/g,g,q,tuple(pred)))
    for n in range(2,5):
        opts=[[p for p in range(1,1<<n) if not(p>>x&1)] for x in range(n)]
        for pred in product(*opts):run(pred)
    for _ in range(1200):
        n=rng.randrange(5,15);p=rng.uniform(.06,.9)
        pred=[mask(y for y in range(n) if y!=x and rng.random()<p) for x in range(n)]
        run([v or 1<<rng.choice([y for y in range(n) if y!=x]) for x,v in enumerate(pred)])
    for _ in range(650):
        k=rng.randrange(2,6);n=3*k;pred=[1<<(3*(x//3)+(x+2)%3) for x in range(n)]
        for t in range(rng.randrange(1,2*k+1)):
            x=rng.randrange(n);y=rng.choice([z for z in range(n) if z!=x]);pred[x]|=1<<y
        run(pred)
    for n in range(2,16):run([1<<((x-1)%n) for x in range(n)])
    for k in range(2,6):
        for _ in range(100):
            n=3*k;pred=[1<<(3*(x//3)+(x+2)%3) for x in range(n)]
            for j in range(k):
                x=3*((j+1)%k)+rng.randrange(3);y=3*j+rng.randrange(3);pred[x]|=1<<y
            run(pred)
    print('PASS',ngraphs,'graphs',dict(sums));print('Lowest observed q/g with no indegree-one directed triangles:',min(tight) if tight else None)
if __name__=='__main__':main()
