"""Final (1,1,1,3) certificate: exact integer local valuations + modular gcd.
Requires the pinned arc generator and norm determinant kernel from this directory.
"""
import sys,subprocess,tempfile,pathlib
import numpy as np
import check_diamond_norm27 as core
from check_diamond_equal27 import R,x,y,z,t,arc
from sympy.polys.rings import ring
from sympy import ZZ,GF


def local_certificate():
    F,e,k,w,j=ring('e,k,w,j',ZZ,'lex')
    prec=9
    def trunc(f):return F.from_dict({m:c for m,c in f.items() if m[0]<prec})
    def mul(a,b):return trunc(a*b)
    def powt(a,n):
        ret=F.one
        for _ in range(n):ret=mul(ret,a)
        return ret
    # D(W,1,1;1)=0, D symmetric in the neighbor distances,
    # and its derivative in the second neighbor at W=5 is nonzero.
    D=arc(x,y,z,1,3)
    assert max(map(sum,D.monoms()))==14
    assert D==R.from_dict({(i,l,j0,m):c for (i,j0,l,m),c in D.items()})
    assert sum((c*w**i for (i,j0,l,m),c in D.items()),F.zero)==0
    assert sum(c*l*5**i for (i,j0,l,m),c in D.items())==-193536000
    X=F.one;Z=1+2*e+k*e*e;H=1+e;W=w
    B=arc(x,y,z,1,1).exquo((y-1)**2*(z-1)**2)
    assert max(map(sum,B.monoms()))==4
    f=F.zero
    for (a,b,c,d),coef in B.items():
        f+=coef*j**a*Z**b*H**(4-a-b-c)
    # B(Y)=16Y^4-32Y^3+...; Newton polygon: valuations 2,1,1,0.
    for i,order,leading in [(0,4,3),(1,2,72),(2,2,None),(3,0,-32),(4,0,16)]:
        v=F.from_dict({m:c for m,c in f.items() if m[3]==i})
        assert min(m[0] for m in v.monoms())==order
        if leading is not None:
            assert F.from_dict({m:c for m,c in v.items() if m[0]==order})==leading*e**order*j**i
    for s,targetA,targetDiff in [(1,4,5),(2,8,8)]:
        Y=e**s*j
        r=2*(X+Z)*H-H*H-(X-Z)**2;u=X+Z+H-2*Y;v=X+Z+H-2*W
        L=12*r-4*u*v;K=12*r*(u-v)**2
        def qm(a,b):
            c,d=a;f,g=b
            return (trunc(mul(c,f)-mul(K,mul(d,g))),trunc(mul(c,g)+mul(d,f)+mul(L,mul(d,g))))
        qp=[(F.one,F.zero)]
        for _ in range(4):qp.append(qm(qp[-1],(F.zero,F.one)))
        def an(C):
            a,b=F.zero,F.zero
            f=arc(x,y,z,t,1);d=max(sum(m[:3]) for m in f.monoms())
            assert (d,f.degree(t))==(8,4)
            for (i,j0,l,m),v in f.items():
                q=F.ground_new(v)
                for base,n in [(C,i),(Y,j0),(W,l),(H,d-i-j0-l),(4*r,4-m)]:q=mul(q,powt(base,n))
                a+=mul(q,qp[m][0]);b+=mul(q,qp[m][1])
            return trunc(a),trunc(b)
        def norm(a,b):return trunc(mul(a,a)+mul(L,mul(a,b))+mul(K,mul(b,b)))
        a,b=an(X);c,d=an(Z)
        for name,N,target in [('A',norm(a,b),targetA),('A-C',norm(a-c,b-d),targetDiff)]:
            assert all(i[0]>=target for i in N.monoms())
            assert any(i[0]==target for i in N.monoms())
            print('integer valuation',s,name,target,'PASS',flush=True)
    print('D derivative and B Newton polygon PASS',flush=True)


def modular_certificate():
    p=65537
    F,W,Y,Z=ring('y,z,h',GF(p),'lex') # W=actual y, Y=actual z, Z=actual h
    X=F.one;h=Z;w=2*X+3*Y+5*h
    r=2*(X+Y)*h-h*h-(X-Y)**2
    u=X+Y+h-2*W;v=X+Y+h-2*w
    L=12*r-4*u*v;K=12*r*(u-v)**2
    def mul(a,b):
        c,d=a;e,f=b
        return (c*e-K*d*f,c*f+d*e+L*d*f)
    qpow=[(F.one,F.zero)]
    for _ in range(4):qpow.append(mul(qpow[-1],(F.zero,F.one)))
    def bh(k,C,U,V):
        f=arc(x,y,z,1,k)
        if k==1:f=f.exquo((y-1)**2*(z-1)**2)
        d=max(sum(m[:3]) for m in f.monoms());o=F.zero
        for (i,j,l,m),a in f.items():o+=a*C**i*U**j*V**l*h**(d-i-j-l)
        return o
    def an(C):
        f=arc(x,y,z,t,1);d=max(sum(m[:3]) for m in f.monoms());e=f.degree(t)
        a,b=F.zero,F.zero
        for (i,j,l,m),v in f.items():
            q=v*C**i*W**j*w**l*h**(d-i-j-l)*(4*r)**(e-m)
            a+=q*qpow[m][0];b+=q*qpow[m][1]
        return a,b
    def norm(a,b):
        N=a*a+L*a*b+K*b*b
        # Exactly r^4, not a prime-dependent maximal cancellation.
        for _ in range(4):N=N.exquo(r)
        return N
    B=bh(3,w,X,Y);D=bh(1,W,Y,X)
    assert B.LM==(0,14,0) and D.LM==(4,0,0)
    print('leading coefficients',int(B.LC)%p,int(D.LC)%p,flush=True)
    B=B.monic();D=D.monic()
    aa,ab=an(X);ca,cb=an(Y)
    ca,cb=(aa-ca).exquo(1-Y),(ab-cb).exquo(1-Y)
    A=norm(aa,ab).div([D,B])[1];C=norm(ca,cb).div([D,B])[1]
    assert [max(map(sum,g.monoms())) for g in (A,C)]==[24,22]
    fs=[B,D,A,C];data=['14 4 24 22']
    for g in fs:
        data.append(str(len(g)))
        data.extend(f'{j} {i} {k} {int(v)%p}' for (j,i,k),v in g.items())
    raw='\n'.join(data)+'\n'
    with tempfile.TemporaryDirectory() as td:
        exe=str(pathlib.Path(td)/'normdet')
        subprocess.run(['g++','-O3','-std=c++17',str(pathlib.Path(__file__).with_name('diamond_normdet27.cpp')),'-o',exe],check=True)
        polys=[]
        for mode in (0,1):
            out=subprocess.run([exe,'0','2048',str(mode)],input=raw,text=True,stdout=subprocess.PIPE,check=True)
            polys.append(core.poly(out.stdout.splitlines()))
    assert [len(f)-1 for f in polys]==[1344,1232]
    g=core.gcd(*polys);expected=np.array([1],np.int64)
    for _ in range(12):expected=np.convolve(expected,np.array([p-1,1],np.int64))%p
    assert np.array_equal(g,expected)
    print('determinant degrees 1344,1232; gcd (H-1)^12 PASS',flush=True)

if __name__=='__main__':
    local_certificate()
    modular_certificate()
