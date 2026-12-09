#!/usr/bin/env python3
"""Integer-only local certificate for P(3,b,n) asymptotic density 1/7."""
from functools import lru_cache

TABLE = '''
000000013103 -2
000000101302 -2
000000201301 -4
000001022030 -4
000001030301 -2
000002011003 -2
000002013003 -2
000010010203 -2
000010013003 -2
000010020310 -2
000010023010 -2
000010310200 -8
000100203103 -27
000100303102 -2
000101033020 -2
000101303002 -16
000102003013 -23
000102033010 12
000103002013 -12
000110003013 -8
000110030310 -2
000110033010 -2
000110033020 -2
000110203003 -5
000110303002 -2
000110303010 -12
000113000013 -12
000120030310 -2
000120300102 -12
000130031020 -2
000130200103 -6
000130201003 -4
000131030020 6
000201002031 -4
000202001031 -9
000210003013 -2
000210300201 -8
000210303001 -2
000210303010 -12
000213000013 -6
001000303102 -20
001002001030 -2
001002001031 -16
001002031001 -2
001002033001 4
001003001020 -4
001003020100 -8
001010033001 -2
001010033020 -2
001010300201 -6
001010303001 -4
001010303002 -4
001020020130 -2
001020300102 -4
001030001031 -12
001030020130 -14
001030021030 -10
001030031001 -2
001302001030 12
001302001031 -26
001302003002 -6
001303000102 -2
001303001001 12
001303001020 6
001310003020 11
001313000020 8
001330001031 -2
002000013103 -4
002001000302 -22
002001002031 -8
002001030301 -12
002010003013 -10
002010013003 -1
002010030201 -6
002010030301 -2
002010030310 -16
002010033010 -10
002020010103 -4
002020010130 -6
010200302010 16
010200303010 12
010203001001 4
010203001003 2
010203001020 -6
010203002001 -12
010203002013 -26
010230001031 8
010300001301 -2
010300001302 -2
010300201301 -16
010300202001 12
010300203001 2
010303001001 2
010303002001 2
010303002002 2
010303011020 -16
010330001031 -6
010330011020 -2
010330201001 -14
013000001301 -2
013000001302 -2
013000010203 22
013000013020 12
013030010203 -2
013030011003 8
020100031020 -9
020100033020 -10
020100303102 -20
020110003013 6
020110303002 6
100100202003 1
100100303102 -28
100202003013 -40
100203002013 -4
100300002031 -2
103100002002 2
103100003102 2
'''
F = {tuple(map(int,k)):int(v) for k,v in (line.split() for line in TABLE.strip().splitlines())}
assert len(F)==117

def reverse_rows(p):
    return p[8:12]+p[4:8]+p[0:4]

def reverse_columns(p):
    return p[:4][::-1]+p[4:8][::-1]+p[8:12][::-1]

def swap_layers(p):
    return tuple(4-x if x else 0 for x in p)

@lru_cache(None)
def potential(p):
    """Invariant under layer swap and column reflection; antisymmetric in rows."""
    orbit=[(q,s) for r,s in ((p,1),(reverse_rows(p),-1))
           for t in (r,reverse_columns(r)) for q in (t,swap_layers(t))]
    key=min(q for q,s in orbit)
    signs={s for q,s in orbit if q==key}
    if len(signs)==2:
        assert key not in F
        return 0
    return next(iter(signs))*F.get(key,0)

# Enumerate independently by appending one column-symbol at a time.
prev=[[(j,abs(i//4-j//4)+abs(i%4-j%4)) for j in range(i)
       if abs(i//4-j//4)+abs(i%4-j%4)<=2] for i in range(16)]

def patterns(p=()):
    i=len(p)
    if i==16:
        yield p
        return
    for c in range(4):
        if c and any(p[j] and abs(c-p[j])+d<3 for j,d in prev[i]):
            continue
        yield from patterns(p+(c,))

def slack(p):
    t=tuple(p[4*i+j] for j in range(4) for i in range(4))
    return 192+potential(p[:12])-potential(p[4:])+potential(t[:12])-potential(t[4:])-28*sum(c!=0 for c in p)

if __name__=='__main__':
    n=tight=0;worst=10**9
    for p in patterns():
        s=slack(p)
        assert s>=0,(p,s)
        n+=1;tight+=(s==0);worst=min(worst,s)
    assert (n,tight,worst)==(90372,2790,0)
    print(f'{n} legal local patterns; {tight} tight; minimum slack {worst}; {len(F)} nonzero orbit potentials')
