from math import gcd

def ceildiv(x,y): return -((-x)//y)

def delta(a,h,d,k,s,m):
    p=max(0,-m,ceildiv(m-a*s,k-1),ceildiv(a*s-k*m,k-1))
    # valid for s>=0; reverse displacement if s<0
    return p+max(0,s*d+h*m,m,-s*d-(h-1)*m)

def delta1(a,h,d,k,m):return delta(a,h,d,k,1,m)

def minimum_m(a,h,d,k):
    v_num,v_den = (-d,h) if h>=2 else (a,k)
    opts=[v_num//v_den,ceildiv(v_num,v_den)]
    return min(opts,key=lambda m:delta1(a,h,d,k,m))

def pair(a,h,d,k,q,r,l):
    w=r+a*l
    lo=ceildiv(w+a,k)-min(w,(q-d*l)//h)
    hi=min(w+a,(q-d*(l+1))//h)-ceildiv(w,k)
    assert lo<=hi,(a,h,d,k,q,r,l,lo,hi)
    m=min(hi,max(lo,minimum_m(a,h,d,k)))
    return delta1(a,h,d,k,m)

def lastlevel(a,h,d,k,q,r):
    P=k//gcd(a,k);A=P*d+h*(a*P//k)
    return max((j+P*((q-d*j-h*ceildiv(r+a*j,k))//A) for j in range(P) if q>=d*j+h*ceildiv(r+a*j,k)),default=-1)

def unique_or_2(k,w,y):
    return 2 if k>=3 and y>=2 and y+2<=w<=k*y-2 else 0

def cat_formula(a,h,d,k,q,r):
    if k==1:
        if q<h*r:return None
        return a*h+d if q>=d+h*(r+a) else 0
    L=lastlevel(a,h,d,k,q,r)
    if L<0:return None
    if L==0:
        yl=ceildiv(r,k);yu=min(r,q//h)
        if yl<yu:return h+1
        return unique_or_2(k,r,yl)
    return max(h+1,pair(a,h,d,k,q,r,0),pair(a,h,d,k,q,r,L-1))

def bound_l(a,h,d,k):
    B=(2*d-1)//h+ceildiv(a,k)
    return max(2*k,2+ceildiv(2*(B+1),a))

def spectrum(a,h,d,k):
    assert 1<=k<a and gcd(a,d)==1 and min(a,h,d,k)>0
    if k==1:return {0,a*h+d}
    ans={0}
    P=k//gcd(a,k);L0=bound_l(a,h,d,k)
    for r in range(a):
        for L in range(L0+P):
            q0=L*d+h*ceildiv(r+a*L,k)
            q1=(L+1)*d+h*ceildiv(r+a*(L+1),k)
            # last level L precisely for q0<=q<q1
            for q in range(q0,q1):
                ans.add(cat_formula(a,h,d,k,q,r))
    return ans

if __name__=='__main__':
    import random
    from experiment import cat
    rng=random.Random(68053)
    for a,h,d,k in [(5,2,1,2),(7,3,1,3),(7,4,2,3),(10,4,1,4),(12,4,5,3),(11,6,1,5),(11,8,2,4),(8,9,1,7),(9,2,1,2),(8,2,3,2),(7,2,1,2),(11,3,2,3),(15,5,2,4),(13,12,1,6),(15,4,2,5),(13,3,1,12)]:
        print((a,h,d,k), sorted(spectrum(a,h,d,k)),flush=True)
    count=0
    for a in range(3,10):
     for k in range(2,a):
      for h in range(1,5):
       for d in range(1,6):
        if gcd(a,d)>1:continue
        for q in range(2*h*ceildiv(a,k)+2*d+2*h+1):
         for r in range(a):
            x=cat(a,h,d,k,q,r);y=cat_formula(a,h,d,k,q,r)
            assert x==y,(a,h,d,k,q,r,x,y)
            count+=1
    print('MST all small',count,flush=True)
    for _ in range(2000):
        a=rng.randrange(3,101);k=rng.randrange(2,a);h=rng.randrange(1,101);d=rng.randrange(1,101)
        if gcd(a,d)>1:continue
        r=rng.randrange(a);L0=bound_l(a,h,d,k);P=k//gcd(a,k);L=rng.randrange(L0,10000+L0)
        q0=L*d+h*ceildiv(r+a*L,k);q1=(L+1)*d+h*ceildiv(r+a*(L+1),k);t=rng.randrange(q1-q0)
        L2=L0+(L-L0)%P;q2=L2*d+h*ceildiv(r+a*L2,k)+t
        x=cat_formula(a,h,d,k,q0+t,r);y=cat_formula(a,h,d,k,q2,r)
        assert x==y,(a,h,d,k,r,L,L2,t,x,y)
    print('large levels periodic compression pass',flush=True)
