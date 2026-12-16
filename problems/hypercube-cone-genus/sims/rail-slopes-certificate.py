#!/usr/bin/env python3
"""Direct dart and quotient checks for the all-rail slope constructions."""
from collections import Counter

def trace(r,m,su,sv,torus=False):
    n=r*m
    ds=[]
    for x in range(6*n):
        v,t=divmod(x,3);i=v%n;s=su[i] if v<n else sv[i];o=(t+1+(s==1))%3
        if o==2:y=3*((v+n)%(2*n))+2
        elif v<n:
            j=(i+(-1 if o==0 else 1))%n
            if torus:j=i//m*m+(i%m+(-1 if o==0 else 1))%m
            y=3*j+(1-o)
        else:y=3*(n+(i+(-m if o==0 else m))%n)+(1-o)
        ds.append(y)
    assert sorted(ds)==list(range(6*n))
    fs=[];seen=set()
    for x in range(6*n):
        if x in seen:continue
        f=[];y=x
        while y not in seen:seen.add(y);f.append(y);y=ds[y]
        assert y==x;fs.append(f)
    return fs

def pure(f,n,inner):
    return all((x//3>=n)==inner for x in f) and all(x%3!=2 for x in f)

def checkcover(r,m,fs,mark):
    n=r*m;assert {x//3 for f,z in zip(fs,mark) if z for x in f}==set(range(2*n))
    S=len(fs)-2*sum(mark);assert (n-S)%2==0
    return S,(n-S)//2

def ordinary(r,m):
    n=r*m;su=[(-1)**b for b in range(r) for a in range(m)];sv=[(-1)**a for b in range(r) for a in range(m)]
    fs=trace(r,m,su,sv);assert len(fs)>=m+(r//2)*(m-1)
    assert (2+n-len(fs))%2==0
    return (2+n-len(fs))//2

def odd_cone(r,m):
    assert r%2==1
    n=r*m;su=[1 if b==0 or b%2 else -1 for b in range(r) for a in range(m)];sv=[(-1)**(a+(b==0)) for b in range(r) for a in range(m)]
    long=set()
    for i in range(n):
        if su[(i+su[i])%n]!=su[i]:long.add(i)
    assert len(long)<=r
    fs=trace(r,m,su,sv)
    mark=[any(x%3==2 and (x//3 in long or n<=x//3<n+m) for x in f) for f in fs]
    S,c=checkcover(r,m,fs,mark);assert sum(mark)<=r+1
    assert sum(not z for z in mark)>=(r//2)*(m-1)
    return c

def even_cone(r,m):
    assert r%2==0
    n=r*m;su=[(-1)**b for b in range(r) for a in range(m)];sv=[(-1)**a for b in range(r) for a in range(m)]
    long={i for i in range(n) if su[(i+su[i])%n]!=su[i]};assert len(long)==r
    fs=trace(r,m,su,sv);mark=[pure(f,n,True) or any(x%3==2 and x//3 in long for x in f) for f in fs]
    S,c=checkcover(r,m,fs,mark);assert sum(mark)<=m+r and sum(not z for z in mark)>=(r//2)*(m-1)
    return c

def quotient(r,p,rows,I,marked):
    disp=[]
    for x in rows:
        d=[]
        for a in range(p):
            v=x>>a&1;s=2*v-1;k=s
            while x>>((a+k)%p)&1!=v:k+=s
            d.append(k)
        disp.append(d)
    todo={(a,b) for a in range(p) for b in range(r)};out=[]
    while todo:
        a,b=start=min(todo);mark=(a,b) in marked;w=0;cycle=[]
        while (a,b) in todo:
            assert ((a,b) in marked)==mark
            todo.remove((a,b));cycle.append((a,b));b=I[a][b];dd=disp[b][a];w+=dd;a=(a+dd)%p
        assert (a,b)==start and w%p==0
        out.append((mark,len(cycle),w//p))
    return Counter(out)

def six(m):
    r=6;p=4;assert m%p==0 and m>=4;n=r*m;rows=[9,6,3,12,6,9]
    I=[[(b+(-1)**a)%r for b in range(r)] for a in range(p)]
    marked={(a,b) for a in range(p) for b in range(r) if (b-a)%2}
    q=quotient(r,p,rows,I,marked)
    assert q==Counter({(False,2,0):6,(True,4,-1):1,(True,4,1):1,(True,2,-1):1,(True,2,1):1})
    su=[2*(rows[b]>>(a%p)&1)-1 for b in range(r) for a in range(m)];sv=[(-1)**a for b in range(r) for a in range(m)]
    fs=trace(r,m,su,sv,True);mark=[any(x%3==2 and x//3>=n and (((x//3-n)%m)%p,(x//3-n)//m) in marked for x in f) for f in fs]
    S,c=checkcover(r,m,fs,mark);assert len(fs)==5*m//2+4 and sum(mark)==4 and c==7*m//4+2
    return c

def even_pair(r,m):
    assert r>=8 and r%2==0 and m>=6 and m%6==0
    p=6;n=r*m;rows=[24,3]+[0 if b%2==0 else 63 for b in range(2,r)]
    I=[[1,0]+[2+(b-2-(-1)**a)%(r-2) for b in range(2,r)] for a in range(p)]
    marked={(a,b) for a in range(p) for b in (0,1) if b==(a%2==0) or a in (2,5)}
    q=quotient(r,p,rows,I,marked)
    assert q==Counter({(False,2,0):3*(r-2)+2,(True,6,1):1,(True,2,-1):1}),q
    su=[2*(rows[b]>>(a%p)&1)-1 for b in range(r) for a in range(m)];sv=[(-1)**(a+(b>=2)) for b in range(r) for a in range(m)]
    fs=trace(r,m,su,sv,True);mark=[pure(f,n,False) or any(x%3==2 and x//3>=n and (((x//3-n)%m)%p,(x//3-n)//m) in marked for x in f) for f in fs]
    S,c=checkcover(r,m,fs,mark);assert S==(r-2)*m//2+m//3-r and sum(mark)==r
    return c

if __name__=='__main__':
    checks=0
    for r in range(3,31):
        for m in range(4,31):
            b=ordinary(r,m);assert 2*b>=((r+1)//2-1)*m-2*r+1
            c=odd_cone(r,m) if r%2 else even_cone(r,m);checks+=2
            if r==6 and m%4==0:six(m);checks+=1
            if r>=8 and r%2==0 and m%6==0:even_pair(r,m);checks+=1
    print('PASS',checks,'direct rotation/cover construction checks')
