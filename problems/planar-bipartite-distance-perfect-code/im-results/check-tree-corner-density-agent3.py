#!/usr/bin/env python3
"""Exact diagnostics for tree-corner density and facial-surplus decoding.
Requires NetworkX 3.6.1. Vertex labels in constructed graphs are (type,index).
"""
from collections import Counter, deque
from fractions import Fraction
from itertools import combinations
from math import gcd,lcm
import networkx as nx


def forward(h,t):
    m=2*h+1
    assert 1<=t<=h and gcd(m,t)==1
    return [3]+[2 if i*t%m<=h else 1 for i in range(1,m)]+[0]


def sizes(f):
    z=[Fraction(1)]
    for r,s in zip(f,f[1:]):z.append(z[-1]*r/(3-s))
    q=lcm(*(x.denominator for x in z))
    n=[int(q*x) for x in z]
    while any(n[i]<3-f[i+1] or n[i+1]<f[i] for i in range(len(f)-1)):n=[2*x for x in n]
    return n


def runs(f):
    rings=[i for i in range(1,len(f)-2) if f[i:i+2]==[2,1]]
    matches=[]
    for i in range(1,len(f)-2):
        if f[i:i+2]!=[1,2]:continue
        a=b=1
        while f[i-a]==1:a+=1
        while f[i+1+b]==2:b+=1
        matches.append((i,a,b))
    return rings,matches


def annular(f,n):
    G=nx.Graph();V=[[(i,j) for j in range(q)] for i,q in enumerate(n)]
    G.add_nodes_from(v for layer in V for v in layer)
    ring_indices,_=runs(f)
    for i in range(len(f)-1):
        r,s=f[i],3-f[i+1];A,B=V[i],V[i+1]
        if r==s==2:
            G.add_edges_from((x,B[(j+k)%len(B)]) for j,x in enumerate(A) for k in (0,1))
        elif s==1:
            G.add_edges_from((x,B[r*j+k]) for j,x in enumerate(A) for k in range(r))
        elif r==1:
            shift=2 if len(ring_indices)==1 and i==ring_indices[0]+1 else 0
            G.add_edges_from((A[(s*j+k+shift)%len(A)],x) for j,x in enumerate(B) for k in range(s))
        else:raise AssertionError((r,s))
    return G


def embedding(G):
    ok,em=nx.check_planarity(G);assert ok
    seen=set();fs=[];ef={}
    for u,v in em.edges():
        if (u,v) in seen:continue
        p=em.traverse_face(u,v,seen);i=len(fs);fs.append(p)
        for a,b in zip(p,p[1:]+p[:1]):ef.setdefault(tuple(sorted((a,b))),[]).append(i)
    assert all(len(p)==len(set(p)) and len(p)%2==0 and len(p)>=4 for p in fs)
    return fs,ef


def bound(f,n):
    rings,matches=runs(f);p=rings[0]
    A=3*(2**(p-2)-1) if p>=2 else 0
    W=lambda a:2**(a-2) if a>=2 else 0
    return 6+A*(n[0]+n[-1])+sum((W(a)+W(b))*n[i] for i,a,b in matches)


def face_charge(face,f):
    rings,matches=runs(f);matching={i:a+b-1 for i,a,b in matches}
    links=[min(v[0],w[0]) for v,w in zip(face,face[1:]+face[:1])]
    pos=[i for i,j in enumerate(links) if j in rings]
    assert len(pos)>=2 and len(pos)%2==0
    C=0;ordpaths=[];charge=0
    for i,j in zip(pos,pos[1:]+[pos[0]+len(face)]):
        mid=[links[k%len(face)] for k in range(i+1,j)];D=len(mid)
        cross=[k for k in mid if k in matching]
        assert len(cross)<=1
        if cross:
            assert D==matching[cross[0]];C+=1;charge+=D-1
        else:
            assert D%2==0;ordpaths.append(D);charge+=max(0,D-4)
    assert C%2==0 and (not C or len(pos)>=4)
    assert len(face)==len(pos)+sum(ordpaths)+sum(matching[j] for j in links if j in matching)
    w=max(0,len(face)-6)-charge
    assert w>=0 and w%2==0
    if w==0 and len(face)>6:
        if C:assert C==2 and len(pos)==4 and not any(ordpaths)
        else:assert len(pos)==2 and sum(d>0 for d in ordpaths)==1
    return charge,w


def check(G,f,n):
    fs,ef=embedding(G);S=sum(len(p)==4 for p in fs);q=[face_charge(p,f) for p in fs]
    bd=bound(f,n);delta=S-bd
    assert sum(c for c,w in q)==2*(bd-6) and sum(w for c,w in q)==2*delta
    assert delta>=0
    rings,ms=runs(f);p=rings[0]
    for i,a,b in ms:
        if a+b<=2:continue
        l=2*(a+b+1);J={e for e in ef if {v[0] for v in e}=={i,i+1}}
        T={e for e,v in ef.items() if min(len(fs[j]) for j in v)>=l}
        slack=S-6-(a+b-2)*n[i]
        assert J<=T and len(T-J)<=2*(a+b+1)*slack
        assert decode_single(G,T=J,f=f,i=i)
    if ms and max(a+b for i,a,b in ms)>=3:
        s=max(a+b for i,a,b in ms);I={i for i,a,b in ms if a+b==s}
        if all(not(ms[j][0] in I and ms[j+1][0] in I) for j in range(len(ms)-1)):
            C={e for e,v in ef.items() if min(len(fs[j]) for j in v)>=2*(s+1)}
            T={e for e in ef if min(v[0] for v in e) in I}
            assert T<=C and len(C-T)<=4*s*delta
            assert decode_marking(G,T,f,I)
    if len(rings)==1 and p>=3:
        roots={v for v in G if v[0] in (0,len(f)-1)}
        vf={v:[] for v in G}
        for face in fs:
            for v in face:vf[v].append(len(face))
        C={v for v in G if min(vf[v])>=2*(p+1)}
        assert roots<=C and len(C-roots)<=4*p*delta
        assert root_violation(G,roots,p) is None
        if delta==0:assert C==roots
    return delta


def distances(G,roots,cutoff):
    d={v:cutoff+1 for v in G};q=deque(roots)
    for v in roots:d[v]=0
    while q:
        u=q.popleft()
        if d[u]>=cutoff:continue
        for v in G[u]:
            if d[v]>d[u]+1:d[v]=d[u]+1;q.append(v)
    return d


def decode_single(G,T,f,i):
    m=len(f)-1;d=distances(G,{v for e in T for v in e},max(i,m-i-1))
    t={v:i-d[v] if (v[0]+d[v]-i)%2==0 else i+1+d[v] for v in G}
    return all(0<=t[v]<=m and Counter(t[w] for w in G[v])==Counter({j:k for j,k in ((t[v]-1,3-f[t[v]]),(t[v]+1,f[t[v]])) if k}) for v in G) and all((tuple(sorted((v,w))) in T)==({t[v],t[w]}=={i,i+1}) for v,w in G.edges())


def decode_marking(G,T,f,I):
    m=len(f)-1;template={i:i%2 for i in range(m+1)};colors={v:v[0]%2 for v in G}
    for _ in range(m+1):
        dic={}
        def intern(a):
            if a not in dic:dic[a]=len(dic)
            return dic[a]
        a={}
        for i in template:
            bag=[]
            if i>0:bag += [((i-1) in I,template[i-1])]*(3-f[i])
            if i<m:bag += [(i in I,template[i+1])]*f[i]
            a[i]=intern((template[i],tuple(sorted(bag))))
        b={v:intern((colors[v],tuple(sorted((tuple(sorted((v,w))) in T,colors[w]) for w in G[v])))) for v in G}
        template,colors=a,b
    assert len(set(template.values()))==m+1
    rev={c:i for i,c in template.items()}
    if not all(c in rev for c in colors.values()):return False
    t={v:rev[c] for v,c in colors.items()}
    return all(Counter(t[w] for w in G[v])==Counter({j:k for j,k in ((t[v]-1,3-f[t[v]]),(t[v]+1,f[t[v]])) if k}) for v in G) and all((tuple(sorted((v,w))) in T)==(min(t[v],t[w]) in I) for v,w in G.edges())


def root_violation(G,T,h):
    d=distances(G,T,h)
    if any(x>h for x in d.values()):return False
    for v in G:
        j=d[v];want=Counter({1:3}) if j==0 else Counter({j-1:1,min(h,j+1):2})
        if Counter(d[w] for w in G[v])!=want:return v
    return None


def root_count(G,C,h,target):
    balls={v:set(nx.single_source_shortest_path_length(G,v,cutoff=h+1)) for v in G}
    def rec(T,locked):
        if len(T)<target:return 0
        v=root_violation(G,T,h)
        if v is False:return 0
        if v is None:
            assert len(T)==target;return 1
        if len(T)==target:return 0
        ans=0;fixed=set(locked)
        for u in sorted((T-locked)&balls[v]):
            ans+=rec(T-{u},frozenset(fixed));fixed.add(u)
        return ans
    return rec(frozenset(C),frozenset())


def main():
    checks=words=isolated=0;old_strict=0
    for h in range(2,31):
        for t in range(1,h+1):
            if gcd(t,2*h+1)>1:continue
            f=forward(h,t);n=sizes(f);r,ms=runs(f);p=h//t
            assert r[0]==p and all(a in (p,p+1) and b in (p,p+1) for i,a,b in ms)
            assert len(r)==t and len(ms)==t-1
            words+=1
            old=6+sum((a+b-2)*n[i] for i,a,b in ms)+3*max(0,p-2)*(n[0]+n[-1])
            assert bound(f,n)>=old
            old_strict+=bound(f,n)>old
            if sum(n)>450:continue
            for k in (1,2):
                N=[k*x for x in n];G=annular(f,N)
                if sum(N)>700:continue
                if len(G)<=150:assert nx.edge_connectivity(G)==3
                check(G,f,N);checks+=1
                if ms:
                    s=max(a+b for i,a,b in ms);I={i for i,a,b in ms if a+b==s}
                    isolated+=s>=3 and all(not(ms[j][0] in I and ms[j+1][0] in I) for j in range(len(ms)-1))
    print('run words',words,'strictly strengthened',old_strict,'graphs',checks,'isolated maximal decoders',isolated,flush=True)
    for h in range(2,10):
        f=forward(h,1);n=sizes(f);assert n[0]==n[-1]==1
        G=annular(f,n);fs,ef=embedding(G);S=sum(len(p)==4 for p in fs)
        assert S==6*2**(h-2) and len(G)==2*(3*2**h-2)
        assert check(G,f,n)==0
        if len(G)<=200:assert nx.edge_connectivity(G)==3
        if h>=3:
            vf={v:[] for v in G}
            for face in fs:
                for v in face:vf[v].append(len(face))
            C={v for v in G if min(vf[v])>=2*(h+1)}
            assert root_count(G,C,h,2)==1
            if h<=4:assert sum(root_violation(G,R,h) is None for R in combinations(G,2))==1
        print('t=1 first order',h,len(G),'squares',S,flush=True)

if __name__=='__main__':main()
