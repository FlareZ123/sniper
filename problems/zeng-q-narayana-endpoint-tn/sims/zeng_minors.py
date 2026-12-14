import sys,math,time,random
from functools import lru_cache

@lru_cache(None)
def poly(n,k,typ):
    if k<0 or k>n:return [0]
    if k==0 or k==n:return [1]
    a,b=k,n-k;d=2*a*b;h=d//2;c=[1]+[0]*h
    for i in range(1,n+typ+1):
        e=(i<=n)+(i<=n+typ)-(i<=a)-(i<=b)-(i<=typ+a)-(i<=typ+b)+(i<=typ)
        for _ in range(max(e,0)):
            for j in range(h,i-1,-1):c[j]-=c[j-i]
        for _ in range(max(-e,0)):
            for j in range(i,h+1):c[j]+=c[j-i]
    assert min(c)>=0
    return c+c[(d-1)//2::-1] if d else [1]

def det_bareiss(a):
    a=[row[:] for row in a];n=len(a);sign=1;last=1
    for k in range(n-1):
        if a[k][k]==0:
            t=next((i for i in range(k+1,n) if a[i][k]),None)
            if t is None:return 0
            a[k],a[t]=a[t],a[k];sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=a[i][j]*pivot-a[i][k]*a[k][j]
                a[i][j],rem=divmod(num,last)
                assert rem==0
        for i in range(k+1,n):a[i][k]=0
        last=pivot
    return sign*a[-1][-1]

def minor(rows,cols,typ,square):
    p=[[poly(n+k if square else n,k,typ) for k in cols] for n in rows]
    bound=math.factorial(len(rows))*math.prod(max(sum(x) for x in row) for row in p)
    if bound==0:return [0]
    width=max(1,(bound.bit_length()+8)//8);B=1<<(8*width)
    enc=[[int.from_bytes(b''.join(c.to_bytes(width,'little') for c in x),'little') for x in row] for row in p]
    z=det_bareiss(enc)
    if z==0:return [0]
    # The leading coefficient has the sign of z because B>2*bound.
    sign=1 if z>0 else -1
    raw=abs(z).to_bytes((abs(z).bit_length()+7)//8,'little')
    p=[];carry=0
    for i in range(0,len(raw),width):
        c=int.from_bytes(raw[i:i+width],'little')+carry
        if c>=B//2:p.append(sign*(c-B));carry=1
        else:p.append(sign*c);carry=0
    assert carry==0
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def check(rows,cols,typ,square):
    p=minor(rows,cols,typ,square)
    return next(((i,x) for i,x in enumerate(p) if x<0),None)

if __name__=='__main__':
    rng=random.Random(68); t0=time.time();count=0
    maxn=int(sys.argv[1]) if len(sys.argv)>1 else 17; trials=int(sys.argv[2]) if len(sys.argv)>2 else 2000
    for j in range(trials):
        typ=rng.randrange(2);square=rng.randrange(2);r=rng.randint(3,6)
        rows=sorted(rng.sample(range(maxn+1),r));cols=sorted(rng.sample(range(maxn+1),r))
        if not square and any(k>n for n,k in zip(rows,cols)):continue
        res=check(rows,cols,typ,square);count+=1
        if res:print('COUNTEREXAMPLE',typ,square,rows,cols,res,flush=True);exit()
        if count%25==0:print('PASS',count,'time',time.time()-t0,flush=True)
    print('PASS total',count,'time',time.time()-t0)
