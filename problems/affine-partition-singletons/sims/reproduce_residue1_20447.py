#!/usr/bin/env python3
"""Replay residue-one obstruction using the pinned mass-204 base certificates.
Run from anywhere; base C++ sources and SignedProfile204Weighted47.cpp are siblings.
No external dependencies except Python3 and a C++17 compiler.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from itertools import product
import os

base=Path(__file__).resolve().parent
for d,target in enumerate((119,102,68,51),1):
    rem=set(range(1,17));reps=[]
    while rem:
        a=min(rem);reps.append(a);rem-={a*pow(x,d,17)%17 for x in range(1,17)}
    ps=[[pow(x,k,17) for k in range(d+1)] for x in range(17)]
    mn=999
    for a in reps:
        for v in product(range(17),repeat=d-1):
            p=v+(0,a);vals=[sum(c*t for c,t in zip(p,r))%17 for r in ps]
            mn=min(mn,sum(vals)-17*(16 in vals))
    assert mn==target,(d,mn)
print('small signed degrees PASS')

with TemporaryDirectory() as tmp:
    os.chdir(tmp);p=Path(tmp)
    def compile(src,out):run(['g++','-O3','-std=c++17',str(src),'-o',out],check=True)
    def output(args,name):
        with open(name,'w') as f:run(args,stdout=f,check=True)
    compile(base/'Profile20447.cpp','profile');output(['./profile'],'profiles20447.txt')
    compile(base/'Coupled20447.cpp','coupled')
    for t,h in [(10,1),(9,1),(9,2)]:output(['./coupled',str(t),str(h)],f'pairs{t}-{h}.out')
    compile(base/'SignedProfile204Weighted47.cpp','signed');output(['./signed'],'signedprofiles.txt')
    out=[];hist={}
    for line in (p/'profiles20447.txt').read_text().splitlines():
        v=list(map(int,line.split()));r=v[13:]
        if v[0]<=10:out.append(v)
    assert len(out)==885
    for line in (p/'signedprofiles.txt').read_text().splitlines():
        v=list(map(int,line.split()));r=v[13:];hist[v[0]]=hist.get(v[0],0)+1
        assert v[0] in (9,10) and (v[1]>=15 if v[0]==9 else v[1]>=10)
        for t in range(17):
            a=[r[(x-t)%17] for x in range(17)]
            coeff=[-sum(a[x]*pow(x,16-d,17) for x in range(17))%17 for d in range(1,12)]
            out.append([v[0],v[1]]+coeff+a)
    assert hist=={9:48,10:664} and len(out)==12989
    (p/'signedall204weighted47.txt').write_text('\n'.join(' '.join(map(str,v)) for v in out)+'\n')
    # Top-degree 10 cost vectors only; use the existing exact coupling recursion.
    s=(base/'Coupled20447.cpp').read_text()
    start=s.index(' // Top degree 11');end=s.index('\n ++nodes;',start)
    s=s[:start]+''' // Top degree10, Q10 constant, Q9 killed by affine shift.
 for(int c:{1,3}){auto a=filter(initial,10,{c});if(!a.empty()){a=filter(a,9,{0});rec(a,8,3);}}
 int minsum=9999;for(auto&v:costs[3])minsum=min(minsum,accumulate(v.begin(),v.end(),0));
 assert(12*minsum>1785);
 if(minsum<9999){++feasibleCases;cout<<"CASE";for(int x:z)cout<<' '<<x;cout<<" minimum "<<minsum<<" vectors "<<costs[3].size()<<"\\n";}'''+s[end:]
    s=s.replace('"profiles20447.txt"','"signedall204weighted47.txt"')
    start=s.index(' if(ts==12&&k==0)');end=s.index(' cerr<<"nodes',start)
    s=s[:start]+' assert(nodes==49 && feasibleCases==49);\n'+s[end:]
    (p/'CoupledSigned.cpp').write_text(s);compile(p/'CoupledSigned.cpp','coupledsigned')
    output(['./coupledsigned','11','0'],'signed11.out')
    lines=(p/'signed11.out').read_text().splitlines()
    assert len(lines)==49 and min(int(l.split(' minimum ')[1].split()[0]) for l in lines)==171
    # Replace the heavy unsigned row profile step with exact signed lifts.
    s=(base/'Heavy20447.cpp').read_text();start=s.index(' for(int D=0;D<17;++D)');end=s.index('\n };rec(1);',start)
    s=s[:start]+''' for(int D=0;D<17;++D){
  function<void(int,int,int,int,int)> go=[&](int x,int sm,int cc,int neg,int cost){
   if(cc>6||sm>mass+1)return;
   if(x==17){if(sm==mass){auto it=out.find(cost);if(it==out.end()||cc<it->second)out[cost]=cc;}return;}
   int r=md(f[x]+D);go(x+1,sm+r,cc,neg,cost+r*(r-1)/2);
   if(r<=5)go(x+1,sm+r+17,cc+r+1,neg,cost+(r+17)*(r+16)/2);
   if(r==16&&!neg)go(x+1,sm-1,cc,1,cost+1);
  };go(0,0,0,0,0);
 }'''+s[end:]
    s=s.replace('if(req<=C&&cost<=target)','if(req<=6&&cost<=target)')
    s=s.replace('minC(mass[j],opts[j],cnts[mode],8)','minC(mass[j],opts[j],cnts[mode],7)')
    s=s.replace('mins[0]<=8||mins[1]<=8','mins[0]<=6+h||mins[1]<=6+h')
    a=s.index('++surv;assert(');b=s.index(';cout<<"SURV',a);s=s[:a]+'++surv'+s[b:]
    start=s.index(' for(string fn:');end=s.index('\n assert(tested',start)
    s=s[:start]+''' for(auto &c:readcases("pairs9-1.out"))solve(c,{51});
 for(auto &c:readcases("pairs9-2.out"))solve(c,{34,34});'''+s[end:]
    s=s.replace('assert(tested==56&&surv==1);','assert(tested==10&&surv==0);')
    (p/'HeavySigned.cpp').write_text(s);compile(p/'HeavySigned.cpp','heavysigned')
    run(['./heavysigned'],check=True)
print('residue-one certificates PASS')
