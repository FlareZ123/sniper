#!/usr/bin/env python3
"""Independent exact enumeration of projected oldest-L states and signed rows."""
from collections import defaultdict
from itertools import permutations,combinations
from math import perm
from random import Random
import subprocess,sys,os

def project(q,l):return q[:l],frozenset(q[l:])
def gap(y,free,n):return min((z for z in free if z>y),default=n)-y

def literal(q,n,l,f):
    free=set(range(n))-set(q)
    return sum(gap(y,free,n)*f[project(q[1:]+(y,),l)] for y in free)

def abstract(s,n,l,f):
    x,u=s;free=set(range(n))-set(x)-u
    return min(sum(gap(y,free,n)*f[(x[1:]+(w,),(u-{w})|{y})] for y in free) for w in u)

def classical(q,n):
    free=set(range(n));w=1
    for y in q:w*=gap(y,free,n);free.remove(y)
    return w

def run():
    rng=Random(620091);rows=ct=checks=0
    for n in range(4,9):
        for t in range(3,min(n,7)):
            for l in range(2,t):
                qs=defaultdict(list)
                for q in permutations(range(n),t):qs[project(q,l)].append(q)
                assert len(qs)==perm(n,l)*len(list(combinations(range(n-l),t-l)))
                for rep in range(3):
                    f={s:rng.randrange(-100,101) for s in qs}
                    for s,src in qs.items():
                        assert min(literal(q,n,l,f) for q in src)==abstract(s,n,l,f)
                        rows+=1;ct+=len(src)
                if len(sys.argv)>1:
                    w={s:sum(classical(q,n) for q in src) for s,src in qs.items()}
                    assert sum(w.values())==(n+1-t)*(n+1)**(t-1)
                    for sign in (-1,1):
                        for executable,cap in zip(sys.argv[1:],[65534,254]):
                            a,b=3,4;den=b*t;mn=min(sign*a,sign*(a-b*t))*cap//den;mx=max(sign*a,sign*(a-b*t))*cap//den
                            f={s:sign*(a-b*min(set(range(n))-set(s[0])-s[1]))*cap//den for s in qs}
                            exp=[]
                            for k in range(1,10):
                                lo=(n if mn<0 else n-t)*mn;hi=(n if mx>0 else n-t)*mx;den=max(1,hi-lo);off=lo*cap//den
                                f={s:abstract(s,n,l,f)*cap//den for s in qs}
                                mn,mx=min(f.values()),max(f.values());dot=sum(w[s]*v for s,v in f.items())
                                exp.append((k,mn,mx,den,off,dot))
                                if mn>0:break
                            result=subprocess.run([executable,str(n),str(t),str(l),'9',str(sign),str(a),str(b),str(t)],text=True,capture_output=True,check=True,env={**os.environ,'OMP_NUM_THREADS':'2'})
                            got=[tuple(map(int,line.split())) for line in result.stdout.splitlines() if not line.startswith('#')]
                            assert got==exp,(n,t,l,executable,sign,got,exp)
                            checks+=len(got)
    print('PASS',rows,'abstract signed rows,',ct,'concrete rows,',checks,'cyclic affine iterations')
if __name__=='__main__':run()
