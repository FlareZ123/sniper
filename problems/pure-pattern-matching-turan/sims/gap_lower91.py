"""Exact pivot-composition check for the A91 central component bound.
For each near-optimal gap vector (cost <= D_S+2), test the analytic
necessary bound cost-D_S+lambda. No graph enumeration or SAT.
"""
def components(k,t,g):
    n=2*k+t; C0=k; C1=k+t+1
    p=[]; pos=1; ls=[]
    for i,a in enumerate(g):
        x=max(pos,C0); y=min(pos+a-1,C1)
        if x<=y:ls.append(y-x+1)
        pos+=a
        if i+1<k:
            if C0<=pos<=C1:p.append(pos);ls.append(1)
            pos+=1
    assert pos==n+1 and sum(ls)==t+2
    return ls,p

def lam(ls):
    # DP over boundaries: cannot select consecutive boundaries sharing
    # a singleton component. Nonsingletons have two chargeable ends.
    a,b=0,-10**9
    for i in range(len(ls)-1):
        a,b=max(a,b),1+(a if ls[i]==1 else max(a,b))
    return max(a,b)

def check(k,t,delta=2):
    M=k+t+1
    f=[sum(max(0,a-l) for l in range(1,k)) for a in range(M+1)]
    def opt(g,s):
        if g==0:return 0 if s==0 else 10**9
        q,r=divmod(s,g)
        return (g-r)*f[q]+r*f[q+1] if r else g*f[q]
    D=opt(k,M);limit=D+delta
    best=10**9;gmin=None;nchecked=0;bestp=10000;gp=None
    def go(g,s,c):
        nonlocal best,gmin,nchecked,bestp,gp
        rem=k-len(g)
        if rem==0:
            assert s==0
            nchecked+=1;ls,p=components(k,t,g);z=c-D+lam(ls)
            if z<best:best=z;gmin=(g[:],ls,p,c,lam(ls))
            # The first/last gap condition below is a sufficient boundary
            # property for gap stars; all our needed small cases have it.
            if c==D and max(g[0],g[-1])<=k and len(p)<bestp:
                bestp=len(p);gp=g[:]
            return
        for a in range(s+1):
            nc=c+f[a]
            if nc+opt(rem-1,s-a)<=limit:go(g+[a],s-a,nc)
    go([],M,0)
    return D,best,bestp,nchecked,gmin,gp

if __name__=='__main__':
    expected={(4,4):(6,1),(4,5):(8,1),(6,5):(6,3),
              (4,6):(10,2),(6,6):(8,3),(8,6):(7,3),
              (6,7):(10,3),(6,8):(12,3),(8,8):(10,3),
              (6,9):(14,3),(8,9):(12,3)}
    for (k,t),(D0,z0) in expected.items():
        D,z,p,n,g,gp=check(k,t)
        assert D==D0 and z==z0 and p==z0
        print('k=%d t=%d D=%d deficit=%d checked=%d witness=%s PASS'%
              (k,t,D,z,n,gp))
