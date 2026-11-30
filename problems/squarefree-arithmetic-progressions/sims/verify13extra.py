from itertools import product
def sf(s):
    return all(s[i]!=s[i+d] or s[i:i+d]!=s[i+d:i+2*d] for d in range(1,len(s)//2+1) for i in range(len(s)-2*d+1))
def shift(s,a):return ''.join(str((int(x)+a)%3) for x in s)
def morph(s):
    return all(sf(''.join(shift(s,int(c)) for c in t)) for t in ('010','012','020','021'))
def decode(n,first,hexcode):
    s=list(first)
    for b in f'{int(hexcode,16):0{n-2}b}':
        s.append(s[-2] if b=='1' else str(3-int(s[-2])-int(s[-1])))
    assert len(s)==n
    return ''.join(s)
def factors(n):return [''.join(t) for t in product('012',repeat=n) if sf(''.join(t))]
def edge(a,b):
    n=len(a);assert len(b)==n and any(x==y for x,y in zip(a,b))
    D={(str(x),str(y)):shift(a if (y-x)%3==1 else b,x) for x in range(3) for y in range(3) if x!=y}
    for t in factors(3):
        z=D[tuple(t[:2])]+D[tuple(t[1:])]
        assert all(z[i:i+n] not in D.values() for i in range(1,n))
    for t in factors(6):
        assert sf(''.join(D[tuple(t[i:i+2])] for i in range(5)))
    return True
w=decode(767,'02','889444a22911488a445222511288a4452229114889444a22511288a44522291128894452229114889444a22911488a444a22511488a4452225112889444a22911488a444a2251128894452229112889444a22511488a444a22511288a445222')
assert morph(w) and all(morph(w[r::13]) for r in range(13)) and morph(w[20::59]);print('Verified q=59 direct morphism')
for q,d,h,c0,c1,g0,g1 in [
    (46,2,'0121021201210','0102101201020','0121020102101','1020120212010210120102012021201210212021020120','1020102101202102012021201210212021020102101201'),
    (49,4,'0121021201210','0121021201210','0121021201210','0121020120210201021012102010212021020121021201020','0121020120210201021012102010212021020121021201210'),
    (51,2,'0121021201210','0212012102120','0212012102120','102012021012010210121021202102012021201210120212010','102012021012010210121021202102012021201210120102012')]:
    assert morph(h) and len(g0)==len(g1)==q and len(c0)==len(c1)==13
    assert edge(g0,g1) and edge(c0,c1)
    for g,c in [(g0,c0),(g1,c1)]:
        assert ''.join(str((int(g[(d+j*q)//13])+int(h[(d+j*q)%13]))%3) for j in range(13))==c
    print('Verified two-letter transducers for q=',q)
