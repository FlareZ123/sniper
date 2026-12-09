"""Exact middle-size all-direction audit; integer subset DP and cyclotomic coefficients."""
from math import comb

def expected_endpoint(p,E,s,t):
    a=p**s
    if t%a:return 0
    X=t//a
    return -sum(p**(2*i-1)*comb(2*p**(E-i)-2,p**(E-i)-1)*(p-1-2*(X//p**(i-s-1)%p)) for i in range(s+1,E+1))

def group_dp(n,a,k):
    F=[[0]*n for _ in range(k+1)];F[0][0]=1
    j=0
    for y in range(n):
        if y in (0,a):continue
        j+=1
        for l in range(min(j,k),0,-1):
            prev=F[l-1];row=F[l]
            for x,v in enumerate(prev):
                if v:row[(x+y)%n]+=v
    return F

def rep(F,n,k,x,y):
    return sum((-1)**(j-1)*F[k-j][(x-j*y)%n] for j in range(1,k+1))

def audit(p,E,s):
    m=p**E;n=2*m;a=p**s;k=m-1
    F=group_dp(n,a,k);pos=[];outside=0;ep=0
    for x in range(n):
        r0=rep(F,n,k,x,m);r1=rep(F,n,k,x,m+a)
        assert 2*m*(r0-r1)==expected_endpoint(p,E,s,x%m),(p,E,s,x)
        ep+=1
        if x%a:
            outside+=1
            assert any(rep(F,n,k,x,u)!=rep(F,n,k,x,u+m) for u in range(1,m) if u!=a),(p,E,s,x)
        if r0 and r0==r1 and all(rep(F,n,k,x,y)==r0 for y in range(1,n) if y!=a):pos.append(x)
    center=(m-a)//2
    assert pos==[center,center+m],(p,E,s,pos)
    return ep,outside,len(pos)

def coeff_check(p,E,s):
    m=p**E;a=p**s;q=m//a;g=m//p;cnt=0
    for t in range(1,m):
        if t%p==0:continue
        r0=(-t)%a;c=(-t-r0)//a
        coeffs=[]
        for j in range(p):
            u=1+j*g;ui=pow(u,-1,m)
            direct=sum((-1)**i for i in range(q) if ((a*i-t)*ui%m)%2)
            C=(c+j*t*(q//p))%q
            expected=(1-(-1)**(r0+C)*(q-2*C))//2
            assert direct==expected
            coeffs.append(direct);cnt+=1
        assert len(set(coeffs))>1
    return cnt

if __name__=='__main__':
    tot=[0,0,0];cs=0
    for p,E in [(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(5,3),(7,1),(7,2),(11,1),(11,2)]:
        if p**E<5:continue
        for s in range(E):
            ret=audit(p,E,s);tot=[x+y for x,y in zip(tot,ret)]
            if s:cs+=coeff_check(p,E,s)
            print('PASS',p,E,s,ret,flush=True)
    print('TOTAL endpoint profiles, outside signed witnesses, positives',tot,'primitive coefficient checks',cs)
