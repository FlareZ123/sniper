"""Exact cube-root triple counts via 512 rational triangular cells.

The high-period application uses p prime.
"""

def floor_sum(n,m,a,b):
    """Sum floor((a*i+b)/m) for 0 <= i < n; a,b may be negative."""
    ans=0
    while True:
        qa,a=divmod(a,m);qb,b=divmod(b,m)
        ans+=qa*n*(n-1)//2+qb*n
        y=a*n+b
        if y<m:return ans
        n,b=divmod(y,m)
        m,a=a,m

def range_floor(lo,hi,m,a,b):
    if lo>hi:return 0
    return floor_sum(hi-lo+1,m,a,a*lo+b)

def ceildiv(a,b):return -((-a)//b)

def count_constant(p,omega):
    assert p>3 and p%2 and (omega*omega+omega+1)%p==0
    total=0
    inv2=pow(2,-1,p)
    for i in range(16):
        xl=i*p//16+1;xu=ceildiv((i+1)*p,16)-1
        for j in range(16):
            yl=j*p//16+1;yu=ceildiv((j+1)*p,16)-1
            for tau in (0,1):
                k=i+j+tau;s=k//16
                t=(s+tau)%2
                alpha=(i+t)%2;beta=(j+t)%2
                # x=2*h+alpha, y=2*v+beta, v=omega*h+b mod p.
                lo=ceildiv(xl-alpha,2);hi=(xu-alpha)//2
                b=(omega*alpha-beta)*inv2%p
                if tau==0:
                    # yl <= y <= C-x, lower triangle.
                    C=ceildiv((i+j+1)*p,16)-1
                    # upper v bound = -h+floor((C-alpha-beta)/2).
                    au=-1-omega;bu=(C-alpha-beta)//2-b
                    al=-omega;bl=(yl-beta-1)//2-b
                else:
                    # D-x <= y <= yu, upper triangle.
                    D=(i+j+1)*p//16+1
                    au=-omega;bu=(yu-beta)//2-b
                    al=-1-omega;bl=(D-alpha-beta-1)//2-b
                total+=range_floor(lo,hi,p,au,bu)-range_floor(lo,hi,p,al,bl)
    return total

def literal_constant(p,omega):
    def f(r):return (r+16*r//p)%2
    return sum(f(x)==f(omega*x%p)==f(omega*omega*x%p) for x in range(1,p))

def prime(n):
    from math import isqrt
    return n>=2 and (n==2 or n%2==1 and all(n%d for d in range(3,isqrt(n)+1,2)))

def root3(p):
    assert p%3==1
    for g in range(2,p):
        w=pow(g,(p-1)//3,p)
        if w!=1:return w

def small_cutoff_cases():
    expected=[(1,1),(2,2),(7,7),(21,21),(63,57),(152,152),(457,457),(1365,1365)]
    for a in range(2,10):
        H=3**(a-1);K=H//3;p=2*H+1;M=3*H
        hi=prime(p) and pow(2,K,p) not in (1,p-1)
        vals=[]
        for e in (0,1):
            offm=(e+M.bit_length())//2;offp=(e+p.bit_length())//2
            def v(m,j):
                r=pow(2,j,m);return (r+16*r//m)%2
            seq=[v(M,j+offm)^(v(p,j+offp) if hi else 0) for j in range(H)]
            vals.append(sum(not(seq[j]==seq[j+K]==seq[j+2*K]) for j in range(K)))
        assert tuple(vals)==expected[a-2],(a,vals)
    print("PASS all finite cutoff base cases a=2..9")

def main():
    from random import Random
    rng=Random(109)
    for _ in range(20000):
        n=rng.randrange(50);m=rng.randrange(1,100);a=rng.randrange(-200,201);b=rng.randrange(-200,201)
        assert floor_sum(n,m,a,b)==sum((a*i+b)//m for i in range(n))
    np=0
    for p in range(7,3000,6):
        if not prime(p):continue
        w=root3(p)
        a=count_constant(p,w);b=literal_constant(p,w)
        assert a==b,(p,w,a,b)
        assert count_constant(p,w*w%p)==a
        assert (p-1-a)%6==0,(p,w,a)
        np+=1
    print('PASS 20000 signed floor sums and',np,'literal prime cube-root comparisons')
    small_cutoff_cases()
    for a in range(2,31):
        H=3**(a-1);p=2*H+1;K=H//3
        # Only a necessary test for prime high order, not primality of p.
        w=pow(2,K,p)
        if (w*w+w+1)%p==0:omega=w
        elif (w*w-w+1)%p==0:omega=(-w)%p
        else:continue
        c=count_constant(p,omega)
        print('a',a,'p',p,'omega',omega,'constant',c,'nonconstant fraction',(p-1-c)/(p-1))
if __name__=='__main__':main()
