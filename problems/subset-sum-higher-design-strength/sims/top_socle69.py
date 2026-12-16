"""Independent exact raw-slice and Fourier-margin certificate."""
from math import comb

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def residues(p,r,s):
    ans=[]
    for X in range(p):
        A={(X-r+2*j)%p for j in range(r+1)}
        vals=[]
        for Z in range(p):
            if Z in (1,p-1): continue
            a0=sum(1 for t in range(1,r+1) for i in range(r-t+1)
                   if (t*Z+2*i-(r-t)-X)%p==0)
            vals.append((p*s*s+s*(2*r+1)+2*a0)//2%p)
        for Y in range(1,p):
            cy=(s//p)*len(A)+sum((u*Y)%p in A for u in range(1,s%p+1))
            vals.append((s*(s-1)//2+cy)%p)
        if len(set(vals))==1: ans.append(X)
    return ans

def V(p,h,s,r):
    b0=r*(r+1)//2
    b2=(p-2-r)*(p-1-r)//2
    b1=p*(p-1)-b0-b2
    return b0*C(h-3,s)-b1*C(h-3,s-1)+b2*C(h-3,s-2)

def bounds(p,h,H,E,k):
    n=p*h; P=p**E; nu=n//P
    def cq(Q,D):
        return min(Q,D+1)*C(n//Q-2,D//Q) if D>=0 else 0
    f=min(E-1,H+1-E)
    J=sum(nu*p**(j-1)*sum(cq(p**j,k-u*p**(j-1)) for u in range(1,p))
          for j in range(2,f+1))
    K=sum(cq(P,k-i) for i in range(1,min(k,P-1)+1) if i%p)
    return J,K

def profiles():
    for p,Hs in [(3,range(2,7)),(5,range(2,5)),(7,range(2,4)),(11,range(2,4))]:
        for H in Hs:
            h=p**H
            for s in range(2,(h-1)//2+1):
                if p>=5 and h>=140 and s>=10: continue
                if p==3 and h>=243 and s>=12: continue
                for r in sorted({0,1,p-3,p-2,p-1}):
                    k=p*s+r
                    if k>(p*h-3)//2 or not residues(p,r,s): continue
                    for E in range(2,H+1):
                        yield p,h,H,E,s,r

def direct(k,X,y):
    # DP for the k-1 non-forced points with target x-y in C9 x C3.
    d=[[[0]*3 for _ in range(9)] for _ in range(k)]
    d[0][0][0]=1
    for a in range(9):
        for b in range(3):
            if (a,b) in ((3,0),(6,0),y): continue
            for j in range(k-1,0,-1):
                for i in range(9):
                    for z in range(3):
                        d[j][(i+a)%9][(z+b)%3]+=d[j-1][i][z]
    return d[k-1][(3*X-y[0])%9][-y[1]%3]

if __name__=="__main__":
    P=list(profiles())
    def passes(t):
        p,h,H,E,s,r=t
        J,K=bounds(p,h,H,E,p*s+r)
        return abs(V(p,h,s,r))>J+2*K
    bad=[t for t in P if not passes(t)]
    combined=[t for t in P if t[4]>=max(t[0],t[0]**(t[3]-2))]
    assert len(P)==452
    assert sorted(bad)==[(3,9,2,2,2,0),(3,9,2,2,2,2)]
    assert len(combined)==330 and all(map(passes,combined))
    for k,X in [(4,0),(6,0),(8,0),(8,1),(8,2)]:
        a,b=direct(k,X,(0,0)),direct(k,X,(0,1))
        assert a!=b
        print("literal",k,X,a,b)
    print("452 profiles; two finite margin failures excluded by literal DP; 330 combined strict")
