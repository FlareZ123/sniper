#!/usr/bin/env python3
"""Exact rank-five balanced cosimplified core census. Python 3, numpy, networkx."""
import collections, functools, itertools, json, math, sys, time
from collections import defaultdict
import networkx as nx
import numpy as np
def canon(E):
    g=nx.MultiGraph();g.add_edges_from(E)
    H=nx.Graph();H.add_nodes_from(g);H.add_edges_from((u,v,{'w':g.number_of_edges(u,v)}) for u,v in g.edges());
    return H

def generate(maxb=5):
    K=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for b in range(3,maxb+1):
        H=defaultdict(list); out=[]
        for E in K:
            h=2*b-4; a,c=h,h+1
            for i,j in itertools.combinations_with_replacement(range(len(E)),2):
                F=[e for t,e in enumerate(E) if t not in (i,j)]
                u,v=E[i]; w,z=E[j]
                F.extend([(u,a),(a,c),(c,v),(a,c)] if i==j else [(u,a),(a,v),(w,c),(c,z),(a,c)])
                F=[tuple(sorted(e)) for e in F]; g=canon(F); k=nx.weisfeiler_lehman_graph_hash(g,edge_attr='w');
                if not any(nx.is_isomorphic(g,g0,edge_match=lambda a,b:a['w']==b['w']) for g0 in H[k]): H[k].append(g);out.append(sorted(F))
            for i,(u,v) in enumerate(E):
                F=E[:i]+E[i+1:]+[(u,a),(a,v),(a,c),(c,c)];F=[tuple(sorted(e)) for e in F];g=canon(F);k=nx.weisfeiler_lehman_graph_hash(g,edge_attr='w');
                if not any(nx.is_isomorphic(g,g0,edge_match=lambda a,b:a['w']==b['w']) for g0 in H[k]):H[k].append(g);out.append(sorted(F))
        K=out;print('b',b,'kernels',len(K),flush=True)
    return K

def rank(xs):
    B=[0]*5
    for a in xs:
        while a:
            j=a.bit_length()-1
            if B[j]:a^=B[j]
            else:B[j]=a;break
    return sum(bool(x) for x in B)

def signatures(E):
    n=2*5-2;par=list(range(n));T=[[] for _ in range(n)];sig=[0]*len(E);B=0
    def find(i):
        while par[i]!=i:i=par[i]
        return i
    for i,(u,v) in enumerate(E):
        a,b=find(u),find(v)
        if a!=b:par[a]=b;T[u].append((v,i));T[v].append((u,i))
        else:
            bit=1<<B;B+=1;sig[i]|=bit
            def walk(x,prev):
                if x==v:return True
                for y,j in T[x]:
                    if y!=prev and walk(y,x):sig[j]|=bit;return True
                return False
            assert walk(u,-1)
    assert B==5
    return sig

def normalize(S):
    # standardize via greedy basis, map vector to coordinate bits by enumerating xor sums
    B=[]
    for a in S:
        if rank(B+[a])>len(B):B.append(a)
        if len(B)==5:break
    if len(B)!=5:return None
    X={0:0}
    for i,b in enumerate(B):X.update({a^b:v|(1<<i) for a,v in list(X.items())})
    return tuple(sorted(X[a] for a in S))

def code(S):
    return tuple(sorted(sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(32)))

def get_all():
    K=generate(); raw=set();P=set()
    for E in K:
        S=tuple(sorted(set(signatures(E))-{0}));P.add(S)
        for p in range(5,len(S)+1):
            for T in itertools.combinations(S,p):
                R=normalize(T)
                if R is not None:raw.add(R)
    print('raw max set count',len(P),'normalized subsets',len(raw),'by p',collections.Counter(map(len,raw)),flush=True)
    return raw
def types(S):
    C=code(S);p=len(S)
    return [tuple(sum(1 for x in C if (x>>i)&1 and x.bit_count()==k) for k in range(1,p+1)) for i in range(p)]

def maps(S,R,allmaps=False):
    A=types(S);D=types(R);p=len(S)
    if collections.Counter(A)!=collections.Counter(D):return []
    M={t:[R[i] for i,d in enumerate(D) if d==t] for t in set(D)}
    B=[];BI=[]
    for i in sorted(range(p),key=lambda j:len(M[A[j]])):
        if rank(B+[S[i]])>len(B):B.append(S[i]);BI.append(i)
        if len(B)==5:break
    X={0:0}
    for i,b in enumerate(B):X.update({a^b:v|(1<<i) for a,v in list(X.items())})
    coords=[X[a] for a in S]; target=set(R);out=[]
    def go(images):
        if len(images)==5:
            vals=[0]*32
            for i,b in enumerate(images):
                for j in range(1<<i):vals[j+(1<<i)]=vals[j]^b
            rs=[vals[c] for c in coords]
            if set(rs)==target:out.append(tuple(R.index(v) for v in rs));return not allmaps
            return False
        for v in M[A[BI[len(images)]]]:
            if rank(images+[v])==len(images)+1 and go(images+[v]):return True
        return False
    go([]);return out

def representatives(raw):
    groups=collections.defaultdict(list)
    for S in sorted(raw):
        key=(len(S),tuple(sorted(x.bit_count() for x in code(S))))
        G=groups[key]
        if not any(maps(S,R) for R in G):G.append(S)
    return sorted(R for G in groups.values() for R in G)
@functools.lru_cache(None)
def bmat(M):
    d=2*M;N=d-10;scale=1<<32
    A=np.zeros((N+1,d+1),dtype=np.int64)
    den=[math.comb(d,j) for j in range(d+1)]
    for i in range(N+1):
        for j in range(i+1):A[i,j]=scale*math.comb(i,j)//den[j]
    return A

@functools.lru_cache(None)
def exactmat(N):
    fact=[math.factorial(j) for j in range(N+1)]
    return [[math.comb(i,j)*fact[j]*fact[N-j] for j in range(i+1)] for i in range(N+1)]

def flow_terms(S):
    p=len(S);C=code(S);masks=np.arange(1<<p,dtype=np.int64)
    count=np.zeros(1<<p,dtype=np.int64);count[list(C)]=1
    for i in range(p):
        m=masks[(masks>>i)&1!=0];count[m]+=count[m^(1<<i)]
    assert all(int(x) in (1,2,4,8,16,32) for x in count)
    a=np.eye(6,dtype=np.int64)[[int(x).bit_length()-1 for x in count]]
    for i in range(p):
        m=masks[(masks>>i)&1!=0];a[m]-=a[m^(1<<i)]
    t=np.zeros_like(a)
    for j in range(6):
        for k in range(j+1):t[:,k]+=(-1)**k*math.comb(j,k)*a[:,j]
    i,k=np.nonzero(t);b=((i[:,None]>>np.arange(p))&1)
    return b,k,t[i,k],C

def poly(terms,l):
    bits,k,c,C=terms;M=int(sum(l));ex=bits@l-k;assert min(ex)>=0 and max(ex)<M
    R=np.bincount(ex,weights=c,minlength=M+1).astype(np.int64)
    assert sum(abs(int(x)) for x in c)<2**53
    rnorm=sum(abs(int(x)) for x in R)
    bound=(4*(M+(2*M)*(2*M+1)//2+2*M*M)+4)*rnorm*rnorm
    assert bound <2**63
    rr=np.convolve(R,R);dd=np.convolve(R*np.arange(len(R)),R*np.arange(len(R)))
    t=np.arange(len(rr));U=(M-t*(t+1)//2)*rr+2*dd
    P=np.convolve(U,[1,-2,1])-np.pad(4*rr,(0,2));assert not P[-2:].any();P=P[:2*M+1]
    assert sum(abs(int(x)) for x in P) <= bound
    return P

def homog(P,num,den):
    N=len(P)-1
    return sum(int(a)*num**j*den**(N-j) for j,a in enumerate(P))

def exact_cert(P,M):
    q=[int(x) for x in P]
    for _ in range(10):
        for i in range(1,len(q)):q[i]+=q[i-1]
        assert q.pop()==0
    N=2*M-10;assert len(q)==N+1
    B=[sum(a*b for a,b in zip(row,q)) for row in exactmat(N)]
    def go(B,left,depth):
        if min(B)>=0 and max(B)>0:return None
        if depth==24:raise RuntimeError('unresolved')
        l=[B[0]<<N];r=[B[-1]<<N];cur=B
        for k in range(1,N+1):
            cur=[a+b for a,b in zip(cur,cur[1:])];l.append(cur[0]<<(N-k));r.append(cur[-1]<<(N-k))
        num=2*left+1;den=2**(depth+1)
        if l[-1]<=0:
            assert homog(P,num,den)<=0
            return num,den
        return go(l,left*2,depth+1) or go(r[::-1],left*2+1,depth+1)
    return go(B,0,0)

def check(terms,l):
    M=int(sum(l));P=poly(terms,l);norm=sum(abs(int(x)) for x in P);assert norm>0
    if norm*((1<<32)+1)<2**63:
        B=bmat(M)@P+sum(min(int(x),0) for x in P)
        if B.min()>=0 and B.max()>0:return None,False
    return exact_cert(P,M),True

def mask_reps(S):
    p=len(S);A=maps(S,S,True);assert A
    seen=set();reps=[]
    for U in range((1<<p)-1):
        if U in seen:continue
        reps.append(U)
        for a in A:seen.add(sum(1<<a[i] for i in range(p) if U>>i&1))
    assert len(seen)==(1<<p)-1
    # independent orbit sizes from cycle-index (Burnside)
    cnt=[0]*(p+1)
    for a in A:
        seen=set();mult=[1]+[0]*p
        for j in range(p):
            if j in seen:continue
            v=j;s=0
            while v not in seen:seen.add(v);s+=1;v=a[v]
            for k in range(p,s-1,-1):mult[k]+=mult[k-s]
        cnt=[a+b for a,b in zip(cnt,mult)]
    assert all(x%len(A)==0 for x in cnt)
    assert [cnt[i]//len(A) for i in range(p)]==[sum(u.bit_count()==i for u in reps) for i in range(p)]
    return reps

def census(R,limit=56):
    totals=collections.Counter();wit=[];start=time.time()
    for idx,S in enumerate(R):
        p=len(S);terms=flow_terms(S);C=terms[-1];reps=mask_reps(S);cnt=collections.Counter()
        for s in range(1,limit//p+1):
            for U in reps:
                M=s*p+U.bit_count()
                if M>limit:continue
                if any(s*x.bit_count()+(x&U).bit_count()<3 for x in C if x):cnt['nonsimple']+=1;continue
                l=np.array([s+(U>>i&1) for i in range(p)],dtype=np.int64)
                w,fb=check(terms,l);cnt['exact']+=fb;cnt['tested']+=1
                if w:
                    cnt['witness']+=1;wit.append((idx,S,s,U,M,w));print('WIT',idx,S,s,U,M,w,flush=True)
                else:cnt['negative']+=1
        totals.update(cnt);print('CORE',idx,'p',p,'orbits',len(reps),dict(cnt),flush=True)
    print('TOTAL',dict(totals),'time',time.time()-start,'WITNESS BY M',dict(collections.Counter(w[4] for w in wit)),flush=True)
    return totals,wit

def replay(witnesses):
    E=[(0,2),(0,4),(0,6),(1,3),(1,4),(1,6),(2,3),(2,7),(3,5),(4,5),(5,7),(6,7)]
    sig=signatures(E);S=sorted(sig);ranks=[]
    for mask in range(1<<12):
        par=list(range(8));c=0
        def find(i):
            while par[i]!=i:i=par[i]
            return i
        for i,(u,v) in enumerate(E):
            if mask>>i&1:
                a,b=find(u),find(v)
                if a==b:c+=1
                else:par[a]=b
        ranks.append(c)
    def mul(X,Y):
        a,b,c=X;d,e,f=Y
        return a*d,a*e+b*d,a*f+2*b*e+c*d
    bip=0
    for idx,T,s,U,M,(num,den) in witnesses:
        assert list(T)==S and M==56
        l=[s+(U>>S.index(t)&1) for t in sig];a,b=den-num,num;A=a+b
        J=[(A**t-b**t,t*b*A**(t-1),t*(t-1)*b*b*A**(t-2)) for t in l]
        Y=[((-1)**c*a**c,(-1)**c*c*b*a**(c-1) if c else 0,(-1)**c*c*(c-1)*b*b*a**(c-2) if c>=2 else 0) for c in range(6)]
        V=[0,0,0]
        for mask,c in enumerate(ranks):
            jet=Y[c];power=-c
            for i,t in enumerate(l):
                if mask>>i&1:power+=t
                else:jet=mul(jet,J[i])
            assert power>=0
            for j in range(3):V[j]+=jet[j]*b**power
        H,H1,H2=V
        assert H>0 and 4*b*b*H*H+a*a*(H2*H-H1*H1)>0
        bip+=all((x&U).bit_count()%2==0 for x in code(S))
    print('Independent terminal-jet witness checks',len(witnesses),'bipartite',bip)

if __name__=='__main__':
    R=representatives(get_all());assert collections.Counter(map(len,R))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
    totals,wit=census(R);assert totals=={'nonsimple':4084,'exact':2162,'tested':55568,'negative':55528,'witness':40}
    assert all(w[4]==56 for w in wit);replay(wit)
    if len(sys.argv)>1:json.dump(wit,open(sys.argv[1],'w'))
