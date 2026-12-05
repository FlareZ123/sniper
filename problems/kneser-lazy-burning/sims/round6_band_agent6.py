#!/usr/bin/env python3
"""Check analytic six-round band for r=3 with two early extra sources."""
def profiles(cap,k):
    def go(i,rem,p):
        if i==len(cap):
            if rem==0:yield p
            return
        lo=max(0,rem-sum(cap[i+1:]));hi=min(cap[i],rem)
        for a in range(lo,hi+1):yield from go(i+1,rem-a,p+(a,))
    return go(0,k,())

def check_rows(cap,*rows):
    assert all(sum(a)==sum(rows[0]) and min(a)>=0 for a in rows)
    assert all(sum(a[i] for a in rows)<=v for i,v in enumerate(cap))

def allocate(n,cap):
    a=[]
    for c in cap:
        v=min(n,c);a.append(v);n-=v
    assert n==0
    return tuple(a)

def construction(k,d):
    cap=(k,d,k-d,2*d,2*d,k-3*d)
    A=(k,0,0,0,0,0);B=(0,d,k-d,0,0,0)
    X=(0,d,0,0,2*d,k-3*d);Y=(0,d,0,2*d,0,k-3*d)
    assert all(sum(s)==k for s in (A,B,X,Y))
    total=miss=0;counts=[0,0]
    for t in profiles(cap,k):
        total+=1;x,z,b,u,v,q=t;y=z+b;c=u+v+q
        eA=max(0,k-x-2*d);eB=max(0,k-y-2*d)
        # Exact t=4 criterion for r=3. In the claimed band all h<=1 pass.
        if x<=d or y<=d or eA+eB<=d:continue
        miss+=1;assert d<x<k-2*d and d<y<k-2*d and c<=2*d-1
        w=eA+eB;rem=tuple(a-b for a,b in zip(cap,t))
        if z>=y-d:
            j=3 if u<=d else 4;assert t[j]<=d
            w1=[d,0,k-2*d,0,0,0];w1[j]=d;w1=tuple(w1)
            L=[k-d,0,0,0,0,0];L[j]=d;L=tuple(L)
            check_rows(cap,w1,L,X if j==3 else Y)
            counts[0]+=1
        else:
            m=max(w,c);ee=min(m,rem[1]);bb=m-ee
            assert bb<=d and bb<=rem[2] and m<=2*d-z
            fC=allocate(k-d-m,(rem[4],rem[5]))
            w1=(d,ee,bb,0,*fC)
            F=(0,0,k-2*d,2*d,0,0)
            check_rows(cap,A,X,F)
            L=(k-d,0,0,0,*allocate(d,(cap[4]-w1[4],cap[5]-w1[5])))
            check_rows(cap,w1,F,L);counts[1]+=1
        assert sum(w1)==k and all(a<=b for a,b in zip(w1,rem))
        left=tuple(a-b for a,b in zip(rem,w1));m2=min(d,left[1]+left[2]);w2=(d,*allocate(m2,left[1:3]),*allocate(k-d-m2,left[3:]))
        assert w2[0]<=d and w2[1]+w2[2]<=d
        check_rows(cap,t,w1,w2)
    return total,miss,counts

def prop(B,cap,k):
    C=set(B);L=list(B);seen=set()
    for i,a in enumerate(L):
        for b in L[:i+1]:
            rem=tuple(x-y-z for x,y,z in zip(cap,a,b))
            if min(rem)<0 or rem in seen:continue
            seen.add(rem);C.update(profiles(rem,k))
    return C

def replay(k,d):
    cap=(k,d,k-d,2*d,2*d,k-3*d)
    A=(k,0,0,0,0,0);B=(0,d,k-d,0,0,0);X=(0,d,0,0,2*d,k-3*d);Y=(0,d,0,2*d,0,k-3*d)
    S={A,B};sizes=[]
    for i in range(3,7):
        S=prop(S,cap,k)
        if i==3:S.add(X)
        if i==4:S.add(Y)
        sizes.append(len(S))
    N=sum(1 for _ in profiles(cap,k))
    return sizes,N

if __name__=='__main__':
    count=tests=miss=0;types=[0,0]
    for d in range(1,8):
        for k in range(3*d+2,4*d+2):
            n,m,c=construction(k,d);count+=n;miss+=m;tests+=1;types=[a+b for a,b in zip(types,c)]
        print('d',d,'cumulative profiles',count,'missing checked',miss,flush=True)
    print('PASS',tests,'parameters',count,'profiles',miss,'missing',types,'two witness types',flush=True)
    for k,d in [(5,1),(8,2),(9,2),(10,2),(12,3),(13,3),(14,3)]:
        s,N=replay(k,d);print('literal profile',k,d,s,'of',N,flush=True)
        if k<=4*d+1:assert s[-1]==N
