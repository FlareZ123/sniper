"""Exact necessary coatom profiles for two Z singleton-private primes."""
from itertools import combinations
from collections import Counter

PRIMES = [3,5,7,11,13,17,19]
PAIRS = [(0,0),(0,1),(0,2),(1,0),(1,1),(2,0)]

def vp(n,p):
    n=abs(n)
    if n==0: raise ValueError('zero valuation')
    k=0
    while n%p==0:n//=p;k+=1
    return k

def pfree(n,p):return abs(n)//p**vp(n,p)

def foreign_ys(x,t,p,q):
    out=[];r=3
    while x%2==0:x//=2
    while r*r<=x:
        if x%r==0:
            if r not in (p,q) and t%r:out.append(r)
            while x%r==0:x//=r
        r+=2
    if x>2 and x not in (p,q) and t%x:out.append(x)
    return out

def res_pair(ac,x,t,p):
    a,c=ac;return tuple(sorted([x%p]*a+[t%p]*c+[0]*(2-a-c)))

def profile(p,q,x,t):
    """Backward exact enumeration with terminal digit zero."""
    K=32//q
    vv=[a*x+c*t for a,c in PAIRS]
    if len(set(vv))<6:return []
    dd=[0,0,t*t,0,x*t,x*x]
    N=1+max(vp(vv[i]-vv[j],p) for i in range(6) for j in range(i))
    out=[]
    for h in range(1,min(vp(x,p),vp(t,p))+2):
        if h>N:continue
        scale=p**(h-1)
        X,T=x//scale,t//scale
        for first in (1,2):
            resid=res_pair(PAIRS[first],X,T,p)
            allowed=[j for j in range(6) if res_pair(PAIRS[j],X,T,p)==resid]
            if not any(j>=3 for j in allowed):continue
            options=[(0,) if i<h else (first,) if i==h else tuple(allowed) for i in range(N+1)]
            def rec(i,j,dnext,seq,digs,seen_a):
                if i==0:
                    if seen_a:out.append((tuple(reversed(seq)),tuple(reversed(digs)),h))
                    return
                pp=p**(i-1)
                detmod=p**max(0,i-2)
                for old in options[i-1]:
                    diff=vv[j]-vv[old]
                    if diff%pp:continue
                    if (dd[j]-dd[old])%detmod:continue
                    d=dnext+diff//pp
                    if abs(d)>K:continue
                    if j>=3 and old<3:
                        if old==0: dist=abs(x)
                        elif old==2:dist=abs(x-t)
                        else: dist=max(0,x-max(0,t),min(0,t)-x)
                        if dist*q>32*pp:continue
                    if old>=3 and j<3:
                        if j==0:dist=abs(x)
                        elif j==2:dist=abs(x-t)
                        else:dist=max(0,x-max(0,t),min(0,t)-x)
                        if dist*q>32*pp:continue
                    rec(i-1,old,d,seq+[j],digs+[d],seen_a or j>=3)
            for last in options[N]:rec(N,last,0,[],[],False)
    return out

def enumerate_all():
    total=Counter(); survivors=[]
    for p,q in combinations(PRIMES,2):
        if p*q>64:continue
        Kp,Kq=32//q,32//p
        ts=[t for t in range(-4*Kp*Kq,4*Kp*Kq+1) if t and pfree(t,p)<=2*Kp and pfree(t,q)<=2*Kq]
        cnt=Counter()
        for t in ts:
            xp=2*Kp*p**(2*(vp(t,p)+1)-1)+2*abs(t)
            xq=2*Kq*q**(2*(vp(t,q)+1)-1)+2*abs(t)
            x_max=max(xp,xq,4*Kp*Kq+abs(t))
            for x in range(1,x_max+1):
                if x==t:continue
                ys=foreign_ys(x,t,p,q)
                if len(ys)<2:continue
                cnt['candidates']+=1
                P=profile(p,q,x,t)
                if not P:continue
                cnt['p']+=1
                Q=profile(q,p,x,t)
                if not Q:continue
                cnt['pq']+=1
                survivors.append((p,q,x,t,ys,P,Q))
        print(p,q,'t values',len(ts),dict(cnt),flush=True);total.update(cnt)
    assert total == Counter({'candidates':46636,'p':45})
    assert not survivors
    print('TOTAL',total,'survivors',len(survivors),flush=True)
    return survivors

if __name__=='__main__':
    assert foreign_ys(30,-5,5,7)==[3]
    assert foreign_ys(240,-5,5,7)==[3]
    assert foreign_ys(16*3*11*13,1,5,7)==[3,11,13]
    enumerate_all()
