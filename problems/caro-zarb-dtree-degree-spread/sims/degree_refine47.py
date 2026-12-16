"""Literal tests of the exact boundary refinement and lower-gap family."""
from collections import Counter
from heapq import heapify, heappop, heappush
from degree_transfer47 import construct

def packed(d,n,h):
    M=2*d*n-d*(d+1)
    lo,hi=1,n
    def P(s):return [d+h*(i//s) for i in range(n)]
    while lo<hi:
        s=(lo+hi)//2
        if sum(P(s))<=M:hi=s
        else:lo=s+1
    D=P(lo); D[-1]+=M-sum(D)
    return D,lo

def boundary_tests():
    count=0
    for d in range(1,13):
        for h in range(1,13):
            for n in (max(2*d,20), max(4*d,40),max(10*d,100),max(20*d,200)):
                D,s=packed(d,n,h)
                if D.count(d)<d+1 or max(D)>n-1:continue
                adj,target,changed=construct(D,d)
                counts=Counter(map(len,adj.values()))
                assert max(sum(counts.get(a+j,0) for j in range(h)) for a in counts)<=s+2*h
                init=[len(adj[i]) for i in adj if i<0]
                assert len(init)==d and len(set(init))==d
                assert all(x>=d for x in init)
                count+=1
    print('boundary exact tests:',count)

def missing_graph(m):
    q=m*(m+1);c=q+1;B=(m+1)*c;d=B-1;n=B+q
    heap=[(-i,i-1) for i in range(1,q+1)];heapify(heap)
    rows=[set() for _ in range(q)]; columns=[]
    for demand in range(m,-1,-1):
        for _ in range(c):
            j=len(columns);chosen=[];popped=[]
            for _ in range(demand):
                neg,i=heappop(heap);assert neg<0
                rows[i].add(j);chosen.append(i);popped.append((neg+1,i))
            for a in popped:heappush(heap,a)
            columns.append(chosen)
    assert len(columns)==B and all(z==0 for z,i in heap)
    assert [len(row) for row in rows]==list(range(1,q+1))
    assert sorted(map(len,columns))==[a for a in range(m+1) for _ in range(c)]
    assert all(B-len(row)+i==d for i,row in enumerate(rows))
    freq=Counter([n-1-len(x) for x in rows+columns])
    assert max(freq.values())==q+2
    return n,d,q,(B-q-(q+2))/d

if __name__=='__main__':
    boundary_tests()
    for m in (1,2,3,5,10,20,50):
        print('m',m,'n,d,q and normalized k=0 lower bound',missing_graph(m))
