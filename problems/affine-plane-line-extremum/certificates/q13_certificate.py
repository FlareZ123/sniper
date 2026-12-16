"""Exact necessary incidence/pair profile enumeration for q=13, weights 3..9."""
from collections import Counter
from math import comb
Q=13
T=[(4,9),(5,8),(6,7),(3,3,7),(3,4,6),(3,5,5),(4,4,5),(3,3,3,4)]
M=[Counter(t) for t in T]
def vectors(a=3,R=156,ns=()):
    if a==10:
        yield ns
        return
    for n in range(R//a+1):
        if a==8 and n and ns[2]<13: continue
        if a==9 and n and ns[1]<13: continue
        yield from vectors(a+1,R-n*a,ns+(n,))

def check():
    scanned=0
    survivors=[]
    for ns in vectors():
        scanned+=1
        n3,n4,n5,n6,n7,n8,n9=ns
        C=sum(i*n for i,n in enumerate(ns,3))
        a,b=13*n9,13*n8
        num=13*n3-26*n7+26*n6-39*n4+3*a+6*(13*n5-b)
        if num<0 or num%13: continue
        u=num//13
        v=13*n5-b-2*u
        if v<0: continue
        for t in range(min(13*n6,13*n7)+1):
            d,e=13*n7-t,13*n6-t
            w=13*n4-a-e-2*v
            if w<0: continue
            xs=(a,b,t,d,e,u,v,w)
            if not (a+b+t and d+e+u+v+w): continue
            if sum(xs)!=C: continue
            if any(sum(x*m[i] for x,m in zip(xs,M))!=13*ns[i-3] for i in range(3,10)): continue
            if any(sum(x*(m[i]*m[j] if i!=j else comb(m[i],2)) for x,m in zip(xs,M)) > (ns[i-3]*ns[j-3] if i!=j else comb(ns[i-3],2)) for i in range(3,10) for j in range(i,10)): continue
            survivors.append((ns,xs))
    print(f"Scanned {scanned} profiles; survivors {len(survivors)}")
    assert not survivors
if __name__=='__main__': check()
