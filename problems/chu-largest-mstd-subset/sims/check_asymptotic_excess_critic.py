from itertools import product

def params(r,q,t):
    k=r*r; p=k*q; S=set(range(r))|{i*r for i in range(r)}; s=len(S)
    D=(2*k-1)*q-s; C=s*(q-1)+k-1; M=(q-2)*(k-s)+r-1
    return k,p,S,D,C,M,D*t-C,2*(t-1)*M

def sum_mask(A,B):
    b=sum(1<<j for j in B); s=0
    for i in A: s|=b<<i
    return s

def check(r,q,t,d=0,literal=True):
    k,p,S,D,C,M,h0,e=params(r,q,t); m=p*t; h=h0+d
    assert h0>=m and 0<=d<D<=2*p and d<m
    L={i for i in range(m) if (i<p and i%k in S) or i%p in S}
    R={i for i in range(m) if i%k==0 or i<k}
    L|=set(range(m,2*h))-set(range(2*m,2*m+d));R|=set(range(m,2*h))
    assert 4*h-len(L)-len(R)==h
    full=(1<<(2*h))-1
    ll=sum_mask(L,L)&full; rr=sum_mask(R,R)&full; lr=sum_mask(L,R)&full
    assert ll==rr==full
    miss=[i for i in range(2*h) if not (lr>>i&1)]
    expect=[j*p+i for j in range(1,t) for i in range(p) if i%k not in S and i>=2*k-r]
    assert miss==expect and len(miss)==e//2
    assert max(miss,default=-1)<h
    if literal:
        n=4*h; A=L|{n-1-i for i in R}
        assert len(A)==n-h
        assert sum_mask(A,A).bit_count()==2*n-1
        assert sum_mask(A,{n-1-i for i in A}).bit_count()==2*n-1-e
    return h,e

cnt=0
for r,q,t in product(range(2,7),range(2,7),range(2,6)):
    D=params(r,q,t)[3]
    for d in (0,1,D-1):
        check(r,q,t,d,literal=r<=4 and q<=4 and t<=3);cnt+=1
best=min((params(r,q,t)[6],r,q,t,params(r,q,t)[7]) for r,q,t in product(range(2,30),range(2,40),range(2,40)) if params(r,q,t)[7]>(params(r,q,t)[6]-4)//3)
h,r,q,t,e=best
print('general family first within search',best,check(r,q,t))
m=295; X={0,2,3,5,6,9,11,12,14};Y={0,1,3,5}
L={i for i in range(m+1) if i%15 in {8,12} or i in X};R={i for i in range(m+1) if i%15 in {0,3,6,9,12} or i in Y}
h=2*(m+1)-len(L)-len(R);n=4*h
A=L|set(range(m+1,n-1-m))|{n-1-i for i in R}
e=sum_mask(A,A).bit_count()-sum_mask(A,{n-1-i for i in A}).bit_count()
assert (h,e)==(444,147)
print('period-15 witness',n,h,e,'bound',(h-4)//3)
print('PASS',cnt,'parameter/padding cases')
