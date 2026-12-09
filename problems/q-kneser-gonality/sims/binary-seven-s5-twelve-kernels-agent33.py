"""Replay the exact nonconstant binary 4/12 rank-four kernel obstruction."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
import argparse
import os
import subprocess

A=(102,156,250,375,397,491)
B=(115,142,253,354,415,492)
I=273

def span(xs):
    s={0}
    for x in xs:
        s|={x^y for y in s}
    return frozenset(s)

def ev(M,x):
    return __import__('functools').reduce(int.__xor__,
        ((M>>(3*i))&7 for i in range(3) if x>>i&1),0)

def comp(a,b):
    return sum(ev(a,ev(b,1<<i))<<(3*i) for i in range(3))

def quotient_coords(n,rel):
    tab={x:0 for x in span(rel)}; k=0
    for i in range(n):
        x=1<<i
        if x not in tab:
            tab.update({x^y:z^(1<<k) for y,z in list(tab.items())});k+=1
    return [tab[1<<i] for i in range(n)]

def patterns():
    for x,y in combinations(range(1,8),2):
        line=tuple(sorted((x,y,x^y)))
        if (x,y)!=line[:2]:continue
        cl=[0 if i in line else 1+sum(j not in line for j in range(1,i)) for i in range(1,8)]
        for i in range(5):
            c=quotient_coords(5,(31^(1<<i),))
            yield tuple(c[j] for j in cl),4,5
    good={i for i in range(1,128) if i.bit_count() in (4,6)}
    seen=set()
    for rs in combinations(sorted(good),3):
        s=span(rs)
        if len(s)!=8 or any(i and i not in good for i in s) or s in seen:continue
        seen.add(s)
        yield tuple(quotient_coords(7,rs)),4,7

def check_low_types():
    V=span([I,A[0],A[1]]);W=span([I,B[0],B[1]])
    assert V==frozenset((0,I)+A) and W==frozenset((0,I)+B)
    H=span(V|W);assert len(H)==32
    assert len({ev(86,x) for x in range(8)})==8
    assert {comp(86,a) for a in A}=={comp(b,86) for b in B}
    assert all(A[i]^I==A[i+3] and B[i]^I==B[i+3] for i in range(3))
    u2={span((b,c)) for b,c in combinations(B,2) if b^c!=I}
    u3={span(tuple(U)+(a,)) for U in u2 for a in A}|{W}
    for d,compact in [(2,u2),(3,u3)]:
        valid=set()
        for U in {span(z) for z in combinations(H-{0},d)}:
            if len(U)!=2**d or not all(len({ev(t,x)^j for t in U for j in (0,x)})==8 for x in range(1,8)):
                continue
            left=set(H);f=[]
            while left:
                t=min(left);C={t^x for x in U};left-=C
                f.append(2**(d+2)-12*len(C.intersection(A))-4*len(C.intersection(B)))
            if set(f)=={2**d}:valid.add(U)
        assert valid==compact and len(valid)==(4 if d==2 else 25)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--jobs',type=int,default=4)
    args=parser.parse_args()
    assert args.jobs>=1
    check_low_types()
    pats=list(patterns())
    assert len(pats)==65 and len(set(pats))==65
    assert Counter(n for t,r,n in pats)=={5:35,7:30}
    assert all(len(span(t))==16 and len(set(t))==n for t,r,n in pats)
    src=Path(__file__).with_suffix('.cpp')
    with TemporaryDirectory() as tmp:
        tmp=Path(tmp); exe=tmp/'census'; data=tmp/'patterns.txt'
        data.write_text(''.join(' '.join(map(str,(*t,r,n)))+'\n' for t,r,n in pats))
        subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        ranges=[(0,20),(20,23),(23,27),(27,65)]
        def replay(ab):
            a,b=ab
            return subprocess.check_output([str(exe),str(data),str(a),str(b)],text=True)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            outputs=list(pool.map(replay,ranges))
    rows={}
    for l in ''.join(outputs).splitlines():
        z=l.split();key=tuple(map(int,z[:3]));assert key not in rows
        rows[key]={k:int(x) for k,x in zip(z[3::2],z[4::2])}
        print(l)
    assert set(rows)=={(i,n,v) for i,(t,r,n) in enumerate(pats) for v in (0,1)}
    totals=[Counter(),Counter()]
    for (i,n,v),r in rows.items():
        assert r['survive']==0
        totals[v].update(r)
    expect=[
        dict(leaves=34029,period2=32760,hull=0,tetra=0,symmetry=762,
             offsetfail=168,highfail=0,pairfail=0,lowfail=0,cosetfail=0,
             zero_shapes=339,zero_second_period=20160,zero_no_kernel=103296,
             zero_fixed_line=0,survive=0),
        dict(leaves=62292,period2=0,hull=0,tetra=41860,symmetry=14764,
             offsetfail=3910,highfail=633,pairfail=855,lowfail=0,cosetfail=270,
             zero_shapes=0,zero_second_period=0,zero_no_kernel=0,
             zero_fixed_line=0,survive=0)]
    assert [dict(c) for c in totals]==expect,totals
    for v,c in enumerate(totals):print('sum class',v,dict(c))
    print('PASS: all 65 nonconstant rank-four kernel patterns excluded.')

if __name__=='__main__':
    main()
