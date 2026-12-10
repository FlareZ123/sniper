"""Exact finite scalar profiles for one-virtual leaf-class repair, not a graph census."""
from itertools import product

def splits(n):
    return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def profiles(h,a,k,mode,b=0,strict=False,high_extra=0):
    positions=[(0,0),(1,0),(0,1)]
    for (cx,cy),(wx,wy),(hx,hy),(lx,ly) in product(positions,positions,splits(k),splits(h-k)):
        c=cx+cy; w=wx+wy; p=hx+hy+lx+ly
        if mode=='A': cp=(a+1)*(cx-cy)+2*w+3*(hx-hy)-(lx-ly)
        elif mode=='D': cp=a*(cx-cy)+b*(wx-wy)+3*(hx-hy)-(lx-ly)
        else: cp=a*(cx-cy)+3*wx+wy+3*(hx-hy)-(lx-ly)
        for fx in range((-4-cp)//3+1):
            for fy in range(-4-cp-3*fx+1):
                C=cp+3*fx+fy;z=c+w+p+fx+fy
                for fxa,fya in product(range(fx+1),range(fy+1)):
                    za=c+w+fxa+fya;zb=z-za
                    D=h*z+(z-c-w if strict else high_extra*(hx+hy))
                    M=(za-c)*zb+c*p
                    E0=cx*(hy+ly)+cy*(hx+lx)
                    Same=(fxa+wx)*(fx-fxa+hx+lx)+(fya+wy)*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
                    if mode=='D':
                        D+=c+w; M+=c*w; E0+=cx*wy+cy*wx; Same+=cx*wx+cy*wy
                        delta=max(3,D-2*M,(h-p if c else p)+abs(c-w))
                        def T(d):return d//3 if c else min(d//3,1+(d-max(3,p+w))//3)
                    else:
                        q=2-c-w if mode=='A' else 0
                        delta=max(2 if q else 3,D-2*M,h-p if c else p)
                        lo=max(2 if q else 3,p)
                        def T(d):
                            return (d+q)//3 if c else min((d+q)//3,1+(d-lo+q-int(lo==2))//3)
                    B0=D-2*Same; B=max(delta,B0-2*E0)
                    val=C+2*E0+min(d-2*T(d) for d in range(B,B+3))
                    profile=(cx,cy,wx,wy,hx,hy,lx,ly,fx,fy,fxa,fya,C,D,delta,B0,E0,B)
                    yield val,('proper',)+profile
                    if c and w and p==h and z%2==0 and za>=h+int(strict) and zb>=h:
                        both=cx+wx+hx+lx+fx>0 and cy+wy+hy+ly+fy>0
                        yield C+max(B0,2*E0,2 if both else 0),('full',)+profile

def check():
    count=0
    def census(*args,**kwargs):
        nonlocal count
        vals=list(profiles(*args,**kwargs));count+=len(vals)
        return [(q,p) for q,p in vals if q<=-4]
    for args in [(2,1,0,'A'),(2,1,1,'P'),(3,1,0,'A'),(3,-3,0,'A'),(3,-3,1,'A'),(3,1,1,'P'),(3,1,1,'D',-1)]:
        assert census(*args)==[],args
    assert census(3,-3,2,'P',high_extra=1)==[]
    expected={
        (2,-3,0,'P'):[(-4,('proper',1,0,0,0,0,0,2,0,0,0,0,0,-5,6,3,2,0,3))],
        (2,-3,1,'P'):[(-4,('proper',1,0,0,0,0,1,1,0,0,0,0,0,-7,6,3,4,1,3))],
        (2,-3,0,'A'):[(-4,('proper',1,0,0,0,0,0,2,0,0,0,0,0,-4,6,2,2,0,2))]
    }
    for args,want in expected.items():
        got=census(*args);assert got==want,(args,got,want)
    print('low-degree cases',count,'profiles; exact three localized exceptions')
    for h in range(4,9):
        start=count;ok={}
        for a in (1,-3):
            for k in range(h+1):
                for mode,b in [('A',0),('D',-1),('D',3),('P',0)]:
                    ok[a,k,mode,b]=not census(h,a,k,mode,b,strict=True)
        for m,fu,fv in product(range(h+1),range(2),range(2)):
            good=False
            for alpha,a,k in [(0,1,m),(1,-3,h-m)]:
                if alpha!=fu and ok[a,k,'P',0]:good=True
                if ok[a,k,'A',0] or ok[a,k,'D',3 if fv==0 else -1]:good=True
            assert good,(h,m,fu,fv)
        print(h,count-start,'profiles;',4*(h+1),'terminal parameters all covered')
    assert count==3557659
    print('PASS',count,'total scalar profiles')

if __name__=='__main__':check()
