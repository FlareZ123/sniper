#!/usr/bin/env python3
"""Fixed empty-free-support profile, shifted mixed-union law, exact replay."""
from collections import defaultdict
from itertools import product,combinations_with_replacement
from functools import lru_cache
import private2 as P
import json,sys,time,argparse
from pathlib import Path
C=P.C;B=P.B
B.poly=lru_cache(None)(B.poly)
TSET=((4,3,8,1),(4,4,8,0))
@lru_cache(None)
def hull(A):
    profiles=set();valid=0;total=0
    for cols in combinations_with_replacement(range(1<<A),6):
        total+=1
        if any(sum((v>>i)&1 for v in cols)<2 for i in range(A)):continue
        H=[[0]*(A+1) for j in range(7)]
        unions=[0]*64
        for s in range(1,64):
            t=s&-s;unions[s]=unions[s^t]|cols[t.bit_length()-1]
        for s,u in enumerate(unions):H[6-s.bit_count()][A-u.bit_count()]+=1
        b0=sum((-1)**j*H[j][0] for j in range(7))
        if b0%5:continue
        valid+=1;profiles.add(tuple(tuple(h) for h in H))
    return tuple(sorted(profiles)),total,valid
def cases(T):
    return [(0,b,c,e) for b in range(T[1]+1) for c in range(T[2]+1) for e in range(T[3]+1) if b+c+e<=9]
def build(T,d):
    n=18;A,B1,B2,E=T;D=sum(d);S=tuple(t-x for t,x in zip(T,d));assert d[0]==0 and all(s>=0 for s in S) and D<=9
    M=B.Model();W=list(product(*(range(t+1) for t in S)))
    shift=lambda v:tuple(a+b for a,b in zip(v,d))
    V={j:([T] if j==6 else [d] if j==0 else [shift(v) for v in W if (j>=2 or v[0]==0) and sum(v)+D<=n-9+j]) for j in range(7)}
    for j in V:M.group(('p',j),V[j])
    p=lambda j,w:M.idx[(('p',j),w)]
    for k in range(4):
        row={}
        for j in V:
            for w in V[j]:
                a,b,c,e=w;row[p(j,w)]=C(6,j)*(B.poly(a,8-j)[k]+B.poly(1+a+b,7-j)[k]+B.poly(1+a+c,7-j)[k]+B.poly(2+sum(w),6-j)[k])
        M.eq(row,tag='root')
    M.row({p(5,w):-6*(2+sum(w)) for w in V[5]},113-8*n+2*A+2+B1+B2,tag='cross cap')
    for q in W:
        if sum(q)==0:continue
        cs={shift(v):C(v[0],q[0])*C(v[1],q[1])*C(v[2],q[2])*C(v[3],q[3]) for v in W}
        for u in range(1,7):
            row={p(j,w):-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]};M.row(row,tag='shifted mixed union')
    for j in range(6):
        for q in W:
            if not sum(q):continue
            v=shift(q);row={p(j,w):1 for w in V[j] if all(a>=b for a,b in zip(w,v))};row.update({p(j+1,w):-1 for w in V[j+1] if all(a>=b for a,b in zip(w,v))});M.row(row,tag='orthant dominance')
        for q in product((0,1),repeat=4):
            if sum(q)<=1:continue
            for t in range(P.weight(q,d)+1,P.weight(q,T)+1):
                row={p(j,w):1 for w in V[j] if P.weight(q,w)>=t};row.update({p(j+1,w):-1 for w in V[j+1] if P.weight(q,w)>=t});M.row(row,tag='sum dominance')
    for wt in product((0,1),repeat=4):
        if not sum(wt):continue
        total=P.weight(wt,T);empty=P.weight(wt,d);m=2 if wt==(1,0,0,0) else 1
        if total==empty:continue
        vals={j:sorted(set(P.weight(wt,w) for w in V[j])) for j in V}
        cap=max(vals[m])-empty;mm=C(6,m);keys=P.parts(total-empty,mm,cap);M.group(('occ',wt),keys)
        for c in range(cap+1):
            row={M.idx[(('occ',wt),part)]:(mm-len(part) if c==0 else part.count(c)) for part in keys};row.update({p(m,w):-mm for w in V[m] if P.weight(wt,w)==c+empty});M.eq(row,tag='shifted occupancy')
        for j in range(1,6):
            for k in range(j,6):
                if j+k<6:continue
                l=j+k-6
                for s in range(empty+1,max(vals[j])+1):
                    for t in range(max(empty+1,total+empty+1-s),max(vals[k])+1):
                        row=defaultdict(int)
                        for w in V[j]:
                            if P.weight(wt,w)>=s:row[p(j,w)]+=1
                        for w in V[k]:
                            if P.weight(wt,w)>=t:row[p(k,w)]+=1
                        for w in V[l]:
                            if P.weight(wt,w)>=s+t-total:row[p(l,w)]-=1
                        M.row(row,1,tag='projected overlap')
    ps,total,valid=hull(A)
    if d[1] and d[2]:
        def b1(H):return sum((-1)**j*(-(8-j)*H[j][0]+H[j][1]) for j in range(7))
        ps=tuple(H for H in ps if b1(H)%5==0)
    assert ps
    M.group(('free_exact',A),ps)
    for j in range(7):
        for a in range(A+1):
            row={M.idx[(('free_exact',A),H)]:H[j][a] for H in ps if H[j][a]};row.update({p(j,w):-C(6,j) for w in V[j] if w[0]==a});M.eq(row,tag='exact free hull')
    return M,V
def check(M,c):
    y=[0]*len(M.rows)
    for i,v in c['y']:
        assert 0<=i<len(y) and y[i]==0 and isinstance(v,int) and v<0
        y[i]=v
    g=M.exact(y);assert g==c['gap'] and g>0 and c['scale']>0
    return g
def replay(generate,certdir,shard=0,shards=1):
    ps,total,valid=hull(4);assert (len(ps),total,valid)==(751,54264,19238)
    allcases=[(T,d) for T in TSET for d in cases(T)]
    assert [len(cases(T)) for T in TSET]==[63,39] and len(set(allcases))==102
    for i,(T,d) in enumerate(allcases):
        if i%shards!=shard:continue
        p=certdir/('p2fixedcert_'+'_'.join(map(str,T+d))+'.json');M,V=build(T,d)
        if p.exists():c=json.loads(p.read_text())
        else:
            assert generate,p
            a=M.solve(time_limit=600);assert a[0]=='EXCLUDED',(T,d,a[:2])
            scale,gap,y=a[3];c={'T':T,'d':d,'mode':0,'scale':scale,'gap':gap,'y':y};p.write_text(json.dumps(c))
        assert tuple(c['T'])==T and tuple(c['d'])==d and c['mode']==0
        print('EXACT',T,d,check(M,c),flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--generate',action='store_true');a.add_argument('--certdir',type=Path,default=Path('.'));a.add_argument('--shard',type=int,default=0);a.add_argument('--shards',type=int,default=1);x=a.parse_args()
    assert 0<=x.shard<x.shards;x.certdir.mkdir(exist_ok=True,parents=True);replay(x.generate,x.certdir,x.shard,x.shards)
