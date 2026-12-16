import collections,itertools,math

DATA = {
9: (6, """034152304
540224313
011245230
234025150
024053113
024450513
003153254
210405543
013145032
541033124
541040322
242135043"""),
10: (1, """1502334014
0134553124
4525010342
0354301522
5451312302
0203512143
2355032401
2231301545
4452310021
5341104352
5232011544
5103412345
2105443215
3430225015
2450431321
3245205011
3552123140
5314053012
1052245043
2402510314
0244153012
1224435150
0533140452
4315521032
4510203521
1500523243
2054501332
4520031123
2423310405
5240323141
3054151342
4041525323
2150230435
5134522003
3020532114
1422105533
2304115403
1024341503
3301502124
0031435224
1254300231
2501425431
3042041255
4131045320
0410532145
3013254450
3125021543
0113454520
1441503252
0425143201
3105052241
3514254032
4311252405
1253003454
0343055124
4154123300
4512413035
5341425010
4135204250
4210133504
5530244130
3002314542
1412504503
1043210435
1424230550
1102532440
5335241014"""),
13: (2, """4343531202150
5023015314142
3350154022414
3142554103203
4321050213245
2335041045021
3245105051324
1404321405235
0200542331541
1005204214335
3445022311550
1140402452353
1050414325213
4350211431052
4352341050312
4321001525423
1435350102421
0523312443051
1450423231503
4312455321004
0522053115344
4024135512053
2013423504135
4025520344131
2402031145534
4401220521533
2044232153510
2021453340501
2401154523300"""),
14: (6, """32230104551435
55034011214523
13500132244553
15323221030454
04510423413235
41305525314024
51413240351320
12105432043455
41221342450053"""),
}

def factorization(n):
    assert n%2==0
    for a in range(n-1):
        yield [(a,n-1)]+[((a+i)%(n-1),(a-i)%(n-1)) for i in range(1,n//2)]

def row(b,pairs):
    r=[-1]*b
    for s,(i,j) in enumerate(pairs):r[i]=r[j]=s
    s=len(pairs)
    for i in range(b):
        if r[i]<0:r[i]=s;s+=1
    assert s==6
    return tuple(r)

def explicit(b):
    if b==7:return 6,[row(b,[p]) for p in itertools.combinations(range(7),2)]
    if b==8:return 6,[row(b,p[j:j+2]) for p in factorization(8) for j in (0,2)]
    if b==11:return 6,[row(b,[e for e in p if 11 not in e]) for p in factorization(12)]
    if b==12:return 6,[row(b,p) for p in factorization(12)]
    g,s=DATA[b];return g,[tuple(map(int,x)) for x in s.splitlines()]

def check(b,g,rows):
    q,r=divmod(b,6);rho=(6-r)*math.comb(q,2)+r*math.comb(q+1,2)
    L=6*math.comb(b,2)//rho
    assert g*len(rows)==L
    A=[tuple(s//g*g+(s%g+j)%g for s in row) for row in rows for j in range(g)]
    seen=set()
    for a in A:
        assert len(a)==b and all(0<=s<6 for s in a)
        assert sorted(collections.Counter(a).values())==[q]*(6-r)+[q+1]*r
        for i,j in itertools.combinations(range(b),2):
            if a[i]==a[j]:
                k=(i,j,a[i]);assert k not in seen;seen.add(k)
    for a in (3,4):
        bits=[tuple(x>>i&1 for i in range(a)) for x in range(1<<a) if x.bit_count() in ({1,2} if a==3 else {2})]
        assert len(bits)==6
        seen2=set()
        for lay in A:
            for i,j in itertools.combinations(range(b),2):
                for u,v in itertools.combinations(range(a),2):
                    if bits[lay[i]][u]==bits[lay[i]][v]==bits[lay[j]][u]==bits[lay[j]][v]:
                        k=(u,v,i,j,bits[lay[i]][u]);assert k not in seen2;seen2.add(k)
        assert len(seen2)==(a-2)*len(seen)
    return L,len(seen),6*math.comb(b,2)-len(seen)

if __name__=='__main__':
    for b in range(7,15):
        print(b,*check(b,*explicit(b)))
    F={frozenset((i,j,i^j)) for i in range(1,8) for j in range(i+1,8)}
    P7=set(range(1,8));P8=set(range(8))
    H={frozenset(i for i in P8 if (i&a).bit_count()%2==e) for a in range(1,8) for e in range(2)}
    for a,sets in [(7,F|{frozenset(P7-x) for x in F}),(8,H)]:
        assert len(sets)==14
        P=P7 if a==7 else P8
        for i,j in itertools.combinations(P,2):
            for e in (0,1):assert sum((i in x)==(j in x)==bool(e) for x in sets)==3
        S=2*math.comb(a,2);rho=3*S;B=S*math.comb(14,2)
        print('parity',a,14,'layer',B//rho,'strengthened',(B-(S*14+5)//6)//rho)
