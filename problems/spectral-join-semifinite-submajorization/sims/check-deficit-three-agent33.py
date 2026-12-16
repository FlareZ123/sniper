from math import gcd
from functools import reduce,lru_cache
from itertools import combinations_with_replacement
from fractions import Fraction as F
from random import Random
from math import lcm

def norm(r):
    g=reduce(gcd,r);return tuple(v//g for v in r) if g else tuple(r)
def elim(rows,i):
    p=[r for r in rows if r[i]>0];n=[r for r in rows if r[i]<0];z=[r[:i]+r[i+1:] for r in rows if r[i]==0]
    return {norm(r) for r in z+[tuple(a[j]*(-b[i])+b[j]*a[i] for j in range(len(a)) if j!=i) for a in p for b in n] if any(r)}
@lru_cache(None)
def constraints(n):
    # Variables mu_1,...,mu_6, x_1,...,x_(n-1), x_n=-sum.
    N=n+5
    def row(mu=(),x=()):
        r=[0]*N
        for i,k in mu:r[i]+=k
        for i,k in x:
            if i==n-1:
                for j in range(6,N):r[j]-=k
            else:r[6+i]+=k
        return tuple(r)
    rows=set()
    for i in range(6):
        rows.add(row(((i,1),),((i,-1),)))
        rows.add(row(((i,-1),),((i+n-6,1),)))
    for i in range(5):rows.add(row(((i,-1),(i+1,1))))
    rows.add(row(tuple((i,1) for i in range(6))))
    rows.add(row(tuple((i,-1) for i in range(6))))
    rows.add(row(((1,-1),(2,-1),(3,-1))))
    rows.add(row(((2,1),(3,1),(4,1))))
    for q in range(6,0,-1):
        i=min(range(q),key=lambda j:sum(r[j]>0 for r in rows)*sum(r[j]<0 for r in rows))
        rows=elim(rows,i)
    return rows

@lru_cache(None)
def gap_constraints(n):
    out={norm(tuple((n-j)*sum(r)-n*sum(r[j:]) for j in range(1,n))) for r in constraints(n)}
    return sorted(r for r in out if max(r)>0)

def flat(a,m):
    n=len(a)
    if n<=m:return True
    d=n-m;s=sum(a);x=[n*v-s for v in a]
    if d==1:return x[1]>=0>=x[-2]
    if d==2:
        if x[2]>=0>=x[-3]:return True
        if n<4:return False
        ls=max(0,x[n-4],-x[3]);us=min(x[0],-x[-1])
        lt=max(0,x[n-3],-x[2]);ut=min(x[1],-x[-2])
        return lt<=ut and max(ls,lt)<=us
    assert d==3 and n>=6
    if x[3]>=0>=x[-4]:return True
    if x[2]>=0>=x[-3]:
        ls=max(0,x[n-5],-x[4]);us=min(x[0],-x[-1])
        lt=max(0,x[n-4],-x[3]);ut=min(x[1],-x[-2])
        if lt<=ut and max(ls,lt)<=us:return True
    g=[x[i]-x[i+1] for i in range(n-1)]
    return all(sum(v*w for v,w in zip(r,g))<=0 for r in gap_constraints(n))

def prediction(a,m):
    n=len(a);c=F(sum(a),n);x=[F(v)-c for v in a]
    assert n-m==3 and n>=6
    def law(x):
        e=-sum(x[1:4])
        if e>0:return [e/m]*m+[-e/3]*3
        if sum(x[-4:-1])>0:return [-v for v in reversed(law([-v for v in reversed(x)]))]
        if n==7:
            e=x[1]+x[-2]+x[-1]
            if e>0:return [e/3]*3+[-e/4]*4
            if x[0]+x[1]+x[-2]<0:return [-v for v in reversed(law([-v for v in reversed(x)]))]
        return [F(0)]*n
    return tuple(c+v for v in law(x))

def ky(x):
    s=0;z=[]
    for v in x:s+=v;z.append(s)
    return z

def partitions(a):
    if not a:yield [];return
    for p in partitions(a[1:]):
        yield [[a[0]]]+p
        for i in range(len(p)):yield p[:i]+[[a[0]]+p[i]]+p[i+1:]

def check(a,m):
    n=len(a);y=prediction(a,m);isflat=flat(a,m)
    assert (len(set(y))==1)==isflat,(a,m,y,isflat,'flat')
    if isflat:return 1
    L=lcm(*range(1,n+1));yi=tuple(int(v*L) for v in y);Y=ky(yi)
    assert all(v*L==z for v,z in zip(y,yi))
    found=False;count=0
    if n==6:
        ps=(p for p in partitions(list(a)) if len(p)>=2)
    else:
        ps=([ [a[i] for i in range(n) if mask>>i&1], [a[i] for i in range(n) if not mask>>i&1] ] for mask in range(1,1<<(n-1)))
    for p in ps:
        if not all(flat(g,m) for g in p):continue
        z=tuple(sorted([sum(g)*L//len(g) for g in p for _ in g],reverse=True))
        assert all(u<=v for u,v in zip(Y,ky(z))),(a,m,y,z,'majorization')
        found|=z==yi;count+=1
    assert found,(a,m,y,'attainment')
    return count

def main():
    rng=Random(3312027);count=profiles=exceptional=0
    for n in range(6,11):
        cases=[tuple(reversed(a)) for a in combinations_with_replacement(range(1,6),n)]
        cases += [tuple(sorted([rng.randrange(1,10000) for _ in range(n)],reverse=True)) for _ in range(300)]
        for a in cases:
            profiles+=check(a,n-3);count+=1
            x=[n*v-sum(a) for v in a]
            if n==7 and (x[1]+x[-2]+x[-1]>0 or x[0]+x[1]+x[-2]<0):exceptional+=1
        print(n,len(cases),'PASS',flush=True)
    print(count,'exact cases;',profiles,'feasible-profile/scalar comparisons;',exceptional,'seven-dimensional exception cases')
if __name__=='__main__':main()
