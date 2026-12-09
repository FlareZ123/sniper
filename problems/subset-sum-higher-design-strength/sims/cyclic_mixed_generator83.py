"""Exact finite remainder for cyclic mixed-generator singleton theorem."""
from math import comb,isqrt

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def D(n,k,x,y):
    return sum((x-r*y)%n<=k-r for r in range(1,k+1))

def margins(p,g):
    m=p*g
    H=(p-1)*g//p-1
    h=(p-1)*g//(2*p)
    return (comb(2*g-2,H)>2*g*2**(2*g//p)*comb(m+1,3),
            comb(g-1,h)>g*(g-1)*2**(g//p)*comb((m+1)//2,2))

def fast(p,g,k,x,c,t):
    n=2*p*g
    total=0
    for r0 in range(1,p+1):
        w=(x-2*g*t*r0)%n
        for B in (w,w+n):
            if c==0:
                lo,hi=1,k-B
            elif c==1:
                lo,hi=1,min(k,B) if B<=k else 0
            else:
                lo,hi=max(1,(B-k+c-2)//(c-1)),min(k,B//c)
            if hi>=lo:
                total+=(hi+p-r0)//p-(lo-1+p-r0)//p
    return total

def check(p,g):
    m=p*g;n=2*m;L=(p-1)//2;period=2*g
    checked=0;good=[];witnesses=0
    for k in range((p-1)*g,m,2):
        S=k-(p-1)*g
        for R in range(S+1):
            for x in (L*g+R,L*g+R+m):
                checked+=1
                hit=None
                for c in range(period):
                    ys=[c+l*period for l in range(p) if c+l*period not in (0,1)]
                    v=D(n,k,x,ys[0])
                    for y in ys[1:]:
                        v2=D(n,k,x,y)
                        if v!=v2:
                            hit=(c,ys[0],y,v,v2);break
                    if hit:break
                if hit:
                    c,y,z,v,v2=hit
                    assert c<4
                    assert fast(p,g,k,x,c,y//period)==v
                    assert fast(p,g,k,x,c,z//period)==v2
                    witnesses+=1
                else:
                    good.append((k,x))
    assert good==[(m-1,(m-1)//2),(m-1,(m-1)//2+m)],(p,g,good)
    return checked,witnesses,good

if __name__=='__main__':
    fail=[];passes=0;tests=0;wits=0
    for p in range(3,192,2):
        if not prime(p):continue
        g=p
        while g<192:
            a,b=margins(p,g)
            if a and b:passes+=1
            else:
                checked,nw,good=check(p,g)
                tests+=checked;wits+=nw
                fail.append((p,g,a,b,checked,nw,good))
            g*=p
    assert (passes,len(fail),tests,wits)==(37,13,2620,2594)
    print('margin passes',passes,'failures',len(fail),'candidate profiles',tests,'witnesses',wits)
    print(*fail,sep='\n')
