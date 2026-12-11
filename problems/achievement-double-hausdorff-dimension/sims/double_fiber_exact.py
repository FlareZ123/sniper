"""Finite obstruction test for the two-scale, fully separated perturbation model.

For positive integer coarse weights, a[c] counts binary coefficient vectors
and b[c] counts ternary coefficient vectors. At every real T>0, test
sum_c min(1,b[c]/T**2) <= (sum_c min(1,a[c]/T))**2.
This is a finite model diagnostic, NOT a proof of GPW P17.
"""
from bisect import bisect_left
from itertools import combinations_with_replacement
from math import isqrt
from random import Random
import argparse

def poly(weights, alphabet):
    p = [1]
    for w in weights:
        q = [0]*(len(p)+(alphabet-1)*w)
        for k in range(alphabet):
            for i, x in enumerate(p):
                q[i+k*w] += x
        p = q
    return sorted(x for x in p if x)

def prefix(a):
    s = [0]
    for x in a:
        s.append(s[-1]+x)
    return s

def check(weights):
    a,b = poly(weights,2),poly(weights,3)
    A,B = prefix(a),prefix(b)
    if len(b)>len(a)**2 or B[-1]>A[-1]**2:
        return ('endpoint',)
    for t in set(a):
        i,j = bisect_left(a,t),bisect_left(b,t*t)
        u,v,w,z = len(a)-i,A[i],len(b)-j,B[j]
        if w*t*t+z > (u*t+v)**2:
            return ('integer',t)
    for t2 in set(b):
        # a_i < sqrt(t2) iff a_i <= floor(sqrt(t2-1)).
        i,j = bisect_left(a,isqrt(t2-1)+1),bisect_left(b,t2)
        u,v,w,z = len(a)-i,A[i],len(b)-j,B[j]
        c = u*u*t2+v*v-w*t2-z
        if c<0 and 4*u*u*v*v*t2 < c*c:
            return ('radical',t2)
    return None

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=10)
    ap.add_argument('--max-weight',type=int,default=10)
    ap.add_argument('--random',type=int,default=1000)
    args=ap.parse_args()
    total=0
    for n in range(1,args.max_n+1):
        count=0
        for tail in combinations_with_replacement(range(1,args.max_weight+1),n-1):
            w=(1,)+tail
            err=check(w)
            if err: raise AssertionError((w,err))
            count+=1
        total+=count
        print(f'n={n}: {count} exact checks',flush=True)
    rng=Random(105)
    for _ in range(args.random):
        n=rng.randrange(2,31)
        w=tuple(sorted(rng.randint(1,100) for _ in range(n)))
        err=check(w)
        if err: raise AssertionError((w,err))
    print(f'PASS: {total} exhaustive + {args.random} seeded random cases')
if __name__=='__main__': main()
