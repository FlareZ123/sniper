#!/usr/bin/env python3
"""Deterministic independent replay of the upper-zero-forcing reduction.
Requires networkx for its graph atlas; no solver or external data.
"""
from collections import Counter, deque
from itertools import combinations
import random
import networkx as nx

GADGET=((0,4),(1,2),(1,4),(1,5),(2,3),(2,6),(3,4),(5,6))
ROOT=2

def rows_of_graph(n,edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v;a[v]|=1<<u
    return a


def row_system(H):
    n=len(H);rows=[]
    for v in range(n):
        x,y,z=3*v,3*v+1,3*v+2
        rows.extend([(1<<x)|(1<<y),(1<<x)|(1<<z),
                     (1<<x)|sum(6<<(3*u) for u in H[v])])
    return rows,3*n


def is_max_ind(H,I):
    return all(not (I>>v&1 and any(I>>u&1 for u in H[v])) for v in H) and all(I>>v&1 or any(I>>u&1 for u in H[v]) for v in H)


def lazy_table(rows,m):
    ok=bytearray(1<<m);ok[0]=1
    for w in range(1,1<<m):
        for row in rows:
            h=w&row
            if h and not h&(h-1) and ok[w^h]:
                ok[w]=1;break
    return ok


def maximal_peels(ok,m):
    return [w for w in range(1<<m) if ok[w] and not any(ok[w|1<<j] for j in range(m) if not w>>j&1)]


def close(rows,blue,n):
    white=((1<<n)-1)^blue
    while white:
        for row in rows:
            h=row&white
            if h and not h&(h-1):white^=h;break
        else:break
    return ((1<<n)-1)^white


def check_local():
    a=rows_of_graph(7,GADGET);inner=[a[i] for i in range(7) if i!=ROOT]
    auto=(1<<2)|(1<<4)|(1<<5)
    for s in range(128):
        c=close(inner,s,7)
        assert c&auto==auto
        for i in range(7):
            if s>>i&1 and auto>>i&1:assert close(inner,s^(1<<i),7)&s==s
        if s&66==66:assert close(inner,s^(1<<6),7)&s==s
        groups=[bool(s&1),bool(s&8),bool(s&66)]
        if sum(groups)>=2:assert c==127
    assert close(inner,9,7)==127
    assert close(a,8|(1<<2),7)!=127 and close(a,1|(1<<2),7)!=127
    assert close(a,1<<1,7)==127
    print('Local gadget: all 128 seeds and essential canonical pair PASS')


def construct(rows,m,t):
    edges=[];roots=[];canonical=0;minimum=0;offset=m
    for row in rows:
        for _ in range(t):
            edges.extend((offset+u,offset+v) for u,v in GADGET)
            roots.append(offset+ROOT)
            edges.extend((offset+ROOT,j) for j in range(m) if row>>j&1)
            canonical|=9<<offset
            minimum|=2<<offset
            offset+=7
    return rows_of_graph(offset,edges),canonical,minimum


def graph_closure(a,s,skew=True):
    n=len(a);white=((1<<n)-1)^s
    todo=deque(i for i,row in enumerate(a) if (skew or s>>i&1) and (row&white).bit_count()==1)
    while todo:
        i=todo.popleft()
        if not skew and white>>i&1:continue
        h=a[i]&white
        if not h or h&(h-1):continue
        j=h.bit_length()-1;white^=h
        q=a[j]
        if not skew:todo.append(j)
        while q:
            bit=q&-q;q^=bit
            v=bit.bit_length()-1
            if (skew or not white>>v&1) and (a[v]&white).bit_count()==1:todo.append(v)
    return ((1<<n)-1)^white


def check_minimal(a,s,skew=True):
    full=(1<<len(a))-1
    assert graph_closure(a,s,skew)==full
    q=s
    while q:
        bit=q&-q;q^=bit
        assert graph_closure(a,s^bit,skew)!=full,(len(a),bit.bit_length()-1)


def blowup(a):
    b=[]
    for i,r in enumerate(a):
        q=sum(3<<(2*j) for j in range(len(a)) if r>>j&1)
        b.extend([q,q])
    return b


def lift(s,n):
    return sum((3 if s>>i&1 else 1)<<(2*i) for i in range(n))


def greedy_minimal(a,rng):
    s=(1<<len(a))-1;order=list(range(len(a)));rng.shuffle(order)
    for i in order:
        t=s^(1<<i)
        if graph_closure(a,t)==(1<<len(a))-1:s=t
    return s


def main():
    check_local();cases=states=maxima=0;graph_cases=ordinary_cases=0
    for H in nx.graph_atlas_g():
        n=len(H)
        if not 1<=n<=5:continue
        rows,m=row_system(H);ok=lazy_table(rows,m);ws=maximal_peels(ok,m)
        for w in ws:
            full=sum(1<<v for v in range(n) if (w>>(3*v))&7==7)
            assert is_max_ind(H,full)
            assert all(((w>>(3*v))&7).bit_count() in (2,3) for v in range(n))
        i=min(I.bit_count() for I in range(1<<n) if is_max_ind(H,I))
        assert min(w.bit_count() for w in ws)==2*n+i
        cases+=1;states+=len(ok);maxima+=len(ws)
        if n<=3:
            t=m+1;a,b,small=construct(rows,m,t)
            w=min(ws,key=int.bit_count);core=((1<<m)-1)^w
            s=b|core
            assert s.bit_count()==2*t*len(rows)+n-i
            check_minimal(a,s)
            mins=small|((1<<m)-1)
            assert mins.bit_count()==t*len(rows)+m
            check_minimal(a,mins)
            for k in range(3):
                sample=greedy_minimal(a,random.Random(6014100+100*n+k))
                assert mins.bit_count()<=sample.bit_count()<=s.bit_count()
            graph_cases+=1
            if n<=2:
                c=blowup(a);ss=lift(s,len(a));sm=lift(mins,len(a))
                check_minimal(c,ss,False);check_minimal(c,sm,False)
                ordinary_cases+=1
    print(f'Column matrix: {cases} atlas bases, {states} masks, {maxima} maximal peels PASS')
    print(f'Actual graph: {graph_cases} skew upper/lower witness and random-minimal tests; {ordinary_cases} ordinary blowup upper/lower witness tests PASS')


if __name__=='__main__':main()
