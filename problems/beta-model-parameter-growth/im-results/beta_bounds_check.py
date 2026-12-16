from math import isqrt, log
from itertools import combinations

def make(m, L=None):
    n=4*m
    A=[(2*i,2*i+1) for i in range(m)]
    B=[(2*m+2*i,2*m+2*i+1) for i in range(m)]
    E=set(combinations(range(2*m),2))
    for i in range(m):
        for j in range(i): E.update((a,b) for a in A[i] for b in B[j])
        E.update(zip(A[i],B[i]))
    if L is None:
        E.remove(A[-1]); E.add(B[-1]); H=set(); Q=set()
    else:
        H={n,n+1}; Q=set(range(n+2,n+2+2*L))
        E.add((n,n+1)); E.update((v,h) for v in range(n) for h in H)
        E.update((n+(q-(n+2))//L,q) for q in Q)
        E.remove((n,n+1)); E.add((n+2,n+2+L)); n+=2+2*L
    d=[0]*n
    for u,v in E: d[u]+=1; d[v]+=1
    sd=sorted(d,reverse=True); pref=0; gaps=[]
    for k in range(1,n+1):
        pref+=sd[k-1]; gaps.append(k*(k-1)+sum(min(k,x) for x in sd[k:])-pref)
    assert min(gaps)>0
    for k in range(m):
        S=H|{a for group in A[k:] for a in group}; T=Q|{b for group in B[k:] for b in group}; U=n-len(S)-len(T)
        assert len(S)*(len(S)-1+U)-sum(d[i] for i in S)+sum(d[i] for i in T)==4
    print('m=',m,'n=',n,'sum d=',sum(d),'min EG slack=',min(gaps),'all nested slack=4')
for m in (2,3,5,10,20,40): make(m)
for m in (10,20,40): make(m,isqrt(m**3))
