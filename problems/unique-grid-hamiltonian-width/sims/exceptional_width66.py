#!/usr/bin/env python3
"""Finite regression checks for Agent 66's exact 4k-width construction.

No packages required. Counts undirected edge sets, not orientations.
The analytic manuscript is the proof for arbitrary k.
"""
from itertools import product
from math import comb
import argparse

def row_choices(m, retained, incoming, terminal=False):
    """Enumerate all (vertical edges, outgoing stubs) via degree equations."""
    if incoming & ~retained:
        return
    def rec(i, prev, vert, out):
        if i == m:
            if not prev:
                yield vert, out
            return
        occupied = (retained >> i) & 1
        left = (incoming >> i) & 1
        for nxt in (0, 1):
            if nxt and (not occupied or i+1 == m or not (retained >> (i+1)) & 1):
                continue
            right = 2*occupied - left - prev - nxt
            if right not in (0, 1) or (terminal and right):
                continue
            yield from rec(i+1, nxt, vert | (nxt << i), out | (right << i))
    yield from rec(0, 0, 0, 0)

def bits(x):
    while x:
        b = x & -x
        yield b.bit_length()-1
        x ^= b

def signsum(x):
    return sum(1 if i%2 == 0 else -1 for i in bits(x))

def check_charge_and_extreme(max_m=7):
    count=0
    for m in range(2,max_m+1):
        allrows=(1<<m)-1
        for retained in range(1<<m):
            incoming=retained
            while True:
                for v,o in row_choices(m,retained,incoming):
                    assert signsum(incoming)+signsum(o)==2*signsum(retained)
                    count+=1
                if incoming==0:
                    break
                incoming=(incoming-1)&retained
    for k in range(1,65):
        m=4*k
        allrows=(1<<m)-1
        odd=sum(1<<i for i in range(0,m,2))
        even=allrows^odd
        # Enumerating every row choice at this mask is linear: its total
        # signed degree forces the complementary outgoing mask. Avoid
        # exponential dead branches by checking the forced vertical degree
        # recurrence directly.
        for incoming in (odd,even):
            outgoing=allrows^incoming
            prev=0
            edges=0
            for i in range(m):
                nxt=2-((incoming>>i)&1)-((outgoing>>i)&1)-prev
                assert nxt in (0,1)
                edges |= nxt<<i
                prev=nxt
            assert prev==0 and edges==odd
        if k<=3:
            for incoming in (odd,even):
                assert list(row_choices(m,allrows,incoming))==[(odd,allrows^incoming)]
    return count

def connected_right_cap(m, retained, v, out, w, incoming):
    """Glue abstract left consecutive pairs, then test literal right graph."""
    vertices=list(bits(retained))+[m+i for i in range(m)]
    parent={i:i for i in vertices}
    degree={i:0 for i in vertices}
    def root(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]]
            i=parent[i]
        return i
    def edge(i,j):
        degree[i]+=1
        degree[j]+=1
        parent[root(i)]=root(j)
    stubs=list(bits(incoming))
    for i in range(0,len(stubs),2):
        edge(stubs[i],stubs[i+1])
    for i in bits(v):
        edge(i,i+1)
    for i in bits(w):
        edge(m+i,m+i+1)
    for i in bits(out):
        edge(i,m+i)
    assert all(x==2 for x in degree.values())
    return len({root(i) for i in vertices})==1

def check_caps(k):
    m=4*k
    full=(1<<m)-1
    even=sum(1<<i for i in range(1,m,2))
    left_delete=sum(1<<i for i in range(0,m,4))
    reflected=sum(1<<(m-1-i) for i in bits(left_delete))
    if k<=4:
        assert len(list(row_choices(m,full^left_delete,0)))==1
        assert list(row_choices(m,full^left_delete,0))[0][1]==even
        assert list(row_choices(m,full^reflected,0))[0][1]==full^even
    else:
        # The first cap is a disjoint union of triples, each with a
        # locally forced outgoing pair.
        for deletion in (left_delete,reflected):
            spans=[]
            i=0
            while i<m:
                if deletion>>i&1:
                    i+=1
                    continue
                j=i
                while j<m and not deletion>>j&1:
                    j+=1
                assert j-i==3
                spans.append((i,j-1))
                i=j
            assert len(spans)==k
            assert sum((1<<a)|(1<<b) for a,b in spans)==(even if deletion==left_delete else full^even)
    retained=full^sum(1<<i for i in range(2,m,4))
    local_count=complete_count=connected_count=0
    # Degree recursion at the actual cap; exactly 3^(k-1) legal local
    # patterns, independently of the abstract left matching.
    for v,out in row_choices(m,retained,even):
        local_count+=1
        finals=list(row_choices(m,full,out,terminal=True))
        assert len(finals)<=1
        for w,final_out in finals:
            assert final_out==0
            complete_count+=1
            if connected_right_cap(m,retained,v,out,w,even):
                connected_count+=1
                assert out==1|(1<<(m-1))
    assert local_count==3**(k-1)
    assert connected_count==1
    return local_count,complete_count,connected_count

def check_budget(max_d=64):
    count=0
    for d in range(max_d+1):
        for l in range(d+1):
            r=d-l
            for p in range(l+1):
                s=2*p-l
                if abs(s)>r or (r+s)%2:
                    continue
                assert 2*abs(s)<=d and 2*abs(s)<=2*min(l,r)
                if 2*abs(s)==d:
                    assert l==r==abs(s) and p in (0,l)
                count+=1
    return count

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-k",type=int,default=9)
    args=parser.parse_args()
    print("Charge configurations:",check_charge_and_extreme(),flush=True)
    print("Balanced deletion splits:",check_budget(),flush=True)
    for k in range(1,args.max_k+1):
        print(f"k={k}: local, complete, connected = {check_caps(k)}",flush=True)
    print("All checks PASS",flush=True)

if __name__=="__main__":
    main()
