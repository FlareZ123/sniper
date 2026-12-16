"""Independent literal Q6.5 field checks, Python 3, no dependencies.
Frozen A98 witness data, independent product/reduction and original g.
"""
from math import lcm

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def mul(a,b,p):
    c=0
    while b:
        if b&1: c^=a
        a<<=1;b>>=1
    return rem(c,p)

def power(a,n,p):
    v=1
    while n:
        if n&1:v=mul(v,a,p)
        a=mul(a,a,p);n>>=1
    return v

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

def irreducible(p):
    d=p.bit_length()-1
    a=2
    for i in range(1,d+1):
        a=mul(a,a,p)
        if i<=d//2 and gcd(a^2,p)!=1:return False
    return a==2

# e,d,r,p,a,b,z, from FK65Subfield98.lean at frozen blob 3f4a029513d0fe22db666ecaceffeb908b9ed9ef
rows=[tuple(map(int,s.split())) for s in """4 4 1 19 6 8 7
4 4 3 19 2 9 8
4 8 2 283 4 33 243
4 8 6 283 15 20 211
4 16 4 65579 104 232 34466
4 16 12 65579 91 305 10034
4 32 8 4294967437 336412070 2021045118 1926479381
4 32 24 4294967437 2151641217 3608333028 3430397227
5 5 1 37 6 8 17
5 5 3 37 11 12 24
5 5 4 37 2 10 8
5 15 12 32771 201 302 3171
5 20 12 1048585 785749 938506 822617
5 25 5 33554441 18422557 22518995 28660301
5 25 10 33554441 14757912 15280883 20403569
5 25 15 33554441 4723905 8408358 13971897
5 25 20 33554441 6673768 32171303 6577355
6 3 1 11 1 2 1
6 3 2 11 0 3 0
6 9 3 515 3 7 439
6 9 6 515 12 29 10
6 27 9 134217767 706647 57705403 103468327
6 27 18 134217767 35274595 115017236 62562917
7 7 1 131 5 12 69
7 7 2 131 17 28 119
7 7 3 131 10 20 54
7 7 4 131 9 20 103
7 7 5 131 0 12 0
7 7 6 131 5 12 116
8 8 1 283 47 48 37
8 8 2 283 9 32 94
8 8 3 283 15 52 26
8 8 5 283 33 38 41
8 8 6 283 8 24 250
8 8 7 283 3 15 172
8 16 4 65579 132 169 3772
8 16 12 65579 222 239 36001
8 32 8 4294967437 1705509212 1775129468 1406288036
8 32 24 4294967437 2618133811 4205767558 2172700809
9 9 1 515 3 8 11
9 9 2 515 13 50 394
9 9 4 515 24 38 307
9 9 5 515 28 38 406
9 9 7 515 12 22 47
9 9 8 515 16 74 494
9 27 3 134217767 86113770 130407075 82015117
9 27 6 134217767 94556925 99687034 47425630
9 27 12 134217767 59452022 71859611 72963627
9 27 15 134217767 8692640 85228292 102459936
9 27 21 134217767 84149075 98119594 131211126
9 27 24 134217767 10596357 118053896 15755441
10 5 1 37 7 17 3
10 5 2 37 2 10 20
10 5 3 37 2 3 20
10 5 4 37 6 18 31
10 25 5 33554441 23990171 27148522 30812010
10 25 10 33554441 254357 12974575 2728860
10 25 15 33554441 7147156 23976176 8843557
10 25 20 33554441 3906244 4093246 23147033
11 11 1 2053 19 164 593
11 11 2 2053 21 62 1415
11 11 3 2053 128 176 642
11 11 4 2053 30 56 140
11 11 5 2053 31 122 360
11 11 6 2053 60 66 1177
11 11 7 2053 14 42 353
11 11 8 2053 13 70 862
11 11 9 2053 33 76 482
11 11 10 2053 30 86 1555
13 13 1 8219 106 134 4426
13 13 2 8219 3 84 3955
13 13 3 8219 158 174 2005
13 13 4 8219 80 184 1922
13 13 5 8219 277 308 6343
13 13 6 8219 99 148 1175
13 13 7 8219 231 244 841
13 13 8 8219 89 128 6226
13 13 9 8219 81 110 6287
13 13 10 8219 18 172 5800
13 13 11 8219 9 74 5648
13 13 12 8219 35 94 5377""".splitlines()]
assert len(rows)==81

def fsource(x,e,k,p):
    d=p.bit_length()-1
    q=1<<(k%d)
    frob=[x]
    for i in range(e+1):frob.append(power(frob[-1],q,p))
    assert frob[e]==x
    t=0
    for v in frob[:e]:t^=v
    s2=x^frob[1]
    z=power(s2,(q-2)%((1<<d)-1),p) if s2 else 0
    g=frob[e-1]^mul(mul(x^t,frob[e-1]^t,p),z,p)
    return power(g,q,p)

def check_subfields():
    moduli={p for e,d,r,p,a,b,z in rows}
    assert len(moduli)==14
    for p in moduli:assert irreducible(p),p
    for e,d,r,p,a,b,z in rows:
        assert p.bit_length()-1==d and e*r%d==0 and 0<=a<b<1<<d
        k=r+d
        assert fsource(a,e,k,p)==fsource(b,e,k,p)==z,(e,d,r)
    for e in (4,5,6,7,8,9,10,11,13):
        erows=[(d,r) for E,d,r,*_ in rows if E==e]
        period=lcm(*(d for d,r in erows))
        allowed={k for k in range(period) if not any(k%d==r for d,r in erows)}
        if e in (4,8):want={k for k in range(period) if k%16==0}
        elif e==5:want={k for k in range(period) if k%25==0 or (k%5==2 and k%3 and k%4)}
        elif e==6:want={k for k in range(period) if k%27==0}
        elif e==10:want={k for k in range(period) if k%25==0}
        else:want={k for k in range(period) if k%e==0}
        assert allowed==want,(e,period,allowed^want)
        print('residue coverage',e,period,len(allowed),'k=2,3 allowed:',2%period in allowed,3%period in allowed)
    print('subfields PASS',len(rows),len(moduli))

def positive():
    p=next(p for p in (1<<20|1|(1<<i) for i in range(1,20)) if irreducible(p))
    def basis_image(fn):
        basis={};ker=[]
        for i in range(20):
            v=fn(1<<i);a=1<<i
            while v:
                j=v.bit_length()-1
                if j not in basis:basis[j]=(v,a);break
                w,b=basis[j];v^=w;a^=b
            if not v:ker.append(a)
        return basis,ker
    def solve(basis,v):
        x=0
        while v:
            j=v.bit_length()-1
            assert j in basis
            w,a=basis[j];v^=w;x^=a
        return x
    def span(B):
        out=[0]
        for b in B:out += [v^b for v in out]
        return out
    _,K=basis_image(lambda x:power(x,1024,p)^x)
    image,F4=basis_image(lambda x:power(x,4,p)^x)
    sub=span(K);base=span(F4)
    assert len(set(sub))==1024 and len(set(base))==4
    n=3+2*4**2+4**4+4**6
    out=[]
    for x in sub:
        X=solve(image,x)
        assert power(X,4,p)^X==x
        y=0
        for a in base:y^=power(X^a,n,p)
        assert power(y,1024,p)==y
        assert power(y,4,p)==fsource(x,5,2,p)
        out.append(y)
    assert len(set(out))==1024
    print('literal defining sum positive PASS',hex(p),n,len(out),'base',base)
    p10=next(p for p in range((1<<10)+1,1<<11,2) if irreducible(p))
    out10=[fsource(x,5,2,p10) for x in range(1024)]
    assert len(set(out10))==1024
    print('displayed source positive PASS',hex(p10))

if __name__=='__main__':
    check_subfields();positive()
