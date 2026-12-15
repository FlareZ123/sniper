"""Exact scalar certificate for the unconditional order-128 (23,23) theorem."""
from math import comb

def parts(n, m):
    if n == 0:
        yield ()
    for w in range(min(n, m), 0, -1):
        for tail in parts(n-w, w):
            yield (w,)+tail

def counts(p):
    dp = [1,0,0,0,0]
    for w in p:
        for i in range(4,w-1,-1):
            dp[i] += dp[i-w]
    return dp[4],dp[1]

def scalar_rows():
    for p in parts(17,17):
        f = sum(w*w for w in p)
        if len(p)<7 or f<57:
            continue
        P=p[0]
        assert P>=5
        c4,c1=counts(p)
        for S in (1,2):
            if len(p)<8-S//2:
                continue
            for l in range(S*c4+1):
                for k in range(S*c1+1):
                    if l+k>127 or (l-k-4)%8 or (l+k-4)%8:
                        continue
                    g=(4+l+k)//8
                    g0=(4+l-k)//8
                    if g<P or g0<1:
                        continue
                    Q2=f-4*g+9-k
                    if Q2<46 or Q2%2 or 2*Q2>32+12*g-k:
                        continue
                    for F0 in set(p+(0,)):
                        if not F0+1<=g0<=F0+9:
                            continue
                        if F0==P and g0!=g:
                            continue
                        if 4+9*g+3*k//4<f+F0:
                            continue
                        s0=g0-F0-1
                        if Q2<46+max(0,(s0*s0+1)//2-s0):
                            continue
                        yield (p,S,l,k,g,g0,Q2,F0)

expected = {
    ((9,2)+(1,)*6,2,56,12,9,6,52,2),
    ((9,2)+(1,)*6,2,56,12,9,6,52,1),
    ((9,)+(1,)*8,1,60,8,9,7,54,1),
    ((9,)+(1,)*8,2,56,12,9,6,50,1),
    ((9,)+(1,)*8,2,60,8,9,7,54,1),
    ((9,)+(1,)*8,2,84,0,11,11,54,9),
    ((9,)+(1,)*8,2,92,0,12,12,50,9),
    ((8,2)+(1,)*7,2,68,0,9,9,48,8),
    ((8,)+(1,)*9,1,68,0,9,9,46,8),
    ((8,)+(1,)*9,2,68,0,9,9,46,8),
}
rows=set(scalar_rows())
assert rows==expected,(rows-expected,expected-rows)
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def even_count(n,r,w):
    return sum(C(r,j)*C(n-r,w-j) for j in range(0,w+1,2))
assert [even_count(8,r,4) for r in (3,4,5)]==[35,38,35]
assert [even_count(7,r,4)+sum(C(r,j)*C(7-r,2-j) for j in range(3) if (j+b)%2==0) for b,r in ((0,3),(1,2),(1,3))]==[28,25,31]
assert [even_count(9,r,4) for r in (3,4)]==[60,66]
assert (126+3*(2*66-126))//4==36
assert 68-36>2**(6-2)
print("SUMMARY",len(rows),len({r[0] for r in rows}),"terminal bounds PASS")
