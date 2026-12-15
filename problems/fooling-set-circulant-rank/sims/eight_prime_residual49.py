#!/usr/bin/env python3
"""Exact residual support certificate for X=8, P=9, q in {5,7,11,13}."""
from itertools import product

def check(q):
    X,P,p,b,a=8,9,3,3,2
    A=list(product(range(b+1),range(a+1),range(2)))
    N=len(A); idx={x:i for i,x in enumerate(A)}
    ALL=(1<<N)-1
    def weight(t):
        i,j,k=t
        return (1 if i<=1 else 2**(i-1))*(1 if j==0 else p**(j-1)*(p-1))*(1 if k==0 else q-1)
    W=list(map(weight,A))
    T=min(X+P*q-1,P+X*q-1,q+X*P-1)
    def levels(a,b,even=False):
        if a!=b:return (max(a,b),)
        if a==0:return (0,)
        return range(a+(not even))
    def diff(t,u):
        return sum(1<<idx[v] for v in product(levels(t[0],u[0],True),levels(t[1],u[1]),levels(t[2],u[2])))
    D=[[diff(t,u) for u in A] for t in A]
    def proj(t,c):return tuple(max(0,a-b) for a,b in zip(t,c))
    cs=set(); SUB=[]
    for cuts in A:
        rem=tuple(a-b for a,b in zip((b,a,1),cuts)); axes=[i for i,r in enumerate(rem) if r]
        B=list(product(*(range(r+1) for r in rem))); ind={t:i for i,t in enumerate(B)}
        images=[proj(t,cuts) for t in A]
        if not axes: lb=1
        elif len(axes)==1:
            j=axes[0]
            lb=(2**(rem[0]-1)+1 if j==0 else (p**(rem[1]-1)*(p-1) if j==1 else q-1))
        elif len(axes)==2:
            lb=sum(s**rem[j] for j,s in enumerate((2,p,q)) if rem[j])-1
        else:
            x,y,z=2**rem[0],p**rem[1],q
            lb=0 if cuts==(0,0,0) else min(x+y*z-1,y+x*z-1,z+x*y-1)
        if lb:SUB.append((lb,[1<<ind[t] for t in images],list(map(weight,B))))
        if len(axes)<2:continue
        for axis in axes:
            def mixed(t):return t[axis]>0 and any(t[i]>0 for i in axes if i!=axis)
            mix=sum(1<<i for i,t in enumerate(images) if mixed(t))
            for t in B:
                if not mixed(t):
                    pre=sum(1<<i for i,u in enumerate(images) if u==t)
                    cs.add(mix|pre)
    cs=sorted(c for c in cs if not any(d!=c and c&d==d for d in cs))
    def checksub(ids):
        for lb,mp,wts in SUB:
            mask=0
            for i in ids:mask|=mp[i]
            if sum(w for k,w in enumerate(wts) if mask>>k&1)<lb:return False
        return True
    count=[0]*5; surv=[]
    order=sorted(range(N),key=lambda i:-W[i])
    def dfs(k,m,w,cov,ids):
        if k==N:
            count[0]+=1
            if cov!=ALL:return
            count[1]+=1
            if any(not m&c for c in cs):return
            count[2]+=1
            if not checksub(ids):return
            count[3]+=1
            if not any(A[i][1] and A[i][2] for i in ids):return
            count[4]+=1;surv.append((m,w));return
        i=order[k]
        dfs(k+1,m,w,cov,ids)
        if w+W[i]<T:
            cv=cov|D[i][i]
            for j in ids:cv|=D[i][j]
            dfs(k+1,m|(1<<i),w+W[i],cv,ids+[i])
    dfs(0,0,0,0,[])
    expected={5:[98448,6,4,3,0],7:[125054,34,32,3,0],11:[99815,50,49,33,32],13:[74380,2,1,1,0]}
    assert len(cs)==69 and count==expected[q],(q,count)
    types={2:0,4:0}
    for m,w in surv:
        S={t for i,t in enumerate(A) if m>>i&1}
        pure=[x for x,y,z in S if y==0 and z==1]
        mixed=[x for x,y,z in S if y==1 and z==1]
        assert len(pure)==len(mixed)==1 and sum(z for x,y,z in S)==2
        i,j=pure[0],mixed[0]
        c=1 if i<=1 else 2
        assert i<=c and j<=c and ((i==c)!=(j==c))
        assert (3,0,0) in S and (3,1,0) not in S
        topY={x for x,y,z in S if y==2 and z==0 and x<=c}
        assert topY and len({x==c for x in topY})==1
        types[2**c]+=1
    assert types==({2:28,4:4} if q==11 else {2:0,4:0})
    print('PASS q',q,'T',T,'clauses',len(cs),'counts',count,'coset types',types)

if __name__=='__main__':
    for q in (5,7,11,13):check(q)
