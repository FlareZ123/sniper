"""Exact diagnostics for growing-gap half-growth and repeated-difference companions."""
from fractions import Fraction

def blocks(D, difference, n):
    q, wp, A, S = 2*D, 1, 0, 0
    d = difference(1)
    m = 4*(1+D)
    w = q*m + 2*D + d
    for j in range(1, n+1):
        d = difference(j)
        m = 4*(j+D)
        M = m*(m+1)//2
        L = 1+2*M
        b = M+D*(m+4)+3
        H = w-S-q*m*wp-A
        assert H >= 2*D+d
        assert (w-d)%2 == 0 and w>d
        assert 0<=A<w and b%2==1
        assert M-m*m//4-1 <= b <= M+m*m//4+1
        x = (w-d)//2
        terms = [x,x+d] + [v for c in range(1,m+1) for v in (c*w,c*w+q*wp)]
        assert min(y-x for x,y in zip(terms,terms[1:])) >= min(d,x,q*wp,w-q*wp)
        assert sum(terms) == L*w+q*m*wp
        wn = 2*b*w+2*A+2*D+difference(j+1)
        Sn = S + sum(terms)
        An = w-A
        Hn = wn-Sn-q*(m+4)*w-An
        assert Hn-H==3*w+4*A+2*D+difference(j+1)
        assert (wn-difference(j+1))//2 - terms[-1] >= 2
        if j>1:
            assert x-D == target
        target = b*w+A
        yield terms, w, S, H
        wp,w,A,S = w,wn,An,Sn

def exact_min(bits, total):
    middle=total//2
    below=bits & ((1<<(middle+1))-1)
    best=below.bit_length()-1
    return total-2*best

checks=0
arithmetic=0
for difference in (lambda j:2+j%2, lambda j:j+2):
    for D in (2,3,4,5):
        bits,total=1,0
        for j,(terms,w,S,H) in enumerate(blocks(D,difference,3),1):
            if j>1:
                x=terms[0]
                bits|=bits<<x
                total+=x
                assert exact_min(bits,total)==D,(D,j)
                checks+=1
                tail=terms[1:]
            else:
                tail=terms
            if j==3:break
            for a in tail:
                bits|=bits<<a
                total+=a
        for terms,w,S,H in blocks(D,difference,50):
            arithmetic+=1
print(f'PASS: {checks} exact bad-prefix subset-sum tests, {arithmetic} exact block arithmetic checks.')
