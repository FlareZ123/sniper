#!/usr/bin/env python3
"""Independent exact trace checker for the four-anchor and six-word-ball frontiers.
Usage: python verify38combined.py MODE TARGET CAP TRACE_PREFIX
Modes MINDEG (4 files), EQUI (one concatenated trace), BIG6 (3 files).
For BIG6 use target=5 cap=5. For EQUI use target=5 cap=6.
"""
from itertools import combinations
import hashlib, json, sys
from pathlib import Path

def require(c):
    if not c:raise ValueError('invalid certificate')

def cases(mode):
    if mode=='BIG6':
        for i,O in enumerate(((6,7,8,9),(6,7,6,8),(6,7,6,7))):
            X=(0,1,3,4);Y=(1,2,4,5)
            B=[1<<j for j in range(6)]
            R=[(1<<x)|(1<<y)|(1<<o) for x,y,o in zip(X,Y,O)]
            W=B+R
            critical=[(1<<z)|(1<<o) for x,y,o in zip(X,Y,O) for z in (x,y)]
            for v in range(1024):
                if v.bit_count()%2==0 or v.bit_count()==1 or v in W:continue
                if any((v^r).bit_count()<=2 for r in R) and all((v^c).bit_count()!=1 for c in critical):W.append(v)
            yield i,W,10,1,1
        return
    if mode=='MINDEG':reps=((0,15,113,183),(0,15,51,215),(0,15,113,126),(0,15,51,125))
    elif mode=='EQUI':reps=((0,15,51,60),(0,15,51,85),(0,15,51,195))
    else:raise ValueError('mode')
    for i,A in enumerate(reps):
        W=list(A)
        for v in range(1024):
            if v.bit_count()%2 or v in A:continue
            ds=[(v^a).bit_count() for a in A];near=sum(d<=2 for d in ds)
            if mode=='MINDEG':ok=near and max(ds)<=6 and (near>1 or ds.count(4)>=2)
            else:ok=near and (near>1 or ds.count(4)==3)
            if ok:W.append(v)
        yield i,W,4,0,2 if mode=='MINDEG' else 0

def verify(lines,mode,target,cap,i,W,h,parity,localcap):
    n=len(W); balls={y:sum(1<<j for j,w in enumerate(W) if (w^y).bit_count()==1) for y in range(1024) if y.bit_count()%2!=parity}
    near=[sum(1<<j for j,w in enumerate(W) if (w^v).bit_count()<=2) for v in W]
    multi={B for B in balls.values() if B.bit_count()>=2}
    header=[mode,str(i)]+([] if mode=='BIG6' else [str(target),str(cap)])
    require(next(lines).split()==header)
    stats={k:0 for k in ('nodes','safe','cover','local','big','forbidden')}
    def walk(S,P):
        stats['nodes']+=1
        while True:
            op,*args=next(lines).split();a=list(map(int,args))
            if op=='F':
                require(mode in ('MINDEG','EQUI') and len(a)==2);v,f=a
                require(0<=v<n and P>>v&1 and f>=0 and f&S==f)
                zz=[v]+[j for j in range(n) if f>>j&1]
                ds=[(W[x]^W[y]).bit_count() for x,y in combinations(zz,2)]
                if len(zz)==2:require(mode=='MINDEG' and ds[0]>6)
                elif len(zz)==4:
                    require(min(ds)>=4)
                    if mode=='MINDEG':
                        deg=[sum((W[x]^W[y]).bit_count()==4 for y in zz) for x in zz]
                        require(min(deg)<2 or max(ds)>6)
                    else:require(max(ds)>4)
                elif len(zz)==5:require(min(ds)>=4)
                else:raise ValueError('bad forbidden witness')
                P^=1<<v;stats['forbidden']+=1;continue
            if op=='JX':
                require((mode=='BIG6' or (mode=='MINDEG' and target==5 and cap==6)) and len(a)==2);v,B=a
                require(0<=v<n and P>>v&1 and B in multi and B>>v&1 and (B&S).bit_count()>=(6 if mode=='BIG6' else 5))
                P^=1<<v;stats['forbidden']+=1;continue
            if op=='J':
                require((mode=='BIG6' or (mode=='MINDEG' and target==5 and cap==6)) and len(a)==1 and a[0] in multi and (a[0]&S).bit_count()>=(7 if mode=='BIG6' else 6))
                stats['big']+=1;return
            if op=='A':
                require(len(a)==2);v,R=a
                require(0<=v<n and P>>v&1 and R>=0 and R&S==R and R.bit_count()==target)
                require(all((J:=B&(S|(1<<v))).bit_count()<2 or J&~R for B in multi))
                P^=1<<v;stats['forbidden']+=1;continue
            if op=='S':
                require(len(a)==1);R=a[0]
                require(R>=0 and R&S==R and R.bit_count()==target)
                require(all((J:=B&S).bit_count()<2 or J&~R for B in multi))
                stats['safe']+=1;return
            if op in ('C','L'):
                domain=S|P;k=cap
                if op=='L':
                    require(localcap>0 and len(a)>=2);v=a.pop(0)
                    require(0<=v<n and S>>v&1);domain&=near[v];k=localcap
                require(a and a[0]==len(a)-1 and a[0]<=k and all(y in balls for y in a[1:]))
                U=0
                for y in a[1:]:U|=balls[y]
                require(not domain&~U)
                stats['cover' if op=='C' else 'local']+=1;return
            if op=='B':
                require(len(a)==1 and 0<=a[0]<n);b=1<<a[0];require(P&b)
                walk(S|b,P^b);walk(S,P^b);return
            raise ValueError('bad operation '+op)
    anchors=(1<<h)-1
    walk(anchors,((1<<n)-1)^anchors)
    leaves=sum(stats[k] for k in ('safe','cover','local','big'))
    require(next(lines).split()==['END',str(stats['nodes']),str(leaves)])
    require(stats['nodes']==2*leaves-1)
    return {'case':i,'universe':n,**stats}

if __name__=='__main__':
    mode,target,cap,prefix=sys.argv[1:];target=int(target);cap=int(cap)
    require((mode,target,cap) in [('MINDEG',6,7),('MINDEG',5,6),('BIG6',5,5),('EQUI',5,6)])
    if mode=='EQUI':
        data=Path(prefix).read_bytes();lines=iter(data.decode().splitlines())
        records=[verify(lines,mode,target,cap,*case) for case in cases(mode)]
        require(next(lines,None) is None)
        print(json.dumps({'sha256':hashlib.sha256(data).hexdigest(),'cases':records}))
    else:
        for case in cases(mode):
            i=case[0];data=Path(prefix+str(i)+'.txt').read_bytes();lines=iter(data.decode().splitlines())
            result=verify(lines,mode,target,cap,*case);require(next(lines,None) is None)
            print(json.dumps({'sha256':hashlib.sha256(data).hexdigest(),**result}))
