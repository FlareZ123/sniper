#!/usr/bin/env python3
"""Targeted coverage/checks on the old 543 c-not-L records, not a proof by cutoff.
Without an argument, instrument the pinned Agent27 checker to emit residual rows.
With a CSV argument, use its C,a,b,c,h,d,mc,mh,md,x,y rows directly.
"""
import csv
import math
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
    g = math.gcd(a, b)
    return n >= 0 and n % g == 0 and any((n-i*a) % b == 0 for i in range(min(b//g-1,n//a)+1))


def subtract(p, w):
    for t in range(len(p)-1, w-1, -1):
        p[t] -= p[t-w]


def main():
    counts = dict(total=0, only_L=0, distinct=0, common_outside=0,
                  common_internal=0, max_d=0, degrees=0)
    for row in csv.reader(records().splitlines()):
        C,a,b,c,h,d,mc,mh,md,x,y = map(int,row)
        counts['total'] += 1
        if md: continue
        counts['only_L'] += 1
        g = math.gcd(a,b); A=a//g; B=b//g; L=C-c
        N,D,E,Z = C-h,C-a,C-b,C-d
        T=g*d; r=math.gcd(a,d); s=math.gcd(b,d)
        assert L==g*A*B and L%d==0 and r*s==d and r>1 and s>1
        box = {}
        for i in range(s):
            for j in range(r):
                for k in range(g):
                    v=i*a+j*b+k*d
                    assert v%T not in box
                    box[v%T]=(i,j,k,v)
        assert len(box)==T
        iz,jz,kz,BZ=box[Z%T]
        assert iz<=x and jz<=y and Z-BZ>0
        M=(5*C)//2-a-b-c-h-d; K=2*L-a-b+c
        assert Z-BZ > M-K
        counts['max_d'] += int(d==A*B)
        if any(i!=j and mc>>i&1 and mh>>j&1 for i in range(4) for j in range(4)):
            counts['distinct'] += 1
        elif mc==mh in (1,8):
            counts['common_outside'] += 1
        else:
            assert mc==mh in (2,4)
            U=E if mc==2 else D
            inn,jn,kn,BN=box[N%T]
            F0=(A//r)*(B//s)-(A//r)-(B//s)
            assert represented(U,c,h) and N>=BN and Z-BZ >= T*(F0+1)
            assert inn*iz==jn*jz==kn*kz==0
            counts['common_internal'] += 1
        S=[False]*(M+1); S[0]=True; f=[0]*(M+1)
        for t in range(M+1):
            S[t] = S[t] or (t>=a and S[t-a]) or (t>=b and S[t-b])
            f[t]=int(S[t])+(f[t-d] if t>=d else 0)
        FZ=f.copy(); subtract(FZ,Z)
        for W in (K,K+a,K+b):
            p=FZ.copy();subtract(p,W);assert min(p)>=0,(row,W)
        p=[0]*(M+1); p[0]=1
        for w in (a,b,c,h,d):
            for t in range(w,M+1): p[t]+=p[t-w]
        for w in (L,N,D,E,Z): subtract(p,w)
        assert min(p)>=0,row
        counts['degrees']+=M+1
    assert counts['total']==543 and counts['only_L']==162
    assert counts['distinct']==161 and counts['common_internal']==1
    print(counts,'PASS')


if __name__=='__main__': main()
