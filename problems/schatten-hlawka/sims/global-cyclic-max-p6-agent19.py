from fractions import Fraction as F
Q=10**30
def iroot(n,k):
    lo,hi=0,1
    while hi**k<=n: hi*=2
    while lo+1<hi:
        m=(lo+hi)//2
        if m**k<=n: lo=m
        else: hi=m
    return lo
def nthroot_interval(x,k):
    assert x>=0
    if x==0:return (F(0),F(0))
    n=iroot((x.numerator*Q**k)//x.denominator,k)
    return F(n,Q),F(n+1,Q)
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[1],-x[0])
def sub(x,y):return add(x,neg(y))
def mul(x,y):
    z=[a*b for a in x for b in y]
    return min(z),max(z)
def div(x,y):
    assert y[0]>0 or y[1]<0
    return mul(x,(1/y[1],1/y[0]))
def powi(x,n):
    if n==0:return (F(1),F(1))
    if n%2==0 and x[0]<0<x[1]:return (F(0),max(abs(x[0]),abs(x[1]))**n)
    z=[x[0]**n,x[1]**n]
    return min(z),max(z)
def G_interval(lo,hi):
    t=(lo,hi); one=(F(1),F(1)); two=(F(2),F(2)); three=(F(3),F(3)); six=(F(6),F(6))
    t6=powi(t,6); om=sub(one,t); om6=powi(om,6)
    abase=add(t6,two)
    a=(nthroot_interval(abase[0],6)[0],nthroot_interval(abase[1],6)[1])
    bbase=add(mul(two,om6),(F(64),F(64)))
    b=(nthroot_interval(bbase[0],6)[0],nthroot_interval(bbase[1],6)[1])
    c=nthroot_interval(F(3),6)
    ap=div(powi(t,5),powi(a,5))
    bp=neg(div(mul(two,powi(om,5)),powi(b,5)))
    N=sub(mul(three,a),mul(c,sub(two,t)))
    D=sub(mul(six,a),mul(three,b))
    Np=add(mul(three,ap),c)
    Dp=sub(mul(six,ap),mul(three,bp))
    return sub(mul(Np,D),mul(N,Dp)),D
def prove(lo,hi,sign,maxdepth=90):
    stack=[(lo,hi,0)]; nodes=0; maxd=0
    while stack:
        l,h,d=stack.pop();nodes+=1;maxd=max(maxd,d)
        g,D=G_interval(l,h)
        ok=(g[0]>0 if sign>0 else g[1]<0)
        if ok and D[0]>0: continue
        if d>=maxdepth: raise RuntimeError((l,h,d,g,D))
        m=(l+h)/2
        stack.append((m,h,d+1));stack.append((l,m,d+1))
    return nodes,maxd
if __name__=='__main__':
    lo=F(7319367597313100135,10**19); hi=F(7319367597313100137,10**19)
    left=prove(F(0),lo,+1); right=prove(hi,F(1),-1)
    g0,d0=G_interval(lo,lo); g1,d1=G_interval(hi,hi); _,db=G_interval(lo,hi)
    assert d0[0]>0 and d1[0]>0 and db[0]>0 and g0[0]>0 and g1[1]<0
    print('PASS: G>0 on [0,t_lo], G<0 on [t_hi,1], D>0 throughout')
    print('left cells/depth:',left[0],left[1])
    print('right cells/depth:',right[0],right[1])
    print('G(t_lo) lower >',float(g0[0]))
    print('G(t_hi) upper <',float(g1[1]))
