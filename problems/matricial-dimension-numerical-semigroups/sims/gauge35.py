#!/usr/bin/env python3
'''Universal residue-field classification from exact reciprocal pair norm.
Uses independent pair35.py reconstruction, polynomial arithmetic mod C and 41113.
'''
from pathlib import Path
from math import gcd
import pair35 as p35
from hashlib import sha256

def polyfile(path):
    z=list(map(int,Path(path).read_text().split())); assert z[0]==len(z)-1; return z[1:]

def add(a,b,m):
    r=[0]*max(len(a),len(b))
    for i,x in enumerate(a):r[i]=x
    for i,x in enumerate(b):r[i]=(r[i]+x)%m
    return p35.trim(r)

def scale(a,s,m):return p35.trim([x*s%m for x in a])

def sub(a,b,m):return add(a,scale(b,-1,m),m)

def mod(a,f,m):return p35.divide(a,f,m)[1]

def mul(a,b,f,m):return mod(p35.mul(a,b),f,m) if a and b else []

def inv(a,f,m):
    r,s=f[:],mod(a,f,m);u,v=[],[1]
    while s:
        assert gcd(s[-1],m)==1,(len(s)-1,gcd(s[-1],m))
        q,t=p35.divide(r,s,m)
        r,s=s,t;u,v=v,sub(u,mul(q,v,f,m),m)
    assert len(r)==1 and gcd(r[0],m)==1,(r,m)
    z=scale(u,pow(r[0],-1,m),m);assert mul(a,z,f,m)==[1];return z

def powpoly(a,n,f,m):
    x=[1]
    while n:
        if n&1:x=mul(x,a,f,m)
        a=mul(a,a,f,m);n//=2
    return x

def reciprocal(d,m):
    # r^6 D(r+r^-1), using binomial expansions.
    from math import comb
    n=len(d)-1;out=[0]*(2*n+1)
    for j,c in enumerate(d):
        for k in range(j+1):out[n+j-2*k]=(out[n+j-2*k]+c*comb(j,k))%m
    assert out==out[::-1] and out[-1]==1;return out

def gauge(P,U,m):
    d,n=p35.unit_gcd(P,U,m);assert len(d)==7
    e=reciprocal(d,m)
    print('modulus bits',m.bit_length(),'gcd steps',n,'degree',len(e)-1,flush=True)
    R=[0,1];a=lambda n:mod([1]*n,e,m)
    A40i=inv(a(40),e,m)
    X=scale(mul(a(39),A40i,e,m),-1,m)
    assert mul(X,inv(X,e,m),e,m)==[1]
    u=mul(mul(powpoly(X,6,e,m),powpoly(R,7,e,m),e,m),mul(a(32),A40i,e,m),e,m)
    v=scale(mul(mul(powpoly(X,7,e,m),powpoly(R,7,e,m),e,m),mul(a(33),A40i,e,m),e,m),-1,m)
    W=mul(mul(powpoly(X,39,e,m),powpoly(R,39,e,m),e,m),A40i,e,m)
    print('gauge degrees',[len(a)-1 for a in [u,v,W]],flush=True)
    for name,val in [('u',u),('v',v),('W',W)]:print(name,val,flush=True)
    # Invertibility of u,W,v-u and discriminant of the ratio polynomial.
    for val in [u,W,sub(v,u,m)]:inv(val,e,m)
    der=[i*c%m for i,c in enumerate(e)][1:]
    inv(der,e,m)
    assert all(len(x)==1 for x in (u,v,W)), 'nonconstant gauge'
    if all(len(x)==1 for x in (u,v,W)):
        U0,V0,W0=[x[0] for x in [u,v,W]]
        T=[V0,U0]+[0]*5+[1,1]
        H=[(-W0)%m]+[0]*38+[1,1]
        g,n=p35.unit_gcd(T,H,m);print('common quartic',g,flush=True);assert len(g)==5
        inv([i*c%m for i,c in enumerate(g)][1:],g,m)
        assert gcd(g[0],m)==1
        print('PASS universal constant gauge',flush=True)
        return U0,V0,W0,g,d,e

def main():
    from subprocess import run
    from tempfile import TemporaryDirectory
    root=Path(__file__).resolve().parent
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'pair35'
        run(['g++','-O3','-std=c++17',str(root/'pair35.cpp'),'-o',str(exe)],check=True)
        P,U=p35.reconstruct(exe)
    m=41113*p35.C
    assert gcd(41113,p35.C)==1 and gcd(m,2*5*41)==1
    u,v,w,g,d,e=gauge(P,U,m)
    assert (u%41113,v%41113,w%41113)==(5996,23552,23408)
    assert [x%41113 for x in g]==[17182,14921,7975,14118,1]
    # Check the two factors directly, including exact agreement of the
    # monic gcd / reciprocal algebra under reduction from the composite ring.
    for mod0 in (41113,p35.C):
        u0,v0,w0,g0,d0,e0=gauge(P,U,mod0)
        assert (u%mod0,v%mod0,w%mod0)==(u0,v0,w0)
        assert all([x%mod0 for x in p]==q for p,q in ((g,g0),(d,d0),(e,e0)))
    digest=sha256(repr((m,u,v,w,g,d,e)).encode()).hexdigest()
    print('universal parameter / quartic / ratio digest:',digest)
    print('PASS: all divisor moduli, unique constant gauge identities')

if __name__=='__main__':main()
