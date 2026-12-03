#!/usr/bin/env python3
"""Independent sparse permanent and marked maximum checks. Python stdlib only.
The row/column contractions are generic; they do not use Fibonacci folds.
The finite checks are not premises for the continuum theorem.
"""
from functools import lru_cache
from fractions import Fraction as Q

F = [0, 1]
while F[-1] < 20000:
    F.append(F[-1] + F[-2])
TARGETS = set(F)


def permanent(n, marked=None):
    """Ordinary positive permanent or max-plus permanent with marked degrees."""
    tropical = marked is not None
    a = [{j-1: marked.get(i+j, 0) if tropical else 1
          for j in range(1, n+1) if i+j in TARGETS}
         for i in range(1, n+1)]
    steps = [0, 0, 0]

    def add(x, y): return max(x, y) if tropical else x+y
    def mul(x, y): return x+y if tropical else x*y

    def rec(a):
        n = len(a)
        if n == 0:
            return 0 if tropical else 1
        cols = [{} for _ in range(n)]
        for i, row in enumerate(a):
            for j, w in row.items():
                cols[j][i] = w
        ri = min(range(n), key=lambda i: len(a[i]))
        ci = min(range(n), key=lambda i: len(cols[i]))
        if len(cols[ci]) < len(a[ri]):
            a, ri = cols, ci
        row = a[ri]
        if not row:
            return None if tropical else 0
        keys = sorted(row)
        if len(keys) == 1:
            steps[0] += 1
            c = keys[0]
            b = [{j-(j>c): v for j,v in r.items() if j != c}
                 for i,r in enumerate(a) if i != ri]
            v = rec(b)
            return None if v is None else mul(row[c], v)
        if len(keys) == 2:
            steps[1] += 1
            c,d = keys
            b = []
            for i,r in enumerate(a):
                if i == ri:
                    continue
                rr = {j-(j>d): v for j,v in r.items() if j not in (c,d)}
                v = []
                if c in r: v.append(mul(row[d],r[c]))
                if d in r: v.append(mul(row[c],r[d]))
                if v: rr[c] = v[0] if len(v)==1 else add(*v)
                b.append(rr)
            return rec(b)
        steps[2] += 1
        out = None if tropical else 0
        for c,w in row.items():
            b = [{j-(j>c): v for j,v in r.items() if j != c}
                 for i,r in enumerate(a) if i != ri]
            v = rec(b)
            if v is not None:
                term = mul(w,v)
                out = term if out is None else add(out,term)
        return out
    return rec(a), steps


@lru_cache(None)
def G(j,n):
    assert 0 <= n < F[j-1]
    if j < 7:
        return permanent(n,{F[j]:1,F[j-2]:2})[0]
    if n < F[j-2]:
        return 2*max(0,2*n-F[j-2]+1)
    if 2*n < F[j]:
        return 2*G(j-2,F[j-1]-n-1)
    return 2*n-F[j]+1+2*G(j-2,n-F[j-2])


def log_bounds(x):
    z=(Q(x)-1)/(Q(x)+1)
    p=z
    low=Q(0)
    for i in range(100):
        low += 2*p/(2*i+1)
        p *= z*z
    return low, low+2*p/(201*(1-z*z))


def constants():
    for x,l,u in [(2,'0.693','0.694'),(Q(5,4),'0.223','0.224'),
                  (Q(27,25),'0.076','0.077'),(Q(247,243),'0.016','0.0165'),
                  (3,'1.098','1.099'),(Q(3,2),'0.405','0.406'),
                  (10,'2.302','2.303')]:
        lo,hi=log_bounds(x)
        assert Q(l)<lo<=hi<Q(u)
    A=B=C=Q(1)
    for i in range(5):
        A,B,C=C,1+B*B/A,1+C*C/B
        if i==3:
            assert (A,B,C)==(Q(14,5),Q(247,4),Q(1067,675))
            assert A/B**2<Q('.001')
    assert A<2 and C<2 and B>1000
    e=list(map(Q,['.694','.224','.077','.0165','.001']))
    q=Q('.382'); c=Q('.303'); D=Q('1.02')
    assert (3-2*q)**2<5 and q<1
    assert sum(e)+Q('.00001')<D
    assert sum(x*q**(i+1) for i,x in enumerate(e))+Q('.00001')*q**6<c
    assert (Q('.223')*Q(8,5)-Q('.319'))*(F[9]-1)>D
    assert (Q('1.306')-Q('3.300')*q)*(F[10]-1)>D
    assert (Q('.223')+Q('.390')-Q('.709')*Q(5,8))*(F[10]-1)+Q('.390')>D
    assert (2*Q('.916')-Q('1.099')-2*c)*10>D
    assert (2*Q('.992')-Q('1.099')-2*c)*4>D
    assert (2*Q('1.008')-Q('.694')-2*c)*2>D
    assert Q('2.016')-Q(4,61)-c>D


if __name__ == '__main__':
    constants()
    counts=[1]; stats=[0,0,0]
    for n in range(1,233):
        p,s=permanent(n); counts.append(p)
        for i,x in enumerate(s): stats[i]+=x
    r=[]; best=1
    for n in range(2,233):
        if counts[n]**best>counts[best]**n:
            r.append(n); best=n
    assert r==[4,7,12,20,33,54,88,143,232]
    for l in range(6,14):
        prev=F[l-1]-1
        for n in range(prev+1,F[l]-1):
            assert counts[n]**prev<counts[prev]**n
    assert stats==[15681,11347,0]
    print('PASS 233 independent exact permanents; records',r,'; contractions',stats)
    print('Endpoint counts:',[(n,counts[n]) for n in r])
    cases=single=0
    for j in range(7,14):
        f,g,h,i=F[j],F[j-1],F[j-2],F[j-3]
        for n in range(g):
            v,_=permanent(n,{f:1,h:2})
            assert v==G(j,n),(j,n,v,G(j,n)); cases+=1
        for n in range((f+1)//2,f):
            if n<g:
                expected=2*n-g+1
            else:
                t=f-n-1
                if 2*t<g: continue
                expected=2*t-g+1+2*G(j-3,t-i)
            v,_=permanent(n,{g:1})
            assert v==expected,(j,n,v,expected); single+=1
        zeros=[n for n in range(g//2,g) if G(j,n)==0]
        assert len(zeros)==1 and 5*zeros[0]**2 <= f*f < 5*(zeros[0]+1)**2
    assert (cases,single)==(364,108)
    print('PASS exact logarithmic intervals and margins; marked maximum checks',cases,single)
