#!/usr/bin/env python3
"""Exact certificate DAG for optimal proper-path half chains."""
from math import gcd,isqrt
from collections import Counter
import sharp_phase67 as ph
from sharp_multitrack67 import get_perm
from sharp_split67 import split_ok,get_split_perm,check_three
from sharp_pair_rounding67 import widths,fwd_kind,reverse_ok,forward,reverse,selected_templates,conjugate,inverse,cols,complement,cap
from sharp_full_rounding67 import full_kind,full_reverse_ok,full_forward,full_reverse
from sharp_tight_bridge67 import bridge
from sharp_reverse_bridge67 import reverse_bridge
from sharp_c2_bridge67 import bridge_c2
import sharp_circulant67 as cw
from sharp_double_block67 import double_kind,double_forward

# s,w,d,src,g,h,theta... ; residue permutation rho...
DATA="""
261 552 493 552 6 87 19 66 11 57 33 1;0 1 2 3 4 5
315 658 603 658 7 90 62 70 75 81 88 6 13;6 1 5 2 3 0 4
345 726 655 726 3 230 210 36 99;0 1 2
348 726 667 726 3 232 79 125 160;2 1 0
357 750 679 750 3 238 25 13 84;0 1 2
360 756 685 685 5 288 286 280 41 40 88;0 1 2 3 4
375 786 715 786 3 250 84 118 152;0 1 2
399 834 763 834 3 266 163 234 231;0 1 2
420 876 805 876 6 140 17 27 44 56 65 82;0 1 2 3 4 5
435 906 835 906 3 290 76 136 192;0 1 2
465 966 895 966 3 310 141 196 252;1 0 2
480 996 925 925 5 384 76 112 160 207 251;0 1 2 3 4
483 1002 931 1002 3 322 1 35 106;2 1 0
504 1044 973 973 7 288 202 225 249 273 9 27 51;0 1 2 3 4 5 6
510 1056 985 985 5 408 296 340 377 398 38;0 1 2 3 4
540 1116 1045 1045 5 432 88 131 167 209 257;0 1 2 3 4
615 1434 1055 1434 3 410 68 146 228;0 2 1
665 1550 1141 1550 5 266 44 79 116 149 184;0 1 2 3 4
705 1458 1363 1458 3 470 120 244 368;0 1 2
714 1664 1225 1664 4 357 136 342 239 102;0 1 2 3
714 1480 1377 1480 4 357 241 135 341 220;0 1 2 3
738 1518 1435 1518 3 492 308 399 463;0 2 1
795 1644 1537 1644 6 265 261 200 103 32 167 0;0 1 2 3 4 5
819 1690 1587 1587 3 1092 837 26 308;0 1 2
882 1848 1683 1683 9 392 137 106 296 217 175 365 298 244 32;4 1 7 6 8 0 5 3 2
882 1816 1713 1713 3 1176 470 565 753;0 1 2
940 1928 1833 1928 4 470 418 466 53 124;1 0 3 2
945 2045 1746 2045 5 756 695 730 43 181 313;0 1 2 3 4
954 1962 1855 1962 9 212 41 54 70 71 83 99 116 118 134;0 1 2 3 4 5 6 7 8
960 2008 1835 2008 4 480 446 86 165 200;0 1 2 3
1743 3983 3051 3051 3 2324 697 1030 1370;1 0 2
2982 6042 5887 6042 3 1988 1673 22 359;2 0 1
3014 6168 5891 6168 4 1507 850 263 1181 669;1 0 2 3
3090 6328 6035 6328 4 1545 85 964 450 1520;0 1 2 3
3168 6528 6149 6149 11 1152 1117 1081 231 535 65 242 202 252 818 518 343;1 8 2 0 10 5 3 6 4 9 7
3285 6978 6185 6978 3 2190 1015 1084 1957;0 1 2
3306 6760 6467 6760 4 1653 1360 775 153 1206;0 1 2 3
3330 6808 6515 6515 5 2664 206 506 673 1010 1268;3 4 1 2 0
3663 7548 7110 7110 9 814 511 622 774 649 744 67 775 118 243;0 1 2 3 4 5 6 7 8
3765 7902 7175 7902 3 2510 1601 1865 192;0 1 2
3780 7976 7165 7976 4 1890 40 294 422 629;0 1 2 3
3885 8285 7287 8285 5 3108 1450 1788 2117 2455 2779;2 4 1 3 0
4095 9359 7167 7167 3 5460 4767 90 898;1 2 0
4602 9376 9035 9376 4 2301 1831 928 45 1580;0 1 2 3
5170 10485 10197 10485 5 4136 3872 155 576 993 1413;4 2 1 3 0
5271 12047 9225 9225 3 7028 3629 4637 5660;2 0 1
5340 12459 9155 12459 3 7120 279 1666 3066;0 1 2
5694 11674 11109 11109 3 7592 1437 2677 3904;0 1 2
5775 11767 11337 11337 3 7700 2719 3977 5238;0 1 2
6195 12502 12279 12279 3 8260 3336 4694 6062;0 2 1
6915 16134 11855 16134 3 4610 4533 803 1717;0 1 2
7085 15585 12883 15585 5 5668 1505 2672 3827 3626 4811;0 1 2 3 4
7260 15280 13797 13797 3 9680 6122 5664 8150;0 1 2
7360 16353 13250 13250 5 2944 932 1148 1454 1730 1963;1 0 3 2 4
7905 16270 15363 15363 3 10540 8034 9749 900;0 1 2
7910 16536 15135 16536 4 3955 2377 918 3411 1949;0 1 2 3
8646 18112 16509 16509 3 11528 7329 9325 11152;0 2 1
"""
NEW=set()
for line in DATA.strip().splitlines():
    a,b=line.split(';');s,w,d,src,g,h,*theta=map(int,a.split());key=s,w,d
    ph.CERT[key]=(src,g,h,theta);ph.TRACK[key]=list(map(int,b.split()));NEW.add(key)

WORD_ARCS={}
for s,i,typ in [
    (1020,20,'word_pair'),(1026,20,'word_pair'),(1089,12,'word_reverse'),(1225,22,'word_pair'),
    (2002,28,'word_pair'),(2100,33,'word_pair'),(2170,39,'word_pair'),(2394,57,'word_pair'),
    (2400,57,'word_pair'),(2408,31,'word_pair'),(2420,33,'word_pair'),(2499,32,'word_pair'),
    (2685,14,'word_pair'),(2717,27,'word_pair'),(2775,34,'word_pair'),(2790,34,'word_pair'),(2907,7,'word_pair'),
    (3276,29,'word_full'),
    (3420,31,'word_pair'),
    (3465,41,'word_pair'),
    (3850,41,'word_pair'),
    (3864,27,'word_pair'),
    (3955,42,'word_pair'),
    (4005,41,'word_pair'),
    (4059,7,'word_pair'),
    (4074,5,'word_pair'),
    (4110,29,'word_pair'),
    (4116,30,'word_pair'),
    (4130,44,'word_pair'),
    (4134,43,'word_pair'),
    (4305,46,'word_pair'),
    (4326,35,'word_pair'),
    (4380,14,'word_full'),
    (4455,19,'word_pair'),
    (4550,12,'word_pair'),
    (4845,31,'word_full'),
    (4845,46,'word_pair'),
    (4900,46,'word_pair'),
    (4935,83,'word_pair'),
    (4977,15,'word_reverse'),
    (5025,18,'word_pair'),
    (5148,33,'word_pair'),
    (5175,33,'word_pair'),
    (5180,10,'word_reverse'),
    (5181,33,'word_pair'),
    (5320,50,'word_pair'),
    (5400,47,'word_full'),
    (5404,50,'word_pair'),
    (5412,47,'word_full'),
    (5415,46,'word_pair'),
    (5457,18,'word_pair'),
    (5472,17,'word_full'),
    (5495,18,'word_pair'),
    (5550,53,'word_pair'),
    (5565,33,'word_pair'),
    (5595,18,'word_full'),
    (5610,33,'word_pair'),
    (5685,8,'word_reverse'),
    (5740,54,'word_pair'),
    (5913,19,'word_pair'),
    (5973,42,'word_pair'),
    (6069,49,'word_pair'),
    (6075,17,'word_full'),
    (6083,42,'word_pair'),
    (6111,53,'word_pair'),
    (6165,36,'word_pair'),
    (6174,51,'word_pair'),
    (6180,93,'word_pair'),
    (6195,51,'word_pair'),
    (6204,93,'word_pair'),
    (6240,37,'word_pair'),
    (6330,37,'word_pair'),
    (6342,52,'word_pair'),
    (6345,37,'word_pair'),
    (6375,37,'word_pair'),
    (6380,37,'word_pair'),
    (6391,44,'word_pair'),
    (6405,15,'word_pair'),
    (6405,53,'word_pair'),
    (6426,44,'word_pair'),
    (6426,53,'word_pair'),
    (6450,38,'word_pair'),
    (6465,20,'word_pair'),
    (6480,21,'word_pair'),
    (6545,4,'word_pair'),
    (6545,53,'word_pair'),
    (6552,53,'word_pair'),
    (6555,10,'word_pair'),
    (6566,58,'word_pair'),
    (6594,3,'word_pair'),
    (6615,57,'word_pair'),
    (6624,19,'word_full'),
    (6669,53,'word_pair'),
    (6678,56,'word_pair'),
    (6690,39,'word_pair'),
    (6762,56,'word_pair'),
    (6783,55,'word_pair'),
    (6882,57,'word_pair'),
    (6890,55,'word_pair'),
    (6902,56,'word_pair'),
    (6936,39,'word_pair'),
    (7007,57,'word_pair'),
    (7014,58,'word_pair'),
    (7021,57,'word_pair'),
    (7030,14,'word_pair'),
    (7106,61,'word_pair'),
    (7110,39,'word_pair'),
    (7119,21,'word_pair'),
    (7140,21,'word_pair'),
    (7140,59,'word_pair'),
    (7150,57,'word_pair'),
    (7239,40,'word_pair'),
    (7254,58,'word_pair'),
    (7254,60,'word_pair'),
    (7259,59,'word_pair'),
    (7266,60,'word_pair'),
    (7280,26,'word_full'),
    (7315,30,'word_full'),
    (7350,31,'word_pair'),
    (7371,60,'word_pair'),
    (7378,60,'word_pair'),
    (7440,40,'word_pair'),
    (7455,40,'word_pair'),
    (7455,57,'word_pair'),
    (7485,40,'word_pair'),
    (7497,61,'word_pair'),
    (7500,40,'word_pair'),
    (7567,58,'word_pair'),
    (7614,13,'word_pair'),
    (7623,63,'word_pair'),
    (7626,63,'word_pair'),
    (7644,62,'word_pair'),
    (7650,41,'word_pair'),
    (7665,41,'word_pair'),
    (7710,41,'word_pair'),
    (7714,22,'word_pair'),
    (7719,22,'word_pair'),
    (7725,41,'word_pair'),
    (7735,59,'word_pair'),
    (7755,56,'word_pair'),
    (7800,57,'word_full'),
    (7830,105,'word_pair'),
    (7854,64,'word_pair'),
    (7935,36,'word_full'),
    (7945,61,'word_pair'),
    (7980,59,'word_pair'),
    (7986,42,'word_pair'),
    (7998,42,'word_pair'),
    (8085,62,'word_pair'),
    (8190,49,'word_pair'),
    (8225,63,'word_pair'),
    (8330,21,'word_pair'),
    (8330,50,'word_pair'),
    (8370,38,'word_pair'),
    (8470,35,'word_pair'),
    (8470,65,'word_pair'),
    (8472,43,'word_pair'),
    (8505,51,'word_pair'),
    (8514,23,'word_pair'),
    (8700,26,'word_pair'),
    (8775,18,'word_pair'),
    (8820,53,'word_pair'),
    (8850,19,'word_pair'),
    (8853,19,'word_pair'),
    (8880,44,'word_pair'),
    (8883,68,'word_pair'),
    (8895,44,'word_pair'),
    (8955,44,'word_pair'),
    (8995,69,'word_pair'),
    (9000,71,'word_pair'),
    (9060,45,'word_pair'),
    (9090,63,'word_pair'),
    (9105,45,'word_pair'),
    (9120,45,'word_pair'),
    (9156,23,'word_pair'),
    (9165,67,'word_pair'),
    (9170,64,'word_pair'),
    (9198,56,'word_pair'),
    (9240,66,'word_pair'),
    (9325,45,'word_pair'),
    (9415,21,'word_pair'),
    (9425,4,'word_pair'),
    (9555,70,'word_pair'),
    (9594,46,'word_pair'),
    (9630,66,'word_pair'),
    (9660,23,'word_pair'),
    (9765,13,'word_pair'),
    (9775,74,'word_pair'),
    (9800,72,'word_pair'),
    (9800,75,'word_pair'),
    (9810,67,'word_pair'),
    (9828,47,'word_pair'),
    (9831,47,'word_pair'),
    (9867,56,'word_pair'),
    (9870,19,'word_pair'),
    (9882,14,'word_pair'),
    (9900,38,'word_pair'),
    (9975,5,'word_reverse')
]:
    WORD_ARCS.setdefault(s,{})[i]=typ

def word_for(s,i,typ,W):
    w,t,u=W[i:i+3];d=4*s-1-t;D=4*s-1-u
    if typ=='word_pair':return cw.pair_word(s,w,d,D)
    if typ=='word_reverse':return cw.reverse_word(s,w,t,D)
    if typ=='word_full':return cw.full_word(s,w,d,D)
    if typ=='word_full_reverse':return cw.full_word(s,D,t,w)
    if typ=='band1':return cw.band1_word(s,w,d,D)
    raise ValueError(typ)

def ordinary(s,w,d):
    g=gcd(gcd(w,d),s);S=s//g
    return any(gcd((x//g)//gcd(x//g,4),S)==1 for x in (w,d))

def specials(s,w,t,u):
    q=4*s;d=q-1-t
    a=(1+isqrt(1+8*s))//2;tri=a*(a-1)==2*s
    if tri and a%2==0 and a>=4 and w==a*a and d==(a-1)**2 and u==t-1:return 'c1f',a
    if tri and a%2 and a>=7 and w==a*a+2 and t==a*a and q-1-u==(a-1)**2:return 'c1r',a
    b=(isqrt(1+4*s)-1)//2;a=b+1
    if b*a==s and ((b%2 and b>=9) or (b%2==0 and b>=12)) and w==2*a*a and d==2*b*b and u==t-2:return 'c2',a
    return None

def schedule(s,cert=None,extra=None):
    if cert is None:cert=ph.CERT
    if extra is None:extra=WORD_ARCS.get(s,{})
    W=widths(s);q=4*s;N=len(W)-1
    scores=[(N+1,N+1)]*(N+1);scores[0]=(0,0);prev=[None]*(N+1)
    def add(i,j,typ,a=None):
        score=(scores[i][0]+(typ=='missing'),scores[i][1]+(typ!='gcd'))
        if score<scores[j]:scores[j]=score;prev[j]=(i,typ,a)
    for i,(w,t) in enumerate(zip(W,W[1:])):
        d=q-1-t
        if ordinary(s,w,d):add(i,i+1,'gcd')
        elif split_ok(s,w,d):add(i,i+1,'split')
        elif (s,w,d) in cert:add(i,i+1,'phase')
        else:add(i,i+1,'missing',(w,d))
        if i+2<=N:
            u=W[i+2];D=q-1-u
            if ordinary(s,w,d) and ordinary(s,t,D):continue
            if reverse_ok(s,w,t,D):add(i,i+2,'reverse')
            if fwd_kind(s,w,d,D):add(i,i+2,'forward')
            if cw.band1_kind(s,w,d,D):add(i,i+2,'band1')
            if double_kind(s,w,d,D):add(i,i+2,'double_block')
            if i in extra:add(i,i+2,extra[i])
            if full_kind(s,w,d,D):add(i,i+2,'full_forward')
            if full_reverse_ok(s,w,t,D):add(i,i+2,'full_reverse')
            sp=specials(s,w,t,u)
            if sp:add(i,i+2,*sp)
    out=[];i=N
    while i:
        e=prev[i];out.append(e);i=e[0]
    return W,out[::-1]

def coverage(n=10000):
    for k,c in ph.CERT.items():ph.check_phase(*k,c)
    for s,arcs in WORD_ARCS.items():
        W=widths(s)
        for i,typ in arcs.items():assert word_for(s,i,typ,W) is not None,(s,i,typ)
    missing=[];types=Counter()
    for s in range(1,n+1):
        W,steps=schedule(s);types.update(t for i,t,a in steps)
        for i,t,a in steps:
            if t=='band1':assert word_for(s,i,t,W) is not None
        bad=[a for i,t,a in steps if t=='missing']
        if bad:missing.append((s,bad))
    assert 1<=n<=10000 and not missing,missing
    print('PASS',len(NEW),'additional phase certificates;',n-len(missing),'covered budgets <=',n,'unresolved',missing,'types',types,flush=True)

def chain(s,plan=None):
    q=4*s;W,steps=schedule(s) if plan is None else plan;assert all(t!='missing' for i,t,a in steps)
    F,O=selected_templates(q,set(W)|{q-1-w for w in W});L=[F[W[0]]];perm=list(range(q))
    for i,typ,a in steps:
        w,t=W[i:i+2];d=q-1-t
        if typ in ('gcd','phase','split','floor_phase'):
            from sharp_floor_phase67 import relabel as floor_relabel
            p={'gcd':get_perm,'phase':ph.phase_perm,'split':get_split_perm,'floor_phase':floor_relabel}[typ](s,w,d,O)
            perm=[perm[x] for x in p];L.append(conjugate(F[t],perm));continue
        D=q-1-W[i+2]
        if typ in ('c1f','c1r','c2'):
            A,p={'c1f':bridge,'c1r':reverse_bridge,'c2':bridge_c2}[typ](a,F,O)
        elif typ=='double_block':
            A,p=double_forward(s,w,d,D,F,O)
        elif typ=='deficit':
            from sharp_deficit67 import deficit_word
            A,p=cw.pair_forward(s,w,d,D,F,O,deficit_word(s,w,d,D))
        elif typ=='group':
            from sharp_group_deficit67 import group_word
            A,p=cw.pair_forward(s,w,d,D,F,O,group_word(s,w,d,D))
        elif typ=='tight_word':
            from tight_word67 import word as tight_word
            A,p=cw.pair_forward(s,w,d,D,F,O,tight_word(s,w,d,D))
        elif typ=='tight_class':
            from tight_class67 import bridge as class_bridge
            A,p=class_bridge(s,w,d,D,F,O)
        elif typ in ('band1','word_pair','word_full'):
            fn=cw.full_forward if typ=='word_full' else cw.pair_forward
            A,p=fn(s,w,d,D,F,O,word_for(s,i,typ,W))
        elif typ in ('word_reverse','word_full_reverse'):
            fn=cw.full_reverse if typ=='word_full_reverse' else cw.pair_reverse
            A,p=fn(s,w,t,D,F,O,word_for(s,i,typ,W))
        elif typ in ('forward','full_forward'):
            A,p={'forward':forward,'full_forward':full_forward}[typ](s,w,d,D,F,O)
        else:
            A,p={'reverse':reverse,'full_reverse':full_reverse}[typ](s,w,t,D,F,O)
        L.append(conjugate(A,perm));perm=[perm[x] for x in p];L.append(conjugate(F[W[i+2]],perm))
    pi=[0]*q;m=2*s
    for j in range(m):
        for b in (0,1):pi[O[m][2*j+b]]=O[m][2*((j+b*s)%m)+b]
    ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
    R=[conjugate(A,pi_actual) for A in L]
    for C in (L,R):
        for w,A in zip(W,C):
            assert all(x.bit_count()==w and not x>>i&1 for i,x in enumerate(A))
            assert all(x.bit_count()==w for x in cols(A))
        for A,B in zip(C,C[1:]):assert cap(A,complement(B))<=s
    assert all((a&b).bit_count()==s for a in L[-1] for b in R[-1])
    print('PASS full actual s=',s,'p_s=',2*len(W)+1,flush=True)
    return L,R

if __name__=='__main__':
    import sys
    coverage()
    check_three()
    for s in map(int,sys.argv[1:]):chain(s)
