#!/usr/bin/env python3
"""Exact rational, dimension-free upper bound for static path templates.
Uses integer convex-hull DP; the small cases also use cubic recurrence.
No floating comparisons or numerical optimization enter the proof.
"""
from fractions import Fraction as Q
from pathlib import Path
import subprocess, tempfile
from path6_certificate114 import log_unit,LOG2
S=10**6

def floor(x): return x.numerator//x.denominator

def ceil(x): return -floor(-x)

def log_lower(x):
    assert x>=1
    k=0
    while x>2: x/=2;k+=1
    return log_unit(x)[0]+k*LOG2[0]

# Rational slices cover every optimizing entropy with G >= 1.30366.
# Parameters are (lower entropy, upper entropy, entropy penalty, mass penalty).
SLICES=[('1.0986','1.12','.02','.02'),('1.12','1.15','.02','.02'),
        ('1.15','1.18','.02','.02'),('1.18','1.21','.02','.02'),
        ('1.21','1.24','0','.05'),('1.24','1.27','0','.045'),
        ('1.27','1.31','0','.045'),('1.31','1.35','0','.045'),
        ('1.35','1.4','0','.045'),('1.4','1.46','0','.045'),
        ('1.46','1.53','0','.045')]


def cases(M):
    logs=[log_lower(Q(M,j)) for j in range(1,M)]
    for lo,hi,nu,lam in (tuple(map(Q,r)) for r in SLICES):
        # h(p)=2p log(1/p)/(1-p) increases. If h(j/M)>hi, floor(Mp)<j.
        P=next(j-1 for j in range(1,M) if 2*Q(j,M-j)*logs[j-1]>hi)
        z=[ceil(S/(lo+2*logs[j])) for j in range(P+1)]
        N=[floor(S*S*nu*logs[j]) for j in range(P+1)]
        B=floor(S*S*lam);constant=ceil(S*S*nu*hi)
        assert z[0]**2<=N[0]+B and all(0<a<=S for a in z)
        assert 0<P<M and len(z)==P+1
        yield (M,P,B,constant),z,N


def run():
    assert log_lower(Q(3))>Q('1.0986')
    assert Q('1.53')**2*Q('1.30366')>3
    assert all(Q(a[1])==Q(b[0]) for a,b in zip(SLICES,SLICES[1:]))
    inputs=[]
    # Compare convex hull against the slow transition for all these slices.
    for M in (17,31,400):
        for head,z,N in cases(M):
            inputs.append(' '.join(map(str,(*head,*z,*N))))
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'static_path_dp'
        subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('static_path_dp114.cpp')),'-o',str(exe)],check=True)
        out=subprocess.run([str(exe)],input='\n'.join(inputs)+'\n',text=True,check=True,capture_output=True).stdout.splitlines()
    assert len(out)==len(inputs)
    results=[Q(*map(int,s.split())) for s in out]
    for (lo,hi,_,_),x in zip(SLICES,results[-len(SLICES):]):
        assert x<Q(7,5)
        print(lo,hi, f'{x.numerator}/{x.denominator}',float(x))
    print('Exact dimension-free static-template bound: Lambda_infty < 7/5')

if __name__=='__main__':run()
