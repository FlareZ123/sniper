#!/usr/bin/env python3
"""Generate and run exact finite-strip certificates for widths 2, 4 and 6."""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from full_overlap_gluing_agent30 import PHASE, neighbors, closed, ball

def clauses(w):
    # The glide F(x,y)=(-x,y+1) preserves the graph. Use reflected odd rows.
    def F(u):return -u[0],u[1]+1
    for v in PHASE:assert {F(u) for u in neighbors(v)}==neighbors(F(v))
    def mask(A):
        return sum(1<<j for j in {(y+4)*w+((x if y%2==0 else -x)%w) for x,y in A})
    C=set()
    # Any member of a separation clause at graph distance <=2 from its
    # centers is within 3 coordinate steps of the first center.
    for x in range(w):
        for y in range(-7,4):
            v=(x,y);A=closed(v)
            for B in [A]+[A^closed(u) for u in ball(v,2)-{v}]:
                assert B
                if max(z[1] for z in B)==0:
                    assert min(z[1] for z in B)>=-4
                    C.add(mask(B))
    return sorted(c for c in C if not any(d!=c and d&c==d for d in C))

def witness(w,period,code):
    def meets(A):return any(code(x%w,y%period) for x,y in A)
    for x in range(w):
        for y in range(period):
            v=(x,y)
            assert meets(closed(v))
            for u in ball(v,2)-{v}:assert meets(closed(v)^closed(u))
    return sum(code(x,y) for x in range(w) for y in range(period))

def verify():
    from fractions import Fraction
    W={(0,0),(2,0),(1,2),(3,2),(2,3),(0,4),(0,5),(2,5),(3,5),
       (0,7),(2,7),(1,9),(3,9),(0,10),(2,11),(0,12),(2,12),(3,12)}
    with TemporaryDirectory() as d:
        exe=Path(d)/'strip'
        run(['g++','-O3','-std=c++17',str(Path(__file__).with_suffix('.cpp')),'-o',str(exe)],check=True)
        for w,n,k,rounds,minimum in [(2,1,3,12,-4),(4,9,28,14,-72),(6,1,3,22,-12)]:
            C=clauses(w)
            assert len(C)=={2:7,4:26,6:42}[w]
            inp=f'{w} {len(C)}\n'+' '.join(map(str,C))+'\n'
            result=run([str(exe),str(n),str(k)],input=inp,text=True,capture_output=True,check=True)
            out=result.stdout.strip()
            assert out==f'CERTIFICATE {n}/{k} width {w}; passes {rounds}, min {minimum}',out
            print(out)
            if w==4:count=witness(w,14,lambda x,y:(x,y) in W);period=14
            else:count=witness(w,6,lambda x,y:y%3==0);period=6
            assert Fraction(count,w*period)==Fraction(n,k)
            print('Periodic witness:',count,'/',w*period)

if __name__=='__main__':verify()
