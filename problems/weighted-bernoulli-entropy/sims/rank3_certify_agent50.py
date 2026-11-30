"""Exact rational curvature check for residual rank-three seven-variable signatures."""
from collections import Counter
import sys
S=10**10
J=12

def ceil(a,b): return -((-a)//b)
def log_unit(num,den):
    assert den<=num<=2*den
    a,b=num-den,num+den
    lo=hi=0;u,v=a,b
    for j in range(J):
        q=(2*j+1)*v
        lo+=2*S*u//q; hi+=ceil(2*S*u,q)
        u*=a*a;v*=b*b
    hi+=ceil(2*S*u*b*b,(2*J+1)*v*(b*b-a*a))
    return lo,hi
L2,U2=log_unit(2,1)
def neglog(num,den):
    assert 0<num<=den
    e=max(0,den.bit_length()-num.bit_length())
    u=num<<e
    if u<den: u*=2;e+=1
    if u>=2*den:u//=2;e-=1
    l,h=log_unit(u,den)
    return max(0,e*L2-h),e*U2-l
def der(c):
    n=len(c)-1
    return tuple((k+1)*c[k+1]-(n-k)*c[k] for k in range(n))

def enc(c,lo,hi):
    return (sum(x*(a if x>=0 else b) for x,a,b in zip(c,lo,hi)),
            sum(x*(b if x>=0 else a) for x,a,b in zip(c,lo,hi)))

def certify(filename):
    n=7;sigs=[];fibers={};data=[]
    for line in open(filename):
        v=list(map(int,line.split()));assert len(v)==1+v[0]*(n+1)
        row=[]
        for i in range(1,len(v),n+1):
            c=tuple(v[i:i+n+1]);assert any(c)
            if c not in fibers:
                fibers[c]=len(data);d=der(c);data.append((c,d,der(d)))
            row.append(fibers[c])
        sigs.append(tuple(Counter(row).items()))
    assert len(sigs)==36
    print('n',n,'signatures',len(sigs),'distinct fibers',len(data),flush=True)
    # p<=1/2048: p log(1/p)<=8/2048 by monotonicity and log 2048<8.
    # The endpoint inequality is strict since 4*n*(n-1)*8 < 2048-(n-2).
    assert 4*n*(n-1)*8<2048-(n-2)
    stack=[(1,1024,2048)];passed=0;maxdepth=0
    while stack:
        a,b,D=stack.pop();dl=[];dh=[]
        for k in (n,n-1,n-2):
            dl.append([a**i*(D-b)**(k-i) for i in range(k+1)])
            dh.append([b**i*(D-a)**(k-i) for i in range(k+1)])
        upper=[]
        for c,d,dd in data:
            ql,qh=enc(c,dl[0],dh[0]);qh=min(qh,D**n)
            assert ql>0
            d0,d1=enc(d,dl[1],dh[1]);dm=min(abs(d0),abs(d1)) if d0*d1>0 else 0
            _,t=enc(dd,dl[2],dh[2]);l,h=neglog(ql,D**n) if t>=0 else neglog(qh,D**n)
            upper.append(t*(h if t>=0 else l)-(S*dm*dm)//qh)
        worst=max(sum(upper[i]*m for i,m in sig) for sig in sigs)
        if worst<0:
            passed+=1;maxdepth=max(maxdepth,D.bit_length());continue
        assert D<2**28,('failed',n,a,b,D,worst)
        stack.append((a+b,2*b,2*D));stack.append((2*a,a+b,2*D))
    print('PASS intervals',passed,'max denominator bit length',maxdepth,flush=True)
if __name__=='__main__':certify(sys.argv[1])
