#!/usr/bin/env python3
"""Independent exact projection in F_41[Y]/Phi_121(Y)."""
from math import isqrt, prod
import sys
P,N,B=41,110,20
MASK=(1<<B)-1
G=P**N-1
MODS=(38570071,5914591,18701)
C=prod(MODS)
assert 110*40**2<1<<B

def pack(a):return sum(x<<(B*i) for i,x in enumerate(a))
def mul(x,y):
    z=x*y;a=[0]*121
    for i in range(219):
        a[i%121]+=(z&MASK);z>>=B
    assert z==0
    for j in range(11):
        t=a[110+j]
        for k in range(j,110,11):a[k]=(a[k]-t)%41
    return pack(a[:110])
def power(x,n):
    r=1
    while n:
        if n&1:r=mul(r,x)
        n>>=1
        if n:x=mul(x,x)
    return r
def rat(b,r):
    if r==0:
        if b in (1,40):return None
        return (1+b)*pow(1-b,-1,41)%41
    x=b<<(B*r)
    plus=x+1;minus=((41-b)<<(B*r))+1
    return mul(plus,power(minus,G-1))
def prime(p):return p>1 and all(p%d for d in range(2,isqrt(p)+1))
def crt(rs):return sum(r*(C//m)*pow(C//m,-1,m) for r,m in zip(rs,MODS))%C

def main():
    assert pow(41,110,121)==1 and pow(41,55,121)!=1 and pow(41,22,121)!=1 and pow(41,10,121)!=1
    assert pow(20,20,41)==1 and pow(20,10,41)!=1 and pow(20,4,41)!=1 and pow(20,9,41)==2
    assert all(prime(m) and G%m==0 for m in MODS)
    rats={(a,r):rat(pow(20,a,41),r) for a in range(20) for r in (0,1,11)}
    all_logs={k:[] for k,v in rats.items() if v is not None}
    for m in MODS:
        e=G//m;gamma=None
        for a in range(41):
            v=power((1<<B)+a,e)
            if v!=1:gamma=v;break
        assert gamma is not None and power(gamma,m)==1 and gamma!=1
        step=isqrt(m)+1;tab={};v=1
        for j in range(step):tab[v]=j;v=mul(v,gamma)
        assert len(tab)==step
        back=power(gamma,(m-step%m)%m)
        for k in all_logs:
            h=power(rats[k],e);v=h
            for i in range(step+1):
                if v in tab:
                    j=(i*step+tab[v])%m
                    assert power(gamma,j)==h
                    all_logs[k].append(j);break
                v=mul(v,back)
            else:raise AssertionError((m,k))
        print('character',m,'gamma source Y+',a,'completed',file=sys.stderr,flush=True)
    logs={}
    for r0 in (0,1,11):
        r=r0;length=1 if r0==0 else (110 if r0==1 else 10)
        for j in range(length):
            for a in range(20):
                if (a,r0) in all_logs:
                    rs=[v*pow(41,j,m)%m for v,m in zip(all_logs[a,r0],MODS)]
                    logs[a,r]=crt(rs)
            r=r*41%121
        assert r==r0
    assert len(logs)==2418
    def L(t):return logs[t%20,t%121]
    cuts=[[(243,2,0)],[(484,2,0)],[(484,3,1)],[(484,3,1)],[(483,2,0)],[(242,2,0)],[(483,2,0),(484,3,1)],[(242,2,0),(484,3,1)]]
    targets=[(-L(-241)-sum(L(1089*(l-s)-m) for m,l,s in cc))%C for cc in cuts]
    vals=[L(1089-s) for s in range(1,241)]
    assert vals[119]==targets[7]
    assert all(vals[s-1]==0 for s in range(11,241,11))
    print(C);print(*targets);print(*vals)
    print('PASS all character logs and 8 targets',targets,file=sys.stderr,flush=True)
if __name__=='__main__':main()
