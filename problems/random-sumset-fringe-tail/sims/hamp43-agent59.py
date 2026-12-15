#!/usr/bin/env python3
"""Exact arithmetic certificate for HAMP 4.3. See companion proof.
Usage: python3 hamp43-agent59.py [--replay /path/to/compiled/counter]
With --replay, all finite fringe/graph counts are regenerated and must match
hamp43-agent59.tsv. Otherwise only the literal rational certificate is checked.
Published Tables 1-3 are established source inputs, not recomputed here.
"""
import argparse
from fractions import Fraction as F
from pathlib import Path
import subprocess

# Source Table 2, columns n=15..24. Entry 0 is |S-S|=0;
# entries j>=1 have |S-S|=2*j-1. Trailing zero entries omitted.
COLS = [
 [1,15,105,49,436,236,531,1195,967,1978,2642,3770,4999,6022,5911,3911],
 [1,16,120,56,539,289,666,1607,1238,2688,3633,5338,7519,10104,11985,11880,7857],
 [1,17,136,64,656,352,825,2115,1562,3628,4849,7271,10654,15278,20192,24103,23734,15635],
 [1,18,153,72,789,423,1000,2735,1932,4765,6340,9641,14499,21596,30501,40524,48377,47474,31304],
 [1,19,171,81,939,501,1206,3492,2355,6151,8278,12469,19129,29249,43062,61350,81542,96676,94885,62732],
 [1,20,190,90,1107,588,1430,4393,2829,7794,10580,15909,24681,38430,58148,86236,123470,162994,193562,190623,125501],
 [1,21,210,100,1293,687,1691,5450,3345,9781,13381,20315,31221,49408,76121,115893,174352,246765,326913,388606,380805,250793],
 [1,22,231,110,1500,795,1970,6690,3946,12089,16603,25533,38903,62377,97667,150319,234160,347050,494449,656644,776640,763402,503203],
 [1,23,253,121,1727,913,2289,8130,4613,14774,20474,31893,48354,77572,123155,190510,304245,465537,696108,993569,1312446,1557467,1528095,1006339],
 [1,24,276,132,1976,1042,2630,9790,5343,17861,24909,39392,59263,95318,153424,236824,385858,602109,931109,1396647,1985532,2633237,3117611,3061916,2014992],
]
# Source Table 3, rows |S-S|=0,1,3,...,71; columns n=25..36.
ROWS = """
1 1 1 1 1 1 1 1 1 1 1 1
25 26 27 28 29 30 31 32 33 34 35 36
300 325 351 378 406 435 465 496 528 561 595 630
144 156 169 182 196 210 225 240 256 272 289 306
2248 2544 2864 3211 3584 3985 4415 4875 5365 5888 6443 7032
1184 1338 1504 1682 1876 2084 2305 2541 2795 3064 3349 3651
3010 3419 3876 4357 4886 5443 6060 6707 7410 8143 8940 9776
11699 13868 16325 19094 22202 25674 29543 33832 38569 43786 49515 55787
6158 7029 7980 9024 10164 11384 12696 14093 15597 17216 18941 20767
21464 25554 30192 35439 41365 47972 55334 63485 72583 82597 93598 105615
30034 35835 42560 50164 58778 68336 79218 91199 104572 119214 135569 153328
48297 58729 70921 85023 101393 120236 141992 166842 195124 227418 263837 304894
72166 86779 103803 122773 144495 168711 195948 226062 259777 297046 338522 383708
116803 141545 170669 203518 241453 283954 332047 385486 445578 511668 585268 666132
188936 230785 281634 340918 411385 492735 587687 696368 821738 964188 1126614 1309990
290286 351743 422400 502848 598252 705828 831558 972438 1134483 1314383 1519559 1747229
480260 589088 713474 855957 1018020 1202962 1419676 1664732 1947773 2265195 2627654 3032028
759570 939048 1145157 1379205 1646202 1948206 2289594 2673659 3121284 3619723 4191609 4824889
1202343 1512270 1865592 2266137 2720935 3236533 3821295 4483176 5231412 6075752 7058965 8161491
1867806 2404100 3013664 3697776 4468556 5330593 6293553 7368022 8567388 9903780 11391366 13047575
2792117 3726584 4795360 5994044 7342144 8845276 10520512 12382684 14456863 16757210 19313503 22151419
3984017 5596451 7469425 9586795 11966365 14608625 17543417 20782662 24369445 28318130 32680465 37482058
5270104 7970998 11195574 14913983 19131301 23822819 29022146 34739876 41039669 47936336 55509344 63800433
6244117 10557091 15968677 22417023 29862931 38239392 47566626 57804101 69047026 81288502 94666428 109216351
6125358 12494664 21122722 31935586 44822674 59651353 76346946 94783970 115036473 137031262 160950680 186816887
4035985 12278446 25038586 42321005 63983506 89749444 119386846 152607226 189351319 229343035 272803379 319629353
0 8080448 24564954 50090752 84658919 127967673 179465499 238552257 304816636 377630128 456991110 542473471
0 0 16169267 49200792 100303312 169496641 256144840 359073831 477185749 609113912 754212597 911317415
0 0 0 32397761 98478615 200765677 339187677 512453496 718291220 953949620 1217261287 1505590283
0 0 0 0 64826967 197164774 401837351 678805584 1025433250 1436715877 1907636501 2432498687
0 0 0 0 0 129774838 394536002 804070333 1358091161 2051059855 2873264810 3813305230
0 0 0 0 0 0 259822143 789993459 1609586119 2717986051 4104228068 5747795503
0 0 0 0 0 0 0 520063531 1580640910 3220331421 5437313809 8208838614
0 0 0 0 0 0 0 0 1040616486 3163602123 6444236200 10879185718
0 0 0 0 0 0 0 0 0 2083345793 6330608624 12894355828
0 0 0 0 0 0 0 0 0 0 4168640894 12668987317
0 0 0 0 0 0 0 0 0 0 0 8342197304
"""

# Table 1 anchored probabilities: compare the limit of M=4 to M=2.
# Cancellation of p_1 in the geometric convolution is essential.
ERR=F(16,9)*F(3,4)**24
GAP=F(4*2367846591103-8592305829704,16*2**44)-5*ERR/16
ELL4_LO=F(18713,100000)
ELL6_HI=F(16019,100000)
ELL8_HI=F(12119,100000)

def source_checks():
    rows=[list(map(int,l.split())) for l in ROWS.strip().splitlines()]
    assert len(rows)==37 and all(len(r)==12 for r in rows)
    cols=COLS+[list(c) for c in zip(*rows)]
    assert len(cols)==22
    for n,col in enumerate(cols,15):
        assert sum(col)==2**n,(n,sum(col),2**n)
        # M=4 iff |S-S|=2n-5, i.e. column index n-2.
        assert all(col[n-2]>x for j,x in enumerate(col) if j!=n-2),n
    assert GAP>0
    return cols

def tail(m): return 4*F(3,4)**(m+1)

def uniform_error(n):
    # Path probability bounds for every d outside the separated fringe.
    return tail(n//2)+sum(F(3,4)**d*F(5,6)**(n-2*d) if 3*d>=n
                         else F(5,8)**d*F(13,16)**(n-3*d)
                         for d in range(1,n-n//2))

def check_uniform():
    # Prose proves that each of the two finite sums and the tail is
    # nonincreasing under n -> n+6. Only the six base residues are needed.
    assert 2*F(3,4)**3<1 and 2*F(5,8)**2<1
    assert F(27,25)>1 and F(2560,2197)>1
    for n in range(64,70):
        assert 2*uniform_error(n)<GAP,(n,uniform_error(n),GAP)
        assert ELL4_LO-uniform_error(n)>F(1,2**n)
    print('uniform n>=64: six exact residues PASS; worst base error',float(max(map(uniform_error,range(64,70)))))

def read_certificate(path):
    records={}
    for line in path.read_text().splitlines():
        p=line.split()
        if not p or p[0].startswith('#'):continue
        key=tuple(p[:2] if p[0] in ('base','weight') else p[:4])
        assert key not in records
        records[key]=tuple(map(int,p[len(key):]))
    return records

def check_certificate(records):
    keys=set()
    def get(*key):
        key=tuple(map(str,key)); keys.add(key); return records[key]
    B=list(map(lambda x:F(x,2**36),get('base',18)))
    assert len(B)==4 and sum(B)<=1
    near=[];mid=[]
    for n in range(37,48):
        s0,s1,s2,s3,sall=[F(x,2**n) for x in get('single',n,18,18)]
        assert s3==0
        gap=B[2]-B[1]-s0-s2
        if n<=43:
            q=18 if n<=39 else 15
            (pairs,)=get('pair',n,18,q)
            gap=B[2]-B[1]+2*s1-s0-s2-3*F(pairs,2**n)
        lo=B[2]-s2
        # All other competitors. The k>=4 bound uses the proven limiting
        # ordering of HAMP 4.4, with maximum ell(8) on this tail.
        margins=(gap,lo-B[0],lo-B[3]-s0-s1-s2,
                 lo-ELL8_HI-tail(18)-sall,lo-F(1,2**n))
        assert min(margins)>0,(n,margins)
        near.append((n,min(margins)))
    q=9
    w=get('weight',q)
    assert len(w)==4 and w[3]==0
    W01=F(w[0]+w[1],3**(2*q));W012=F(sum(w),3**(2*q))
    for n in range(48,64):
        m=n//2
        s0,s1,s2,s3,sall=[F(x,2**n) for x in get('single',n,m,q)]
        assert m>=2*q-1 and s3==0
        s=s0+s1+s2
        gap=GAP-s-2*tail(m)*W01
        lo=ELL4_LO-s-tail(m)*W012
        # ell(6) dominates every other limit except ell(2),ell(4).
        margins=(gap,lo-ELL6_HI-sall-tail(m),lo-F(1,2**n))
        assert min(margins)>0,(n,margins)
        mid.append((n,min(margins)))
    assert keys==set(records),set(records)-keys
    print('near n=37..47: all PASS; minimum margin at',min(near,key=lambda x:x[1])[0],float(min(x[1] for x in near)))
    print('mid n=48..63: all PASS; minimum margin at',min(mid,key=lambda x:x[1])[0],float(min(x[1] for x in mid)))

def replay(executable,records):
    print(subprocess.check_output([executable,'selftest'],text=True).strip(),flush=True)
    for key,value in records.items():
        out=subprocess.check_output([executable,*key],text=True).strip()
        expected=' '.join((*key,*map(str,value)))
        assert out==expected,(out,expected)
        print(out,flush=True)
    print('All exact finite counts regenerated and matched.',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--replay');p.add_argument('--certificate',type=Path,default=Path(__file__).with_suffix('.tsv'));a=p.parse_args()
    source_checks(); print('Published Table 2-3 orders 15..36: all PASS.')
    check_uniform()
    records=read_certificate(a.certificate);check_certificate(records)
    if a.replay:replay(a.replay,records)
    print('HAMP 4.3 complete finite/rational certificate PASS.')
