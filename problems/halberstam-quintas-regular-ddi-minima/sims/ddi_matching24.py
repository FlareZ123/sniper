#!/usr/bin/env python3
"""Exact degree realization and distance-profile tests for the DDI upper construction.

Usage: python ddi_matching24.py L d [--all] [--prototype] [--dump FILE]
L is even; the analytic theorem takes L=2 ceil(d^(3/4)/2), for all large d.
Prototype mode permits repeated bulk pairs, but tests every predicted profile.
Default mode requires all predicted profiles distinct. Literal BFS is independent
of the predictions; --all checks every vertex. --dump writes a compact bitset
adjacency and expected pair for a separate C++ literal BFS checker.
"""
import argparse
import heapq
import math
import random
import struct
import time


def pair_rows(m, sums, h):
    k = math.isqrt(m - 1) + 1
    pairs = [list(z) for z in sorted(((i, j) for i in range(1, k + 1)
                                     for j in range(1, k + 1)),
                                    key=lambda z: (sum(z), z[0], z[1]))[:m]]
    for t, total in enumerate(sums):
        rem = total - sum(z[t] for z in pairs)
        assert rem >= 0, (m, sums, t, rem)
        a, b = divmod(rem, m)
        for z in pairs:
            z[t] += a
        order = sorted(range(m), key=lambda i: (-pairs[i][t], i))
        for i in order[:b]:
            pairs[i][t] += 1
    assert len({tuple(z) for z in pairs}) == m
    assert all(1 <= i <= h and 0 <= j <= h and i+j < 2*h for i,j in pairs)
    assert tuple(map(sum, zip(*pairs))) == tuple(sums)
    return pairs


def realize_bipartite(row_deg, col_deg):
    assert sum(row_deg) == sum(col_deg)
    hp = [(-c, j) for j,c in enumerate(col_deg) if c]
    heapq.heapify(hp)
    masks = [0]*len(row_deg)
    for i in sorted(range(len(row_deg)), key=lambda i: (-row_deg[i], i)):
        todo = []
        for _ in range(row_deg[i]):
            assert hp, ('bipartite nongraphical', i)
            c,j = heapq.heappop(hp)
            assert c < 0
            masks[i] |= 1 << j
            if c+1 < 0:
                todo.append((c+1,j))
        for ent in todo:
            heapq.heappush(hp, ent)
    assert not hp
    return masks


def cyclic_rows(row_deg, n):
    """Rows with exact sizes, column degrees differing by at most 1."""
    masks=[]; at=0
    for c in row_deg:
        assert 0<=c<=n,(c,n)
        if at+c<=n:mask=((1<<c)-1)<<at
        else:mask=(((1<<(n-at))-1)<<at) | ((1<<(at+c-n))-1)
        masks.append(mask);at=(at+c)%n
    return masks


def cyclic_columns(col_deg, m):
    masks = [0]*m
    at = 0
    for j,c in enumerate(col_deg):
        assert 0 <= c <= m
        bit = 1 << j
        for i in range(c):
            masks[(at+i)%m] |= bit
        at = (at+c)%m
    return masks


def havel_hakimi(degrees):
    n = len(degrees)
    assert sum(degrees)%2 == 0
    hp = [(-d,i) for i,d in enumerate(degrees) if d]
    heapq.heapify(hp)
    adj = [0]*n
    while hp:
        neg,i = heapq.heappop(hp)
        todo = []
        assert -neg <= len(hp), ('nongraphical', n, -neg, len(hp))
        for _ in range(-neg):
            c,j = heapq.heappop(hp)
            adj[i] |= 1 << j
            adj[j] |= 1 << i
            if c+1 < 0:
                todo.append((c+1,j))
        for ent in todo:
            heapq.heappush(hp, ent)
    assert [x.bit_count() for x in adj] == list(degrees)
    return adj


def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b


def side(L, d, p, is_a, prototype=False):
    h=L//2;m=d-L-h;K0=8;S=L+3;e=p-S
    assert L%2==0 and L>=40 and m>0 and p<d
    shfull=(1<<S)-1;exfull=(1<<e)-1;Ufull=(1<<L)-1
    short_shared=[];short_edeg=[];F=[0]*d
    # Short-short complement clique, plus every target except its partner.
    for j in range(L):
        F[j]=(Ufull^(1<<j)) | (((1<<h)-1)<<L)
        if j<h:F[j]^=1<<(L+j)
        s=j-(L-3)+1 if j>=L-3 else 0
        regular=(1<<(j+1 if is_a else j))-1
        dup=((1<<(max(0,s-1) if is_a else s))-1)<<L
        active=regular|dup
        short_shared.append(active)
        short_edeg.append(F[j].bit_count()-active.bit_count()-(1+(s>0)))
    # Cyclic short-exclusive incidence balances columns and makes the first
    # K0 short vertices cover every exclusive connector.
    short_ex=cyclic_rows(short_edeg,e)
    anchor=0
    for x in short_ex[:K0]:anchor|=x
    assert anchor==exfull,('anchor',L,p,short_edeg[:K0])
    kb=sum(short_edeg)//e
    kprime=[0]*e
    for j,x in enumerate(short_ex):
        for z in bits(x):kprime[z]+=1+(j>=L-3)
    assert all(kb<=k<=kb+4 for k in kprime)
    # Each exclusive omits a unique target/count-only pair of shared indices.
    # Balance omissions in each pool to give O(sqrt(L)) omissions per column.
    K=math.isqrt(e-1)+1
    epairs=[(a,b) for a in range(1,K+1) for b in range(1,K+1)][:e]
    om0=cyclic_rows([a for a,b in epairs],h-K0)
    om1=cyclic_rows([b+k-kb for (a,b),k in zip(epairs,kprime)],L-3-h)
    internal=[0]*p
    for i in range(S):internal[i]=shfull^(1<<i)
    for z in range(e):
        om=(om0[z]<<K0)|(om1[z]<<h)
        shared=((1<<L)-1)^om
        for s in range(1,4):
            if z>=L+10*s:shared|=1<<(L+s-1)
        internal[S+z]=shared|((exfull^(1<<z))<<S)
        for i in bits(shared):internal[i]|=1<<(S+z)
    # Missing column counts from connector degrees.
    total=[x.bit_count()+(i<S) for i,x in enumerate(internal)]
    for s in range(1,4):
        assert total[L-3+s-1]==p
        assert total[L+s-1]==p-(L+10*s)
    miss=[]
    for shared,ex in zip(short_shared,short_ex):
        miss.append((shfull^shared)|((exfull^ex)<<S))
    for j in range(h):
        F[L+j]=Ufull^(1<<j)
        miss.append(shfull|((exfull^((1<<(L-1))-1))<<S))
    residual=[c-sum((x>>j)&1 for x in miss) for j,c in enumerate(total)]
    assert all(0<=c<=m for c in residual),(min(residual),max(residual),m)
    prim=list(range(L-3))+list(range(L,L+3))
    cs=[residual[i] for i in prim]
    if prototype:
        ms=cyclic_columns(cs,m)
        pairs=[[(x&((1<<h)-1)).bit_count(),(x>>h).bit_count()] for x in ms]
    else:
        pairs=pair_rows(m,[sum(cs[:h]),sum(cs[h:])],h)
        m0=realize_bipartite([z[0] for z in pairs],cs[:h])
        m1=realize_bipartite([z[1] for z in pairs],cs[h:])
        ms=[x|(y<<h) for x,y in zip(m0,m1)]
    assert all(i+j<L for i,j in pairs)
    # Suffix duplicates are primary; regular counterpart misses a superset.
    cutoff=(1<<(L-3))-1
    ms=[(x&cutoff)|((x&~cutoff)<<3) for x in ms]
    for s in range(3):
        dup=L+s;reg=L-3+s
        extra=residual[reg]-residual[dup]
        assert extra>=0
        for i in range(m):
            if (ms[i]>>dup)&1:ms[i]|=1<<reg
            elif extra:
                ms[i]|=1<<reg;extra-=1
        assert not extra
    me=cyclic_columns(residual[S:],m)
    miss += [x|(y<<S) for x,y in zip(ms,me)]
    F_bulk=havel_hakimi([p-x.bit_count() for x in miss[L+h:]])
    F[L+h:]=[x<<(L+h) for x in F_bulk]
    cols=[0]*p
    for i,x in enumerate(miss):
        for j in bits(x):cols[j]|=1<<i
    assert [x.bit_count() for x in cols]==total
    assert all(F[i].bit_count()==p-miss[i].bit_count()+((1+(i>=L-3)) if i<L else 0) for i in range(d))
    return miss,cols,F,pairs,internal,epairs,kb


def build(L,d,prototype=False):
    p,q,h=8*L+2,4*L,L//2;S=L+3
    A,B,P,Q=2,2+d,2+2*d,2+2*d+p
    n=2+2*d+p+q
    afull,bfull,pfull,qfull=(1<<d)-1,(1<<d)-1,(1<<p)-1,(1<<q)-1
    print('realize A',flush=True)
    ma,ca,fa,pa,ia,epa,kba=side(L,d,p,True,prototype)
    print('realize B',flush=True)
    mb,cb,fb,pb,ib,epb,kbb=side(L,d,q,False,prototype)
    adj=[0]*n
    adj[0]=afull<<A;adj[1]=bfull<<B
    for i in range(d):
        adj[A+i]=1|((afull^fa[i]^(1<<i))<<A)|((pfull^ma[i])<<P)
        adj[B+i]=2|((bfull^fb[i]^(1<<i))<<B)|((qfull^mb[i])<<Q)
        if i<L:
            adj[A+i]|=1<<(Q+i);adj[B+i]|=1<<(P+i)
            if i>=L-3:
                adj[A+i]|=1<<(Q+L+i-(L-3));adj[B+i]|=1<<(P+L+i-(L-3))
    for i in range(p):
        adj[P+i]=((afull^ca[i])<<A)|(ia[i]<<P)
        if i<S:adj[P+i]|=1<<(B+(i if i<L else L-3+i-L))
    for i in range(q):
        adj[Q+i]=((bfull^cb[i])<<B)|(ib[i]<<Q)
        if i<S:adj[Q+i]|=1<<(A+(i if i<L else L-3+i-L))
    assert all(x.bit_count()==d for x in adj)
    pred={0:(p+S,h+1),1:(q+S,h+1)}
    for i in range(L-3):
        pred[A+i]=(d+p+i+1,0);pred[B+i]=(d+q+i,0)
        pred[P+i]=(d+p+2*L-i+2,0);pred[Q+i]=(d+q+2*L-i+1,0)
    for s in range(1,4):
        j=L-3+s;delta=L+10*s
        pred[A+j-1]=(d+p+delta+j-1,0);pred[B+j-1]=(d+q+delta+j,0)
        pred[P+j-1]=(d+p+L-2+(7-2*s),0)
        pred[P+L+s-1]=(d+p+L-2+(6-2*s),0)
        pred[Q+j-1]=(d+q+L-2+(6-2*s),0)
        pred[Q+L+s-1]=(d+q+L-2+(7-2*s),0)
    for j in range(h):
        pred[A+L+j]=(p+1,q-j);pred[B+L+j]=(q+1,p-j+1)
    for i,(x,y) in enumerate(pa):pred[A+L+h+i]=(p+2*L+3-x-y,x)
    for i,(x,y) in enumerate(pb):pred[B+L+h+i]=(q+2*L+3-x-y,x)
    for z,(x,y) in enumerate(epa):pred[P+S+z]=(p+L+kba-x-y,x)
    for z,(x,y) in enumerate(epb):pred[Q+S+z]=(q+L+kbb-x-y,x)
    assert len(pred)==n
    return adj,pred,(A,B,P,Q),(p,q)


def bfs(adj,i):
    n=len(adj);full=(1<<n)-1
    seen=1<<i;fr=seen;counts=[]
    while seen!=full:
        new=0;want=full^seen;todo=fr
        while todo:
            bit=todo&-todo;j=bit.bit_length()-1;todo^=bit
            new|=adj[j]&want
            if new==want:break
        assert new,('disconnected',i)
        counts.append(new.bit_count());seen|=new;fr=new
    return tuple(counts)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('L',type=int);ap.add_argument('d',type=int)
    ap.add_argument('--all',action='store_true');ap.add_argument('--prototype',action='store_true');ap.add_argument('--dump')
    a=ap.parse_args();L,d=a.L,a.d;start=time.time()
    adj,pred,parts,(p,q)=build(L,d,a.prototype);n=len(adj)
    if not a.prototype:
        rev={}
        for i,z in pred.items():
            assert z not in rev,('predicted collision',i,rev.get(z),z)
            rev[z]=i
    if a.dump:
        nb=((n+63)//64)*8
        with open(a.dump,'wb') as f:
            f.write(struct.pack('<III',n,d,nb))
            for i,x in enumerate(adj):
                f.write(x.to_bytes(nb,'little'));f.write(struct.pack('<II',*pred[i]))
    if a.all:test=range(n)
    else:
        A,B,P,Q=parts;S=L+3;h=L//2
        test=sorted(set([0,1,*parts,A+L,B+L,A+L+h,B+L+h,P+S,Q+S]) | {b+i for b in parts for i in range(L-5,L+3)} | set(random.Random(24).sample(range(n),min(100,n))))
    profiles={}
    for i in test:
        prof=bfs(adj,i)
        assert len(prof)<=4,(i,prof)
        pair=(prof[1],prof[3] if len(prof)>=4 else 0)
        assert pair==pred[i],(i,prof,pred[i])
        profiles[i]=pair
    print(f'L={L} d={d} n={n} p={p} q={q} mode={"prototype" if a.prototype else "unique"} BFS={len(profiles)} predicted_distinct={len(set(pred.values()))} literal_distinct={len(set(profiles.values()))} elapsed={time.time()-start:.3f}s')
if __name__=='__main__':main()
