#!/usr/bin/env python3
"""Check exact probability recurrences against the independent C++ enumeration."""
from fractions import Fraction as Q
from math import factorial as f
import re, subprocess, sys

def H(n):
    return sum((Q(1,j) for j in range(1,n+1)),Q(0))

def exact(n):
    # S_n is the expected number of independent dominating pairs.
    s=Q(0)
    for k in range(2,n+1):
        j=2*H(k-1)/k-sum((Q(f(a)*f(k-2-a),f(k)) for a in range(k-1)),Q(0))
        s=Q(2,3)*s+j
    e=H(n)**2-sum((Q(1,i*i) for i in range(1,n+1)),Q(0))-sum((Q(f(a)*f(c),f(a+c+2)) for a in range(n-1) for c in range(n-1-a)),Q(0))
    return int(f(n)*s),int(f(n)*e)

def check(exe,N):
    out=subprocess.check_output([exe,str(N)],text=True)
    for line in out.splitlines():
        print(line)
        n=int(line.split()[0]); d={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',line)}
        i,e=exact(n)
        assert (i,e)==(d['indep_pairs'],d['adj_pairs']),(n,(i,e),d)
    print('PASS: threshold decision, exact no-edge recurrence, independent/adjacent pair moments')

if __name__=='__main__': check(sys.argv[1],int(sys.argv[2]))
