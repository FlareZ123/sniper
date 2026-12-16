#!/usr/bin/env python3
"""Exact rational constructions for true-twin insertion and antichain split circuits."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
import networkx as nx


def rank_mod(rows,n,p=1000003):
    basis={}
    for row in rows:
        v=[int(x)%p for x in row]
        for i in sorted(basis):
            if v[i]:
                d=v[i];v=[(a-d*b)%p for a,b in zip(v,basis[i])]
        i=next((i for i,x in enumerate(v) if x),None)
        if i is not None:
            inv=pow(v[i],-1,p);basis[i]=[x*inv%p for x in v]
    return len(basis)


def put(v,i,j,x):v[i,j]=x;v[j,i]=-x

def get(v,i,j):return v.get((i,j),Q(0))

def check(F,w,v,active,targets=None):
    V=sorted(F);E=sorted(tuple(sorted(e)) for e in F.edges());ids={e:i for i,e in enumerate(E)}
    assert all(get(v,i,j)!=0 for i,j in E)
    assert all(not get(v,i,j) for i,j in combinations(V,2) if not F.has_edge(i,j))
    q={i:sum(w[j]*get(v,i,j) for j in V) for i in V}
    if targets is None:targets={i:1 for i in active}
    assert all(q[i]==targets[i] for i in active),(q,targets)
    assert all(q[i]<=0 for i in V if i not in active),q
    def add(row,i,j,x):
        if F.has_edge(i,j):row[ids[tuple(sorted((i,j)))]]+=x if i<j else -x
    rows=[]
    for i in active:
        row=[0]*len(E)
        for j in F[i]:add(row,i,j,w[j])
        rows.append(row)
    for i,j,k in combinations(V,3):
        if get(v,i,j)+get(v,j,k)+get(v,k,i)==0:
            row=[0]*len(E)
            for a,b in [(i,j),(j,k),(k,i)]:add(row,a,b,1)
            rows.append(row)
    assert rank_mod(rows,len(E))==len(E)


def half_affine(A,B,r,w,q):
    V=list(w);W=sum(w.values());y={}
    assert len(A)==len(B)>=1
    p=len(A)
    for i,a in enumerate(A):
        for j,b in enumerate(B):
            if i+j>=p-1:put(y,a,b,Q(1))
    D={i:sum(w[j]*get(y,i,j) for j in V) for i in V}
    h={(i,j):(q[i]-q[j])/W for i in V for j in V if i!=j}
    c={(i,j):get(y,i,j)-(D[i]-D[j])/W for i in V for j in V if i!=j}
    return h,c,D,W


def combine(h,c,t):return {e:h[e]+t*c[e] for e in h}


def clique_port(P,r,w,targets,alpha):
    """Macro root receives arbitrary negative divergence; an outgoing edge equals alpha."""
    w={i:Q(w[i]) for i in [*P,r]};q={i:Q(targets[i]) for i in P}
    q[r]=-sum(w[i]*q[i] for i in P)/w[r]
    p=len(P)//2
    if not p:
        v={};put(v,P[0],r,q[P[0]]/w[r]);return v,None
    S=sorted(P,key=lambda i:(-q[i],i));A=S[:p];B=list(reversed(S[p:2*p]))
    h,c,D,W=half_affine(A,B,r,w,q)
    j=max(A,key=lambda i:(q[i]-q[r])/D[i]);t=(W*alpha+q[j]-q[r])/D[j]
    v=combine(h,c,t);assert get(v,r,j)==alpha
    return v,j


def star_seed(P,S,w,beta):
    assert len(P)==1
    c=P[0];v={}
    if S:
        for j in S:put(v,c,j,beta/sum(w[i] for i in S))
    return v,({c} if S else set())


def near_complete_seed(P,S,w,beta,alpha,a):
    """Clique P plus independent S, |S|>=2; one independent active vertex a."""
    Bset=set(S)-{a};r=-1;V=[*P,a,r];Wb=sum(w[i] for i in Bset)
    ww={i:w[i] for i in P+[a]};ww[r]=Wb
    q={i:beta for i in P};q[a]=alpha;q[r]=-(sum(w[i]*beta for i in P)+w[a]*alpha)/Wb
    p=(len(P)+1)//2;A=P[:p-1]+[a];B=P[p-1:2*p-1]
    h,c,D,W=half_affine(A,B,r,ww,q);v0=combine(h,c,(alpha-q[r])/D[a]);assert not v0[a,r]
    v={(i,j):z for (i,j),z in v0.items() if i!=r and j!=r and z}
    for i in P:
        for j in Bset:put(v,i,j,v0[i,r])
    assert all(any(get(v,i,j)>0 for i in P) for j in S)
    return v,set(P)|{a}


def two_gradient(P,R,a,b,w,beta):
    assert len(P)==len(R)==2
    C=P+R;W=sum(w[i] for i in C);path=[P[0],R[0],P[1],R[1]];leaf={i:a if i in P else b for i in C}
    z={path[0]:Q(1)}
    for i,j in zip(path[1:],path):z[i]=z[j]*w[leaf[i]]/(W+w[leaf[i]])
    z={i:x*beta/sum(w[j]*z[j] for j in C) for i,x in z.items()}
    v={}
    for i,j in combinations(C,2):put(v,i,j,z[j]-z[i])
    for i in C:put(v,i,leaf[i],W*z[i]/w[leaf[i]])
    return v,set(C)


def two_seed(P,R,a,b,w,beta):
    """All singleton profiles, two seed classes with at least two clique vertices each."""
    if len(P)==len(R)==2:return two_gradient(P,R,a,b,w,beta)
    if len(R)%2 and not len(P)%2:P,R,a,b=R,P,b,a
    if not len(P)%2 and not len(R)%2 and len(P)<len(R):P,R,a,b=R,P,b,a
    r=-1;WR=sum(w[i] for i in R)+w[a];T=sum(w[i] for i in P)*beta/WR
    wp={i:w[i] for i in P};wp[r]=WR;qp={i:beta for i in P};qp[r]=-T
    wq={i:w[i] for i in R+[b]};qq={i:beta+T for i in R};qq[b]=-sum(w[i]*qq[i] for i in R)/w[b]
    if len(P)%2:
        k=len(P)//2;A=P[:k];B=P[k:2*k];p0=P[-1];p1=A[0]
        h,c,D,W=half_affine(A,B,r,wp,qp)
        u,j=clique_port(R,b,wq,qq,h[p0,r]);assert j is not None
        q1=next(i for i in R if u[i,b]>0)
        lam=(h[p1,r]+u[q1,b])*W/D[p1];v0=combine(h,c,lam)
    else:
        def lists(L):
            k=len(L)//2;s=sorted(L,key=lambda i:(w[i],i));X=s[1:k]+[s[0]];Y=s[k:];assert len(X)==len(Y)==k
            return X,Y
        A,B=lists(P);C,Dd=lists(R)
        h,c,D,W=half_affine(A,B,r,wp,qp);g,f,E,Z=half_affine(C,Dd,b,wq,qq)
        p0=B[0];p1=A[0];q0=C[0];q1=Dd[0]
        aa=-D[p0]/W;bb=D[p1]/W;cc=E[q0]/Z;dd=-E[q1]/Z
        assert bb>=aa and cc>=dd
        if bb==aa and cc==dd:
            assert len(A)>=2
            p1=A[1];bb=D[p1]/W;assert bb==2*aa
        delta=bb*cc-aa*dd;assert delta>0
        H=h[p0,r]+g[q0,b];lam=H*(cc+dd)/delta;mu=H*(aa+bb)/delta
        v0=combine(h,c,lam);u=combine(g,f,mu)
        assert v0[p0,r]==-u[q0,b] and v0[p1,r]==-u[q1,b]
    v={e:z for e,z in v0.items() if r not in e};v.update(u)
    for p in P:
        for i in R+[a]:put(v,p,i,v0[p,r])
    assert any(v[i,a]>0 for i in P) and any(v[i,b]>0 for i in R)
    return v,set(P+R)


def construct(groups,profiles,w):
    """Return full-support normalized circuit on split graph with antichain profiles."""
    I=sorted(set(w)-set(sum(groups,[])))
    for S,T in combinations(profiles,2):assert not(S<=T or T<=S)
    # Choose one- or two-class seed, reorder all other classes after it.
    candidates=[j for j,P in enumerate(groups) if len(P)==1]
    if candidates:seeds=[candidates[0]]
    else:
        candidates=[j for j,S in enumerate(profiles) if len(S)>=2]
        if candidates:seeds=[candidates[0]]
        elif len(groups)>=2:seeds=[0,1]
        else:
            assert not profiles[0] and len(groups[0])==2
            p,q=groups[0];v={};put(v,p,q,1/w[q]);return v,{p}
    order=seeds+[j for j in range(len(groups)) if j not in seeds]
    groups=[groups[j] for j in order];profiles=[profiles[j] for j in order];s=len(seeds)
    B={};target={};tail=Q(0)
    for j in reversed(range(s,len(groups))):
        target[j]=1+tail;N=set(sum(groups[:j],[]))|profiles[j]
        B[j]=sum(w[i] for i in groups[j])*target[j]/sum(w[i] for i in N);tail+=B[j]
    beta=1+tail
    if s==2:
        a,=profiles[0];b,=profiles[1];v,active=two_seed(groups[0],groups[1],a,b,w,beta)
    elif len(groups[0])==1:v,active=star_seed(groups[0],profiles[0],w,beta)
    else:
        a=min(profiles[0]);alpha=1+sum(B[j] for j in B if a in profiles[j]);v,active=near_complete_seed(groups[0],profiles[0],w,beta,alpha,a)
    oldC=sum(groups[:s],[])
    for j in range(s,len(groups)):
        N=set(oldC)|profiles[j];P=groups[j];r=-1
        alpha=next(get(v,i,k) for i in oldC for k in I if k not in N and get(v,i,k)>0)
        ww={i:w[i] for i in P};ww[r]=sum(w[i] for i in N)
        u,port=clique_port(P,r,ww,{i:target[j] for i in P},alpha)
        v.update({e:z for e,z in u.items() if r not in e})
        for p in P:
            for i in N:put(v,p,i,u[p,r])
        active.update(P);oldC+=P
    return v,active


def instance(sizes,profiles,wI,weight_fun):
    k=len(wI);C=[];start=k
    for n in sizes:C.append(list(range(start,start+n)));start+=n
    w={i:Q(x) for i,x in enumerate(wI)};w.update({i:Q(weight_fun(i)) for P in C for i in P})
    F=nx.Graph();F.add_nodes_from(w);F.add_edges_from(combinations(sum(C,[]),2))
    for P,S in zip(C,profiles):F.add_edges_from(product(P,S))
    v,active=construct(C,profiles,w);check(F,w,v,active)


def main():
    ntest=0;rng=Random(311)
    # Exhaustive two singleton-profile sizes and representative weight patterns.
    for p,q in product(range(2,9),repeat=2):
        for mode in range(3):
            f=(lambda i:1) if mode==0 else ((lambda i:2 if i<2+p else 5) if mode==1 else (lambda i:rng.randrange(1,10)))
            instance([p,q],[{0},{1}],[1,1] if mode==0 else [2,3],f);ntest+=1
    # Exhaustive small antichains, with unequal profile multiplicities.
    for k in range(1,5):
        sets=[set(j for j in range(k) if m>>j&1) for m in range(1,1<<k)]
        for l in range(1,min(3,len(sets))+1):
            for prof in combinations(sets,l):
                if any(A<=B or B<=A for A,B in combinations(prof,2)):continue
                for sizes in product(range(1,4),repeat=l):
                    if l==1 and len(prof[0])==1 and sizes[0]>=2:continue
                    instance(sizes,list(prof),[1+i%3 for i in range(k)],lambda i:1+(i*i)%7);ntest+=1
    # Random larger antichain families, including all repeated profiles.
    for j in range(160):
        k=rng.randrange(2,8);z=rng.randrange(1,k);profs=list(combinations(range(k),z));rng.shuffle(profs);l=rng.randrange(2,min(len(profs),6)+1)
        sizes=[rng.randrange(2,7) for _ in range(l)];instance(sizes,[set(s) for s in profs[:l]],[rng.randrange(1,11) for _ in range(k)],lambda i:rng.randrange(1,11));ntest+=1
    print('PASS',ntest,'exact antichain split constructions')
if __name__=='__main__':main()
