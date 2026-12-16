#!/usr/bin/env python3
"""Independent two-maximal-gap degree-37 certificate for <39,40,47>.
Standard library; no numerical fitting. Also exhaust mixed-step cubes."""
from itertools import product

F=389
G=(39,40,47)
D=37

def inS(n):
    if n<0:return False
    r=n%39
    return n>=40*(r%8)+47*(r//8)

def check_apery():
    for r in range(39):
        a=40*(r%8)+47*(r//8)
        assert a%39==r and a<=390+r
        for g in G:
            r1=(r+g)%39
            assert 40*(r1%8)+47*(r1//8)<=a+g
    gaps=[n for n in range(390) if not inS(n)]
    assert len(gaps)==209 and gaps[-1]==389
    assert [n for n in gaps if all(inS(n+g) for g in G)]==[382,389]
    assert all(inS(n) for n in range(351,382))
    return gaps

def monic_remainder(n,r,m):
    d=len(r)-1;v=[1]+[0]*(d-1)
    for _ in range(n):
        t=v[-1];v=[(-t*r[0])%m]+[(v[j-1]-t*r[j])%m for j in range(1,d)]
    return v

def E(x,m):
    u,v,w,a,b,c=x;r=[w,v,u,1]
    T7=monic_remainder(7,r,m);T39=monic_remainder(39,r,m);T40=monic_remainder(40,r,m)
    return [(int(j==0)+a*T39[j]+b*T40[j])%m for j in range(3)]+[(int(j==0)+T7[j]+c*T39[j])%m for j in range(3)]

def lift2():
    x=[0,1,1,1,1,0];assert E(x,2)==[0]*6
    b=E(x,4)
    J=[]
    for i in range(6):
        y=x[:];y[i]+=2
        J.append([((z-t)%4)//2 for z,t in zip(E(y,4),b)])
    lookup={tuple(sum(delta[i]*J[i][j] for i in range(6))%2 for j in range(6)):delta for delta in product(range(2),repeat=6)}
    assert len(lookup)==64
    for k in range(1,390):
        m=1<<k;e=E(x,2*m);assert all(z%m==0 for z in e)
        delta=lookup[tuple(z//m for z in e)]
        x=[t+m*z for t,z in zip(x,delta)]
    assert E(x,1<<390)==[0]*6
    return x

def divide_monic(a,b,m):
    a=a[:];q=[0]*(len(a)-len(b)+1)
    for k in range(len(q)-1,-1,-1):
        q[k]=a[k+len(b)-1]%m
        for i,t in enumerate(b):a[k+i]=(a[k+i]-q[k]*t)%m
    assert not any(a)
    return q

def separator_F():
    m=1<<390;u,v,w,a,b,c=lift2();r=[w,v,u,1]
    P=[0]*41;P[0]=1;P[39]=a;P[40]=b
    N=[0]*40;N[0]=N[7]=1;N[39]=c
    Q=divide_monic(P,r,m);H=divide_monic(N,r,m)
    assert len(Q)==38 and len(H)<=37 and Q[-1]%2==1
    V=[]
    for j in range(390):V.append(((N[j] if j<len(N) else 0)-a*(V[j-39] if j>=39 else 0)-b*(V[j-40] if j>=40 else 0))%m)
    assert all(V[389-n]==0 for n in range(390) if inS(n)) and V[0]==1
    assert all(sum(Q[i]*V[j-i] for i in range(38))%m==(H[j] if j<len(H) else 0) for j in range(37,390))
    lc=pow(Q[-1],-1,m);f=[(lc*Q[i]*(1<<(37-i)))%m for i in range(38)]
    z=[(V[389-n]<<n)%m for n in range(37)]
    return m,f,z,389

def separator_382():
    m=3**383;d=32;f0=[3**(d-i) if i%8==0 else 0 for i in range(d+1)]
    f=[0]*5+f0  # pad to degree 37
    def v(j):return 1 if j%40==0 else -1 if j%40==32 else 0
    assert all(sum(v(j+i) for i in (0,8,16,24,32))==0 for j in range(40))
    assert all(v(382-n)==0 for n in range(383) if inS(n))
    z=[(3**n*v(382-n))%m for n in range(37)]
    return m,f,z,382

def replay(m,f,z,g):
    assert len(f)==D+1 and f[-1]==1 and len(z)==D
    for n in range(F+D+1):
        rem=monic_remainder(n,f,m)
        val=sum(a*b for a,b in zip(rem,z))%m
        if inS(n):assert val==0,(g,n,val)
        if n==g:assert val!=0
    return True

def mixed_seek(g,k):
    allowed=1|sum(1<<(g-s) for s in range(g) if inS(s))
    calls=0
    def go(bits,total,a,left):
        nonlocal calls
        calls+=1
        if not left:return []
        for x in range(a,(g-total)//left+1):
            new=bits|(bits<<x)
            if new&~allowed:continue
            y=go(new,total+x,x,left-1)
            if y is not None:return [x]+y
        return None
    return go(1,0,1,k),calls

if __name__=='__main__':
    gaps=check_apery()
    print('gaps',len(gaps),'PF 382,389')
    for mod,f,z,g in [separator_F(),separator_382()]:
        assert replay(mod,f,z,g)
        print('PASS separator',g,'degree',D,'modulus bits',mod.bit_length())
    counts=0
    for g in gaps:
        witness,calls=mixed_seek(g,32)
        assert witness is None
        counts+=calls
    assert mixed_seek(382,31)[0]==[1]*31
    assert mixed_seek(389,20)[0] is None
    assert mixed_seek(389,19)[0]==[2]*19
    print('PASS mixed-step exclusions; all-gap 32-step nodes',counts)
