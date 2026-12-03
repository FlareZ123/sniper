#!/usr/bin/env python3
"""Exact sufficient-condition replay on the pinned 543 c-not-L records.

Uses the Agent27 generator by instrumenting its unique residual-record marker.
A CSV (same columns C,a,b,c,h,d,mc,mh,md,x,y) can instead be supplied.
The finite diagnostic is not a cutoff theorem.
"""
import csv
from collections import Counter
from math import gcd
from pathlib import Path
import subprocess
import sys
import tempfile


def records():
    if len(sys.argv) > 1:
        return Path(sys.argv[1]).read_text()
    source = Path(__file__).with_name('zero_unit_internal_split_agent27.cpp').read_text()
    marker = 'auto key=array<int,3>{mc,mh,md};'
    assert source.count(marker) == 1
    emit = ('cout<<C<<","<<a<<","<<b<<","<<c<<","<<h<<","<<d<<","'
            '<<mc<<","<<mh<<","<<md<<","<<x<<","<<y<<"\\n";')
    with tempfile.TemporaryDirectory() as tmp:
        p = Path(tmp) / 'emit.cpp'
        p.write_text(source.replace(marker, emit + marker))
        exe = Path(tmp) / 'emit'
        subprocess.run(['g++', '-std=c++17', '-O3', str(p), '-o', str(exe)], check=True)
        return subprocess.check_output([str(exe), '2000'], text=True)


def represented(n, a, b):
    g = gcd(a,b)
    return n >= 0 and n%g == 0 and any((n-i*a)%b == 0 for i in range(min(b//g-1,n//a)+1))


def rotation(a,b,Z,w,n,bound=None):
    """Return a cyclic rotation step whose negative sources inject."""
    g=gcd(a,b)
    assert gcd(w,g)==1
    if n<=0: return None
    for t in range((Z*pow(w,-1,g))%g,min(n-1,Z//w)+1,g):
        if not represented(Z-t*w,a,b): continue
        if t==0 or (n%g==0 and represented(Z-t*w+n*w,a,b)) or (bound is not None and bound<n*w-t*w):
            return t
    return None


def certificate(row):
    C,a,b,c,h,d,mc,mh,md,x,y=row
    g=gcd(a,b); L=C-c; N=C-h; Z=C-d
    if N%c or N%d:return None
    for i,j in [(a,b),(b,a)]:
        T=C-i; U=C-j
        if T%h:continue
        assert L==a*b//g and N==L-x*a-y*b and x,y>0
        assert all(gcd(g,w)==1 for w in (c,h,d))
        if represented(T,c,d):
            step=rotation(a,b,Z,d,N//d,C//2-i-h)
            if step is not None:return ('T',i,step)
        for r in range(U//c+1):
            if (U-r*c)%d:continue
            t=(U-r*c)//d
            boxes1=[(c,r),(d,N//d)];boxes2=[(d,t),(c,N//c)]
            cert1=[(w,n,rotation(a,b,Z,w,n)) for w,n in boxes1] if r else [(0,0,0)]
            cert2=[(w,n,rotation(a,b,Z,w,n)) for w,n in boxes2] if t else [(0,0,0)]
            if any(k is not None for w,n,k in cert1) and any(k is not None for w,n,k in cert2):
                return ('U',i,r,t,next(x for x in cert1 if x[2] is not None),next(x for x in cert2 if x[2] is not None))
    return None


def check_coeff(row):
    C,a,b,c,h,d,*_=row
    M=5*C//2-a-b-c-h-d
    p=[0]*(M+1);p[0]=1
    for w in (a,b,c,h,d):
        for t in range(w,M+1):p[t]+=p[t-w]
    for w in (C-a,C-b,C-c,C-h,C-d):
        for t in range(M,w-1,-1):p[t]-=p[t-w]
    assert min(p)>=0,row
    return len(p)


def main():
    cnt=Counter()
    for line in csv.reader(records().splitlines()):
        row=list(map(int,line));C,a,b,c,h,d,mc,mh,md,x,y=row
        cnt['baseline']+=1
        if not md:continue
        cnt['non_L_d']+=1
        if not (mc&1 and md&1 and mh&6):continue
        cnt['common_N']+=1
        cert=certificate(row)
        assert cert is not None,row
        cnt[cert[0]]+=1
        cnt['degrees']+=check_coeff(row)
    assert cnt['baseline']==543 and cnt['non_L_d']==381 and cnt['common_N']==105
    print(dict(sorted(cnt.items())),'PASS')


if __name__=='__main__':main()
