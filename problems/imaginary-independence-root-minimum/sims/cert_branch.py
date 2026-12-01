#!/usr/bin/env python3
"""Resumable exact branch proof with sparse integer Farkas witnesses.
The JSONL journal is data; each record is checked against the regenerated system.
"""
import two_exception as T
B=T.B
import numpy as np
from scipy.sparse import csr_matrix,hstack,vstack
from scipy.optimize import linprog
from math import floor,gcd
import json,hashlib,time,sys,os
from pathlib import Path

def matrix(rows,n):
    ptr=[0];ix=[];v=[]
    for row in rows:
        for k,c in sorted(row.items()):ix.append(k);v.append(c)
        ptr.append(len(ix))
    return csr_matrix((v,ix,ptr),shape=(len(rows),n),dtype=np.int64)

def scaled(rows,rhs,n):
    M=matrix(rows,n);b=np.array(rhs,float)
    if not len(rhs):return M,b,np.zeros(0)
    sc=np.maximum(1,np.maximum(np.asarray(abs(M).max(axis=1).toarray()).ravel(),abs(b)))
    return M.multiply(1/sc[:,None]).tocsr(),b/sc,sc

def ray(rows,rhs,n,y):
    unit={next(iter(row)):i for i,row in enumerate(rows) if len(row)==1 and next(iter(row.values()))==1}
    for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
        w=[max(0,int(round(a*scale))) for a in y];col=[0]*n
        for x,row in zip(w,rows):
            if x:
                for j,c in row.items():col[j]+=x*c
        for j,c in enumerate(col):
            if c<0:w[unit[j]]-=c
        if sum(a*b for a,b in zip(w,rhs))<0:
            g=gcd(*w);return [[i,a//g] for i,a in enumerate(w) if a]
    return None

def check_ray(rows,rhs,n,entries):
    col=[0]*n;rhs_sum=0;last=-1
    for i,w in entries:
        if type(i)!=int or type(w)!=int or i<=last or i>=len(rows) or w<=0:return False
        last=i;rhs_sum+=w*rhs[i]
        for j,c in rows[i].items():col[j]+=w*c
    return rhs_sum<0 and min(col,default=0)>=0

def root_system(r,q,e):
    S,*_=T.build(r,q,e);rules=S.rules;G=[];keys={};ri=[];bd=[]
    for i,(u,v,cap,lo,hi) in enumerate(rules):
        key=tuple(sorted(u.items()))
        if key not in keys:keys[key]=len(G);G.append([]);bd.append((lo,hi))
        g=keys[key];G[g].append(i);ri.append(g);bd[g]=(max(lo,bd[g][0]),min(hi,bd[g][1]))
    for i,(u,v,cap,*_) in enumerate(rules):B.bounds_rows(S,u,v,cap,*bd[ri[i]])
    return S,rules,G,ri,bd

def digest(S,bd,G):
    data=[S.indices,[sorted(row.items()) for row in S.rows],S.rhs,bd,G]
    return hashlib.sha256(json.dumps(data,separators=(',',':')).encode()).hexdigest()

def run(r,q,e,seconds,journal,verify_only=False):
    start=time.monotonic();S,rules,G,ri,rootbd=root_system(r,q,e);baseR=S.rows[:];baseB=S.rhs[:];n=len(S.indices)
    key={'r':r,'q':q,'edge':e,'system_sha256':digest(S,rootbd,G)}
    journal=Path(journal);records={}
    if journal.exists():
        with journal.open() as f:
            if json.loads(next(f))!=key:raise ValueError('Different root system; cannot resume journal')
            for line in f:
                x=json.loads(line);path=x.pop('path')
                if path in records:raise ValueError('Duplicate journal path')
                records[path]=x
    elif verify_only:raise FileNotFoundError(journal)
    else:
        with journal.open('x') as f:f.write(json.dumps(key)+'\n')
    M0,b0,sc0=scaled(baseR,baseB,n);todo=[('',[],[],rootbd)];leaves=nodes=0;seen=set();fresh=0;cached=0
    def emit(path,obj):
        with journal.open('a') as f:f.write(json.dumps({'path':path,**obj},separators=(',',':'))+'\n')
        records[path]=obj
    def split(path,R,RR,bd,kind,i,z):
        if kind=='s':
            if not (0<=i<len(G)):raise ValueError('Invalid stat index')
            lo,hi=bd[i]
            if not lo<=z<hi:raise ValueError('Invalid interval split')
            for side,l,h in [('1',z+1,hi),('0',lo,z)]:
                S.rows=R[:];S.rhs=RR[:];newbd=bd[:];newbd[i]=(l,h)
                for j in G[i]:
                    u,v,cap,*_=rules[j];B.bounds_rows(S,u,v,cap,l,h)
                todo.append((path+side,S.rows,S.rhs,newbd))
        elif kind=='v':
            if not 0<=i<n:raise ValueError('Invalid var index')
            todo.append((path+'1',R+[{i:-1}],RR+[-z-1],bd));todo.append((path+'0',R+[{i:1}],RR+[z],bd))
        else:raise ValueError('Invalid split kind')
    while todo:
        path,R,RR,bd=todo.pop()
        rows=baseR+R;rhs=baseB+RR;nodes+=1
        if path in records:
            rec=records[path];seen.add(path);cached+=1
            if 'ray' in rec:
                if not check_ray(rows,rhs,n,rec['ray']):raise ValueError('Invalid stored ray '+path)
                leaves+=1
            else:split(path,R,RR,bd,*rec['split'])
            continue
        if verify_only:
            print('INCOMPLETE',r,q,e,'missing path',path,flush=True);return False
        if time.monotonic()-start>seconds:
            print('CHECKPOINT',r,q,e,'records',len(records),'fresh',fresh,'checked',cached,'leaves',leaves,'pending',len(todo)+1,flush=True);return False
        if R:
            mm,bb,ss=scaled(R,RR,n);M=vstack([M0,mm],format='csr');b=np.r_[b0,bb];sc=np.r_[sc0,ss]
        else:M,b,sc=M0,b0,sc0
        p=linprog(np.r_[np.zeros(n),1.],A_ub=hstack([M,-np.ones((len(b),1))],format='csr'),b_ub=b,bounds=(0,None),method='highs')
        if not p.success:raise RuntimeError('LP_ERROR '+p.message)
        fresh+=1
        if p.fun>1e-10:
            w=ray(rows,rhs,n,-p.ineqlin.marginals/sc)
            if w is None or not check_ray(rows,rhs,n,w):raise RuntimeError('UNCERTIFIED '+path)
            emit(path,{'ray':w});seen.add(path);leaves+=1
            continue
        x=p.x[:-1];best=None
        for i,(u,v,cap,*_) in enumerate(rules):
            uu=B.val(u,x);vv=B.val(v,x);z=max(0,floor(uu+1e-8));target=cap(z)
            if vv>target+1e-7:
                lo,hi=bd[ri[i]]
                if z<lo or z>=hi:
                    if vv-target>1e-5:raise RuntimeError(('numerical hull violation',i,z,lo,hi,vv,target))
                    continue
                score=(vv-target)/max(1,vv)
                if best is None or score>best[0]:best=(score,ri[i],z)
        if best:
            _,i,z=best;obj=['s',i,z]
        else:
            rounded=[round(z) for z in x];frac=max(abs(z-h) for z,h in zip(x,rounded))
            if frac<1e-7:
                if all(z>=0 for z in rounded) and all(sum(c*rounded[j] for j,c in row.items())<=b for row,b in zip(rows,rhs)) and all(B.val(v,rounded)<=cap(B.val(u,rounded)) for u,v,cap,*_ in rules):
                    print('INTEGER SURVIVOR',r,q,e,[(k,z) for k,z in zip(S.indices,rounded) if z],flush=True);return False
                raise RuntimeError('numerical ambiguity')
            i=max(range(n),key=lambda j:abs(x[j]-rounded[j]));z=floor(x[i]);obj=['v',i,z]
        emit(path,{'split':obj});seen.add(path);split(path,R,RR,bd,*obj)
    assert nodes==2*leaves-1 and seen==set(records)
    print('EXACT PASS',r,q,e,nodes,leaves,'fresh',fresh,'checked',cached,'seconds',round(time.monotonic()-start,2),flush=True);return True

if __name__=='__main__':
    r,q,e,sec=map(int,sys.argv[1:5]);run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
