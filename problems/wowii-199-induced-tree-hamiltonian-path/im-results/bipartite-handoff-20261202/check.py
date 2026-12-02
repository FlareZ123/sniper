#!/usr/bin/env python3
"""Exhaustive labelled bipartite graphs for 1 <= a <= b <= 4, plus sharp examples.
No external dependencies. Exact induced-tree and Hamiltonian-path checks.
"""
from itertools import combinations

def neighbors(a,b,mask):
    n=a+b
    adj=[0]*n
    for i in range(a):
        for j in range(b):
            if mask>>(i*b+j)&1:
                adj[i]|=1<<(a+j)
                adj[a+j]|=1<<i
    return adj

def connected(adj,subset):
    if not subset: return False
    seen=front=subset&-subset
    while front:
        bit=front&-front
        front^=bit
        new=adj[bit.bit_length()-1]&subset&~seen
        seen|=new; front|=new
    return seen==subset

def tree_number(adj):
    n=len(adj)
    for size in range(n,0,-1):
        for tup in combinations(range(n),size):
            s=sum(1<<v for v in tup)
            if sum((adj[v]&s).bit_count() for v in tup)==2*(size-1) and connected(adj,s):
                return size
    raise AssertionError('empty graph')

def traceable(adj):
    n=len(adj); full=(1<<n)-1
    endpoints=[0]*(full+1)
    for i in range(n): endpoints[1<<i]=1<<i
    for s in range(1,full+1):
        e=endpoints[s]
        while e:
            bit=e&-e; e^=bit
            new=adj[bit.bit_length()-1]&~s
            while new:
                nxt=new&-new; new^=nxt
                endpoints[s|nxt]|=nxt
    return bool(endpoints[full])

def hamiltonian_cycle(adj):
    n=len(adj); full=(1<<n)-1
    endpoints=[0]*(full+1); endpoints[1]=1
    for s in range(1,full+1,2):
        e=endpoints[s]
        while e:
            bit=e&-e; e^=bit
            new=adj[bit.bit_length()-1]&~s
            while new:
                nxt=new&-new; new^=nxt
                endpoints[s|nxt]|=nxt
    return n>=3 and bool(endpoints[full]&adj[0])

def main():
    tested=connected_count=star_filtered=hyp_count=balanced_count=0
    for a in range(1,5):
        for b in range(a,5):
            for mask in range(1<<(a*b)):
                tested+=1
                adj=neighbors(a,b,mask); n=a+b
                if not connected(adj,(1<<n)-1): continue
                connected_count+=1
                deg=[v.bit_count() for v in adj]; d=min(deg)
                if max(deg)>d+1: continue # star obstruction, exact
                star_filtered+=1
                t=tree_number(adj)
                if t>d+2: continue
                hyp_count+=1
                assert traceable(adj),(a,b,mask,d,t)
                if d>=2:
                    assert a<=2*d-1 and b<=a+1,(a,b,mask,d,t)
                    for part in (range(a),range(a,n)):
                        for u,v in combinations(part,2):
                            assert adj[u]&adj[v]
                            assert (adj[u]^adj[v]).bit_count()<=d-1
                    for cut_size in range(d+1):
                        for cut in combinations(range(n),cut_size):
                            cut_mask=sum(1<<v for v in cut)
                            rest=((1<<n)-1)^cut_mask
                            if connected(adj,rest): continue
                            assert cut_size==d
                            assert any(adj[v]==cut_mask for v in range(n) if rest>>v&1)
                            # Count non-singleton connected components directly.
                            left=rest; nontrivial=0
                            while left:
                                seen=front=left&-left
                                while front:
                                    bit=front&-front; front^=bit
                                    new=adj[bit.bit_length()-1]&left&~seen
                                    seen|=new; front|=new
                                nontrivial+=seen.bit_count()>1
                                left^=seen
                            assert nontrivial<=1
                    if a==b:
                        balanced_count+=1
                        assert hamiltonian_cycle(adj)
    for d in range(1,7):
        a,b=d,d+2; adj=neighbors(a,b,(1<<(a*b))-1)
        assert tree_number(adj)==d+3 and not traceable(adj)
    print(f'labelled graphs={tested}; connected={connected_count}; after degree filter={star_filtered}; hypothesis={hyp_count}; balanced delta>=2={balanced_count}; sharp examples=6; PASS')

if __name__=='__main__': main()
