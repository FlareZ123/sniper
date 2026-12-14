#!/usr/bin/env python3
"""Independent exact Python verification of n=9 GF(2) survivors.

Input is stdout of exact_tournament9_classes20.cpp with
DUMP_CONSISTENT_B=1. Here pivot elimination chooses the highest
remaining variable, independently of the C++ column algorithm.
All resulting binary C candidates are tested in the integer equations.
No external packages.
"""
import collections, sys

n=9
edges=[(i,j)for i in range(n)for j in range(i+1,n)]
index={e:p for p,e in enumerate(edges)}

def edge(i,j):
    return index[min(i,j),max(i,j)]

def check_b(mask):
    avail=[e for e in range(len(edges))if not(mask>>e&1)]
    variable={e:i for i,e in enumerate(avail)}
    basis={}
    for i,j in edges:
        row=1<<len(avail)
        for k in range(n):
            if k==i or k==j:continue
            if mask>>edge(i,k)&1:
                q=edge(k,j)
                if q in variable:row^=1<<variable[q]
            if mask>>edge(j,k)&1:
                q=edge(k,i)
                if q in variable:row^=1<<variable[q]
        while True:
            lower=row&((1<<len(avail))-1)
            if not lower:
                if row:raise AssertionError(('C++ consistent but Python inconsistent',mask))
                break
            p=lower.bit_length()-1
            if p not in basis:
                basis[p]=row
                break
            row^=basis[p]
    free=[p for p in range(len(avail))if p not in basis]
    if len(free)>22:raise AssertionError(('too many free bits',mask,len(free)))
    s0=0
    for p in sorted(basis):
        row=basis[p]
        if ((row&((1<<len(avail))-1))&s0).bit_count()%2 != (row>>len(avail)&1):
            s0|=1<<p
    free_vectors=[]
    for q in free:
        v=1<<q
        for p in sorted(basis):
            if ((basis[p]&((1<<len(avail))-1))&v).bit_count()%2:
                v|=1<<p
        free_vectors.append(v)
    checked=0
    for trial in range(1<<len(free)):
        assignment=s0
        for i,v in enumerate(free_vectors):
            if trial>>i&1:assignment^=v
        cmask=sum(1<<avail[p]for p in range(len(avail))if assignment>>p&1)
        for i,j in edges:
            total=sum(((mask>>edge(i,k))&1)*((cmask>>edge(k,j))&1)+
                ((mask>>edge(j,k))&1)*((cmask>>edge(k,i))&1)
                for k in range(n)if k!=i and k!=j)
            if total!=1:break
        else:
            raise AssertionError(('EXACT n9 factor',mask,cmask))
        checked+=1
    return len(free),checked

def main():
    counts=collections.Counter()
    total=0;number=0;seen=set()
    for line in sys.stdin:
        if not line.startswith('CANDIDATE_B '):continue
        _,i,neighborhood,smask=line.split()
        mask=int(smask)
        if mask in seen:raise AssertionError(('duplicate candidate B',mask))
        seen.add(mask)
        d,checked=check_b(mask)
        counts[d]+=1
        total+=checked
        number+=1
    assert number==852,(number,counts)
    assert total==2979,(total,counts)
    assert counts=={0:663,1:80,2:73,3:13,5:3,6:18,8:2},counts
    print('PASS n=9 distinct candidate B',number,'integer-checked C',total,
          'free-bit spectrum',dict(sorted(counts.items())))

if __name__=='__main__':main()
