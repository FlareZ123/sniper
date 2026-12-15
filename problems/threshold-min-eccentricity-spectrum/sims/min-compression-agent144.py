"""Exact finite regression for modular creation-run compression (A144)."""
from itertools import product
import random

def normalize(word, ell):
    """D=1, I=0; return endpoint factors (l^u,y^v), and reduced word."""
    stack = []
    cnt = [0, 0]
    for d, k in word:
        k %= ell
        if k == 0:
            cnt[d] += 1
            continue
        if len(stack) == 1 and stack[0][1] == 1:
            stack[0] = (d, 1)
        if stack and stack[-1][0] == d:
            _, old = stack.pop()
            cnt[d] += 1
            k = (k + old) % ell
            if k == 0:
                cnt[d] += 1
                continue
        stack.append((d, k))
    if len(stack) == 1 and stack[0][1] == 1:
        stack[0] = (1, 1)
    return *cnt, stack

def center(word, ell):
    p = v = 1
    for d, k in word:
        if d:
            p, v = (p-2*k*v) % ell, v
        else:
            p, v = -p % ell, (2*k*p-v) % ell
    return p, v

def predicted(word, ell, t, e):
    u, v, red = normalize(word, ell)
    n = len(red)
    p0, v0 = center(red, ell)
    assert u+v+n == len(word)
    assert not red or all(k for _, k in red)
    assert n <= 1 or red[0][1] != 1
    assert all(red[j][0] != red[j-1][0] for j in range(1, n))
    if t % ell == 0:
        d0 = bool(red and (red[-1][0] == 0 or (n == 1 and red[-1][1] == 1)))
        a, b, c = u+d0, v, 1+(p0 == 0)
    elif (t+2) % ell == 0:
        c = (p0+v0) % ell == 0
        if red and red[-1][0]:
            k = red[-1][1]
            if n == 1:
                d0, d1 = (2*k-3) % ell == 0, (2*k-1) % ell == 0
            else:
                d0 = d1 = (2*k-1) % ell == 0
            a, b = u+1+d0, v+d1
        elif red:
            a, b = u+1, v-1
        else:
            a, b = u+1+(ell == 3), v-1
    else:
        raise ValueError('prime must divide t(t+2)')
    assert b >= e
    return a, b-e, int(c), 2*min(a, b-e)+int(c), n

# Independent dense univariate polynomial arithmetic in centered s.
def trim(a):
    while a and not a[-1]:
        a.pop()
    return a

def add(a,b,m):
    c = [0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i] += x
    for i,x in enumerate(b): c[i] += x
    return trim([x%m for x in c])

def scale(a,c,m):
    return trim([x*c%m for x in a])

def mul1(a,c,m):
    return add(scale(a,c,m), [0]+a if a else [], m)

def divrem(a,b,m):
    a=a[:]; q=[0]*max(0,len(a)-len(b)+1)
    inv=pow(b[-1],-1,m)
    while a and len(a)>=len(b):
        j=len(a)-len(b); c=a[-1]*inv%m; q[j]=c
        for i,x in enumerate(b): a[i+j]=(a[i+j]-c*x)%m
        trim(a)
    return trim(q),a

def gcd(a,b,m):
    while b: a,b=b,divrem(a,b,m)[1]
    return scale(a,pow(a[-1],-1,m),m)

def transfer(word,ell):
    p=v=[1]
    for d,k in word:
        if d: p,v=add(mul1(p,1,ell),scale(v,-2*k,ell),ell),mul1(v,1,ell)
        else: p,v=mul1(p,-1,ell),add(scale(p,2*k,ell),mul1(v,-1,ell),ell)
    return p,v

def poly_g(word,ell,t):
    p,v=transfer(word,ell)
    w,rem=divrem(v,[1,1],ell);assert not rem
    half=t*pow(2,-1,ell)%ell
    return add(mul1(p,half,ell),scale(mul1(w,-1,ell),-half,ell),ell)

def valuation(p, factor, ell):
    n=0
    while len(p)>1:
        q,r=divrem(p,factor,ell)
        if r: break
        p=q;n+=1
    return n

def check(word,ell):
    u,v,red=normalize(word,ell)
    assert u+v+len(red)==len(word)
    pp,vv=transfer(red,ell)
    for c,n in ((-1,u),(1,v)):
        for _ in range(n): pp,vv=mul1(pp,c,ell),mul1(vv,c,ell)
    assert (pp,vv)==transfer(word,ell),(word,ell,red)
    for t in (0,-2):
        g=poly_g(word,ell,t)
        a,b,c=(valuation(g,x,ell) for x in ([-1,1],[1,1],[0,1]))
        for e in range(1+bool(b)):
            actual=g[:]
            if e: actual,rem=divrem(actual,[1,1],ell); assert not rem
            refl=[((-1)**i*x)%ell for i,x in enumerate(actual)]
            deg=len(gcd(actual,refl,ell))-1
            out=predicted(word,ell,t,e)
            assert out[:4]==(a,b-e,c,deg),(word,ell,t,e,red,out,(a,b-e,c,deg))
            if len(word)-out[4]<=2 and not e: assert deg<=5
            if len(word)==7 and not e and deg>=6:
                even_gate=2*min(a,b)+2*(c//2)
                if even_gate>=6:
                    assert out[4]<=4
                    if out[4]==4:
                        if t==0:
                            assert (u,v,red[-1][0],c)==(1,2,0,2)
                        else:
                            assert (u,v,red[-1][0],2*red[-1][1]%ell)==(1,2,1,1)

def main():
    rng=random.Random(144)
    count=0
    for ell,max_r in ((3,8),(5,6),(7,5)):
        for r in range(2,max_r+1):
            kinds=[(r-i)%2 for i in range(r)] # last D
            for sizes in product(range(ell),repeat=r):
                check(list(zip(kinds,sizes)),ell); count+=1
        print('exhaustive',ell,max_r,'cumulative',count,flush=True)
    for _ in range(6000):
        ell=rng.choice((3,5,7,11,13,17,19,101));r=rng.randint(2,22)
        kinds=[(r-i)%2 for i in range(r)]
        sizes=[rng.randrange(ell) for _ in range(r)]
        check(list(zip(kinds,sizes)),ell);count+=1
    print('PASS',count,'independent transfer/valuation/GCD regressions',flush=True)

if __name__=='__main__':main()
