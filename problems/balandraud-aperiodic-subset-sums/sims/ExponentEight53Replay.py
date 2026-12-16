#!/usr/bin/env python3
"""Full reproducible exponent-eight certificate, Python stdlib and g++ only."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from ExponentEight53 import *
from ExponentEight53Refine import refine

def cyclic_base():
    for mask in range(128):
        A=1;m=mask.bit_count()
        for x in range(1,8):
            if mask>>(x-1)&1:A|=((A<<x)|(A>>(8-x)))&255
        periodic=any((((A<<x)|(A>>(8-x)))&255)==A for x in range(1,8))
        assert periodic or A.bit_count()>=F(m)

def main():
    cyclic_base()
    for m in range(200,208):assert F(m)*231**(5*m//8)<=250**(5*m//8)
    assert min(250**5-231**5,2*(201*250**5-209*231**5),201**2*250**5-(209**2+4)*231**5)>=0
    cnt,rows=sieve();assert cnt['coarse']==4358 and len(rows)==161
    assert max(m for m,a,r,d,p in rows)==63 and max(2**(a+r+d) for m,a,r,d,p in rows)==1024
    print('first sieve:',len(rows),'rows',sum(len(p) for m,a,r,d,p in rows),'profiles',flush=True)
    R=refine(rows);assert len(R)==61 and sum(len(p) for m,a,r,d,p in R)==3903
    R=[[m,a,r,d,[p for p in ps if (a<r or p[1]==p[2]) and (r<d or p[1]==m-p[0])]] for m,a,r,d,ps in R]
    R=[row for row in R if row[-1]]
    assert len(R)==61 and sum(len(p) for m,a,r,d,p in R)==844 and max(d for m,a,r,d,p in R)<=4
    print('second sieve:',len(R),'rows',sum(len(p) for m,a,r,d,p in R),'profiles',flush=True)
    data=''.join(f'{m} {a} {r} {d} {z} {P2} {P8}\n' for m,a,r,d,ps in R for z,P2,P8 in ps)
    root=Path(__file__).resolve().parent
    with TemporaryDirectory() as td:
        bins={}
        for name in ('Algebra','Census','Layers'):
            exe=Path(td)/name
            run(['g++','-O3','-std=c++17',str(root/('ExponentEight53'+name+'.cpp')),'-o',str(exe)],check=True)
            bins[name]=exe
        out=run([str(bins['Algebra'])],input=data,text=True,capture_output=True,check=True).stdout
        print(out.splitlines()[-1],flush=True);assert out.splitlines()[-1]=='TOTAL n=12752279 z=12772455 bad=5322'
        bad=[]
        for line in out.splitlines():
            if line.startswith('BAD '):
                a,r,d,m,z,P2,P8=map(int,line.split(' :')[0].split()[1:]);s=line.split(' :')[1].split(' dim=')[0].replace(';',' ')
                vals=list(map(int,s.split()));assert len(vals)==2**d-1+2**a-1 and sum(vals)==m
                bad.append(' '.join(map(str,[a,r,d,m,*vals]))+'\n')
        assert len(bad)==5322
        out=run([str(bins['Census'])],input=''.join(bad),text=True,capture_output=True,check=True).stdout
        print(out,flush=True);assert out.splitlines()[-1]=='TOTAL nodes=204480'
        out=run([str(bins['Layers'])],input=data,text=True,capture_output=True,check=True).stdout
        print(out.splitlines()[-1],flush=True);assert out.splitlines()[-1]=='TOTAL profiles=5085129 bad=0'
    print('PASS: all exponent-eight residuals excluded',flush=True)

if __name__=='__main__':main()
