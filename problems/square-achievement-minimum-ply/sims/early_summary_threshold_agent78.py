#!/usr/bin/env python3
"""Independent exact weak full-information exclusions and one-quiet obstruction."""
from functools import lru_cache
from itertools import combinations
from subprocess import run
from pathlib import Path
import sys
P={(i,j) for i in range(2,7) for j in range(2,7)}|{(i,j) for i in (0,8) for j in (2,4,6)}|{(i,j) for i in (2,4,6) for j in (0,8)}
A=(4,4)
def require(p,msg):
    if not p: raise RuntimeError(msg)

def traps(n):
    B={(i,j) for i in range(n) for j in range(n)}
    F={p for p in B if max(p)>=17}
    squares=[frozenset(((i,j),(i+d,j),(i,j+d),(i+d,j+d))) for d in range(1,n) for i in range(n-d) for j in range(n-d)]
    anchors={b:[s-{A,b} for s in squares if A in s and b in s] for b in P-{A}}
    anchors={b:set().union(*ss) if ss else B-{A,b} for b,ss in anchors.items()}
    quiet={c:set() for c in B}
    for s in squares:
        for c in s:
            for z in (s-{c})&F:
                if not ((s-{c,z})&P): quiet[c].add(z)
    bad={b:set().union(*(quiet[c] for c in anchors[b])) for b in anchors}
    return F,bad

def missing(bad):
    return [(b,d) for b,d in combinations(sorted(bad),2) if not bad[b]&bad[d]]

def census(exe):
    n=19; F,bad=traps(n); miss=missing(bad)
    require(len(miss)==15,'geometric residual count')
    jobs=[(b,z) for b in sorted({b for a,d in miss for b in (a,d)}) for z in sorted(F-bad[b])]
    require(len(jobs)==790,'job count')
    text=''.join(f'{b[0]*n+b[1]} {z[0]*n+z[1]}\n' for b,z in jobs)
    r=run([exe,str(n)],input=text,text=True,capture_output=True,check=True)
    rows=r.stdout.splitlines();require(len(rows)==len(jobs),'result count')
    for (b,z),line in zip(jobs,rows):
        u,v,w,c,*_=map(int,line.split());require(divmod(u,n)==b and divmod(v,n)==z and w in (0,1),'result alignment')
        if w: bad[b].add(z)
    expected=[((2,2),b) for b in ((3,3),(3,5),(5,3),(5,5))]
    require(missing(bad)==expected,'two-class menu classification')
    print('B19 full-info weak two-class menus:',expected)
    require(not missing(traps(20)[1]),'B20 all pair trap intersection')
    print('B20 all 630 two-move menus excluded by geometric traps')

def quiet():
    p={9*i+j for i,j in P};pm=sum(1<<q for q in p)
    sq=[sum(1<<q for q in (9*i+j,9*(i+d)+j,9*i+j+d,9*(i+d)+j+d)) for d in range(1,9) for i in range(9-d) for j in range(9-d) if {9*i+j,9*(i+d)+j,9*i+j+d,9*(i+d)+j+d}<=p]
    def bits(m):
        while m:
            b=m&-m;yield b;m-=b
    def completions(x,o):
        r=0
        for s in sq:
            if s&o:continue
            q=s&~x
            if q and q&(q-1)==0:r|=q
        return r
    @lru_cache(None)
    def pure(x,o,r):
        if not r:return False
        if completions(x,o):return True
        if r<2:return False
        for c in bits(pm&~(x|o)):
            t=completions(x|c,o)
            if t and (t&(t-1) or (r>2 and pure(x|c,o|t,r-1))):return True
        return False
    x=(1<<40)|(1<<20);o=1<<38;w={}
    for c in sorted(p-{40,20,38}):
        xx=x|1<<c;require(not completions(xx,o),'blocked diagonal')
        for d in range(81):
            if ((xx|o)>>d)&1:continue
            if not pure(xx,o|1<<d,4):w[c]=d;break
        else: raise RuntimeError('no witness for '+str(c))
    require(len(w)==34,'quiet witness count')
    print('B19 one-quiet relaxation excluded:',len(w),'witnesses;',pure.cache_info())

if __name__=='__main__':
    exe=sys.argv[1]
    run([exe,'9'],check=True)
    census(exe)
    quiet()
