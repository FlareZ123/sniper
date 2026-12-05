#!/usr/bin/env python3
"""Finite certificates for the n=2t+1 coefficient theorem (stdlib only).
Run next to double_boundary_agent68.py, from which the generic equality-profile
attacker and independent literal descendant check are imported.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter
from functools import lru_cache
from double_boundary_agent68 import k, witness, bad, literal_witness


def exceptional_covers():
    n,t=9,4
    F=[k(n,[0,1,i]) for i in range(5,n)]
    count=0
    for kh in range(2):
        G=F+[k(n,[0,3,4],[kh,0,0])]
        for wi,wj in [(0,0),(0,1),(1,1)]:
            for a,c,d in product(range(2),repeat=3):
                for b,e in product(range(3),repeat=2):
                    A=k(n,[3,2,wi],[a,0,b]); B=k(n,[4,2,wj],[c,d,e])
                    assert witness(G+[A,B],t)
                    count+=1
    assert count==432
    print('a=3, Type II t=4:',count,'excluded',flush=True)
    F=[k(n,[0,1,2,3])]+[k(n,[0,1,4,i]) for i in range(5,n)]
    count=0
    for Z in combinations([0,1,3,4],2):
        for labels in product(range(2),repeat=4):
            assert witness(F+[k(n,[2,5,*Z],labels)],4)
            count+=1
    assert count==96
    print('a=4, Type I t=4:',count,'excluded',flush=True)
    for t in (4,5):
        n=2*t+1
        F=[k(n,[0,1,2,i]) for i in range(6,n)]+[k(n,[0,1,4,5])]
        count=0
        for W,V in combinations_with_replacement(list(combinations(range(3),2)),2):
            for a,c,d in product(range(2),repeat=3):
                for b1,b2,e1,e2 in product(range(3),repeat=4):
                    A=k(n,[4,3,*W],[a,0,b1,b2]); B=k(n,[5,3,*V],[c,d,e1,e2])
                    assert witness(F+[A,B],t)
                    count+=1
        assert count==3888
        print('a=4, Type II t='+str(t)+':',count,'excluded',flush=True)


# t=3, n=7. All label patterns are normalized coordinate by coordinate.
N,T=7,3
I=[frozenset(s) for s in combinations(range(N),4)]

def sup(A):
    return frozenset(i for i,v in enumerate(A) if v>=0)

def compatible(A,B):
    u=sum(a<0 and b<0 for a,b in zip(A,B))
    d=sum(a>=0 and b>=0 and a!=b for a,b in zip(A,B))
    return abs(len(sup(A))-len(sup(B)))+d < (u+1)//2

def valid(K,actual=()):
    """Necessary reserve-realization test, with literal verification of rejections."""
    na=len(actual)
    for tt in (2,3):
        for types in combinations_with_replacement(range(len(K)+na),tt+1):
            if any(types.count(i)>1 for i in range(na)):continue
            ws=[actual[j] if j<na else tuple(v if v>=0 else 100+i for v in K[j-na])
                for i,j in enumerate(types)]
            for i in range(tt+1):
                if i and types[i]==types[i-1]:continue
                words=ws[:i]+ws[i+1:]+[ws[i]]
                if bad(words):
                    assert len(set(words))==len(words)
                    z=literal_witness(words)
                    assert all(z[j] in {w[j] for w in words[:-1]} for j in range(N))
                    return False
    return True

@lru_cache(None)
def canonical(cols,k):
    return min(tuple(sorted(sum((m>>i&1)<<p[i] for i in range(k)) for m in cols))
               for p in permutations(range(k)))

def support_patterns():
    seen=set()
    for k in (4,5):
        for extra in combinations_with_replacement(range(1,1<<k),N-k):
            sz=[1+sum(m>>i&1 for m in extra) for i in range(k)]
            if not all(s in (2,3) for s in sz):continue
            cols=tuple(sorted([1<<i for i in range(k)]+list(extra)))
            c=canonical(cols,k)
            if c in seen:continue
            seen.add(c)
            yield k,c

def partitions(n):
    if n==0:yield ();return
    for p in partitions(n-1):
        for x in range(max(p,default=-1)+2):yield p+(x,)

def label_patterns(k,cols):
    rows=[[j for j,m in enumerate(cols) if m>>i&1] for i in range(k)]
    sizes=list(map(len,rows)); options=[]
    for m in cols:
        inds=[i for i in range(k) if m>>i&1]; allowed=[]
        for p in partitions(len(inds)):
            ok=True
            for ii,jj in combinations(range(len(inds)),2):
                a,b=inds[ii],inds[jj];u=N-len(set(rows[a])|set(rows[b]))
                if abs(sizes[a]-sizes[b])+int(p[ii]!=p[jj]) >= (u+1)//2:
                    ok=False;break
            if ok:allowed.append(tuple(p[inds.index(i)] if i in inds else -1 for i in range(k)))
        options.append(allowed)
    for labcols in product(*options):
        K=list(zip(*labcols))
        if all(compatible(A,B) for A,B in combinations(K,2)):yield K

def extensions(K,sz,actual=()):
    # In the incomplete case coord 6 is absent from every kernel, and x has
    # globally private petals at coords 2..5, so x's labels there are excluded.
    allowed_coords=range(6 if actual else N)
    labels=[]
    for j in allowed_coords:
        L={A[j] for A in K if A[j]>=0}
        if actual:L.add(actual[1][j])
        L.add(max(L,default=-1)+1)
        labels.append(sorted(L))
    for S in combinations(allowed_coords,sz):
        for ls in product(*(labels[j] for j in S)):
            A=k(N,S,ls)
            if A not in K and all(compatible(A,B) for B in K) and valid(K+[A],actual):
                yield A

def blocks(A,S):
    return len(sup(A)&S) > (1 if len(sup(A))==3 else 0)

def prove_four_coordinates(K,actual=(),counts=None,depth=0):
    """All valid extensions admit a 4-set avoiding smaller kernels and
    meeting all larger kernels at most once. Branch on a possible blocker.
    An added blocker eliminates at least one candidate; no infinite branch.
    """
    counts[depth]+=1
    cand=[s for s in I if not any(blocks(A,s) for A in K)]
    assert cand, ('no 4-set',K,actual)
    E=[A for s in (2,3) for A in extensions(K,s,actual) if any(blocks(A,J) for J in cand)]
    S=min(cand,key=lambda J:sum(blocks(A,J) for A in E))
    for A in E:
        if blocks(A,S):prove_four_coordinates(K+[A],actual,counts,depth+1)

def strength_three():
    ct=Counter(); bases=[]
    for kk,cols in support_patterns():
        ct['support']+=1
        for K in label_patterns(kk,cols):
            ct['labels']+=1
            if not valid(K):continue
            if max(map(lambda A:len(sup(A)),K))==2:
                for A in extensions(K,3):bases.append(K+[A]);ct['external']+=1
            else:bases.append(K);ct['max_in_cover']+=1
    assert ct['support']==30 and ct['labels']==170 and len(bases)==5
    nodes=Counter()
    for K in bases:prove_four_coordinates(K,counts=nodes)
    assert nodes==Counter({1:64,0:5})
    print('t=3 full support:',dict(ct),'nodes',dict(nodes),flush=True)
    B=k(7,[0,1]);x=(0,0,90,90,90,90,0)
    expected=[(0,Counter()),(8,Counter({0:8})),(16,Counter({2:144,1:120,0:16}))]
    for h in range(3):
        y=(int(h<1),int(h<2),0,0,0,0,0);actual=(x,y)
        E=list(extensions([B],3,actual));nodes=Counter()
        for A in E:prove_four_coordinates([B,A],actual,nodes)
        assert (len(E),nodes)==expected[h],(h,len(E),nodes)
        print('t=3 incomplete support, provider B matches',h,': max types',len(E),'nodes',dict(nodes),flush=True)

if __name__=='__main__':
    exceptional_covers()
    strength_three()
    print('PASS: all 8304 exceptional patterns and complete t=3 cover branches')
