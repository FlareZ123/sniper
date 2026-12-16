"""Exact finite checks and base-certificate arithmetic for the cutoff theorem."""
from pareto_max_three_leaf_agent24 import mul, add, neg, shift, U, drev, srev, dominates
from math import comb

def lengths(s):
    a=s//3; b=(s-a)//2
    return a,b,s-a-b

def frev(c,a,b,d):
    A,B,D=U(a-1),U(b-1),U(d-1)
    H=list(range(2,c))+[1]
    return mul(H,add(shift(mul(mul(A,B),D),1),mul(A,B),mul(A,D),mul(B,D)))

def vectors(n):
    z={}
    for c in range(3,n-2):
        a,b,d=lengths(n-c)
        z[c,'F']=tuple([0,0]+frev(c,a,b,d))
        z[c,'D']=tuple([0]+drev(c,b,d,a))
        for k,m in enumerate(sorted(set((a,b,d)))):
            v=[a,b,d]; v.remove(m)
            z[c,'S'+str(k)]=tuple(srev(c,v[0],m,v[1]))
    return z

def maximal(z):
    found=[]
    for p in sorted(set(z.values()),key=sum,reverse=True):
        if not any(dominates(q,p) for q in found):found.append(p)
    return set(found)

def expected(n,z):
    if n<10:
        names={6:[(3,'F'),(3,'D'),(3,'S0')],
               7:[(4,'F'),(4,'D'),(3,'S0'),(4,'S0')],
               8:[(5,'F'),(5,'D'),(3,'S0'),(5,'S0')],
               9:[(5,'F'),(6,'F'),(6,'D'),(3,'S0'),(5,'S0'),(6,'S0')]}[n]
    else:
        cuts={'F':(n+9)//4,'D':(n+10)//4,'S0':(n+13)//4,'S1':(n+16)//4}
        names=[(3,'S0')]+[(c,k) for c,k in z if c>=cuts[k]]
    return {z[k] for k in names}

def coeff(j,h,ls):
    """[x^j] (1-x)^(-h) product U_l, exact truncated binomials."""
    if h+len(ls)==0:return int(j==0)
    z=0; m=h+len(ls)-1
    for mask in range(1<<len(ls)):
        t=j-sum(l+1 for i,l in enumerate(ls) if mask>>i&1)
        if t>=0:z+=(-1)**mask.bit_count()*comb(t+m,m)
    return z

def fi(j,ls):
    a,b,d=ls
    return coeff(j,2,ls)+coeff(j,1,ls)-sum(coeff(j,2,(l,))+coeff(j,1,(l,)) for l in ls)+2*(j+2)

def di(j,ls):
    a,b,d=ls
    return coeff(j,2,ls)-coeff(j,2,(a,))+coeff(j,1,(b,d))-1-int(j<=b)-int(j<=d)+2*int(j==0)

def si_upper(j,ls):
    a,b,d=ls
    return coeff(j,2,ls)-coeff(j,1,ls)+coeff(j,1,(a,b))+coeff(j,1,(b,d))+coeff(j,1,(a,))+coeff(j,1,(d,))-2

def diff(kind,q,r,j=None,mid=0):
    ls=lengths(3*q+r); a,b,d=ls
    if kind=='FD':
        if j is None:j=d+1
        return fi(j,ls)-di(j,lengths(3*q+r-1))
    t=list(lengths(3*q+r-(2 if kind=='FS' else 1)))
    m=min(t) if mid==0 else max(t);t.remove(m)
    if kind=='FS':
        if j is None:j=d+1
        return fi(j,ls)-si_upper(j,(t[0],m,t[1]))
    if j is None:j=q+1
    return di(j,ls)-si_upper(j,(t[0],m,t[1]))

def newton(xs):
    z=[]
    while xs:
        z.append(xs[0]);xs=[b-a for a,b in zip(xs,xs[1:])]
    return tuple(z)

if __name__=='__main__':
    table={}
    for k in ('FD','FS','DS'):
        bad=[]
        for r in range(3):
            for m in ([0] if k=='FD' else [0,1]):
                z=newton([diff(k,q,r,mid=m) for q in range(5,10)])
                assert z[0]>0 and min(z)>=0 and z[-1]==0
                table[k,r,m]=z[:4]
        for q in range(1,5):
            for r in range(3):
                s=3*q+r
                if s<(5 if k=='FS' else 4):continue
                j0=max(lengths(s))+1 if k[0]=='F' else q+1
                for m in ([0] if k=='FD' else [0,1]):
                    for j in range(j0,s+2):
                        if diff(k,q,r,j,m)<=0:
                            c=j+(1 if k[0]=='F' else 2)
                            bad.append((s+c,c))
                    assert diff(k,q,r,s+2,m)>diff(k,q,r,s+1,m)
        assert all(n<=18 for n,c in bad)
        print(k,'exceptional upper-bound pairs',sorted(set(bad)),flush=True)
    print('Newton certificate',table,flush=True)
    for n in range(6,101):
        z=vectors(n); actual=maximal(z); target=expected(n,z)
        assert actual==target,(n,len(actual),len(target))
        if n>=10:
            q,r=divmod(n,4)
            assert len(actual)==11*q-([16,13,10,8][r]),(n,len(actual))
    print('exact frontier checks n=6..100 PASS',flush=True)
