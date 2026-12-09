#!/usr/bin/env python3
"""Independent finite checks, all-k instability, Agent 5 review A."""
from itertools import combinations

def mul(x,y,m):
    a,e=divmod(x,2); b,f=divmod(y,2)
    return 2*((a+(-1)**e*b)%m)+(e^f)
def inv(x,m):
    a,e=divmod(x,2)
    return 2*((-(-1)**e*a)%m)+e
def packings(A,m):
    n=2*m; full=(1<<n)-1
    D={mul(inv(a,m),b,m) for a in A for b in A}
    neigh=[sum(1<<mul(d,b,m) for d in D) for b in range(n)]
    sizes={}
    def visit(B,blocked,last):
        if blocked==full:
            sizes.setdefault(len(B),tuple(B))
            return len(sizes)>=2
        for x in range(last+1,n):
            if not (blocked>>x)&1:
                if visit(B+[x],blocked|neigh[x],x): return True
        return False
    visit([0],neigh[0],0)
    return list(sizes.values()) if len(sizes)>=2 else []
def direct_maximal(A,B,m):
    products=[mul(a,b,m) for a in A for b in B]; occupied=set(products)
    assert len(occupied)==len(A)*len(B)
    assert all(any(mul(a,g,m) in occupied for a in A) for g in range(2*m))
def conditions(S,T,m):
    return (not S&T and {(s+t)%m for s in S for t in T}==set(range(m))
       and ({(s-u)%m for s in S for u in S}|{(t-u)%m for t in T for u in T})==set(range(m)))
def main():
    low=[]
    for m in (6,8,9,10,11):
        for k in range(3,2*m//3+1):
            for tail in combinations(range(1,2*m),k-1):
                A=(0,)+tail; B=packings(A,m)
                if B:
                    assert len(B)==2 and len(B[0])!=len(B[1])
                    for X in B: direct_maximal(A,X,m)
                    low.append((m,k,A,*B));break
            else: raise AssertionError((m,k))
    print("right witness rows",len(low))
    assert len(low)==18
    for row in low: print(row)
    nextT={6:{2,4,5},8:{2,4,5,6},10:{2,4,5,7,8}}
    for m in (6,8,10):
        k=2*m//3+1; count=0
        for s in range(3,k//2+1):
            for tail in combinations(range(1,m),s-1):
                S={0,*tail}
                for T in combinations(sorted(set(range(m))-S),k-s):
                    count+=1
                    assert not conditions(S,set(T),m),(m,S,T)
        print("reduced upper obstruction",m,k,count)
        assert len(nextT[m])+3==k+1 and conditions({0,1,3},nextT[m],m)
    for m in (9,*range(11,20)):
        k=2*m//3+1; S={0,1,3}
        T=next(set(T) for T in combinations(sorted(set(range(m))-S),k-3) if conditions(S,set(T),m))
        print("upper witness",m,k,sorted(T))
    rows={
      (6,2):((0,1,3),(0,1,2)),
      (6,3):((0,1,3),(0,1),(0,1,2)),
      (8,2):((0,1,3,5),(0,1,2,4)),
      (10,2):((0,1,3,5),(0,1,2,5,6,7)),
      (10,5):((0,1,3),(0,1,2,4,6),(0,1,2,4,6),(0,1,2,4),(0,1,2,4,6))}
    for (m,p),Urows in rows.items():
        H={(i,j) for i in range(m) for j in range(p)}
        S={(0,0),(1,0),(3,0)}
        T=H-{(i,j) for j,row in enumerate(Urows) for i in row}
        assert not S&T and len(S)+len(T)==p*(2*m//3)+1
        assert {((i+a)%m,(j+b)%p) for i,j in S for a,b in T}==H
        D=lambda A:{((i-a)%m,(j-b)%p) for i,j in A for a,b in A}
        assert D(S)|D(T)==H
    print("five noncyclic bases PASS")
    G={(i,j) for i in range(3) for j in range(6)}
    A={(0,0),(1,0),(0,1)}
    D={((x-u)%3,(y-v)%6) for x,y in A for u,v in A}
    extrema={}
    for s in range(1,7):
        for tail in combinations(sorted(G-{(0,0)}),s-1):
            B={(0,0),*tail}
            if any(((x-u)%3,(y-v)%6) in D for x,y in B for u,v in B if (x,y)!=(u,v)):continue
            if {((x+u)%3,(y+v)%6) for x,y in D for u,v in B}==G:
                extrema[s]=B;break
    assert len(extrema)>1
    print("C3 x C6 triple",extrema)
if __name__=="__main__": main()
