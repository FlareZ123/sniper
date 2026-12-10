#!/usr/bin/env python3
"""Exact certificate DAG for optimal proper-path half chains."""
from math import gcd,isqrt
from collections import Counter
import sharp_phase67 as ph
from sharp_multitrack67 import get_perm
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
    (2685,14,'word_pair'),(2717,27,'word_pair'),(2775,34,'word_pair'),(2790,34,'word_pair'),(2907,7,'word_pair')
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

def coverage(n=3275):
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
    assert not missing,missing
    print('PASS',len(NEW),'new phase certificates and every s<=',n,'types',types,flush=True)

def chain(s):
    q=4*s;W,steps=schedule(s);assert all(t!='missing' for i,t,a in steps)
    F,O=selected_templates(q,set(W)|{q-1-w for w in W});L=[F[W[0]]];perm=list(range(q))
    for i,typ,a in steps:
        w,t=W[i:i+2];d=q-1-t
        if typ in ('gcd','phase'):
            p=get_perm(s,w,d,O) if typ=='gcd' else ph.phase_perm(s,w,d,O)
            perm=[perm[x] for x in p];L.append(conjugate(F[t],perm));continue
        D=q-1-W[i+2]
        if typ in ('c1f','c1r','c2'):
            A,p={'c1f':bridge,'c1r':reverse_bridge,'c2':bridge_c2}[typ](a,F,O)
        elif typ=='double_block':
            A,p=double_forward(s,w,d,D,F,O)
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
    for s in map(int,sys.argv[1:]):chain(s)
