#!/usr/bin/env python3
"""Independent exact Penney certificate. Requires C++17 and Boost headers.
Run from any directory. No floating-point comparisons or external data.
"""
from pathlib import Path
from itertools import permutations
from fractions import Fraction as F
from tempfile import TemporaryDirectory
from math import factorial, comb
import subprocess

ROOT = Path(__file__).resolve().parent
CORRECTIONS = {('132', '213'), ('213', '321'), ('2341', '2134'),
               ('14253', '12435'), ('23451', '21345')}
MINIMA = {3: ('132', '213'), 4: ('1432', '2143'), 5: ('14253', '12435'),
          6: ('234561', '612345'), 7: ('1526374', '5142637')}

def formula(a):
    k = len(a)
    for x, flip in [(a, False), (tuple(k-1-v for v in a), True)]:
        b = None
        if x == tuple(range(1, k))+(0,):
            b = (k-1,)+tuple(range(k-1))
        elif k%2 and x == tuple(v for i in range(k//2) for v in (i, k//2+1+i))+(k//2,):
            r = k//2+1
            z = tuple(v-(v>x[-1]) for v in x[:-1])
            b = (r,)+tuple(v+(v>=r) for v in z)
        if b is not None:
            return tuple(k-1-v for v in b) if flip else b
    return a[-1:]+a[:-1]

def digits(a):
    return ''.join(str(v+1) for v in a)

def L(k,d): return F(factorial(k), factorial(k+d))
def f(k,d): return comb(2*d,d)*L(k,d)
def H(k): return F(8*(k-1), factorial(k)-2*(k-1))
def E(k): return F(3,2)*(f(k,k-2)+f(k,k-1))+H(k)
def delta(P,D): return D/(2-2*P+D)

def analytic_checks():
    # Author's generic-reply inequalities. Monotonic estimates in review.
    for k in (7,8):
        S3=F(5,2)*sum(f(k,d) for d in range(3,k-1))+3*f(k,k-1)+2*H(k)
        if k==7: assert (k+1)*(9*L(k,2)+S3)<F(1957,1000)<2
        else: assert (k+1)*(3*L(k,2)+S3)<F(962,1000)<1
    # New minimax: exceptional monotone reply beats all generic at k=8.
    k=8; a=L(k,1); b=L(k,2)
    GP=2*a-H(k)
    GD=2*a-3*b-sum(f(k,d) for d in range(3,k-1))-F(3,2)*f(k,k-1)-H(k)
    MP=a+sum(d*d*L(k,d) for d in range(2,k-2))+E(k)
    MD=MP+H(k)
    assert delta(GP,GD)>delta(MP,MD)
    print('k=8 strict generic/monotone minimax:',float(delta(GP,GD)),float(delta(MP,MD)))
    k=9; a=L(k,1); b=L(k,2)
    # These three normalized expressions respectively increase, decrease, decrease
    # in k>=9, by the factorial ratios in the proof.
    GDnorm=2-F(3,k+2)-F(20,(k+2)*(k+3))/(1-F(4,k+4))-f(k,k-1)/(2*a)-H(k)/a
    MDnorm=1+F(4,k+2)/(1-F(9,4*(k+3)))+(E(k)+H(k))/a
    assert GDnorm>MDnorm and 2-H(k)/a>MDnorm
    print('k=9 generic D lower/monotone D upper normalized:',float(GDnorm),float(MDnorm))
    assert E(k)/b<F(1,30) and H(k)/b<F(1,50)
    assert F(3,k+3)/(1-F(2,k+4))<F(3,10)
    assert 2-F(3,10)-2*F(1,30)-2*F(1,50)>0

def main():
    analytic_checks()
    corrections=set()
    with TemporaryDirectory() as td:
        exe=Path(td)/'penney_mobius'
        subprocess.run(['g++','-O3','-std=c++17',str(ROOT/'penney_mobius_agent19.cpp'),'-o',str(exe)],check=True)
        def run(*args, data=None):
            out=subprocess.run([exe,*map(str,args)],input=data,text=True,capture_output=True,check=True)
            if out.stderr: print(out.stderr.strip(),flush=True)
            return out.stdout.splitlines()
        for k in range(3,8):
            pats=list(permutations(range(k)));n=len(pats)//2
            winners={}; k3_intervals={}
            if k==3:
                rows=run('k3',3)
                for row in rows:
                    s=row.split()
                    if s[0]=='I':
                        a,b,l,u,d=map(int,s[1:]);k3_intervals[a,b]=2*F(l,d)-1,2*F(u,d)-1
                    else:
                        assert s[0]=='S';a,b=map(int,s[1:]);winners[a]=b
            else:
                def ingest(rows, expected):
                    seen=set();pending={}
                    for row in rows:
                        s=row.split();a=int(s[1]);bs=list(map(int,s[2:]));assert a not in seen;seen.add(a)
                        assert bs and len(bs)==len(set(bs)) and all(0<=b<len(pats) and b!=a for b in bs)
                        if s[0]=='S':
                            assert len(bs)==1 and a not in winners;winners[a]=bs[0]
                        else:
                            assert s[0]=='U' and len(bs)>1;pending[a]=bs
                    assert seen==set(expected)
                    return pending
                if k==4:
                    pending={a:[b for b in range(len(pats)) if b!=a] for a in range(n)}
                else:
                    pending=ingest(run('short',k),range(n))
                for h in range(1,7):
                    if not pending:break
                    data=''.join('U '+str(a)+' '+' '.join(map(str,bs))+'\n' for a,bs in pending.items())
                    pending=ingest(run('long',k,h,data=data),pending)
                assert not pending
            assert set(winners)==set(range(n)),(k,len(winners),n)
            for a,b in winners.items():
                if pats[b]!=formula(pats[a]):corrections.add((digits(pats[a]),digits(pats[b])))
            # Certified minimax: minimize the exact optimal opponent advantage.
            if k==3:
                vals={a:k3_intervals[a,b] for a,b in winners.items()}
                u=min(x[1] for x in vals.values())
                remain={a for a,x in vals.items() if x[0]<=u}
            else:
                remain=set(winners)
                for h in range(8):
                    rows=run('minimax',k,h,data=''.join(f'{a} {winners[a]}\n' for a in sorted(remain)))
                    vals={}
                    for s in rows:
                        a,b,ln,ld,un,ud=map(int,s.split());assert winners[a]==b and a not in vals;vals[a]=F(ln,ld),F(un,ud)
                    assert set(vals)==remain
                    u=min(x[1] for x in vals.values());remain={a for a,x in vals.items() if x[0]<=u}
                    print('minimax',k,'h',h,'remain',len(remain),flush=True)
                    if len(remain)==1:break
            assert len(remain)==1
            a=next(iter(remain));pair=digits(pats[a]),digits(pats[winners[a]])
            assert pair==MINIMA[k],(k,pair)
            print('PASS',k,n,'representatives, minimax',pair,'interval',tuple(map(float,vals[a])),flush=True)
    assert corrections==CORRECTIONS,corrections
    print('PASS all 2955 representatives, five corrections, five minimax cases')

if __name__=='__main__':main()
