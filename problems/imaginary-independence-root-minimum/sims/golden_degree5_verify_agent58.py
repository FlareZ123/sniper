#!/usr/bin/env python3
"""Exact replay of degree-five exterior exclusions; no optimization libraries."""
import pathlib, subprocess, tempfile
P=pathlib.Path(__file__).resolve().parent
rows={}
for line in (P/'golden_degree5_agent58.txt').read_text().splitlines():
    z=line.split(); key=(z[0],*map(int,z[1:-4])); w=tuple(map(int,z[-4:])); assert key not in rows; rows[key]=w
expected={('A',26,r,4 if 11<=r<=13 else 5 if 14<=r<=15 else 6) for r in range(4,26)}
expected|={('B',24,r,a) for r in range(9,14) for a in range((24-r)//6+1)}
expected|={('B',25,10,a) for a in range(3)}|{('B',26,15,1)}
res25={(11,1,0,0),(12,1,0,0),(13,1,0,0),(13,1,0,1),(13,1,1,0)}
res26={(11,0,1,0),(11,1,0,0),(12,0,1,0),(12,1,0,0),(12,1,0,1),(12,1,1,0),
       (13,0,1,0),(13,0,1,1),(13,0,2,0),(13,1,0,0),(13,1,0,1),(13,1,1,0),(13,2,0,0)}
for n,res in ((25,res25),(26,res26)):
    for r in (11,12,13):
        m=n-r
        for a in range(m//6+1):
            for b in range((m-6*a)//6+1):
                for c in range((m-6*a-6*b)//5+1):
                    if (a or b or c) and (r,a,b,c) not in res:
                        expected.add(('C',n,r,a,b,c))
assert set(rows)==expected,(set(rows)-expected,expected-set(rows))
def mulx(v):a,b,c,d=v;return(-d,a,b-3*d,c)
B=[(1,0,0,0)]
for d in range(1,27):B.append(tuple(a+b for a,b in zip(B[-1],mulx(B[-1]))))
with tempfile.TemporaryDirectory() as td:
    exe=pathlib.Path(td)/'support'
    subprocess.run(['g++','-std=c++17','-O3',str(P/'golden_degree5_agent58.cpp'),'-o',str(exe)],check=True)
    proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    total=0; least=None
    for key,w in rows.items():
        typ,n,r,*x=key;m=n-r; terms=[]
        def add(c,D,cap,lo=1,emin=0,emax=10):
            if c:
                assert c>0 and D>=0
                terms.append((c,D,cap,lo,emin,emax))
        if typ=='A':add(m,min(5,m-1),x[0])
        elif typ=='B':
            a=x[0];add(6*a,5,6,6);add(m-6*a,min(5,m-6*a-1),5)
        else:
            a,b,c=x;d=m-6*a-6*b-5*c;D=min(5,m-6*a-1)
            add(6*a,5,6,6,10,10);add(4*b,5,5,5,9,9);add(2*b,D,5,5,6,6)
            add(5*c,D,5,5,6,8);add(d,D,4)
        assert sum(t[0] for t in terms)==m
        margin=60*sum(a*b for a,b in zip(w,B[r]))
        for c,D,cap,lo,emin,emax in terms:
            print(r,D,cap,0,1,lo,emin,emax,*w,file=proc.stdin,flush=True)
            z=list(map(int,proc.stdout.readline().split())); assert len(z)==9,z
            val,*info=z;assert val==sum(a*b for a,b in zip(w,info[:4]));margin+=c*val;total+=info[-1]
        assert margin>0,(key,margin)
        least=margin if least is None else min(least,margin)
        print(*key,margin)
    proc.stdin.close(); assert proc.wait()==0
    print('PASS',len(rows),'strict exact certificates;',total,'search nodes; minimum margin',least)
