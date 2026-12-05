from math import comb

def check(s,n):
    p=s+1
    da=[i if i!=p else p-1 for i in range(1,n+1)]
    db=[j if j!=n else n-1 for j in range(1,n+1)]
    A=[comb(da[i-1],s)+sum(comb(db[j-1]-1,s-1)
       for j in range(n+1-i,n+1) if (i,j)!=(p,n)) for i in range(1,n+1)]
    B=[comb(db[j-1],s)+sum(comb(da[i-1]-1,s-1)
       for i in range(n+1-j,n+1) if (i,j)!=(p,n)) for j in range(1,n+1)]
    f=lambda i:comb(i,s)+comb(n,s)-comb(n-i,s)
    for i,x in enumerate(A,1):
        off=comb(n-p,s-1)-comb(n-1,s-1) if i==p else -comb(n-2,s-2)
        assert x==f(da[i-1])+off
    for j,x in enumerate(B,1):
        off=-comb(p-1,s-1) if j==n else (-comb(p-2,s-2) if j>=n-p+1 else 0)
        assert x==f(db[j-1])+off
    assert min(A+B)>0 and len(set(A+B))==2*n
    assert sum(A+B)==(s+1)*sum(comb(x,s) for x in da+db)
    return 2*n

if __name__=="__main__":
    count=sum(check(s,n) for s in range(3,13) for n in [10*s,20*s,40*s])
    print("PASS",count,"literal star incidence counts and exact deviation formulas")
