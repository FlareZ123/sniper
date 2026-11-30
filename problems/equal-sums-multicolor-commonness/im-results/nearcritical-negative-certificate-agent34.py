"""Exact negative envelope and interval certificate through t=87/22.
Python 3 + NumPy. Integer generation and rational interval verification.
"""
import numpy as np
from fractions import Fraction as Q

def gen(q=22,N=2**20,scale=10**8,iters=160):
    a=q;b=4*q-1;k,rem=divmod(N*a,b)
    w0=b*b*(b-rem);w1=b*b*rem
    i=np.arange(N,dtype=np.int64);j=(i*a)//b
    alpha=np.minimum(a,b*(j+1)-a*i)
    w2=4*a*b*alpha;w3=4*a*b*(a-alpha)
    assert j.max()+1<N
    starts=np.flatnonzero(np.r_[True,j[1:]!=j[:-1]])
    assert np.array_equal(j[starts],np.arange(len(starts)))
    assert np.max(np.diff(np.r_[starts,N])) <= (b+a-1)//a
    row_bound=2*(2*b**3+(((b+a-1)//a)+3)*4*a*a*b)*(scale+2)
    assert row_bound*2<2**63-1
    A=np.full(N,scale,dtype=np.int64)
    target=2*(a**3+b**3)
    for it in range(1,iters+1):
        z=np.zeros(N,dtype=np.int64)
        z[k:]+=w0*A[:-k];z[:-k]+=w0*A[k:]
        if w1:z[k+1:]+=w1*A[:-(k+1)];z[:-(k+1)]+=w1*A[k+1:]
        z+=w2*A[j]+w3*A[j+1]
        z[:len(starts)]+=np.add.reduceat(w2*A,starts)
        z[1:len(starts)+1]+=np.add.reduceat(w3*A,starts)
        z=z+z[::-1]
        if it==iters:
            num=sum(int(u)*int(v) for u,v in zip(A,z))
            den=2*sum(int(u)**2 for u in A)
            E=Q(target*den-num,den*a**3)
            assert A.min()>0 and np.array_equal(A,A[::-1])
            return A,E
        divisor=(int(z.max())+scale-1)//scale
        A=(z+divisor//2)//divisor
        assert A.max()<=scale+2 and A.min()>0

def certify_interval(A,lo=Q('3.9545'),hi=Q(87,22)):
    A=(A+500)//1000
    N=len(A);assert np.array_equal(A,A[::-1]);assert A.min()>0
    M=int(A.max());x=np.r_[A,np.int64(0)];d=x[:-1]-x[1:]
    j=np.arange(1,N+1,dtype=np.int64)
    prefix=np.r_[np.int64(0),np.cumsum(x,dtype=np.int64)]
    tv=int(np.abs(d).sum())
    assert tv*N*M<2**63-1 and N*M*M<2**63-1
    Y=int(np.dot(A,A))
    def z(t):
        assert N*t.numerator<2**63-1
        return np.minimum(N,(j*t.numerator)//t.denominator)
    def C(t):
        zz=z(t)
        c0=int(np.dot(d,prefix[zz]-zz*x[zz]))
        c1=int(np.dot(d*j,x[zz]))
        return c0+t*c1
    def c1bounds(l,r):
        ll=z(l);rr=z(r);assert np.all(ll<=rr)
        mn=x[ll].copy();mx=mn.copy()
        for k in range(1,int(np.max(rr-ll))+1):
            v=x[np.minimum(ll+k,rr)]
            mn=np.minimum(mn,v);mx=np.maximum(mx,v)
        return (int(np.dot(d*j,np.where(d>=0,mn,mx))),
                int(np.dot(d*j,np.where(d>=0,mx,mn))))
    ks=range(N*hi.denominator//hi.numerator,N*lo.denominator//lo.numerator+2)
    Z={k:int(np.dot(A[k:],A[:-k])) for k in ks}
    def R(t):
        k=N*t.denominator//t.numerator
        return (k+1)*Z[k]-k*Z[k+1]+Q(N,t)*(Z[k+1]-Z[k])
    cache={};leaves=[]
    def get(t):
        if t not in cache:
            c,r=C(t),R(t)
            cache[t]=(c,r,2*(1+t**3)*Y-2*t**3*r-8*t*c)
        return cache[t]
    def recurse(l,r,depth=0):
        assert depth<25
        cl,rl,el=get(l);cr,rr,er=get(r);assert el<0 and er<0
        cmin,cmax=c1bounds(l,r)
        cuts=[l,r]+[Q(N,k) for k in Z if l<Q(N,k)<r]
        rlo=min(R(t) for t in cuts);rhi=max(R(t) for t in cuts)
        kmin=N*r.denominator//r.numerator;kmax=N*l.denominator//l.numerator
        r1=[Z[k+1]-Z[k] for k in range(kmin,kmax+1)]
        clo=max(cl+min(0,cmin)*(r-l),cr-max(0,cmax)*(r-l))
        chi=min(cl+max(0,cmax)*(r-l),cr-min(0,cmin)*(r-l))
        du=6*r*r*(Y-rlo)+max(2*N*t*v for t in (l,r) for v in r1)-8*clo+max(-8*t*cmin for t in (l,r))
        dl=6*l*l*(Y-rhi)+min(2*N*t*v for t in (l,r) for v in r1)-8*chi+min(-8*t*cmax for t in (l,r))
        ub=min(el+max(0,du)*(r-l),er+max(0,-dl)*(r-l))
        if ub<0:leaves.append((l,r,ub));return
        mid=(l+r)/2
        recurse(l,mid,depth+1);recurse(mid,r,depth+1)
    recurse(lo,hi)
    return len(leaves),max(x[2] for x in leaves),Y

if __name__=='__main__':
    A,E=gen()
    assert E==Q(-17987641787552176829,2801953989831302301138506)
    result=certify_interval(A)
    assert result==(3,Q(-303451968513337819569850717,8421503200000000),6315448534852086)
    print('PASS 87/22 envelope:',E)
    print('PASS interval:',result)
