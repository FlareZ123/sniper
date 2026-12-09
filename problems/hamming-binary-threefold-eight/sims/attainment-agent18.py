from collections import Counter

def verify(n, lam, words, expected):
    words=list(words)
    assert len(words)==len(set(words))==expected
    assert all(0<=x<1<<n for x in words)
    balls=[0]*(1<<n)
    for c in words:
        balls[c]+=1
        for i in range(n): balls[c^(1<<i)]+=1
    assert max(balls)<=lam
    hist=tuple(balls.count(i) for i in range(lam+1))
    assert sum(i*m for i,m in enumerate(hist))==(n+1)*expected
    print(n,lam,expected,hist)
    return hist

# Source's explicit H(5,2) unitrade and shortened code.
C5=[int(s,2) for s in '00101 01010 10100 01001 10010 00111 01110 11100 11001 10011'.split()]
verify(5,2,C5,10)
verify(4,2,[x for x in C5 if x<16],5)
# Source's even-weight length-10 code: 4 generators, 6 cosets.
G=[int(s,2) for s in '0001111011 0010101010 0100110100 1000110111'.split()]
T=[int(s,2) for s in '0000000000 0000100001 0000100111 0000101110 0000111001 0000111100'.split()]
S=[0]
for g in G: S += [x^g for x in S]
C10=[x^t for x in S for t in T]
assert len(C10)==len(set(C10))==96 and all(x.bit_count()%2==0 for x in C10)
C9=[x>>1 for x in C10]
verify(9,2,C9,96)
verify(8,2,[x for x in C9 if x<256],48)
# New size 72 simple witness, computed by quotient optimization and verified independently.
C72=[0,4,5,10,11,14,18,21,27,28,32,35,45,46,51,54,55,56,57,61,70,72,80,82,85,91,92,94,97,102,103,104,105,111,113,127,129,143,145,150,151,152,153,159,160,162,165,171,172,174,182,184,195,198,199,200,201,205,208,211,221,222,226,229,235,236,240,244,245,250,251,254]
verify(8,3,C72,72)
