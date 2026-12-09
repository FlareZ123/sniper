#!/usr/bin/env python3
"""Literal witness for the connected near-full-crossing theorem."""

def multiplier(m,b):
    assert m>=6 and m%2==0 and 0<=b<m
    k=m//2
    if b<k-1:c=(0,b+1,k)
    elif b==k-1:c=(0,1,k,2)
    elif b==k:c=(0,k+1,k,k+2)
    else:c=(k,k+1,0)
    assert len(set(c))==len(c)
    g=list(range(m))
    for i,j in zip(c,c[1:]+c[:1]):g[i]=j
    return g

def lengths(p):
    assert sorted(p)==list(range(len(p)))
    seen=set();out=[]
    for i in range(len(p)):
        if i in seen:continue
        j=i;n=0
        while j not in seen:seen.add(j);n+=1;j=p[j]
        assert j==i
        out.append(n)
    return sorted(out)

def check(m,b):
    # y(i,0)=(i,1), y(i,1)=(i+1,0), x=y tau_(0,0),(b,1)
    y=[2*i+1 if e==0 else 2*((i+1)%m) for i in range(m) for e in (0,1)]
    g=multiplier(m,b);dy=[2*g[j//2]+j%2 for j in y]
    # Marked vertices before the transposition belong to distinct cycles.
    a=0;j=dy[a];seen={a}
    while j!=a:seen.add(j);j=dy[j]
    assert 2*b+1 not in seen
    dy[0],dy[2*b+1]=dy[2*b+1],dy[0]
    assert lengths(dy)==[m,m]

if __name__=='__main__':
    n=0
    for m in range(6,202,2):
        for b in range(m):check(m,b);n+=1
    print(f'PASS {n} normalized marked cases, even m=6..200')
