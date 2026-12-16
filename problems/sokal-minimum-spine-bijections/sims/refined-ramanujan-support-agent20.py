from collections import defaultdict
from math import factorial

def compositions_leq(total,m):
    if m==0:
        yield ()
    else:
        for a in range(total+1):
            for tail in compositions_leq(total-a,m-1):
                yield (a,)+tail

def support(k,a,b):
    M=max((r+1 for r,(x,y) in enumerate(zip(a,b)) if x+y), default=0)
    if not k: return not M
    return all(a[r-1]+b[r-1] for r in range(k,M+1)) and all(not (a[r-1] and not b[r-1] and not a[r-2]) for r in range(k+1,M+1))

def projected_support(k,a,p):
    M=max((r+1 for r,x in enumerate(a) if x), default=0)
    return p>=sum(a[r-1]==0 for r in range(k,M+1))+sum(a[r-1]>0 and a[r-2]==0 for r in range(k+1,M+1))

def check(N=8):
    v={(0,(0,)*N,(0,)*N):1}
    for n in range(1,N+1):
        w=defaultdict(int)
        for (i,a,b),coeff in v.items():
            for j in range(1,i+2):
                for h in range(i-j+2):
                    p=i-j+1-h
                    aa=list(a); bb=list(b)
                    for r in range(j,j+h): aa[r-1]+=1
                    for r in range(j+h,i+1): bb[r-1]+=1
                    w[j,tuple(aa),tuple(bb)]+=coeff*factorial(i)//(factorial(p)*factorial(j-1))
        v=w
        full=0; proj=0
        for k in range(1,n+1):
            for a in compositions_leq(n-k,n-1):
                aa=a+(0,)*(N-n+1)
                p=n-k-sum(a)
                if n==1 and p: continue
                any_actual=False
                for b in compositions_leq(p,n-1):
                    if sum(b)!=p: continue
                    bb=b+(0,)*(N-n+1)
                    actual=(k,aa,bb) in v
                    pred=support(k,aa,bb)
                    assert actual==pred, (n,k,aa,bb,actual,pred)
                    full+=1
                    any_actual |= actual
                assert any_actual==projected_support(k,aa,p),(n,k,aa,p,any_actual)
                proj+=1
        assert sum(v.values())==(n+1)**(n-1)
        print(n,len(v),full,proj,sum(v.values()),flush=True)
if __name__=='__main__':check()
