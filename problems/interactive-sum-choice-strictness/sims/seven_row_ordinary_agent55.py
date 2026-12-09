from math import isqrt,prod
from itertools import combinations_with_replacement,permutations
from functools import lru_cache

SIX=[32,35,38,41,44,47,51,54,57,60,63,66,69,72,75,79,82,84,87,89,91,94,96,98,100,102,104,106,108,110,113]
def lower6(q):
    if q<=36:return SIX[q-6]
    return 3*q+min(max(12,2*(isqrt(12*b+8)+1))-b for b in range(q+1))
def upper7(q):return q+min(7*t+8*q//t for t in range(1,q+1))
@lru_cache(None)
def block4(a):
    z=max(a);u,v,w=a[:3];best=u*v-max(u+v-w,0)**2//4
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

@lru_cache(None)
def mixed6(a):
    z=max(a); points=[]
    # Product of a two-block pair obstruction and a three-block triple obstruction.
    for x in range(z+1):
        for y in range(x,z+1):
            c2=x*y
            for u in range(z+1):
                for v in range(u,z+1):
                    for w in range(v,z+1):
                        c3=u*v*w
                        if any(h<=c2 and j<=c3 for h,j in points):continue
                        sums=sorted((x+u,x+v,x+w,y+u,y+v,y+w))
                        if all(s>=t for s,t in zip(sums,a)):
                            points=[(h,j) for h,j in points if not(c2<=h and c3<=j)]
                            points.append((c2,c3))
    # One four-block triple obstruction. Six lists are the pairwise block unions.
    for x,y,u,v in combinations_with_replacement(range(z+1),4):
        c3=x*y*u+x*y*v+x*u*v+y*u*v
        if any(h==0 and j<=c3 for h,j in points):continue
        sums=sorted((x+y,x+u,x+v,y+u,y+v,u+v))
        if all(s>=t for s,t in zip(sums,a)):
            points=[(h,j) for h,j in points if j<c3]
            points.append((0,c3))
    return tuple(sorted(points))

def blocked_mixed(a,c2,c3):
    return any(x<=c2 and x+y<=c2+c3 for x,y in mixed6(a[:6]))

FANO=((0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5))
@lru_cache(None)
def fano_profiles():
    planes={tuple(sorted(tuple(sorted(p[i] for i in e)) for e in FANO)) for p in permutations(range(7))}
    assert len(planes)==30
    d={}
    for w in combinations_with_replacement(range(6),7):
        if sum(w)<5:continue
        for edges in planes:
            c=sum(w[i]*w[j]*w[k] for i,j,k in edges)
            if c>44:continue
            a=tuple(sorted(w[i]+w[j]+w[k] for i,j,k in edges))
            if a[0]<2:continue
            d[a]=min(d.get(a,45),c)
    profiles=sorted((c,a) for a,c in d.items())
    out=[]
    for c,a in profiles:
        if not any(j<=c and all(x>=y for x,y in zip(b,a)) for j,b in out):
            out.append((c,a))
    return out
@lru_cache(None)
def fano_cost(a):
    for c,b in fano_profiles():
        if all(x>=y for x,y in zip(b,a)):return c
    return 45

def blocked(a,c2,c3):
    return blocked_mixed(a,c2,c3) or c2+c3>=fano_cost(a[:7])

def lower(q,prev):
    s=lower6(q)
    best=min(s+q+1,prev+8,upper7(q)+1)
    checked=0;survivor=None
    for a in combinations_with_replacement(range(2,best-s),7):
        if s+a[-1]>=best:continue
        A=sum(a);D=prod(a);w=[D//prod(a[:k]) for k in range(1,8)]+[0]
        if q*w[0]<D:B=q
        else:
            for k in range(1,8):
                if q*w[k]<D:
                    B=k*q+(q*w[k-1]-D)//(w[k-1]-w[k])+1;break
        if A+B>=best:continue
        cap=block6(a[:6])-1
        def rec(c,left,cost,W):
            nonlocal best,checked,survivor
            i=len(c);size=i+2
            if A+cost+size*left>=best or W>=D:return
            if i>=2 and blocked(a,c[0],c[1]):return
            if i==6:
                c=c+[left];cost+=8*left
                if A+cost>=best or cost+sum(a[:6])<s:return
                if c[0]>cap or blocked(a,c[0],c[1]):return
                b=tuple(j for j,count in enumerate(c,2) for _ in range(count))
                if a.count(2)>=block6(b[:6]) or blocked(b,a.count(2),a.count(3)):return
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
    prev=lower6(7)
    for q in range(7,45):
        L,checked,surv=lower(q,prev)
        print(q,L,upper7(q),checked,surv,flush=True)
        prev=L
