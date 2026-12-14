"""Exact finite m<63 checker. Fixed-point intervals, no float comparisons."""
from math import isqrt
import sys
Q=1<<48

def ceildiv(a,b):
    return (a+b-1)//b

def integral_upper(A, dlo, dhi):
    a2=A*A
    x=ceildiv(Q*a2,4*dlo)
    assert 0<=x<Q
    term=Q; eu=Q
    for j in range(1,9):
        term=ceildiv(term*x,Q*j)
        eu+=term
    term=ceildiv(term*x,9*Q)
    eu+=ceildiv(term*10*Q,10*Q-x)
    root=isqrt(dhi*Q*Q)+1
    su=ceildiv(root*8862270,10000000)
    lo=hi=Q; integ=Q
    for j in range(1,9):
        den=4*dhi*j
        lo=lo*a2//den
        hi=ceildiv(hi*a2,den)
        if j%2:
            integ-=lo//(2*j+1)
        else:
            integ+=ceildiv(hi,2*j+1)
    gu=ceildiv(A*integ,2)
    return ceildiv(eu*(su+gu),Q)

def sufficient(m,c,lo,hi):
    iu=integral_upper(c-m,lo,hi)
    needed=400*iu-347*Q
    term=Q; total=0
    for j in range(1,lo-m+2):
        d=hi if c-m+1-2*j>=0 else lo
        term=term*(d-m+2-j)//(d-c+1+j)
        total+=term
        if 400*total>needed:
            return True
        if not term:break
    return False

def check(m0,m1):
    assert 1<=m0<=m1<=62
    cells=covered=singletons=0
    for m in range(m0,m1+1):
        mc=cc=sc=expected=0
        for c in range(2*m,62*m//25+1):
            lo=m*m+1
            hi=max(400,ceildiv(25*(c-m)**2,9))-1
            expected+=max(0,hi-lo+1)
            stack=[(lo,hi)] if lo<=hi else []
            while stack:
                x,y=stack.pop();cells+=1;mc+=1
                if sufficient(m,c,x,y):
                    covered+=y-x+1;cc+=y-x+1;singletons+=(x==y);sc+=(x==y)
                else:
                    assert x<y,(m,c,x)
                    mid=(x+y)//2
                    stack.append((x,mid));stack.append((mid+1,y))
        assert cc==expected
        print(m,'tested cells',mc,'integers covered',cc,'singleton leaves',sc,flush=True)
    if (m0,m1)==(1,62):
        assert covered==6158565
        assert cells==2450874
        assert singletons==131493
    print('PASS',m0,m1,cells,covered,singletons,flush=True)

if __name__=='__main__':
    check(int(sys.argv[1]),int(sys.argv[2]))
