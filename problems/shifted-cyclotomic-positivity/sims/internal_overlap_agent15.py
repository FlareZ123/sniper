#!/usr/bin/env python3
"""Exact lower-half replay of shared-internal reductions; optional CSV as before."""
import csv
from itertools import combinations
from collections import Counter
from math import gcd,lcm
from common_n_boxes_agent15 import records,represented
from common_z_boxes_agent15 import quotient


def add(r,s,u,v,m,n):
    z,r1=divmod(r+u,m)
    s1=s+v+z*n
    assert s1>=0,(r,s,u,v,m,n)
    return r1,s1


def rep_int(W,c,d,T):
    g=gcd(c,d)
    assert W>0 and W%g==0 and T%lcm(c,d)==0
    modulus=d//g
    r=(W//g*pow(c//g,-1,modulus))%modulus if modulus>1 else 0
    v=(W-r*c)//d
    assert r*c+v*d==W and 0<=r<T//c and v>=-T//d+1
    return r,v


def sign(r,s,u,v,B,F,p):
    V=(s>=p and (u>0 or v>=F))
    W=((r>0 or s>=B) and v>=F-1)
    VW=(s>=p+(B if r==0 else 0) and v>=F-1+(F if u==0 else 0))
    return 1-int(V)-int(W)+int(VW)


def overlap(C,a,b,c,h,d,ell,p,M):
    L=C-c;T=C-a;N=C-h;U=C-b
    A=L//a;B=L//b;E=T//c;F=T//d;s0=gcd(c,d)
    assert L%a==L%b==T%c==T%d==0 and ell>=1 and p in (B-1,B)
    assert gcd(a,b)>1 and N%gcd(a,b)==0
    if C%s0==0:mode='C';remove=B
    elif N%s0==0:mode='N';remove=B
    else:assert U%s0==0;mode='U';remove=B-1
    ra,sa=rep_int(T-h,a,b,L)
    assert ra>0 and sa<0 and sa>-B
    targets=set();counts=Counter()
    def degree(label):
        r,s,u,v,z=label;return r*a+s*b+u*c+v*d+z*h
    def insert(src,dst,fam):
        assert sign(*src[:4],B,F,p)==-1
        assert 0<=dst[0]<A and dst[1]>=0 and 0<=dst[2]<E and dst[3]>=0 and 0<=dst[4]<ell
        assert sign(*dst[:4],B,F,p)==1
        assert degree(src)==degree(dst)<=M
        assert dst not in targets,(src,dst)
        targets.add(dst);counts[fam]+=1
    for s in range(B,B+p):
        for u in range(E):
            vmin=F if u==0 else F-1
            vmax=(M-s*b-u*c)//d
            for v in range(vmin,vmax+1):
                for z in range(min(ell-1,(M-s*b-u*c-v*d)//h)+1):
                    z1=(z+1)%ell if mode=='N' else z
                    W=remove*b-(z1-z)*h
                    rc,sc=rep_int(W,c,d,T)
                    u1,v1=add(u,v,rc,sc,E,F)
                    assert s-remove<p
                    insert((0,s,u,v,z),(0,s-remove,u1,v1,z1),'A')
    for v in range(F,2*F-1):
        for r in range(A):
            smin=max(p,B if r==0 else 0)
            if r==0:smin=max(smin,B+p)
            smax=(M-v*d-r*a)//b
            for s in range(smin,smax+1):
                for z in range(min(ell-1,(M-v*d-r*a-s*b)//h)+1):
                    assert z+1<ell
                    r1,s1=add(r,s,ra,sa,A,B)
                    assert r1 or s1>=p
                    insert((r,s,0,v,z),(r1,s1,0,v-F,z+1),'B')
    return counts,mode


def c2(weights,targets):
    for k in range(1,len(weights)+1):
        for ws in combinations(weights,k):
            reach=[False]*(max(targets)+1);reach[0]=True
            for n in range(1,len(reach)):
                reach[n]=any(n>=w and reach[n-w] for w in ws)
            if sum(reach[t] for t in targets)<k:return False
    return True


def check_cd(row,all_triple=False):
    C,a,b,c,h,d,mc,mh,md,x,y=row
    i=a if mc&md&2 else b;j=a+b-i;a,b=i,j
    L=C-c;T=C-a;U=C-b;Z=C-d;N=C-h;M=5*C//2-a-b-c-h-d
    assert T%c==T%d==0
    if N%h==0:case='N';ell=N//h;W=U;tail=None
    elif U%h==0:case='U';ell=U//h-1;W=C;tail=quotient(M,U-h,[L,Z,T],[a,c,d])
    elif Z%h==0:case='Z';ell=Z//h-1;W=U;tail=quotient(M,Z-h,[L,U,T,Z],[a,b,c,h])
    elif T%h==0 and all_triple:case='T';ell=T//h-1;W=U;tail=quotient(M,T-h,[L,U,Z,T],[b,c,d,h])
    else:return None
    main=quotient(M,0,[L,T,W,Z,ell*h],[a,b,c,d,h])
    assert min(main)>=0,row
    orig=quotient(M,0,[L,T,U,Z,N],[a,b,c,d,h])
    parts=[main] if tail is None else [main,tail]
    assert orig==[sum(v) for v in zip(*parts)],row
    cnt,mode=overlap(C,a,b,c,h,d,ell,(L//b if W==C else L//b-1),M)
    if case!='T' or c2([b,c,d,h],[L,T,U,Z]):assert all(min(p)>=0 for p in parts),row
    return case,mode,cnt,(M+1)*len(parts),None if tail is None else min(tail)


def check_ch(row):
    C,a,b,c,h,d,mc,mh,md,x,y=row
    i=a if mc&mh&2 else b;j=a+b-i;a,b=i,j
    L=C-c;T=C-a;U=C-b;Z=C-d;N=C-h;M=5*C//2-a-b-c-h-d
    assert T%c==T%h==N%d==0 and C%gcd(c,h)==0
    m=N//d
    A=quotient(M,0,[L,T,U,N,(m-1)*d],[a,b,c,h,d])
    B=quotient(M,N-d,[L,T,U,N],[a,b,c,d])
    assert min(A)>=0 and min(B)>=0,row
    assert quotient(M,0,[L,T,U,Z,N],[a,b,c,h,d])==[x+y for x,y in zip(A,B)]
    assert M-(N-d)-U<T-c
    return 2*(M+1)


def main():
    cnt=Counter();modes=Counter();nc=Counter()
    for line in csv.reader(records().splitlines()):
        row=list(map(int,line));C,a,b,c,h,d,mc,mh,md,x,y=row
        if not md or (mc&1 and md&1 and mh&6) or (mc&8 and mh&8):continue
        if mc&mh&6 and md&1 and C%gcd(c,h)==0:
            cnt['CH']+=1;cnt['degrees']+=check_ch(row)
        elif mc&md&6:
            r=check_cd(row,all_triple=True)
            if r:
                case,mode,n,deg,_=r
                if case=='T':
                    i=a if mc&md&2 else b;j=a+b-i
                    assert c2([j,c,d,h],[C-c,C-i,C-j,C-d]),row
                cnt['CD-'+case]+=1;cnt['degrees']+=deg;nc.update(n);modes[mode]+=1
    assert cnt['CH']==64 and cnt['CD-N']==12 and cnt['CD-Z']==1 and cnt['CD-T']==3
    print(dict(sorted(cnt.items())),dict(modes),dict(nc),'PASS')

if __name__=='__main__':main()
