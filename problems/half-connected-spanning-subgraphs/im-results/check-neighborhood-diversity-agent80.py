#!/usr/bin/env python3
from fractions import Fraction as F
from random import Random
from itertools import combinations

def reliability(n,edges):
    if n==0:return F(0)
    w=[[0]*n for _ in range(n)]
    for i,j in edges:
        if i!=j:w[i][j]+=1;w[j][i]+=1
    S=1<<n;a=[1]*S;c=[0]*S
    for u in range(1,S):
        b=u&-u;i=b.bit_length()-1;v=u^b
        a[u]=a[v] << sum(w[i][j] for j in range(n) if v>>j&1)
        z=a[u];s=v
        while s:
            z-=c[u^s]*a[s];s=(s-1)&v
        c[u]=z
    return F(c[-1],a[-1])

def check(sizes,clique,H,T):
    k=len(sizes);M=max(sizes);L=T+1
    blocks=[];off=0
    for z in sizes:blocks.append(list(range(off,off+z)));off+=z
    n=off;ed=[]
    for i in range(k):
        if clique[i]:ed.extend(combinations(blocks[i],2))
    for i,j in H:ed.extend((u,v) for u in blocks[i] for v in blocks[j])
    G=tuple(ed);R=reliability(n,G)
    nbr=[set() for _ in sizes]
    for i,j in H:nbr[i].add(j);nbr[j].add(i)
    small={i for i in range(k) if sizes[i]<=T};large=set(range(k))-small
    if not large:return None
    J={i for i in large if not clique[i] and not (nbr[i]&large)}
    dense=large-J
    par=list(range(n))
    def root(i):
        while par[i]!=i:par[i]=par[par[i]];i=par[i]
        return i
    def join(u,v):par[root(u)]=root(v)
    E=F(0);todo=set(dense)
    while todo:
        i=todo.pop();queue=[i];cc=[i]
        while queue:
            u=queue.pop()
            for v in sorted(nbr[u]&todo):
                todo.remove(v);queue.append(v);cc.append(v)
                a,b=sizes[u],sizes[v];E+=b*F(1,2)**a+(a-1)*F(3,4)**b
        if len(cc)==1:E+=(sizes[i]-1)*F(3,4)**max(0,sizes[i]-2)
        vertices=[v for j in cc for v in blocks[j]]
        for v in vertices[1:]:join(vertices[0],v)
    for i in small:
        for j in nbr[i]&dense:
            for u in blocks[i]:join(u,blocks[j][0]);E+=F(1,2)**sizes[j]
    P=F(1)
    for i in J:
        neigh=[v for j in nbr[i] for v in blocks[j]];d=len(neigh)
        P*=(1-F(1,2)**d)**sizes[i]
        for v in neigh[1:]:join(neigh[0],v);E+=F(3,4)**sizes[i]
    remain=[v for i in small|dense for v in blocks[i]]
    if not remain:return None
    ids={v:j for j,v in enumerate(sorted(set(root(v) for v in remain)))}
    sm={v for i in small for v in blocks[i]}
    residual=[(ids[root(u)],ids[root(v)]) for u,v in G if u in sm and v in sm]
    P*=reliability(len(ids),residual)
    assert R<=P<=R+E, (sizes,clique,H,T,R,P,E)
    if R==F(1,2) and n>=3:assert P>R,(sizes,clique,H,T,R,P)
    if L>=2:assert E<=8*k*k*M*F(3,4)**L
    return R,P

def main():
    rng=Random(801207);c=half=strict=0
    for trial in range(450):
        k=rng.randrange(2,7);sizes=[rng.randrange(1,4) for _ in range(k)]
        if sum(sizes)>12:continue
        clique=[rng.randrange(2) for _ in sizes];H=[e for e in combinations(range(k),2) if rng.random()<.58]
        for T in (1,2):
            v=check(sizes,clique,H,T)
            if v is None:continue
            R,P=v;c+=1;half+=(R==F(1,2));strict+=(P>R)
    print('exact contraction checks',c,'half-connected',half,'strict gaps',strict)
if __name__=='__main__':main()
