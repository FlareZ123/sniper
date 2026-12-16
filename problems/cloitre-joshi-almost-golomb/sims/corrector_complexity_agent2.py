#!/usr/bin/env python3
"""Exact canonical full correction-vector automaton, using proven window DFAO."""
from almost_golomb_exact2 import automaton, minimize, greedy, output
from collections import Counter

def local_J(r,state,B):
    L=[((state>>(B+q+1-r))&((1<<r)-1)).bit_count() for q in range(1-r,2*r)]
    assert min(L)>0
    l0=L[r-1];last=r+l0-1
    neg=[]
    for q in range(-1,-r,-1):
        neg.extend([q]*min(L[q+r-1],r-1-len(neg)))
        if len(neg)==r-1:break
    assert len(neg)==r-1
    pos=[]
    for q in range(2*r):
        pos.extend([q]*min(L[q+r-1],last+1-len(pos)))
        if len(pos)==last+1:break
    assert len(pos)==last+1
    h=neg[::-1]+pos
    W=[sum(h[:r])]
    for j in range(last): W.append(W[-1]+h[j+r]-h[j])
    assert W[0]<=0 and W[-1]>=r and all(x<y for x,y in zip(W,W[1:]))
    J=[];j=0
    for i in range(r+1):
        while j<last and W[j+1]<=i:j+=1
        J.append(j)
    return tuple(J)

def stats(r):
    T,O,keys=automaton(r);B=3*r;N=r+5
    a=greedy(r,r*N+B+2)
    J=[]
    for typ,v in keys:
        if typ==0:
            Sn=sum(a[max(0,v-r+1):v+1])
            J.append(tuple(a[r*v+i]-Sn for i in range(r+1)))
        else:J.append(local_J(r,v,B))
    M,V=minimize(T,[j[:-1] for j in J]);M1,V1=minimize(T,J);D,DV=minimize(T,O)
    # Independent finite diagnostic (proof is the exact local rule and reachable transitions).
    a=greedy(r,100000+r);S=0
    for n in range(100000//r):
        if n>0:S+=a[n]-(a[n-r] if n>=r else 0)
        truth=tuple(a[r*n+i]-S for i in range(r+1))
        assert output(M,V,r,n)==truth[:-1]
        assert output(M1,V1,r,n)==truth
    return len(T),len(D),len(set(j[:-1] for j in J)),len(M),len(set(J)),len(M1)

if __name__=='__main__':
    import sys,time
    for r in range(int(sys.argv[1]),int(sys.argv[2])+1):
        t=time.monotonic();print(r,*stats(r),round(time.monotonic()-t,3),flush=True)
