from math import isqrt
from functools import lru_cache

def board(n):
    assert n>=4 and n%2==0
    h={n//2-1,n//2}
    return [(x,y) for x in range(n) for y in range(n) if not (x in h and y in h)]

def signed_rows(n):
    cells=board(n)
    white={v:i for i,v in enumerate(v for v in cells if sum(v)%2)}
    return [{white[q]:1 if q[0]!=x else (-1)**x
             for q in ((x+1,y),(x-1,y),(x,y+1),(x,y-1)) if q in white}
            for x,y in cells if (x+y)%2==0]

def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))

def detmod(rows,p):
    a=[{j:v%p for j,v in row.items()} for row in rows]; det=1
    for i in range(len(a)):
        k=next((k for k in range(i,len(a)) if i in a[k]),None)
        if k is None: return 0
        if k!=i: a[k],a[i]=a[i],a[k]; det=-det
        pivot=a[i][i]; det=det*pivot%p; inv=pow(pivot,-1,p)
        tail=[(j,v) for j,v in a[i].items() if j>i]
        for k in range(i+1,len(a)):
            val=a[k].pop(i,0)
            if val:
                f=val*inv%p
                for j,v in tail:
                    new=(a[k].get(j,0)-f*v)%p
                    if new: a[k][j]=new
                    else: a[k].pop(j,None)
    return det%p

def exact(n):
    rows=signed_rows(n); bound=2**len(rows); a,M=0,1; p=2**31-1; count=0
    while M<=2*bound:
        while not prime(p): p-=2
        b=detmod(rows,p)
        a+=M*((b-a)*pow(M,-1,p)%p); M*=p; p-=2; count+=1
    a=a if 2*a<M else a-M
    assert abs(a)<=bound
    return abs(a),count

def direct(n):
    cells=board(n); index={v:i for i,v in enumerate(cells)}
    adj=[sum(1<<index[w] for w in ((x+1,y),(x-1,y),(x,y+1),(x,y-1)) if w in index) for x,y in cells]
    @lru_cache(None)
    def f(mask):
        if not mask: return 1
        bit=mask&-mask; i=bit.bit_length()-1; other=mask^bit; cand=adj[i]&other; total=0
        while cand:
            b=cand&-cand; cand^=b; total+=f(other^b)
        return total
    return f((1<<len(cells))-1)

if __name__=='__main__':
    for n in (4,6,8,10,12):
        x,c=exact(n); assert x==direct(n); print(n,x,c)
    x,c=exact(30); print(30,x,c)
    assert x==18391029864206715222143746901474259267028227271837020378539199427592498666347751704609685865745242117744640000
    y=isqrt(x//2**14); assert x==2**14*y*y and y%2==1; print('odd factor',y)
