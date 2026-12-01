#!/usr/bin/env python3
"""Exact arithmetic gates for elementary-abelian 2-group Cayley gap-four complements."""
from itertools import combinations
from math import comb,isqrt
def candidates(m):
    n=1<<m
    if m%2==0:return []
    out=[]
    for d in range(6,isqrt(2*n)+1,6):
        b=comb(d,2);c=n-1-b;x=c-d
        if x<2*(d-1) or 3*n>5*(b+1):continue
        L=(2*(b+1)-n)//6
        assert 6*L==2*(b+1)-n
        if L<=0 or (d*L)%5:continue
        A5=d*L//5
        R=3*b*b-3*b*n+3*b+n*n-3*n+2-6*comb(d,3)
        if R<0 or R%90:continue
        A6=R//90
        if 15*A6+5*A5>comb(d,4):continue
        out.append((d,x,L,A5,A6))
    return out
def verify(m,D):
    n=1<<m;D=set(D);d=len(D)
    B={a^b for a,b in combinations(D,2)}
    assert 0 not in D and not D&B and len(B)==comb(d,2)
    M=set(range(1,n))-B; X=M-D
    assert all(a^b not in M for a,b in combinations(M,2))
    for x in X:
        T=[Q for Q in combinations(D,3) if Q[0]^Q[1]^Q[2]==x]
        assert len(T)*3==d and set(sum((list(Q) for Q in T),[]))==D
    L=(2*(len(B)+1)-n)//6
    N4={m:0 for m in M}
    for a,b,c,e in combinations(D,4):
        x=a^b^c^e
        if x in N4:N4[x]+=1
    assert set(N4.values())=={L}
    adj=[sum(1<<(u^a) for a in D) for u in range(n)]
    G=[((1<<n)-1)^adj[u]^(1<<u) for u in range(n)]
    def peel(w):
        while w:
            for i,a in enumerate(G):
                v=a&w
                if not (w>>i)&1 and v and v&(v-1)==0:
                    w^=v;break
            else:return False
        return True
    counts=[]
    for k in range(1,6):
        cnt=sum(peel(sum(1<<u for u in Q)) for Q in combinations(range(n),k))
        counts.append(cnt)
    assert all(counts[i-1]==comb(n,i) for i in range(1,4)) and 0<counts[3]<comb(n,4) and counts[4]==0
    print('verified',m,d,'X',len(X),'L',L,'peel counts',counts)
if __name__=='__main__':
    for m in range(1,15):assert candidates(m)==[],(m,candidates(m))
    print('No nonbipartite diameter-3 even-degree parameters in dimensions 1..14.')
    for m in (15,17,19):print('residual',m,candidates(m))
    verify(3,[1,2,4])
    verify(4,[1,2,4,8,15])
    verify(5,[1,2,4,8,16,31])
