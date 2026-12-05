#!/usr/bin/env python3
"""Exact universal row certificate and independent diagnostics for k=4m-2,l=8m+1.
The gap compression lemma in the accompanying proof reduces the symbolic
coefficient comparisons for *all* m to 2 <= m <= 15. No CAS is used.
"""
from collections import Counter
from math import gcd


class P(dict):
    """Sparse Laurent polynomial in (z,M,I)."""
    @staticmethod
    def cast(v):
        return v if isinstance(v, P) else P({(0, 0, 0): v}) if v else P()

    def __add__(a, b):
        b = P.cast(b)
        c = Counter(a)
        c.update(b)
        return P({k: v for k, v in c.items() if v})

    __radd__ = __add__

    def __neg__(a):
        return P({k: -v for k, v in a.items()})

    def __sub__(a, b):
        return a + (-P.cast(b))

    def __rsub__(a, b):
        return P.cast(b) - a

    def __mul__(a, b):
        b = P.cast(b)
        c = Counter()
        for (x, y, z), v in a.items():
            for (p, q, r), w in b.items():
                c[x+p, y+q, z+r] += v*w
        return P({k: v for k, v in c.items() if v})

    __rmul__ = __mul__

    def __pow__(a, n):
        if n < 0:
            assert len(a) == 1
            (x, y, z), v = next(iter(a.items()))
            assert v == 1
            return P({(n*x, n*y, n*z): 1})
        b = P.cast(1)
        for _ in range(n):
            b = b*a
        return b

    def star(a):
        return P({(-x, -y, -z): v for (x, y, z), v in a.items()})

    def at_I1(a):
        c = Counter()
        for (x, y, _), v in a.items():
            c[x, y, 0] += v
        return P({k: v for k, v in c.items() if v})


def columns():
    z, M, I = [P({tuple(int(i == j) for j in range(3)): 1}) for i in range(3)]
    K, L = M*z**-1, M**2*z**2
    J = 1+z+z**2+z**3
    s, v, p = 1-K, 1-L, z*(1-M)
    Z0 = 1-z**4+z**3*(1-M*z**-4)
    Z = (1+K)*Z0+K**2*(1-z**4)
    ZI = z**3*(I-M*z**-4)

    def centered(s0, v0, p0, Z0):
        return z*((1+z)*(p0*v0+s0*Z0)-J*s0*v0)

    def medium(pos):
        s0, p0 = pos-K, z*(I-M)
        return centered(s0, v, p0, Z)-z*p0*(s-s0).star()+z**4*s0*(p-p0).star()

    def long(pos, Zt):
        v0 = pos-L
        return centered(s, v0, p, Zt)-z*Zt*(v-v0).star()+z**4*v0*(Z-Zt).star()

    out = {'O': centered(s, v, p, Z), 'e': medium(I*z**-1), 'f': medium(I),
           'X': long(z**2, ZI.at_I1()+K*Z0+K**2*(1-z**4)),
           'A': long(I*z, ZI+K*Z0+K**2*(1-z**4)),
           'B': long(I*z**2, ZI+K*Z0+K**2*(1-z**4)),
           'Y': long(K*z**2, K*ZI.at_I1()+K**2*(1-z**4)),
           'C': long(K*I*z, K*ZI+K**2*(1-z**4)),
           'D': long(K*I*z**2, K*ZI+K**2*(1-z**4)),
           'T': long(K**2*z**2, P()), 'U': long(K**2*z**3, P())}
    # This support test is part of the proof of the 15-bound, not an estimate.
    assert all(0 <= x <= 6 and 0 <= y <= 3 and abs(i) <= 1
               for col in out.values() for x, y, i in col)
    return out


def row_specs(m):
    # (s = 4*a*m+4*j+c, RHS coefficient vector). For fixed rows j=0.
    def R(*pairs):
        c = Counter()
        for name, value in pairs:
            c[name] += value
        return {k:v for k,v in c.items() if v}
    def f(j):
        return 'f'+str(j) if j else 'O'
    yield (0,0,3), R(('O',1),('X',-1),('T',-1),('U',-1))
    yield (0,0,4), R(('O',1),('X',-1))
    yield (1,0,2), R(('X',1),('Y',-2),('U',-1))
    yield (3,0,0), R((f(m-1),-1),('T',1))
    yield (3,0,1), R((f(m-1),-1),('T',2),('U',1))
    for j in range(1,m):
        e,fj,A,B,C,D = [a+str(j) for a in ('e','f','A','B','C','D')]
        ebar,Abar,Bbar,Dbar = [a+str(m-j) for a in ('e','A','B','D')]
        yield (0,j,1), R((f(j-1),1),(A,-1),(Bbar,1),(C,-1))
        yield (0,j,2), R((ebar,1),(A,-1),(B,-1),(Abar,1),(D,-1),(Dbar,-1))
        yield (0,j,4), R((e,1),(fj,1),(A,-1),(B,-1))
        yield (1,j,2), R((e,1),(A,2),(B,1),(Abar,-1),(Bbar,-1),(C,-1),(D,-1))
        yield (1,j,3), R((e,1),(fj,1),(A,1),(B,1),(C,-1),(D,-1))
        yield (2,j,0), R((f(j-1),-1),(C,1))
        yield (2,j,1), R((f(j-1),-1),(C,2),(D,1))


def column_names(m):
    for name in ('O','X','Y','T','U'):
        yield name, name, 0
    for name in ('e','f','A','B','C','D'):
        for i in range(1,m):
            yield name+str(i), name, i


def exact_universal_rows():
    H=columns()
    count=0
    for m in range(2,16):
        for (a,j,c), rhs in row_specs(m):
            s=4*a*m+4*j+c
            for name, kind, i in column_names(m):
                got=sum(v for (x,y,h),v in H[kind].items() if x+4*y*m+4*h*i <= s)
                assert got==rhs.get(name,0), (m,s,name,got,rhs)
                count+=1
    return count


def arms(m):
    k,K=4*m-2,4*m-1
    l=2*K+3
    dB=[1,-1,0,0]*(m-1)+[1,-1]
    period=[-1,0,1]+[-1,0,0,1]*(m-1)
    dC=period*2+[-1,0,0]
    assert len(dB)==k and len(dC)==l
    return dB,dC


def literal_rows(m):
    dB,dC=arms(m); k,l=len(dB),len(dC); K=k+1; n=k+l+2
    d=[0,1]+dB+dC
    common={0:'O',2+k+1:'X',2+k+K+1:'Y',2+k+2*K+1:'T',2+k+2*K+2:'U'}
    for j in range(1,m):
        common[4*j]='e'+str(j); common[4*j+1]='f'+str(j)
        for p,a,b in ((0,'A','B'),(K,'C','D')):
            common[2+k+p+4*j]=a+str(j); common[2+k+p+4*j+1]=b+str(j)
    assert set(common)=={i for i,v in enumerate(d) if v==0}
    F=[Counter() for _ in range(n+1)]; first=[0]*(n+1)
    def add(vertices):
        s=len(vertices); delta=sum(d[v] for v in vertices); first[s]+=delta
        if delta:
            F[s].update({common[v]:delta for v in vertices if v in common})
    for start, length in ((2,k),(2+k,l)):
        for i in range(start,start+length):
            for j in range(i+1,start+length+1):
                add(list(range(i,j)))
    add([1])
    for a in range(2):
        for p in range(k+1):
            for q in range(l+1):
                add([0]+([1] if a else [])+list(range(2,2+p))+list(range(2+k,2+k+q)))
    assert not any(first)
    for (a,j,c),rhs in row_specs(m):
        s=4*a*m+4*j+c
        got=F[s].copy()
        if s>=4:got.subtract(F[s-4])
        assert {k:v for k,v in got.items() if v}==rhs,(m,s,got,rhs)
    return len(list(row_specs(m)))


def histogram(a,s=13):
    u=(1,1,'10101001'*a+'10','011'+'00110101'*a+'011'+'01010011'*a+'010')
    v=(1,0,'01100101'*a+'01','110'+'10101100'*a+'110'+'11001010'*a+'110')
    def hist(w):
        o,leaf,b,c=w; k,l=len(b),len(c)
        h=Counter()
        for word in (b,c):
            h.update(word[i:i+s].count('1') for i in range(len(word)-s+1))
        for j in range(2):
            for p in range(k+1):
                q=s-1-j-p
                if 0<=q<=l:h[o+j*leaf+b[:p].count('1')+c[:q].count('1')]+=1
        return h
    d=hist(u);d.subtract(hist(v))
    return {k:v for k,v in d.items() if v}


def main():
    n=exact_universal_rows()
    checks=sum(literal_rows(m) for m in range(2,10))
    for a in range(2,30):assert histogram(a)=={6:1,7:-3,8:3,9:-1}
    print(f'PASS {n} universally exhaustive symbolic column comparisons, {checks} literal row comparisons, 28 parity histogram diagnostics')

if __name__=='__main__':main()
