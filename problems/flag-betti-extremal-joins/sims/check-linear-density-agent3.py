"""Direct F2 regression for Agent 3's linear-density extremal witnesses.

The upper theorem is analytic, eventual, and independent of this finite replay.
"""
from itertools import combinations
from math import comb, isqrt

def cost(n,p,r):
    return comb(r+1,2)+p*(n-r-1)-comb(p+1,2)

def root(n,q,p):
    return (2*p-1+isqrt(8*p*p+8*p+1+8*(q-p*n)))//2

def construct(n,p,r,q,connected):
    m=r+1
    hubs=range(m,m+p)
    leaves=list(range(m+p,n))
    H=set(combinations(range(m),2)) | set(combinations(hubs,2))
    H |= {(u,v) for u in hubs for v in leaves}
    g=q-len(H)
    assert g>=int(connected)
    if connected:
        H.add((0,leaves[0]))
        g-=1
    assert g<=len(leaves)-2
    for v in leaves[1:g+1]:
        H.add((leaves[0],v))
    assert len(H)==q
    return H

def components(n,E):
    p=list(range(n))
    count=n
    def rt(x):
        while p[x]!=x:
            x=p[x]
        return x
    for a,b in E:
        x,y=rt(a),rt(b)
        if x!=y:
            p[x]=y
            count-=1
    return count

def beta1(n,E):
    E=set(E)
    inds={e:i for i,e in enumerate(sorted(E))}
    basis={}
    for a,b,c in combinations(range(n),3):
        if (a,b) in E and (a,c) in E and (b,c) in E:
            col=(1<<inds[a,b])^(1<<inds[a,c])^(1<<inds[b,c])
            while col:
                j=col.bit_length()-1
                if j in basis:
                    col^=basis[j]
                else:
                    basis[j]=col
                    break
    return len(E)-n+components(n,E)-len(basis)

def main():
    count=0
    for n in [30,40,50,65]:
        for p in range(1,7):
            for r in [p+2,p+5,p+8]:
                if r+1+p+2>=n:
                    continue
                for gap in [0,1,r-p]:
                    q=cost(n,p,r)+gap
                    if q<1 or q>comb(n,2) or gap>n-r-p-3:
                        continue
                    if q>=p*n:
                        assert root(n,q,p)==r
                    for con in [False,True]:
                        rr=r-int(con and gap==0)
                        if rr<p or q-cost(n,p,rr)-int(con)>n-rr-p-3:
                            continue
                        H=construct(n,p,rr,q,con)
                        assert components(n,H)==(1 if con else 2)
                        G=set(combinations(range(n),2))-H
                        assert beta1(n,G)==p*rr,(n,p,rr,q,con)
                        count+=1
    assert count==430
    print("430 direct F2 witness ranks; edge counts and connectedness correct.")

if __name__=="__main__":
    main()
