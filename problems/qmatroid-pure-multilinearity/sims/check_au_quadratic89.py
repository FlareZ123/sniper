"""Exhaustive binary quadratic-head quotient certificate; pure Python."""
def mul(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return r
def digits(m):return [(m>>(2*i))&3 for i in range(4)]
def low(m):
    a,b,c,d=digits(m)
    return sum((mul(a,x)^mul(b,y)^mul(x,x)==0) and
               (mul(c,x)^mul(d,y)^mul(y,y)==0)
               for x in range(4) for y in range(4))>=4
def full(a):
    w,x,y,z=([0,3,1,2][d] for d in digits(a))
    return mul(w,z)!=mul(x,y)
def rank(vs):
    basis={}
    for v in vs:
        while v:
            i=v.bit_length()-1
            if i in basis:v^=basis[i]
            else:basis[i]=v;break
    return len(basis)
bad=[m for m in range(256) if low(m)]
assert len(bad)==30
count=0
for a in range(256):
    if not full(a):continue
    count+=1
    for b in (0,1):
        xs=[m for m in bad if (a&m).bit_count()%2==b]
        assert rank(m^xs[0] for m in xs)==7
assert count==180
print("PASS: 256 matrices, 30 bad matrices, 180 full-rank masks, 360 affine slices")
print(bad)
