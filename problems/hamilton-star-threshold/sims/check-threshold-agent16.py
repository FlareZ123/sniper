from math import comb
from collections import Counter

def sg(x):
    return (x>0)-(x<0)

stats=Counter()
for n in range(3,201):
    N=n-1
    B=[[comb(j,t) for t in range(n)] for j in range(n)]
    for l in range(-1,n-2):
        A=(n-l-1)//2;b=n-2*A-l;c=2*A+b-2
        f=[B[l+1][t]+c*B[N-1][t]+(1-A)*B[N][t]-A*B[A+l][t]-b*B[A+l+b-1][t] for t in range(n)]
        assert f[0]==0
        for t in range(n-2):
            assert f[t+2]*B[N][t+1]*B[N][t]-2*f[t+1]*B[N][t+2]*B[N][t]+f[t]*B[N][t+2]*B[N][t+1]<=0
            stats['concavity']+=1
        if A==1:
            assert not any(f)
        elif A==2 and b==1:
            assert f[:3]==[0,0,0] and all(x<0 for x in f[3:])
            for t in range(n):
                assert f[t]==(-comb(N-3,t-3) if t>=3 else 0)
        else:
            assert f[1]>0 and f[-1]<0
            T=max(t for t,x in enumerate(f) if x>0)
            assert all(x>0 for x in f[1:T+1])
            assert all(x<0 for x in f[T+2:]) and f[T+1]<=0
            q,rem=divmod(N*(A+b-1),c)
            if A>=6:
                low=(N*(A+b-1)*2**A-N*c)//(c*2**A)
                assert low<=T<=q-(rem==0)
                stats['bracket']+=1
            if 4*N*(A+b)<2**A:
                if rem:
                    assert T==q and f[q+1]<0
                else:
                    assert T==q-1
                    assert (f[q]==0 if q>A+l+b-1 else f[q]<0)
                stats['linear_rounding']+=1
            if A>=max(16,l+2):
                if l==-1:
                    q=A+b-1
                    assert T==q-1 and f[q]==0
                else:
                    q=(n+b-1)//2
                    assert T==q and f[q+1]<0
                stats['fixed_ell_exact']+=1
        stats['parameter_pairs']+=1
        stats['sign_checks']+=n
        if n<=100:
            for i in range(1,A):
                g=[(i-A)*B[N][t]+i*B[i+l][t]+(n-2*i-l)*B[N-i][t]-A*B[A+l][t]-b*B[N-A][t] for t in range(1,n)]
                s=[sg(x) for x in g if x]
                v=sum(a!=b for a,b in zip(s,s[1:]))
                assert g[0]==(A-i)*(A+2*b-1-3*i)
                assert v<=2 and (g[0]!=0 or v<=1)
                if g[0]>0: assert v==1
                stats['arbitrary_endpoints']+=1
print(dict(stats))
