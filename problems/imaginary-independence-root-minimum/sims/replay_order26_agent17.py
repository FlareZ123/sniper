#!/usr/bin/env python3
"""Regenerate exact integer certificates; a floating infeasibility is never accepted."""
import argparse,json
from pathlib import Path
import private2 as P
import order26_projection_agent17 as R
import order26_labelled_agent17 as L
OPEN2=((4,3,8,1),(4,4,8,0))
REF2=((3,3,9,1),(3,4,8,1),(3,4,9,0),(3,5,8,0),(4,2,8,2),(5,2,7,2),(5,3,7,1),(11,0,1,4),(11,1,1,3),(12,0,0,4))
def check(M,c):
    y=[0]*len(M.rows)
    for i,v in c['y']:
        assert 0<=i<len(y) and y[i]==0 and isinstance(v,int) and v<0
        y[i]=v
    gap=M.exact(y);assert gap==c['gap'] and gap>0 and c['scale']>0
    return gap
def p2case(T,certdir,generate):
    mode=1 if T in REF2 else 0
    path=certdir/(('p2refcert_' if mode else 'p2cert_18_')+'_'.join(map(str,T))+'.json')
    M,V=R.build(T,1,4) if mode else P.build(18,T)
    if path.exists():c=json.load(open(path));assert tuple(c['T'])==T and c['mode']==mode
    else:
        if not generate:raise FileNotFoundError(path)
        res=M.solve(time_limit=600);assert res[0]=='EXCLUDED',(T,res[:2])
        scale,gap,y=res[3];c={'T':T,'mode':mode,'scale':scale,'gap':gap,'y':y}
        if mode:c['limit']=4
        else:c['n']=18
        with open(path,'w') as f:json.dump(c,f)
    if mode:assert c['limit']==4
    print('EXACT P2',T,mode,check(M,c),flush=True)
def p3case(k,certdir,generate):
    path=certdir/('p3refcert_'+str(k)+'.json');MIN=L.CLUTTERS[k];M,V,_=L.build(MIN,0)
    if not path.exists():
        if not generate:raise FileNotFoundError(path)
        res=M.solve(time_limit=600);seen=set();cuts=[]
        for it in range(30):
            if res[0]=='EXCLUDED':break
            assert res[0]=='FEASIBLE',(k,res[:2])
            x=res[2];n=0
            for u in sorted(range(L.R+1),key=lambda u:-u.bit_count()):
                c=L.local_cut(M,V,x,u,MIN,seen,limit=80)
                if c:
                    d,b,tag=c;L.appendcut(M,V,MIN,tag);cuts.append(tag);n+=1
            assert n>0,(k,it)
            res=M.solve(time_limit=600)
        assert res[0]=='EXCLUDED',(k,res[:2])
        scale,gap,y=res[3];c={'k':k,'mode':0,'scale':scale,'gap':gap,'y':y,'cuts':cuts}
        with open(path,'w') as f:json.dump(c,f)
    c=json.load(open(path));assert c['k']==k and c['mode']==0
    M,V,_=L.build(MIN,0)
    for t in c['cuts']:L.appendcut(M,V,MIN,t)
    print('EXACT P3',k,MIN,len(c['cuts']),check(M,c),flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--p2',action='store_true');a.add_argument('--p3',action='store_true');a.add_argument('--generate',action='store_true');a.add_argument('--shard',type=int,default=0);a.add_argument('--shards',type=int,default=1);a.add_argument('--certdir',type=Path,default=Path('.'));x=a.parse_args()
    assert 0<=x.shard<x.shards and (x.p2 or x.p3)
    x.certdir.mkdir(exist_ok=True,parents=True)
    if x.p3:
        for k in (4,7):p3case(k,x.certdir,x.generate)
    if x.p2:
        T=P.cases(18);assert len(T)==508 and len(set(T))==508 and set(REF2+OPEN2)<=set(T)
        for i,t in enumerate(T):
            if i%x.shards!=x.shard:continue
            if t in OPEN2:print('OPEN P2',t,flush=True);continue
            p2case(t,x.certdir,x.generate)
