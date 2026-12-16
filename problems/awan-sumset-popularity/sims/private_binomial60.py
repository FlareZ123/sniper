"""Exact certificates for private-binomial restrictions; finite diagnostics only."""
from separated_binomial60 import *
from balanced_star60 import verify
from fractions import Fraction as F

def regroup(xs):
    C=Counter()
    for v,m in xs:C[v]+=m
    return tuple(sorted((v,m) for v,m in C.items() if m and any(v)))

def integral(a):
    from math import lcm
    a=tuple(F(x) for x in a)
    den=lcm(*(x.denominator for x in a))
    a=tuple(int(x*den) for x in a)
    g=gcd(*a)
    return tuple(x//g for x in a) if g else a

def projected(xs,a):
    a=integral(a)
    j=next(i for i,x in enumerate(a) if x)
    b=a[j]
    return regroup((tuple(b*x-v[j]*a[i] for i,x in enumerate(v) if i!=j),m) for v,m in xs)

def candidate_vectors(xs):
    A=set()
    for a in [v for v,m in xs]+[tuple(x-y for x,y in zip(p,q)) for p,a in xs for q,b in xs if a>0>b]:
        a=integral(a)
        if any(a):
            if next(x for x in a if x)<0:a=tuple(-x for x in a)
            A.add(a)
    return sorted(A)

def rref(xs):
    A=[[F(v[i]) for v,m in xs] for i in range(len(xs[0][0]))];piv=[];r=0
    for j in range(len(xs)):
        q=next((i for i in range(r,len(A)) if A[i][j]),None)
        if q is None:continue
        A[r],A[q]=A[q],A[r];u=A[r][j];A[r]=[x/u for x in A[r]]
        for i in range(len(A)):
            if i!=r and A[i][j]:
                b=A[i][j];A[i]=[x-b*y for x,y in zip(A[i],A[r])]
        piv.append(j);r+=1
        if r==len(A):break
    return A[:r],piv

def certificate(xs,n):
    if len(xs)<2:return None
    A,piv=rref(xs);r=len(piv);k=len(xs)
    for i in range(r):
        nz=[j for j in range(k) if A[i][j]]
        if len(nz)!=1:continue
        j=nz[0]
        for t in (1,2,3,5,7,11):
            ev=[sum(A[l][j2]*t**l for l in range(r) if l!=i) for j2 in range(k)]
            if any(sum(m*x**s for (_,m),x in zip(xs,ev)) for s in range(1,n+1)):
                return 'single'
    non=[j for j in range(k) if j not in piv];D=[[F(0)]*len(non) for j in range(k)]
    for t,j in enumerate(non):
        D[j][t]=F(1)
        for i,p in enumerate(piv):D[p][t]=-A[i][j]
    groups={}
    for j,d in enumerate(D):
        if not any(d):continue
        u=next(x for x in d if x);key=tuple(x/u for x in d)
        for i,ui in groups.get(key,[]):
            alpha=-ui/u
            vi,a=xs[i];vj,b=xs[j]
            s=tuple(y-alpha*x for x,y in zip(vi,vj))
            if not any(s):continue
            ys=projected(tuple(x for k,x in enumerate(xs) if k not in (i,j)),s)
            for t in (1,2,3,5,7,11):
                if sum(m*sum(x*t**l for l,x in enumerate(v))**n for v,m in ys):
                    return 'pair'
        groups.setdefault(key,[]).append((j,u))
    return None

def search(xs,n):
    c=certificate(xs,n)
    if c:return (0,c)
    if len(xs)<3 or len(xs[0][0])<3:return None
    for a in candidate_vectors(xs):
        ys=projected(xs,a)
        c=certificate(ys,n)
        if c:return (1,c)
    return None

def scan(k,num,seed):
    rng=Random(seed);formal=Random(seed+100000);stats=Counter()
    for _ in range(5000000):
        h=rng.randrange(20,250);s=sample(k,h,rng)
        if s is None:continue
        z,P=s;Fan=minimum_fan(P,0);M=len(Fan)
        if M<4:continue
        shortest=min(wt(d) for d in P.values())
        if not all(any(abs(det(u,r))>=2 for r in Fan) for u,d in P.items() if wt(d)==shortest):continue
        tt=terms(Fan,z,h)
        if len(tt)==4*M-7:continue
        stats['profiles']+=1
        E=ears(Fan,z);T,adj=triangle_graph(Fan)
        old=False;first=False
        for e in E:
            for i,j in product(e[3],e[4]):
                c,j0,imb,st=group_counter(Fan,z,h,T,adj,e,i,j)
                if (st and len(imb)==j0) or (not st and j0==1 and not imb):first=True
                if not imb and (j0==2 or j0==1 and st):old=True
                if (k-1)%2 and j0==2 and st and len(imb)<=1:old=True
        if old or first:stats['ear_covered']+=1
        elif verify(Fan,z,h,tt,formal):stats['star_covered']+=1
        else:
            stats['residual']+=1
            xs=regroup((tuple(v[2*i+b]-v[b] for i in range(1,k) for b in (0,1)),sgn) for sgn,a,v in tt)
            c=search(xs,k-1)
            if c:stats['private_'+str(c)]+=1
            else:stats['uncovered']+=1
        if stats['profiles']>=num:break
    assert stats['profiles']==num
    print(k,dict(stats),flush=True)
    return stats

def coefficient_checks():
    for n in range(5,65):
        r=[F(2*i+1-n,2) for i in range(n)]
        q2=-sum(x*x for x in r)/2
        q4=sum(x*x for x in r)**2/8-sum(x**4 for x in r)/4
        C=q2*q2*(n-2)**2/(2*n*(n-1))
        assert q2==-F(n*(n*n-1),24)
        assert q4-C==-F(n*(n-2)*(n-1)*(n+1)*(3*n+11),5760)
        for z in (F(2,3),F(-2,3),F(4),F(-4)):
            for A in (F(4),F(1,9),F(3,2)):
                f=lambda z:q4*(1-z)**3*(1-A*A/z**3)+C*z*(1-z)**2*(1-A/z**2)**2
                assert f(z)-f(A/z)==-(z*z-A)**3*(A-1)*(q4-C)/(A*z**3)
    print('Exact critical-value jet coefficient checks PASS',flush=True)

if __name__=='__main__':
    coefficient_checks()
    total=Counter()
    for k,num in ((6,500),(7,300),(8,300),(9,200)):
        total.update(scan(k,num,602000+k))
    print('TOTAL',dict(total),flush=True)
    assert total['profiles']==1300 and total['ear_covered']==831 and total['star_covered']==361
    assert total['residual']==108 and not total['uncovered']
    assert total["private_(0, 'single')"]==57 and total["private_(0, 'pair')"]==44
    assert total["private_(1, 'single')"]==4 and total["private_(1, 'pair')"]==3
