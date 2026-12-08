"""Exact triangle-free integer deficit profiles, not graph sampling."""
from itertools import product

def splits(n):
    return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def cap(p,f):
    return p*f if p>=f else (p+f)**2//4

def profiles(h,a,k,extra=0):
    for (cx,cy),(hx,hy),(lx,ly) in product([(0,0),(1,0),(0,1)],splits(k),splits(h-k)):
        c=cx+cy; px=hx+lx; py=hy+ly; p=px+py
        cp=a*(cx-cy)+3*(hx-hy)-(lx-ly)
        for fx in range((-4-cp)//3+1):
            for fy in range(-4-cp-3*fx+1):
                C=cp+3*fx+fy; z=c+p+fx+fy
                dz=h*z+(extra if p==h else 0)
                M=cap(p,fx+fy)+c*p
                e0=cx*py+cy*px
                same=cap(px,fx)+cap(py,fy)+cx*px+cy*py
                B0=dz-2*same
                delta=max(3,dz-2*M,h-p if c else p)
                b=max(delta,B0-2*e0)
                def tau(d):
                    return d//3 if c else min(d//3,1+(d-max(3,p))//3)
                q=C+2*e0+min(d-2*tau(d) for d in range(b,b+3))
                prof=(h,a,k,cx,cy,hx,hy,lx,ly,fx,fy,C,dz,delta,B0,e0,b)
                yield q,('proper',)+prof
                if c and p==h and z%2==0 and z>=2*h:
                    both=(cx+px+fx>0 and cy+py+fy>0)
                    q=C+max(B0,2*e0,2 if both else 0)
                    yield q,('full',)+prof

def sector(h,m):
    a=1 if 2*m<=h and not(h in (4,6) and 2*m==h) else -3
    return a,m if a==1 else h-m

def matrix_ok(bits,k):
    r=[sum(bits[3*i:3*i+3]) for i in range(3)]+[sum(bits[j::3]) for j in range(3)]
    c=[(x+1)%2 for x in r]; a=[int(x in (0,3)) for x in r]
    return all(c[i]!=c[j+3] or (a[i]^a[j+3])!=int(i==j and i<k)
               for i in range(3) for j in range(3))

if __name__=='__main__':
    counts=[];bad=[]
    for h in range(2,9):
        data=[(q,p) for m in range(h+1) for q,p in profiles(h,*sector(h,m),extra=int(h==3))]
        counts.append(len(data));bad.extend((q,p) for q,p in data if q<=-4)
    assert counts==[9,52,222,541,1489,3106,6494],counts
    assert bad==[(-4,('proper',2,-3,0,1,0,0,0,2,0,0,0,-5,6,3,2,0,3))],bad
    counts3=[];bad3=[]
    for a,k in [(1,0),(1,1),(-3,0),(-3,1)]:
        data=list(profiles(3,a,k));counts3.append(len(data))
        bad3.extend((q,p) for q,p in data if q<=-4)
    assert counts3==[1,12,8,31],counts3
    assert bad3==[(-4,('proper',3,-3,0,1,0,0,0,3,0,0,0,-6,12,6,6,0,6)),
                  (-4,('proper',3,-3,1,1,0,0,1,2,0,0,0,-8,12,6,8,1,6))],bad3
    assert all(matrix_ok([0,0,0,0,0,0,1,1,1],k) for k in range(3))
    assert matrix_ok([1,1,1,1,1,0,1,0,0],3)
    print('PASS',sum(counts),'chosen profiles',counts,'and',sum(counts3),'regular cubic profiles',counts3,'three exact exceptions; four K3,3 witnesses')
