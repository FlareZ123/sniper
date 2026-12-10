#!/usr/bin/env python3
"""Exact order-16 proof; compile with assertions, no external dependencies.
Run from sims directory: python3 geodesic-order16-agent78.py [all|short|cut|long].
"""
from pathlib import Path
from functools import lru_cache
from math import prod
from tempfile import TemporaryDirectory
import subprocess,sys
HERE=Path(__file__).resolve().parent
M=[0,1,3,6,12,20,33,49,74,105,151,209,303,421,605,864]
T=1231
@lru_cache(None)
def F(x,y):
    if x==0:return int(y==0)
    return max((1+a*F(y,x-a) for a in range(1,x+1) if F(y,x-a)),default=0)
@lru_cache(None)
def compositions(n,k):
    if k==1:return [(n,)] if n>=1 else []
    return [(i,)+p for i in range(1,n-k+2) for p in compositions(n-i,k-1)]
def split(w):
    p=0;out=[]
    for i in range(1,len(w)):
        if w[i]==1 or i==len(w)-1:out.append(w[p:i+1]);p=i
    return out

def cut_upper(w):
    S=R=1
    blocks=split(w);assert len(blocks)>1
    for b in blocks:
        m=sum(b);assert m<=15
        l=1+sum(prod(b[1:j+1]) for j in range(1,len(b)))
        p=prod(b[1:]);s=sum(b[::-2]);r=m-s
        Rnext=F(r,s-1)+p*(R-1) if b[-1]==1 else 0
        S+=M[m]-1+(R-1)*(l-1);R=Rnext
    return S

def cut():
    count=0;remaining=0
    for d in range(7,16):
        v=[]
        for w0 in compositions(15,d):
            w=(1,)+w0
            if len(split(w))>1:v.append(cut_upper(w))
            else:remaining+=1
        count+=len(v);assert not v or max(v)<T
        print('cut',d,'profiles',len(v),'bound',max(v,default=0),flush=True)
    assert remaining==29
    print('cut PASS',count,'excluded,',remaining,'no-internal-singleton profiles',flush=True)

def build(tmp,name):
    exe=Path(tmp)/name
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/(name+'.cpp')),'-o',str(exe)],check=True)
    return str(exe)

def run(exe,*args):
    return subprocess.check_output([exe,*map(str,args)],text=True)

def short(tmp):
    # D<=5 is supplied by the prior diameter-sampling certificate. Unmarked
    # D<=6 sample bounds first remove the extreme splits; then assume D=6.
    exe=build(tmp,'geodesic-sampling-d6-agent78');residual=set();counts=set();maxes={}
    for a in range(1,7):
        for l in run(exe,a,6).splitlines():
            n,sp,tag,u,t,*_=l.split();n,u,t=int(n),int(u),int(t);r,s=map(int,sp.split('+'))
            if n==16:
                counts.add(r);assert t==T
                if u>=T:residual.add(r)
                print('unmarked',sp,u,flush=True)
            if 26<=n<=30:
                assert u<t
                maxes[n]=max(maxes.get(n,0),u)
    assert counts==set(range(1,9)) and residual=={6,7,8}
    assert set(maxes)==set(range(26,31))
    print('D<=6 additionally excluded n26..30',sorted(maxes.items()),flush=True)
    exe=build(tmp,'geodesic-marked6-agent78');p=run(exe,16);opens=[]
    for l in p.splitlines():
        if l.startswith('OPEN '):
            _,r,s,x,y,z,_,u=l.split();r,s,x,y,z,u=map(int,(r,s,x,y,z,u))
            if min(r,s) in residual:opens.append((r,s,x,y,z,u))
    assert len(opens)==17
    print('initial marked profiles still open',len(opens),flush=True)
    for r,s,x,y,z,u in opens:
        assert 6<=r<=10 and s<=8
        for a in range(6,min(r,8)+1):
            p=run(exe,16,r,x,y,z,a)
            line=p.splitlines()[-1].split();assert line[0]=='16' and line[1]=='U' and int(line[4])==T
            u=int(line[2]);print('marked',r,s,x,y,z,'a',a,'U',u,flush=True)
            if u<T:break
        assert u<T
    print('diameter six at order 16 PASS',flush=True)

def long(tmp):
    exe=build(tmp,'geodesic-long16-agent78');l=v=p=t=0;ids=[]
    for i in range(29):
        line=run(exe,i,i+1).strip();print(line,flush=True);q=line.split();ids.append(int(q[1]))
        def at(x):return int(q[q.index(x)+1])
        l+=at('leaves');v+=at('valid');p+=at('prunes');t+=at('ties');assert at('max')<=T and at('noncanonical')==0
    assert ids==list(range(29)) and t==1
    print('long PASS',l,'leaves',v,'diameter-valid',p,'support prunes',t,'canonical tie',flush=True)

if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'all';assert mode in ('all','short','cut','long')
    with TemporaryDirectory() as tmp:
        if mode in ('all','short'):short(tmp)
        if mode in ('all','cut'):cut()
        if mode in ('all','long'):long(tmp)
