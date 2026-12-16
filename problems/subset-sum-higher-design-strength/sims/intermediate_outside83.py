"""All-direction outside-target lifting diagnostics and exact finite margins."""
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def leading(p,g,h,off):
    r=2*h-1;N=2*g-3
    c0=(p-1)*(p+2)//2;c1=(p-1)*(p-2)//2
    if off==2:c0,c1=c1,c0
    O=p*(c0*C(N,r)-c1*C(N,r-1))
    V=p*(p-1)*C(g-2,h-1)
    return O,V

def finite_margins():
    cnt=0;rows=[]
    for p in (3,5,7,11):
        E=4
        while p**(E-1)<2048:
            g=p**(E-1);m=p*g;local=0
            for h in range(p*p,(g-1)//2+1,p*p):
                for off in (0,2):
                    k=2*p*h-off;O,V=leading(p,g,h,off)
                    l0=(k-1)//(p*p)
                    upper=4*m*C(2*g//p,l0)*min(C(k+2,3),(l0+1)*C(k+1,2))
                    assert upper+abs(V)<abs(O),(p,E,h,off)
                    cnt+=1;local+=1
            rows.append((p,E,g,local));E+=1
    assert cnt==160
    print('finite margins',cnt,rows,flush=True)

def val(p,n):
    h=0
    while n%p==0:h+=1;n//=p
    return h

def polynomial(p,q,a,K,t,r0):
    N=max(0,(K-1-r0)//(2*a)+1)
    if not N:return None
    u0=(-t*pow(r0,-1,a))%a
    P=[0]*q
    for l in range(N):
        r=r0+2*a*l;T=(t+r*u0)//a;ir=pow(r,-1,q)
        for i in range((K-r+1)%(2*q)):
            P[((i-T)*ir)%q]+=(-1)**i
    return N,P

def lifting_diagnostics():
    cases=0;coeffs=0
    for p,d,s in [(3,1,1),(3,2,1),(3,2,2),(3,3,1),(3,3,2),(5,1,1),(5,2,1),(7,1,1),(7,2,1)]:
        q=p**d;a=p**s;m=a*q
        Ks=range(2,2*m-1,2) if m<=81 else sorted(set(range(2,min(40,2*m-1),2))|set(range(2*a,2*m,2*a))|set(range(2*a-2,2*m-1,2*a)))
        for K in Ks:
            for t in (1,2,m-1):
                if t%p==0:continue
                for r0 in range(1,2*a,2):
                    if r0%p==0:continue
                    result=polynomial(p,q,a,K,t,r0)
                    if result is None:continue
                    N,P=result
                    if N%q==0:continue
                    h=val(p,N);power=p**h
                    c=sum(v*C(e,power) for e,v in enumerate(P))%p
                    expected=(N//power)*(1-(K+1)*pow(r0,-1,p))*pow(2,-1,p)%p
                    assert c==expected,(p,d,s,K,t,r0,N,c,expected)
                    for j in range(power):assert sum(v*C(e,j) for e,v in enumerate(P))%p==0
                    cases+=1;coeffs+=power+1
    print('lifting polynomial cases',cases,'Taylor coefficients',coeffs,flush=True)

def rawS(m,a,k,t,u):
    q=m//a;ans=0
    for r in range(1,k,2):
        rem=(t-r*u)%m
        if rem%a:continue
        i=rem//a
        if i<=k-r and (k-r-i)//q%2==0:ans+=(-1)**i
    return ans

def raw_diagnostics():
    checks=0;surv=0
    for p,E,s in [(3,3,1),(3,4,1),(3,4,2),(3,5,2),(3,5,3),(5,3,1),(5,4,2)]:
        m=p**E;g=m//p;a=p**s;q=m//a
        for v in range(s):
            for c in range(1,q):
                if c%p==0:continue
                t=p**v*c
                for k in range(4,m,2):
                    ok=all(all(rawS(m,a,k,t,u+j*g)==rawS(m,a,k,t,u) for j in range(1,p)) for u in range(g))
                    pred=k%(2*m//p**v) in (0,2*m//p**v-2)
                    assert ok==pred,(p,E,s,v,c,k,ok,pred)
                    checks+=1;surv+=ok
    print('raw top-fiber profiles',checks,'survivors',surv,flush=True)

if __name__=='__main__':
    finite_margins();lifting_diagnostics();raw_diagnostics()
