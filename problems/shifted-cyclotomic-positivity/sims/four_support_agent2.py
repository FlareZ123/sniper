from math import gcd

cases=0
for A in range(2,13):
    for B in range(2,13):
        p=1+A+A*B
        for h in range(1,4):
            d=B+1+h*p
            assert gcd(p,d)==1
            m=A*B*d-1
            x=B*d+B+1
            y=(A+1)*d+1
            D=[p,p,d,x,y]
            S=set(D)
            T=m+p
            assert len(S)==4 and min(S)==p and max(S)<=m
            assert T==A*x and m+x==B*y and m+y==p*d and (m+d)%p==0
            # All cyclotomic multiplicities with denominator support <=m.
            for j in range(2,m+1):
                assert sum((m+k)%j==0 for k in D)>=sum(k%j==0 for k in D)
            f=[0]*(T+1)
            f[0]=1
            for j in D:
                for t in range(j,T+1):
                    f[t]+=f[t-j]
            assert f[T]==1
            assert all(f[m+j]>0 if m+j<=T else True for j in S)
            cases+=1
print("four-support family:",cases,"PASS")
