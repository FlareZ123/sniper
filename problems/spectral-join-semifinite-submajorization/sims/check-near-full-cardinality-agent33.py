from fractions import Fraction as F
from itertools import combinations_with_replacement
from random import Random
from math import lcm

# Input a is sorted descending and integral; tests use exact integers.
def centered(a):
    n=len(a);s=sum(a)
    return [n*v-s for v in a]

def flat(a,m):
    n=len(a)
    if n<=m:return True
    x=centered(a)
    if n==m+1:return x[1]>=0>=x[-2]
    assert n==m+2
    if x[2]>=0>=x[-3]:return True
    if n<4:return False
    ls=max(0,x[n-4],-x[3]);us=min(x[0],-x[-1])
    lt=max(0,x[n-3],-x[2]);ut=min(x[1],-x[-2])
    return lt<=ut and max(ls,lt)<=us

def prediction(a,m):
    n=len(a);c=F(sum(a),n);x=[F(v)-c for v in a]
    if n<=m:return (c,)*n
    if m==1:return tuple(map(F,a))
    def d1(x):
        if x[1]<0:return [-x[1]/m]*m+[x[1]]
        if x[-2]>0:return [x[-2]]+[-x[-2]/m]*m
        return [F(0)]*n
    def d2(x):
        if x[1]+x[2]<0:
            e=-x[1]-x[2];return [e/m]*m+[-e/2]*2
        if x[-3]+x[-2]>0:
            return [-v for v in reversed(d2([-v for v in reversed(x)]))]
        if n==5:
            if x[2]<0 and x[1]>-x[-1]:
                e=x[1]+x[-1];return [e/2]*2+[-e/3]*3
            if x[2]>0 and -x[-2]>x[0]:
                return [-v for v in reversed(d2([-v for v in reversed(x)]))]
        return [F(0)]*n
    if n-m==1:y=d1(x)
    elif n==4 and m==2:y=sorted([(x[i]+x[-1-i])/2 for i in range(n)],reverse=True)
    else:y=d2(x)
    return tuple(c+v for v in y)

def ky(x):
    z=0;out=[]
    for v in x:z+=v;out.append(z)
    return out

def check(a,m):
    n=len(a);L=lcm(*range(1,n+1));y=prediction(a,m)
    assert (len(set(y))==1)==flat(a,m),(a,m,y,'flat')
    yi=tuple(int(v*L) for v in y);Y=ky(yi)
    assert all(v*L==z for v,z in zip(y,yi))
    if flat(a,m) or m==1:return 1
    # Compare every feasible bipartition, including 1+(n-1).
    # For n>=5,m>=n-2 the two smallest groups in any >=3-group
    # partition have total size <=m, so repeated merging suffices.
    found=False;count=0
    for mask in range(1,1<<(n-1)):
        g=[a[i] for i in range(n) if mask>>i&1]
        h=[a[i] for i in range(n) if not (mask>>i&1)]
        if not (flat(g,m) and flat(h,m)):continue
        z=tuple(sorted([sum(g)*L//len(g)]*len(g)+[sum(h)*L//len(h)]*len(h),reverse=True))
        assert all(u<=v for u,v in zip(Y,ky(z))),(a,m,y,z,'majorization')
        found|=z==yi;count+=1
    assert found,(a,m,y,'attainment')
    return count

def main():
    rng=Random(3312026);count=profiles=0
    for n in range(5,9):
        cases=[tuple(reversed(a)) for a in combinations_with_replacement(range(1,8),n)]
        cases += [tuple(sorted([rng.randrange(1,10000) for _ in range(n)],reverse=True)) for _ in range(500)]
        for a in cases:
            for m in (n-1,n-2):profiles+=check(a,m);count+=1
    print(f'{count} exact spectrum/cardinality cases; {profiles} feasible-profile or scalar comparisons; PASS')
if __name__=='__main__':main()
