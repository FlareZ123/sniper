#!/usr/bin/env python3
"""Exact scalar covering certificates; no graph enumeration."""
import math,sys
MAX_M=1176
MAX_P=5*MAX_M+8
P3=[3**i for i in range(MAX_P+1)]
P4=[4**i for i in range(MAX_P+1)]
P5=[5**i for i in range(MAX_P+1)]
P7=[7**i for i in range(MAX_P+1)]
P8=[8**i for i in range(MAX_P+1)]

def mm(m):
    if m<=1:return 1
    q,r=divmod(m,3)
    return P3[q] if r==0 else 4*P3[q-1] if r==1 else 2*P3[q]

def prod_bound(m,l):
    if l==0:return 1
    a,s=divmod(m,l)
    return a**(l-s)*(a+1)**s

def ceildiv(x,y):return (x+y-1)//y

def reciprocal(m,l):
    # p1=4^-l*(8/7)^d, p2=3^(-l-u), d=4l-m+u.
    # Minimize alpha p1+(1-alpha)p2 over integer u>=max(0,m-4l).
    # Finite difference nonnegative iff 99 p1 >= 56 p2.
    u0=max(0,m-4*l)
    def nondecreasing(u):
        d=4*l-m+u
        return 99*P8[d]*P3[l+u]>=56*P4[l]*P7[d]
    # Float estimate ONLY selects starting point for exact check.
    u=max(u0,math.ceil((math.log(56/99)+l*math.log(4/3)-(4*l-m)*math.log(8/7))/math.log(24/7)))
    while not nondecreasing(u):u+=1
    while u>u0 and nondecreasing(u-1):u-=1
    assert nondecreasing(u) and (u==u0 or not nondecreasing(u-1))
    d=4*l-m+u
    a=P8[d];b=P4[l]*P7[d];c=P3[l+u]
    mix=ceildiv(37*b*c,33*a*c+4*b)
    d0=4*l-m+u0
    local=ceildiv(P4[l]*P7[d0],P8[d0])
    return min(mix,local)

def alter(I,C):
    if I<=C:return I
    # e>163/60 from Taylor through degree five; all bounds rigorous.
    a=max(0,round((math.log(I)-math.log(C))/math.log(163/60)))
    return min(I,*(j*C+ceildiv(I*60**j,163**j) for j in range(max(0,a-1),a+2)))

def row(m, M=None):
    M=mm(m) if M is None else M
    B=[1];I=1
    for l in range(1,m+1):
        I=I*(m-l+1)//l
        b=min(I,M)
        if l<=4 or m<=4*l:b=min(b,prod_bound(m,l))
        if b>1:
            C=reciprocal(m,l)
            if C<b:b=min(b,alter(I,C))
        B.append(b)
    return B,M

def density_num_den(h,q=3):
    if h==0:return 1,1
    a,b=q, (q-1)*q**h
    c,d=1,q*h+1
    return (a,b) if a*d<=b*c else (c,d)

def pass_row(m,k,B,M,q=3, extra_num=1,extra_den=1):
    s=m-4*k
    qnum=P5[s]*P4[max(0,k-s)]*extra_num
    qden=P4[max(0,s-k)]*extra_den
    common=(56 if q==3 else 945)*q**(m-k+1)
    total=0;lim=qnum*common;L0=max(0,k)
    if k>=0 and (q*B[k]+M)*qden < (q+1)*qnum:return True
    for L in range(L0,m+1):
        a,b=density_num_den(L-k,q)
        assert common%b==0,(q,L-k,b)
        d=a*(common//b)
        if (total+M*d)*qden < lim:return True
        total+=B[L]*d
        if total*qden>=lim:return False
    return total*qden<lim

def constants():
    from fractions import Fraction as F
    eta=F(99,100)
    assert 8**37*1178**37*3**1177<4**1177
    assert 1179**37*3<1178**37*4
    D=F(4,3)*F(7,8)**4
    assert F(3,4)<D<1 and D**33<F(81,100)**37
    assert F(7,8)**33*3**4<1
    assert F(3,4)*F(1875,1024)>1
    # 1/sqrt(2)<71/100; rational comparisons imply exact inequalities.
    c=F(71,100)
    assert c*c>F(1,2)
    assert F(1,2)/eta**4+(c/2)/eta**7<1
    assert F(1,2)/eta**6+F(1,4)/eta**12<1
    assert c/eta+F(1,4)/eta**10<1
    assert 25<32*eta**10

def main():
    constants()
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 1
    hi=int(sys.argv[2]) if len(sys.argv)>2 else MAX_M
    assert 1<=lo<=hi<=MAX_M
    residual=[];allpairs=0
    for m in range(lo,hi+1):
        B,M=row(m)
        for k in range((-m)//4,(m-1)//4+1):
            allpairs+=1
            if not pass_row(m,k,B,M):residual.append((m,k))
        if m%100==0:print(m,allpairs,len(residual),residual[-1] if residual else None,flush=True)
    print('all pairs',allpairs,'residual',len(residual),'max m',max((m for m,k in residual),default=0))
    if len(sys.argv)>3:
        with open(sys.argv[3],'w') as f:f.writelines(f'{m} {k}\n' for m,k in residual)
    if lo==1 and hi==MAX_M:
        assert allpairs==346920 and len(residual)==4394 and max(m for m,k in residual)==785
        print('PASS: exact weighted core reduction')

if __name__=='__main__':main()
