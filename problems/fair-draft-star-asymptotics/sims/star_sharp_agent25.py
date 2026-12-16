"""Exact arithmetic diagnostics for Agent25's sharpened star proof.
The manuscript's inequalities prove the theorem; finite checks of b=5..27
and the high-leaf prefix table are part of the proof.
"""
from fractions import Fraction as F
from itertools import combinations

N0 = 495

def walk(word, observer, target):
    final = max(t for t, a in enumerate(word) if a == target)
    H, h = [], 0
    for t, a in enumerate(word):
        h += -1 if a == observer else int(a == target and t != final)
        H.append(h)
    J = H.copy()
    for t in range(len(word)-2, -1, -1):
        J[t] = max(J[t], J[t+1])
    return H, J

def constants():
    N = N0
    n = N+1
    assert F(47,10)**4 < n
    assert (27-F(6)-F(950,47))*n > 24
    assert 4*n-1 > 27*29
    for b in range(5,28):
        d = F((b-1)**2-b+4,2)
        U = (b-1)**2+2*b+F(b+1,2)
        denom = F(N*(4*b-14),8)-b-F(1,2)
        assert denom > 0
        E = F((b-1)*(2*b-1),2)/denom
        r = b-2
        assert F((b-1)*N,2)>b*b-b+2
        assert F((b+1)*(3*b-13),8)-F(b+1,2*N)*d-d*d/(2*N*N)>U/N
        assert 0<E<1
        assert r*(1-E)*N > (b-1)**2+1
        assert F(b-4,3) > (r+F(2,3))*E+F(2*b+r*r,3*N)
    assert F(39,2*N)<F(1,2)
    assert F(5,2)-F(98,N*N)>F(39,2*N)
    assert F(4,1)-F(1,N)>3
    assert N*N-487*N-3714>0
    assert 2*N-487>0
    for n in (N,N+1,1000,10000):
        z=F(1,n); mu=F(24,5)-F(9,5)*z; x=F(12,5)+F(18,5)*z
        assert x==mu/2+F(9,2)*z==12-2*mu
        w=mu+x-7
        assert w>0
        lower=3*mu-(mu*mu+x*x)/2+w*w/2+(x-mu-w)*z/2
        upper=(61-12*mu)*z+48*z*z
        assert lower-upper==(1-487*z-3714*z*z)/50
    print('PASS 23 b-specific certificates and exact envelope identities, N>=495')

def high_leaf_table():
    rows=0
    for k in range(3):
        for leafpos in combinations(range(k+2),k):
            prefix=''.join('L' if i in leafpos else 'C' for i in range(k+2))+'C'
            word=prefix+'L'*(5-k)+'C'
            H,J=walk(word,'L','C')
            B=sum(j-h for a,h,j in zip(word,H,J) if a=='L')-sum(h for a,h in zip(word,H) if a=='C')
            c=l=v=0
            for a in prefix:
                c+=a=='C'; l+=a=='L'
                v+=a=='L' and l>c
            assert B<=1+3*v, (prefix,B,v)
            rows+=1
    assert rows==10
    print('PASS all ten high-leaf prefix certificates')

def correction_diagnostics():
    checked=0
    for p in range(0,9):
        for q in range(1,9):
            for targets in combinations(range(p+q),q):
                targetset=set(targets)
                w=['J' if i in targetset else 'I' for i in range(p+q)]
                H,J=walk(w,'I','J')
                assert sum(j-h for h,j in zip(H,J)) <= (q-1)**2
                checked+=1
    print('PASS',checked,'compressed binary words for sharp correction (diagnostic)')

if __name__=='__main__':
    constants()
    high_leaf_table()
    correction_diagnostics()
