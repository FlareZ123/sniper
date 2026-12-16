"""Independent two-variable, all-real-domain exact interval certificate."""
from math import isqrt
from time import time
D=1<<12
D5=D**5;D6=D**6;D7=D**7
A=10000;B=23769;R=158

def values(x,y):
    xx,yy=x**5,y**5
    return (D5+xx,D5+yy,xx+yy),D7+x**7+y**7

def p5lo(s):return s*s*isqrt(s)
def p5hi(s):return s*s*(isqrt(s)+1)
def p3lo(t):return t*isqrt(t)
def p3hi(t):return t*(isqrt(t)+1)
def p7hi(s):return s**3*(isqrt(s)+1)

def normcheck(l,u,v,w):
    sl,tl=values(l,v);su,tu=values(u,w)
    if A*sum(map(p7hi,su)) <= B*p5lo(tl):return True
    x=(l+u)//2;y=(v+w)//2;sc,tc=values(x,y)
    f=A*sum(map(p7hi,sc))-B*p5lo(tc)
    dl=[]
    for i,j,ix in [(l,u,0),(v,w,1)]:
        lo=A*(p5lo(sl[ix])+p5lo(sl[2]))-B*j*j*p3hi(tu)
        hi=A*(p5hi(su[ix])+p5hi(su[2]))-B*i*i*p3lo(tl)
        dl.append(j**4*max(abs(lo),abs(hi))*max((j-i+1)//2,0))
    return 2*f+35*sum(dl)<=0

def hmax(l,u):
    x=max(l,min(u,3*D//4));return x**6*(D-x)**2

def mul(*intervals):
    a,b=1,1
    for c,d in intervals:
        v=(a*c,a*d,b*c,b*d);a,b=min(v),max(v)
    return a,b

def rc(l,u,v,w):
    tl=D7+l**7+v**7;tu=D7+u**7+w**7
    excess=(hmax(l,u)+hmax(v,w))*D6+u**6*w**6*(u-v)**2
    if A*excess<=R*tl*tl:return True
    x=(l+u)//2;y=(v+w)//2;t=D7+x**7+y**7
    f=A*((x**6*(D-x)**2+y**6*(D-y)**2)*D6+x**6*y**6*(x-y)**2)-R*t*t
    d=[]
    for i,j,k,m in [(l,u,v,w),(v,w,l,u)]:
        hlo,hhi=mul((2*D6,2*D6),(i**5,j**5),(D-j,D-i),(3*D-4*j,3*D-4*i))
        plo,phi=mul((2,2),(i**5,j**5),(k**6,m**6),(i-m,j-k),(4*i-3*m,4*j-3*k))
        lo=A*(hlo+plo)-14*R*j**6*tu
        hi=A*(hhi+phi)-14*R*i**6*tl
        d.append(max(abs(lo),abs(hi))*((j-i+1)//2))
    return f+sum(d)<=0

def run(fun):
    stack=[(0,D,0,D,0)];nodes=leaves=empty=depth=0;start=time()
    while stack:
        l,u,v,w,k=stack.pop();nodes+=1
        l=max(l,v);w=min(w,u)
        if l>u or v>w: empty+=1;continue
        depth=max(depth,k)
        if fun(l,u,v,w):leaves+=1;continue
        if max(u-l,w-v)<=1: raise RuntimeError((l,u,v,w,k))
        if u-l>=w-v:
            m=(l+u)//2;stack.extend([(l,m,v,w,k+1),(m,u,v,w,k+1)])
        else:
            m=(v+w)//2;stack.extend([(l,u,v,m,k+1),(l,u,m,w,k+1)])
    assert nodes==2*(leaves+empty)-1
    print(fun.__name__,nodes,leaves,empty,depth,time()-start,flush=True)

if __name__=='__main__':
    for f in [normcheck,rc]:run(f)
    # The independent bounds imply expected coloring exponential base < 583/100.
    assert 100*(B*(A+R))**2<583*A**4
    # Elementary mode-bound first moment: m=7N, prefactor 256 m^2 binom(m+5,5).
    from math import comb
    n=33000;m=7*n
    p=256*m*m*comb(m+5,5)
    assert p<2**126 and 1366875**130>2*1359556**130 and n//130==253
    print('PASS: 132000-vertex connected existence bound; ratio < 1/2')
