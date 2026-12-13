#!/usr/bin/env python3
"""Exhaustive rooted simple cubic atoms through a specified even order.

BFS discovery labelings cover every connected cubic graph. Deduplicate exactly
by the full set of BFS labelings of each encountered representative. Test all
cuts for 3-edge-connectivity and absence of nontrivial 3-edge cuts. Root orbits
are deduplicated by exact rooted BFS codes. No external graph package required.
"""
from itertools import combinations, permutations
from sys import argv, stderr

def bfs_cubic(n):
    a=[0]*n
    def rec(i,k):
        if i==n:
            if k==n:yield tuple(a)
            return
        if i>=k:return
        need=3-a[i].bit_count()
        if need<0:return
        avail=[j for j in range(i+1,k) if a[j].bit_count()<3]
        for h in range(min(need,len(avail))+1):
            new=need-h
            if k+new>n:continue
            for s in combinations(avail,h):
                nbr=s+tuple(range(k,k+new))
                for j in nbr:a[i]|=1<<j;a[j]|=1<<i
                yield from rec(i+1,k+new)
                for j in nbr:a[i]^=1<<j;a[j]^=1<<i
    yield from rec(0,1)

def forms(a,r):
    n=len(a)
    order=[r]
    def rec(i,seen):
        if i==n:
            inv=[0]*n
            for j,u in enumerate(order):inv[u]=j
            yield tuple(sum(1<<inv[v] for v in range(n) if a[u]>>v&1) for u in order)
            return
        v=order[i]
        new=[u for u in range(n) if (a[v]>>u&1) and not(seen>>u&1)]
        nmask=seen|sum(1<<u for u in new)
        for p in permutations(new):
            order.extend(p)
            yield from rec(i+1,nmask)
            if p:del order[-len(p):]
    yield from rec(0,1<<r)

def cut_test(a):
    n=len(a);full=(1<<n)-1
    prime=True
    # one side of every cut contains vertex 0
    for s in range(1,full,2):
        d=sum((a[i]&(full^s)).bit_count() for i in range(n) if s>>i&1)
        if d<3:return False,False
        if d==3 and 1<s.bit_count()<n-1:prime=False
    return True,prime

def atom_roots(n):
    done=set();raw=connected=three=prime=rooted=0
    for a in bfs_cubic(n):
        raw+=1
        if a in done:continue
        connected+=1
        # All exact BFS forms at every root, used also for root orbit dedup.
        rf=[];allforms=set()
        for r in range(n):
            fs=set(forms(a,r));allforms|=fs;rf.append(min(fs))
        done|=allforms
        good,atom=cut_test(a)
        if good:three+=1
        if not atom:continue
        prime+=1
        for b in sorted(set(rf)):
            rooted+=1
            yield b
    print('ORDER',n,'BFS',raw,'connected',connected,'three',three,'atoms',prime,'rooted',rooted,file=stderr,flush=True)

def main():
    lim=int(argv[1]) if len(argv)>1 else 10
    for n in range(4,lim+1,2):
        for b in atom_roots(n):
            print(n,*[f'{i} {j}' for i in range(n) for j in range(i+1,n) if b[i]>>j&1],flush=True)
if __name__=='__main__':main()
