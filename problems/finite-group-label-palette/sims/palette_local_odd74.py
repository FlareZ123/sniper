"""Exact small-profile bounds for the odd-ambient quotient class theorem.
Enumerates integer deficit profiles, not graphs; all graph orders are covered
because the free-vertex correction restricts the only dangerous profiles.
"""
from itertools import product

def splits(n):
    return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def profiles(h,a,k,extra=0):
    for (cx,cy),(hx,hy),(lx,ly) in product([(0,0),(1,0),(0,1)],splits(k),splits(h-k)):
        c=cx+cy; p=hx+hy+lx+ly
        cp=a*(cx-cy)+3*(hx-hy)-(lx-ly)
        for fx in range((-4-cp)//3+1):
            for fy in range(-4-cp-3*fx+1):
                C=cp+3*fx+fy; z=c+p+fx+fy
                for fxa,fya in product(range(fx+1),range(fy+1)):
                    za=c+fxa+fya; zb=z-za
                    dz=h*z+(extra if p==h else 0)
                    M=(za-c)*zb+c*p
                    e0=cx*(hy+ly)+cy*(hx+lx)
                    same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
                    B0=dz-2*same
                    delta=max(3,dz-2*M,h-p if c else p)
                    b=max(delta,B0-2*e0)
                    def tau(d):
                        return d//3 if c else min(d//3,1+(d-max(3,p))//3)
                    q=C+2*e0+min(d-2*tau(d) for d in range(b,b+3))
                    prof=(h,a,k,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,C,dz,delta,B0,e0,b)
                    yield q,('proper',)+prof
                    if c and p==h and z%2==0 and za>=h and zb>=h:
                        both=(cx+hx+lx+fx>0 and cy+hy+ly+fy>0)
                        q=C+max(B0,2*e0,2 if both else 0)
                        yield q,('full',)+prof

def sector(h,m):
    a=1 if 2*m<=h and not(h in (4,6) and 2*m==h) else -3
    return a,m if a==1 else h-m

def check():
    count=0; bad=[]
    for h in range(1,9):
        n=0; mn=999
        for m in range(h+1):
            a,k=sector(h,m)
            for q,p in profiles(h,a,k,extra=int(h==3)):
                n+=1; mn=min(mn,q)
                if q<=-4: bad.append((q,p))
        print(h,n,mn)
        count+=n
    expected=[(-4,('full',1,-3,0,1,0,0,0,1,0,0,0,0,0,-4,2,3,0,0,3)),
              (-4,('proper',2,-3,0,1,0,0,0,2,0,0,0,0,0,-5,6,3,2,0,3))]
    assert bad==expected,(bad,expected)
    n3=0
    for k in (0,1):
        for q,p in profiles(3,1,k):
            assert q>-4,(q,p)
            n3+=1
    print('PASS',count,'chosen profiles;',n3,'regular cubic profiles; exact two exceptions',bad)

if __name__=='__main__': check()
