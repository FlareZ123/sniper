#!/usr/bin/env python3
"""Exact binary count-graph diagnostics; no extrapolation used in the proof."""
from math import gcd
from itertools import permutations

def aligns(n, edges):
    p = list(range(2*(n+1)))
    def root(x):
        while x != p[x]:
            p[x] = p[p[x]]
            x = p[x]
        return x
    for x,y in edges:
        p[root(x)] = root(n+1+y)
    return all(root(x) == root(n+1+x) for x in range(n+1))

def full_swap(a,b,s,p):
    n=(a+1)*s+b*p
    return aligns(n, ((i+a*j+b*l,a*i+j+b*l)
                      for l in range(p+1) for i in range(s+1)
                      for j in range(s+1)))

def prediction(a,b,s):
    return gcd(a+1,b)==1 and s>=a-1+b//(a+1)

def whole_deck(a,b,s,p):
    w=(1,)*s+(a,)*s+(b,)*p
    sums=[sum(w[j] for j in range(len(w)) if mask>>j&1)
          for mask in range(1<<len(w))]
    for v in set(permutations(w)):
        edges=((x,sum(v[j] for j in range(len(w)) if mask>>j&1))
               for mask,x in enumerate(sums))
        if not aligns(sum(w),edges):
            return False
    return True

def main():
    single=multi=small=whole=0
    for a in range(2,31):
        for b in range(2,4*a+1):
            if b==a: continue
            for s in range(1,a+5):
                assert full_swap(a,b,s,1)==prediction(a,b,s),(a,b,s)
                single+=1
    for a in range(2,17):
        for b in range(a+1,3*a+1):
            for s in range(1,a+4):
                for p in (2,3,5):
                    assert full_swap(a,b,s,p)==prediction(a,b,s),(a,b,s,p)
                    multi+=1
    for a in range(2,41):
        for b in range(2,2*a+1):
            if a==b:continue
            for p in range(1,a+3):
                expected=(b==2 and a%2==0 and p>=a-1)
                assert full_swap(a,b,1,p)==expected,(a,b,p)
                small+=1
    for a in range(2,8):
        for b in range(2,10):
            if a==b:continue
            for s in range(1,4):
                assert whole_deck(a,b,s,1)==prediction(a,b,s),(a,b,s)
                whole+=1
    print(f'PASS: {single} single-fixed full swaps; {multi} larger-fixed multiple swaps; '
          f'{small} one-pair cases; {whole} whole-deck exhaustive presentation cases')

if __name__=='__main__':main()
