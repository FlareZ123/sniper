#!/usr/bin/env python3
"""Exact all-orders h=5 exclusion at cover seven."""
import itertools,math,time,importlib.util,subprocess,tempfile
from pathlib import Path
import numpy as np
from collections import Counter

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod);return mod
base=load('base','cover6-residue-agent20.py');base.K=7
base.SUBSETS=[tuple(i for i in range(7) if S>>i&1) for S in range(1,128)]
lowmod=load('lowmod','cover7-highh-agent20.py')
low_configs,check=lowmod.low_configs,lowmod.check
projection_table,interval_table,DIRS,US,D=base.projection_table,base.interval_table,base.DIRS,base.US,base.D

def intervals(d,m,conf):
    F,U,Q=conf;L=(1<<m)-1;es=list(itertools.combinations(range(m),2));em=[sum(1<<j for j,(u,v) in enumerate(es) if S>>u&1 and S>>v&1) for S in range(1<<m)]
    ranges=[];low=[]
    for S in range(1,128):
        if F&em[S&L]!=em[S&L]:continue
        s=S.bit_count()
        if not S&~L:low.append((s,U[S]));continue
        lo=max(s+1,U[S&L],max(d[i] for i in range(7) if S>>i&1));hi=U[S&L]+sum(d[i] for i in range(m,7) if S>>i&1)
        if lo<=hi:ranges.append((s,lo,min(hi,D+1),s>1))
        elif s==1:return None,None
    return low,ranges

def table(h,M):
    inv=pow(h+1,-1,M);A=(-h*inv)%M;B=(2*h*inv)%M
    def mul(x,y):
        a,b=x;c,d=y;return (a*c+b*d*A)%M,(a*d+b*c+b*d*B)%M
    res=np.zeros((8,D+2),dtype=np.int32);p=(1,0)
    for s in range(1,8):
        p=mul(p,(1,M-1));q=p
        for a in range(s,D+2):res[s,a]=q[0]*M+q[1];q=mul(q,(0,1))
        assert q==(0,0)
    indices=np.arange(M*M,dtype=np.int32);add=np.empty((M*M,M*M),dtype=np.int32)
    for x in range(M*M):add[x]=((indices//M+x//M)%M)*M+((indices%M+x%M)%M)
    return res,add

def conditioned(M,tab,add,g,low,ranges,dirs):
    a,b=1,0;M2=M*M
    for s,u in low:
        x=tab[s,u];a=(a+x//M)%M;b=(b+x%M)%M
    res=a*M+b;opts=[]
    for s,l,u,opt in ranges:
        d={}
        for aa in range(l,u+1):
            x=int(tab[s,aa]);v=g[:,s,aa]
            d[x]=np.minimum(d[x],v) if x in d else v.copy()
        if opt:d[0]=np.minimum(d[0],0) if 0 in d else np.zeros(len(DIRS),dtype=np.int64)
        opts.append(d)
    base=US.copy()
    for s,a in low:base+=g[:,s,a]
    for j in dirs:
        inf=1<<58;dp=np.full(M2,inf,dtype=np.int64);dp[res]=base[j]
        for o in opts:
            nd=np.full(M2,inf,dtype=np.int64)
            for x,v in o.items():
                a=add[x];nd[a]=np.minimum(nd[a],np.where(dp==inf,inf,dp+v[j]))
            dp=nd
        if dp[0]>0:return False
    return True

def main():
    h=5;g=projection_table(h);t=interval_table(g);tab,add=table(h,25);nodes,p=base.degrees(h,t)
    assert nodes==29227 and len(p)==3065
    assert all(max(d)<=D for d in p)
    out=[];count=Counter()
    for d in p:
        L=max(s for s in range(1,8) if d[s-1]<=s);m=sum(x<=L for x in d)
        if m>4:out.append((d,0,0,()));continue
        for conf in low_configs(d[:m],h):
            if not check(d,h,m,conf):continue
            count['low']+=1;low,ranges=intervals(d,m,conf)
            if low is None:continue
            x=US.copy()
            for s,a in low:x+=g[:,s,a]
            for s,l,u,opt in ranges:x+=np.minimum(t[:,s,l,u],0) if opt else t[:,s,l,u]
            if np.any(x>0):continue
            count['directions']+=1
            if not conditioned(25,tab,add,g,low,ranges,np.argsort(-x)[:12]):continue
            count['mod25']+=1;F,U,Q=conf;out.append((d,m,F,U))
    assert count==Counter(low=2889,directions=411,mod25=359) and len(out)==397
    print('low filters',count,'inputs',len(out),flush=True)
    with tempfile.TemporaryDirectory() as td:
        td=Path(td);f=td/'input';proj=td/'projections';exe=td/'sieve'
        f.write_text(''.join(' '.join(map(str,(*d,m,F,*U)))+'\n' for d,m,F,U in out))
        with proj.open('w') as stream:
            print(len(DIRS),D,file=stream)
            for u,v in DIRS:print(u,v,file=stream)
            for j in range(len(DIRS)):
                for s in range(1,8):print(*g[j,s],file=stream)
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('cover7-h5-sieve-agent20.cpp')),'-o',str(exe)],check=True)
        result=subprocess.run([str(exe),str(f),str(proj)],check=True,text=True,capture_output=True)
        print(result.stderr,flush=True)
        assert 'DONE 397 graph candidates 120754742 projections 34 mod5 34 mod25 9' in result.stderr
        keys=[tuple(map(int,l.split())) for l in result.stdout.splitlines()]
        assert len(keys)==9
        for key in keys:
            d=key[:7];m,F=key[7:9];U=key[9:];assert m==3 and F==(1<<21)-1
            Q=next(q for f,u,q in low_configs(d[:3],5) if f==7 and u==U)
            assert Q[:3]==(5,-5,1) and not any(Q[3:])
            near=[S for S in range(1,128) if S&120 and max(d[i] for i in range(7) if S>>i&1)<=S.bit_count()+3]
            if d[3]==7:
                assert min(d[4:])>=11 and near==[15]
                near4=[S for S in range(1,128) if S&112 and max(d[i] for i in range(7) if S>>i&1)<=S.bit_count()+4]
                assert not near4 or near4==[127]
                q4=(-1,0)
            else:
                assert d[3] in (9,10) and d[4:]==(10,10,10) and near==[127]
                q4=(0,)
            v0=v1=v2=1;v3=(1+10*v2-6*v1)//5
            assert v3==1 and all((c+10*v3-6*v2)%5 for c in q4)
    print('PASS: all-order cover-seven exclusion for h=5')
if __name__=='__main__':main()
