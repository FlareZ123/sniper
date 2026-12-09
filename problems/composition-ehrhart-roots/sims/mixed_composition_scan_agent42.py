"""Finite-a search for mixed-composition root obstructions. All sign tests exact."""
from math import comb
from functools import lru_cache
import random,sys,json

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): z[i+j]+=x*y
    return tuple(z)

@lru_cache(maxsize=2048)
def rising(a,b,j):
    if j==0:return (1,)
    p=rising(a,b,j-1)
    return mul(p,(b+j-1,a))

def pack(p,w):return int.from_bytes(b''.join(v.to_bytes(w,'little') for v in p),'little')
def unpack(v,w,n):
    b=v.to_bytes(w*n,'little');return [int.from_bytes(b[i*w:(i+1)*w],'little') for i in range(n)]

def residual(a,tail):
    m=sum(tail);n=a+m;s=a
    hs=[rising(a,a,j) for j in range(m+1)]
    for r in tail:
        rs=[rising(r,0,k) for k in range(n-s+1)]
        # Every coefficient is sum of at most (m+1)^2 positive products.
        bits=max(max(p).bit_length() for p in hs)+max(max(p).bit_length() for p in rs)+comb(n,min(m,n//2)).bit_length()+2*(m+1).bit_length()+2
        w=(bits+7)//8;hp=[pack(p,w) for p in hs];rp=[pack(p,w) for p in rs]
        new=[]
        for j in range(n-s-r+1):
            value=sum(comb(s+r+j,r+j-l)*hp[l]*rp[r+j-l] for l in range(r+j+1))
            new.append(unpack(value,w,s+r-a+j+1))
        s+=r;hs=new
    return tuple(v*(-1)**(m-i) for i,v in enumerate(hs[0]))

def eval_scaled(p,k,d):
    v,power=0,1
    for c in reversed(p):
        v=v*k+c*power;power*=d
    return v

def grid_count(p,d):
    prev=0;n=0;z=0
    for k in range(d+1):
        v=eval_scaled(p,k,d)
        if v==0:z+=1;continue
        sign=1 if v>0 else -1
        if prev and sign!=prev:n+=1
        prev=sign
    return n,z

def generate(m,rng):
    mode=rng.randrange(8)
    if mode==0:
        cuts=sorted(rng.sample(range(1,m),rng.randrange(1,m)))
        return tuple(y-x for x,y in zip([0]+cuts,cuts+[m]))
    if mode==1:
        return (rng.randrange(1,m),)
    if mode==2:
        r=rng.randrange(2,min(m,8));s=rng.randrange(1,min(m,8))
        t=[r,s]*(m//(r+s));return tuple(t)
    if mode==3:
        r=rng.randrange(2,min(m,12)); t=[r]*(m//r)
        if len(t)>2:t[rng.randrange(len(t))]=rng.randrange(1,r)
        return tuple(t)
    if mode==4:
        r=rng.randrange(1,m);return (r,)+(1,)*(m-r-1)+(1,)
    if mode==5:
        return tuple([1]*(m//2)+[m-m//2])
    if mode==6:
        r=rng.randrange(2,min(m,8));return tuple([r]*(m//r))
    t=[];s=0
    while s<m:
        r=rng.randrange(1,min(m-s,6)+1);t.append(r);s+=r
    return tuple(t)

if __name__=='__main__':
    seed=int(sys.argv[1]); count=int(sys.argv[2]); maxm=int(sys.argv[3]);rng=random.Random(seed)
    for i in range(count):
        m=rng.randint(13,maxm);a=rng.choice([1,1,1,2,2,3,5,7,10,20,50,100,1000]);tail=generate(m,rng)
        if sum(tail)<m:tail=tail+(m-sum(tail),)
        p=residual(a,tail)
        for d in [4*m,16*m,64*m]:
            c,z=grid_count(p,d)
            if c==m:break
        if c!=m:
            from sympy import Poly, symbols
            u=symbols('u');q=Poly.from_list(list(p[::-1]),u);c0=q.count_roots(0,1)
            print('GRID FAIL',seed,i,a,tail,'degree',m,'grid',c,'zeros',z,'exact',c0,flush=True)
            if c0!=m:
                open('candidate42.json','w').write(json.dumps([a,tail,p,c0]));break
        elif i%10==0:print('PASS',seed,i,a,m,flush=True)
    else:print('DONE',seed,count,maxm,flush=True)
