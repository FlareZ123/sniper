"""Exact all-length paired-filler obstruction on Agent50's first two seeds.
No optimization solver, floating-point operation, or length search is used.
"""
WEIGHTS35 = dict((int(x), int(w)) for x, w in (s.split(':') for s in '''79:13 81:-199 85:-78 87:13 93:57 101:-124 193:-20 195:-116 197:-3 199:-163 201:38 205:-199 219:-136 227:83 229:-68 233:-108 241:-12 353:-109 355:99 359:-31 363:8 365:-83 367:23 371:1 373:84 375:-136 377:54 381:-77 385:-44 387:-8 475:-116 477:117 479:79 481:-116 483:-56 485:-116 493:-176 495:-199 497:-150 499:-14 501:55 503:-140 505:123 507:-27 509:-83 511:90 513:134 515:-115 517:-12 521:-22 623:13 625:15 627:-14 647:79 649:58 651:9 653:5 655:-116 657:11 661:125 667:-4 755:95 759:-7 765:47 767:71 769:-78 797:-12 801:13 811:9 901:15 927:66 929:106 935:47 941:25 945:41 949:5 1041:8 1043:76 1081:28 1099:13 1231:5 1233:18 1317:3 1321:126 1323:38 1325:1 1363:69 1475:15 1483:95 1487:79 1495:6 1497:1 1503:117 1505:15 1515:13 1601:38 1603:79 1607:8 1613:127 1615:50 1617:79 1621:1 1625:73 1629:15 1631:69 1635:13 1643:23 1645:13'''.split()))
WEIGHTS39 = {369: -1, 371: -1, 1627: 1}


def frames(a,b,c,d):
    return [(2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)]


def seed(q):
    f = frames(6*q,10*q,6*q+4,10*q+1)+frames(3*q,5*q,3*q+2,5*q+9)
    centers = [[6*q+2*i+1 for i in range(2)]+[10*q+2*i+1 for i in range(9)], [0],
        [-(2*i+1)*q-7 for i in range(2)]+[-(2*i+1)*q-11 for i in range(8)]+[0],
        [-20*q-1]+[-12*q-2*i-1 for i in range(4)], [0],
        [(2*i+1)*q-3 for i in range(4)]+[(2*i+1)*q+5 for i in range(16)]+[0]]
    assert [len(c) for c in centers] == [11,1,11,5,1,21]
    L = [(C if i<2 else -C)+s*a for ff,cc in zip(f,centers) for C in cc for i,a in enumerate(ff) for s in (-1,1)]
    assert len(L)==len(set(L))==400 and all(x%2 for x in L)
    assert set(L)=={-x for x in L}
    S = {abs(x) for x in L}
    assert len(S)==200 and max(S)==47*q+16
    return f,S


def pairs_through(f,S,x):
    for t,ff in enumerate(f):
        for C in sorted({abs(x+s*a) for a in ff for s in (-1,1)}):
            if C==0 or (C+ff[0])%2!=1: continue
            P = frozenset(abs(C+s*a) for a in ff for s in (-1,1))
            if len(P)==8 and not (P&S):
                assert x in P
                yield t,C,P


def check(q,w):
    f,S=seed(q)
    assert all(x>0 and x%2==1 and x<=max(S) and x not in S for x in w)
    assert sum(w.values())<0
    candidates={ (t,C,P) for x in w for t,C,P in pairs_through(f,S,x) }
    scores=[sum(w.get(x,0) for x in P) for _,_,P in candidates]
    assert min(scores)>=0
    print(q, len(w), sum(w.values()),len(candidates),min(scores))
    if q==39:
        a=list(pairs_through(f,S,369)); b=list(pairs_through(f,S,371))
        assert len(a)==len(b)==1 and a[0][:2]==(2,1622) and b[0][:2]==(2,1624)
        assert 1627 in a[0][2]&b[0][2]
    return len(candidates),min(scores)


if __name__=='__main__':
    assert check(35,WEIGHTS35)==(842,1)
    assert check(39,WEIGHTS39)==(34,0)
    print('PASS: no paired completion at any length for q=35 or q=39')
