#!/usr/bin/env python3
"""Exact closure replay for C5--K3 gadget and two-branch bouquet."""

def graph(k=0):
    E = [(0,1),(1,2),(2,3),(3,4),(4,0),(0,5),(5,6),(5,7),(6,7)]
    if k==0:
        return 8,E
    return 8*k+1,[(u+8*i,v+8*i) for i in range(k) for u,v in E]+[(8*i,8*k) for i in range(k)]

def census(n,edges,disabled=0):
    N=[0]*n
    for u,v in edges:
        N[u]|=1<<v; N[v]|=1<<u
    C=[0]*(1<<n)
    allbits=(1<<n)-1
    for s in range(allbits,-1,-1):
        c=s; b=s&~disabled
        while b:
            bit=b&-b; b-=bit; v=bit.bit_length()-1
            w=N[v]&~s
            if w and not w&(w-1):
                c=C[s|w];break
        C[s]=c
    best=-1; winners=[]
    for s in range(1<<n):
        size=s.bit_count()
        if size<best:continue
        b=s;good=True
        while b:
            bit=b&-b;b-=bit
            if C[s^bit]&bit:good=False;break
        if good:
            if size>best:best=size;winners=[]
            winners.append(s)
    return best,winners,C,N

def main():
    n,E=graph();z,S,C,N=census(n,E)
    assert z==3
    z,S,C,N=census(n,E,1)
    expected={12+(1<<a)+(1<<b) for a,b in [(5,6),(5,7),(6,7)]}
    assert z==4 and set(S)==expected
    assert all(C[s]==255 for s in S)
    n,E=graph(2);z,S,C,N=census(n,E)
    assert z==7
    witness=sum((1<<j) for j in [1,3,6,9,11,14,16])
    assert witness in S
    print('ordinary gadget ZIR=3; root-disabled ZIR=4, exactly three extremizers, all force entire gadget; two-branch bouquet ZIR=7; PASS')
if __name__=='__main__':main()
