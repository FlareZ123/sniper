"""Exact integer doubled-distance projection check for shared-flank realizations.
All tests are finite diagnostics; the manuscript proves the real theorem.
"""
from random import Random
from check_hierarchy98 import missing

def shared(M, gaps):
    if not gaps:
        return [(0,2*M)]
    ordered=sorted(gaps,key=lambda p:(p[1]-p[0],-p[0]))
    result=[(0,2*M)]
    for u,v in ordered:
        a=result[-1][1]+v-u
        result.append((a,a+2*u))
        b=a+2*u+v-u
        result.append((b,b+2*M))
    assert len(result)==2*len(gaps)+1
    assert result[-1][1]<= (4*len(gaps)+2)*M
    return result

def thick(M,gaps):
    if not gaps:
        return [(0,2*M)]
    assert all(2*u>=M for u,v in gaps)
    ordered=sorted(gaps,key=lambda p:p[1]-p[0])
    w=ordered[0][1]-ordered[0][0]
    result=[(0,2*M)]
    for u,v in ordered:
        assert 0<w<2*(v-u)
        a=result[-1][1]+w
        result.append((a,a+2*u))
        w=2*(v-u)-w
    a=result[-1][1]+w
    result.append((a,a+2*M))
    assert len(result)==len(gaps)+2
    return result

def check(M,gaps,constructor):
    assert all(0<=u<v<=M for u,v in gaps)
    assert all(v<=a for (u,v),(a,b) in zip(gaps,gaps[1:]))
    expect=[(2*u,2*v) for u,v in gaps]+[(2*M,None)]
    got=missing(constructor(M,gaps))
    assert got==expect,(M,gaps,got,expect)

def gaplists(M,start=0):
    yield []
    for u in range(start,M):
        for v in range(u+1,M+1):
            for tail in gaplists(M,v):
                yield [(u,v)]+tail

def main():
    count=thickcount=0
    for M in range(9):
        for G in gaplists(M):
            check(M,G,shared);count+=1
            if all(2*u>=M for u,v in G):
                check(M,G,thick);thickcount+=1
    print('exhaustive grid M=0..8: shared',count,'thick',thickcount,flush=True)
    rng=Random(980214)
    for _ in range(350):
        M=1000;g=rng.randint(1,35)
        points=sorted(rng.sample(range(M+1),2*g))
        G=list(zip(points[::2],points[1::2]));check(M,G,shared)
        points=sorted(rng.sample(range(M//2,M+1),2*g))
        G=list(zip(points[::2],points[1::2]));check(M,G,thick)
    for g in range(1,41):
        M=24*g;G=[(8*g+4*i,8*g+4*i+1) for i in range(g)]
        check(M,G,shared)
    print('random 350 each; worst-case attaining examples g=1..40; PASS')

if __name__=='__main__':main()
