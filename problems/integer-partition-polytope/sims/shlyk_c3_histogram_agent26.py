"""Exact finite cases for the C3 cyclic histogram theorem (Agent 26)."""
from itertools import combinations, product
from math import prod

def collision_free(ws,x,mod=None):
    seen={0}
    for w,m in zip(ws,x):
        new=set()
        for j in range(m+1):
            add={(u+j*w)%mod if mod else u+j*w for u in seen}
            if new&add:return False
            new |=add
        seen=new
    return True

def c3_witness(ws,x,mod=None):
    target=sum(w*m for w,m in zip(ws,x))
    if mod:target%=mod
    points=[]
    for y in product(*(range(3*m+1) for m in x)):
        if y==x:continue
        s=sum(w*u for w,u in zip(ws,y))
        if (s%mod if mod else s)==target and any(u>2*m for u,m in zip(y,x)):
            points.append(y)
    pts=set(points)
    for j,y in enumerate(points):
        for z in points[j+1:]:
            v=tuple(3*m-u-t for m,u,t in zip(x,y,z))
            if v!=y and v!=z and v in pts:
                return y,z,v
    return None

def group_c3(a):
    results=[]
    for b in range(8,a+1):
        alphabet=[w for w in range(1,a+1) if w!=b]
        for d in range(3,b.bit_length()):
            for ws in combinations(alphabet,d):
                if b<a and a not in ws:continue
                if len({w%b for w in ws})!=d or any(w%b==0 for w in ws):continue
                for x in product(range(1,b//(2**(d-1))),repeat=d):
                    if prod(m+1 for m in x)>b:continue
                    if not collision_free(ws,x,b):continue
                    witness=c3_witness(ws,x,b)
                    if witness:
                        S=sum(w*m for w,m in zip(ws,x))
                        high=max(sum(w*m for w,m in zip(ws,y)) for y in witness)
                        results.append((b,ws,x,S,high,witness))
    return results

def count_profiles(a):
    # No saturated coordinate implies every count <= a-1; collision free
    # forces T<=2a-2. Product filter is necessary even before sizes known.
    def rec(cap,left,seq,P):
        if left==0:
            if len(seq)>=4 and P<=a*sum(seq)+1:yield seq,P
            return
        if len(seq)>=(2*a*a).bit_length():return
        for m in range(min(cap,left),0,-1):
            if P*(m+1)>a*(2*a-2)+1:continue
            yield from rec(m,left-m,seq+(m,),P*(m+1))
    for T in range(a-1,2*a-1):
        yield from rec(a-1,T,(),1)

def high_non_dominant(a):
    profiles=nodes=collisionfree=0
    for counts,P in count_profiles(a):
        d=len(counts)
        if d>a:continue
        threshold=max(a*(a-2)+1,P-1)
        if sum(m*(a-i) for i,m in enumerate(counts))<threshold:continue
        profiles+=1
        def rec(i,available,ws,n,largest,ss):
            nonlocal nodes,collisionfree
            max_n=n+sum(m*w for m,w in zip(counts[i:],sorted(available,reverse=True)))
            if max_n<threshold or 2*largest>=max_n:return
            if a not in ws and a not in available:return
            nodes+=1
            if i==d:
                if a not in ws or 2*largest>=n:return
                if any(m>=max(w for j,w in enumerate(ws) if j!=h)
                       for h,m in enumerate(counts)):return
                collisionfree+=1
                return
            m=counts[i]
            for w in sorted(available,reverse=True):
                if i and m==counts[i-1] and w>ws[-1]:continue
                if w==a and m>=a-1:continue
                nxt=0
                for j in range(m+1):
                    z=ss<<(w*j)
                    if nxt&z:break
                    nxt |=z
                else:
                    rec(i+1,available-{w},ws+(w,),n+w*m,max(largest,w*m),nxt)
        rec(0,set(range(1,a+1)),(),0,0,1)
    return profiles,nodes,collisionfree

if __name__=="__main__":
    for a in range(5,25):
        r=high_non_dominant(a)
        assert r[2]==0,(a,r)
        print("ordinary",a,*r)
    for a in range(5,20):
        r=group_c3(a)
        assert all(x[4]<=a*(a-2) and 2*x[3]<a*(a-2) for x in r)
        print("group",a,len(r),max((x[4] for x in r),default=0))
