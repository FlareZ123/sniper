#!/usr/bin/env python3
"""Exact certificate for the thin strong-grid strip theorem (standard library)."""
from math import isqrt
EXCEPT = {(2,0):1,(2,1):0,(3,1):3,(4,0):7,(5,1):10}
SPECIAL = {(4,1):{4},(5,0):{2,5},(8,1):{4,5,8}}
def check_partition(q,e,A):
    B=set(range(1+e,q+1))-A
    W=(q*q-e)//2
    assert A<=set(range(1+e,q+1))
    assert sum(2*i-1 for i in A)==W
    assert sum(2*i-1 for i in B)>=W
    K=q+1+e
    for t in range(1,(K-1)//2+1):
        assert sum(2*i-1 for i in A if i<=t)<=sum(2*i-1 for i in B if i>=K-t)
        assert sum(2*i-1 for i in B if i<=t)<=sum(2*i-1 for i in A if i>=K-t)
    a=[2*i-1 for i in sorted(A) for _ in range(2*i-1)]
    b=[2*i-1 for i in sorted(B,reverse=True) for _ in range(2*i-1)]
    assert len(a)==W and len(b)>=W
    assert all(x+y>=2*q+e for x,y in zip(a,b))
def construct(q,e):
    W=(q*q-e)//2; U=W+e
    p=isqrt(U);p-=(p-U)%2
    D=(U-p*p)//2
    A=set(range(1+e,p+1))
    if D==0:return A
    if D<=p:
        j=min(q-1,p+D);i=j-D
        assert i in A and j>p
        return (A-{i})|{j}
    d1=D//2;d2=D-d1
    j1=q-1;j2=q-2;i1=j1-d1;i2=j2-d2
    assert i1!=i2 and i1 in A and i2 in A and j1>p and j2>p
    return (A-{i1,i2})|{j1,j2}
def possible(m,w):
    if w==0:return True
    q=m//2; sizes=list(range(2*q-1,0,-2)); full=(1<<(m*w))-1
    opts=[]; areas=[]
    for s in sizes:
        a,b=min(m,s),min(w,s);areas.append(a*b)
        opts.append([sum(((1<<b)-1)<<(y*w+x) for y in range(y0,y0+a))
                     for x in range(w-b+1) for y0 in range(m-a+1)])
    rem=[sum(areas[i:]) for i in range(len(areas)+1)]
    def dfs(i,left):
        if not left:return True
        if i==len(sizes) or left.bit_count()>rem[i]:return False
        if i==len(sizes)-1:return left.bit_count()==1
        return any(dfs(i+1,left&~mask) for mask in opts[i])
    return dfs(0,full)
if __name__=='__main__':
    finite=0
    for q in range(1,64):
        for e in (0,1):
            if (q,e) in EXCEPT:
                w=EXCEPT[q,e];m=2*q+e
                assert possible(m,w) and not possible(m,w+1),(m,w)
            else:
                A=SPECIAL.get((q,e))
                if A is None:A=construct(q,e)
                check_partition(q,e,A)
            finite+=1
    print('finite cases:',finite,'; exact exceptional capacities:',EXCEPT)
    for q in range(64,201):
        for e in (0,1):check_partition(q,e,construct(q,e))
    print('274 additional construction checks (analytic range, nonessential)')
