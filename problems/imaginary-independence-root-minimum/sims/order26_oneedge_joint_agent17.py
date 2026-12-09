#!/usr/bin/env python3
"""Exact four-colour moment and occupancy relaxation for one-edge covers.

The certificate checker uses integer arithmetic after reconstructing the model.
With --generate, numerical LP is used solely to discover candidate duals.
"""
from collections import defaultdict
from itertools import product
from pathlib import Path
import argparse,json
import private2 as P
import order26_oneedge_chain_agent17 as Q
B=P.B;C=B.C
WTS=tuple(w for w in product((0,1),repeat=4) if sum(w))

def build(N,T,mode=0,d=None):
    A,B1,B2,D=T;assert sum(T)==N and B1<=B2 and A+B2<=N-2
    assert mode in (-1,0,1)
    if d is not None:assert d[0]==0 and all(0<=a<=b for a,b in zip(d,T))
    M=B.Model();W=list(product(*(range(t+1) for t in T)))
    V={j:([T] if j==6 else [w for w in W if (j>0 or w[0]==0) and sum(w)<=N-7+j and w[0]+max(w[1:3])<=N-8+j and (d is None or all(a>=b for a,b in zip(w,d))) and (d is None or j>0 or w==d)]) for j in range(7)}
    if any(not v for v in V.values()):return None,None
    for j in V:M.group(('p',j),V[j])
    p=lambda j,w:M.idx[(('p',j),w)]
    for k in range(4):
        row={p(j,w):Q.residue(j,*w)[k] for j in V for w in V[j]}
        M.row(row,tag=('root',k,1));M.row({i:-v for i,v in row.items()},tag=('root',k,-1))
    M.row({p(5,w):-6*sum(w) for w in V[5]},86-8*N+2*A+B1+B2,tag=('cross',))
    empty=d or (0,0,0,0);S=tuple(t-x for t,x in zip(T,empty))
    U=list(product(*(range(s+1) for s in S)))
    for q in U:
        if not sum(q):continue
        if mode<=0 and sum(x!=0 for x in q)>1 and sum(q)>3:continue
        cs={w:C(w[0]-empty[0],q[0])*C(w[1]-empty[1],q[1])*C(w[2]-empty[2],q[2])*C(w[3]-empty[3],q[3]) for w in W if all(a>=b for a,b in zip(w,empty))}
        for u in range(1,7):
            row={p(j,w):-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]}
            M.row(row,tag=('mixed',q,u))
    for j in range(6):
        for q in U:
            if not sum(q):continue
            if mode<=0 and sum(x!=0 for x in q)>2:continue
            v=tuple(a+b for a,b in zip(q,empty))
            row={p(j,w):1 for w in V[j] if all(a>=b for a,b in zip(w,v))}
            row.update({p(j+1,w):-1 for w in V[j+1] if all(a>=b for a,b in zip(w,v))})
            M.row(row,tag=('orthant',v,j))
        for wt in WTS:
            if sum(wt)<=1:continue
            for t in range(P.weight(wt,empty)+1,P.weight(wt,T)+1):
                row={p(j,w):1 for w in V[j] if P.weight(wt,w)>=t}
                row.update({p(j+1,w):-1 for w in V[j+1] if P.weight(wt,w)>=t})
                M.row(row,tag=('sum',wt,j,t))
    if mode<0:return M,V
    for wt in WTS:
        total=P.weight(wt,T);emp=P.weight(wt,empty)
        if total==emp:continue
        vals={j:sorted(set(P.weight(wt,w) for w in V[j])) for j in V}
        if d is not None:
            m=6;cap=max(vals[1])-emp;keys=P.parts(total-emp,m,cap);M.group(('occ',wt),keys)
            for h in range(cap+1):
                row={M.idx[(('occ',wt),part)]:(m-len(part) if h==0 else part.count(h)) for part in keys}
                row.update({p(1,w):-m for w in V[1] if P.weight(wt,w)==h+emp})
                M.eq(row,tag='shifted singleton occupancy')
        for j in range(6):
            for k in range(j+1,6):
                a=6-j;b=6-k
                for t in range(1,total-emp+1):
                    row={p(j,w):max(0,b*(total-P.weight(wt,w))-a*t) for w in V[j]}
                    row.update({p(k,w):-a*max(0,total-P.weight(wt,w)-t) for w in V[k]})
                    M.row(row,tag=('jensen',wt,j,k,t))
        for j in range(1,6):
            for k in range(j,6):
                if j+k<6:continue
                l=j+k-6
                for s in range(emp+1,max(vals[j])+1):
                    for t in range(max(emp+1,total+emp+1-s),max(vals[k])+1):
                        row=defaultdict(int)
                        for w in V[j]:
                            if P.weight(wt,w)>=s:row[p(j,w)]+=1
                        for w in V[k]:
                            if P.weight(wt,w)>=t:row[p(k,w)]+=1
                        for w in V[l]:
                            if P.weight(wt,w)>=s+t-total:row[p(l,w)]-=1
                        M.row(row,1,tag=('overlap',wt,j,k,s,t))
    return M,V

def d_cases(N,T):
    return [(0,b,c,d) for b,c,d in product(*(range(t+1) for t in T[1:])) if b+c+d<=N-7 and max(b,c)<=N-8]

def verify(c):
    N=c['N'];T=tuple(c['T']);d=None if c['d'] is None else tuple(c['d'])
    assert T in Q.cases(N) and (d is None or d in d_cases(N,T))
    M,V=build(N,T,c['mode'],d);assert M is not None
    y=[0]*len(M.rows)
    for i,v in c['y']:
        assert 0<=i<len(y) and y[i]==0 and isinstance(v,int) and v<0
        y[i]=v
    gap=M.exact(y);assert gap==c['gap'] and gap>0 and c['scale']>0
    return gap

def generate(N,T,mode=0,d=None):
    M,V=build(N,T,mode,d)
    if M is None:return None
    a=M.solve(time_limit=600)
    if a[0]!='EXCLUDED':return None
    scale,gap,y=a[3]
    return {'N':N,'T':T,'mode':mode,'d':d,'scale':scale,'gap':gap,'y':y}

def filename(N,T,mode,d=None):
    return 'edgejointcert_'+str(N)+'_'+'_'.join(map(str,T))+f'_{mode}'+('' if d is None else '_'+ '_'.join(map(str,d)))+'.json'

def replay(N,certdir,gen=False,mode=0):
    if not (certdir/f'edgechain_{N}.jsonl').exists():
        assert gen
        Q.generate(N,certdir)
    op=Q.verify(N,certdir);base=len(Q.cases(N))-len(op)
    direct=set();fixed=defaultdict(set)
    for p in sorted(certdir.glob(f'edgejointcert_{N}_*.json')):
        c=json.loads(p.read_text());T=tuple(c['T'])
        assert c['N']==N and T in op
        gap=verify(c);print('EXACT EDGE JOINT',N,T,c['d'],c['mode'],gap,flush=True)
        if c['d'] is None:direct.add(T)
        else:fixed[T].add(tuple(c['d']))
    if gen:
        for T in op:
            if T in direct:continue
            if set(d_cases(N,T))<=fixed[T]:continue
            c=generate(N,T,mode)
            if c is None:continue
            assert verify(c)>0
            (certdir/filename(N,T,mode)).write_text(json.dumps(c));direct.add(T)
    splits={T for T,ds in fixed.items() if set(d_cases(N,T))<=ds}
    unresolved=[T for T in op if T not in direct|splits]
    print('EDGE CENSUS',N,'TOTAL',len(Q.cases(N)),'CHAIN',base,'JOINT',len(direct),'FIXED COMPLETE',len(splits-direct),'OPEN',len(unresolved),flush=True)
    return unresolved

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('N',nargs='+',type=int)
    ap.add_argument('--certdir',type=Path,default=Path('.'));ap.add_argument('--generate',action='store_true')
    ap.add_argument('--mode',type=int,default=0);a=ap.parse_args();a.certdir.mkdir(exist_ok=True,parents=True)
    for N in a.N:replay(N,a.certdir,a.generate,a.mode)
