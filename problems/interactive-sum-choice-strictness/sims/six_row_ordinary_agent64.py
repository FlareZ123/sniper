from math import isqrt,prod
from itertools import combinations_with_replacement
from functools import lru_cache

def sc3(q): return 2*q+1+isqrt(12*q+4)
def lower5(q):
    return max(3*q+11 if q<=19 else 0,3*q+min(max(10,(5*(isqrt(12*b+8)+1)+2)//3)-b for b in range(q+1)))
def upper6(q): return q+min(6*t+20*q//(3*t) for t in range(1,q+1))

@lru_cache(None)
def block4(a):
    z=max(a);best=a[0]*a[1]
    for x in range(z+1):
        for y in range(x,z+1):
            for u in range(z+1):
                for v in range(u,z+1):
                    cost=x*y+u*v
                    if cost>=best:continue
                    sums=sorted((x+u,x+v,y+u,y+v))
                    if all(s>=t for s,t in zip(sums,a)):best=cost
    return best

@lru_cache(None)
def block6(a):
    z=max(a);best=block4(a[:4])
    for x in range(z+1):
        for y in range(x,z+1):
            for u in range(z+1):
                for v in range(u,z+1):
                    for w in range(v,z+1):
                        cost=x*y+u*v+u*w+v*w
                        if cost>=best:continue
                        sums=sorted((x+u+v,x+u+w,x+v+w,y+u+v,y+u+w,y+v+w))
                        if all(s>=t for s,t in zip(sums,a)):best=cost
    return best

def lower(q,prev):
    s=lower5(q)
    best=min(s+q+1,prev+7,upper6(q)+1)
    checked=0;survivor=None
    for a in combinations_with_replacement(range(2,best-s),6):
        if s+a[-1]>=best:continue
        A=sum(a);D=prod(a);w=[D//prod(a[:k]) for k in range(1,7)]+[0]
        if q*w[0]<D: B=q
        else:
            for k in range(1,7):
                if q*w[k]<D:
                    B=k*q+(q*w[k-1]-D)//(w[k-1]-w[k])+1;break
        if A+B>=best:continue
        cap=block6(a)-1
        def rec(c,left,cost,W):
            nonlocal best,checked,survivor
            i=len(c);size=i+2
            if A+cost+size*left>=best or W>=D:return
            if i==5:
                c=c+[left];cost+=7*left
                if A+cost>=best or cost+sum(a[:5])<s:return
                if c[0]>cap:return
                b=tuple(j for j,count in enumerate(c,2) for _ in range(count))
                a2=a.count(2)
                if a2>=block6(b[:6]):return
                E=prod(b);Z=sum(E//prod(b[:v]) for v in a if v<=q)
                if Z>=E:return
                checked+=1;best=A+cost;survivor=(a,b);return
            mx=min(left,cap) if i==0 else left
            for count in range(mx,-1,-1):
                if A+cost+count*size+(left-count)*(size+1)>=best:break
                rec(c+[count],left-count,cost+count*size,W+count*w[i+1])
        rec([],q,0,0)
    return best,checked,survivor

if __name__=='__main__':
    expected=[32,35,38,41,44,47,51,54,57,60,63,66,69,72,75,79,
              82,84,87,89,91,94,96,98,100,102,104,106,108,110,113]
    prev=lower5(6)
    for q,want in zip(range(6,37),expected):
        L,checked,surv=lower(q,prev)
        assert L==want,(q,L,want)
        if q>=22:assert upper6(q)<L
        print(q,L,upper6(q),checked,surv,"PASS",flush=True)
        prev=L
