#!/usr/bin/env python3
"""Empty free-clutter: fixed individual private support colours, exact rank histograms."""
from collections import defaultdict
from functools import lru_cache
from itertools import product,combinations_with_replacement
from math import prod
from pathlib import Path
import argparse,json
import private2 as P
from order26_three_cardinality_agent17 import dense_ray
B=P.B;C=B.C
B.poly=lru_cache(None)(B.poly)
N=18;R=5
MASKS=tuple(range(1,8));SINGLE=(0,1,3);PAIR=(2,4,5);TRIPLE=6

def cases(T):
    A,B1,C2,D=T;assert A==0;out=set()
    for b0 in range(B1//3+1):
        for b1 in range(b0,(B1-b0)//2+1):
            b2=B1-b0-b1
            for c0 in range(C2+1):
                for c1 in range(C2-c0+1):
                    c2=C2-c0-c1
                    if b0==b1 and c0>c1 or b1==b2 and c1>c2:continue
                    g=(b0,b1,c2,b2,c1,c0,D)
                    if any(sum(g[i] for i,m in enumerate(MASKS) if m&u==m)>14 for u in range(7)):continue
                    out.add(g)
    return tuple(sorted(out))

@lru_cache(None)
def local(j,v):
    out=[0]*4
    for u in range(8):
        h=sum(v[i] for i,m in enumerate(MASKS) if m&u==m);k=u.bit_count()
        q=B.poly(k+h,8-j-k)
        for i in range(4):out[i]+=C(5,j)*q[i]
    return tuple(out)

@lru_cache(None)
def hist(m):
    # All incidence columns of five free vertices on m labelled atoms, modulo free permutations.
    out=set()
    for cols in combinations_with_replacement(range(1<<m),5):
        z=[0]*32;H=[[0]*(m+1) for _ in range(6)]
        for s in range(32):
            if s:
                b=s&-s;z[s]=z[s^b]|cols[b.bit_length()-1]
            H[5-s.bit_count()][m-z[s].bit_count()]+=1
        out.add(tuple(tuple(row) for row in H))
    return tuple(sorted(out))

@lru_cache(None)
def antichains(K):
    out=[()]
    def rec(cur,avail):
        for i,s in enumerate(avail):
            x=cur+(s,);out.append(x)
            rec(x,tuple(t for t in avail[i+1:] if t&s!=s and t&s!=t))
    rec((),K)
    return tuple(out)

@lru_cache(None)
def avoidance(m):
    out=set()
    for L in antichains(tuple(range(32))):
        if not 1<=len(L)<=m:continue
        h=tuple(sum(u.bit_count()==j and all(s&u!=s for s in L) for u in range(32)) for j in range(6))
        out.add(h)
    return tuple(sorted(out))

WTS=tuple(sorted(set(tuple(int(m&u==m) for m in MASKS) for u in range(1,8))|
                 set(tuple(int(i==j) for i in range(7)) for j in range(7))|
                 set(tuple(int(m.bit_count()==k) for m in MASKS) for k in (1,2,3))))

def build(T,g,mode=0,d=None):
    assert g in cases(T);M=B.Model();W=list(product(*(range(t+1) for t in g)))
    V={j:([g] if j==5 else [w for w in W if sum(w)<=9+j and
          (d is None or all(a>=b for a,b in zip(w,d))) and (d is None or j or w==d)]) for j in range(6)}
    if any(not v for v in V.values()):return None
    for j in V:M.group(('p',j),V[j])
    p=lambda j,w:M.idx[(('p',j),w)]
    for k in range(4):M.eq({p(j,w):local(j,w)[k] for j in V for w in V[j]},tag='root')
    M.row({p(4,w):-5*sum(w) for w in V[4]},113-8*N+21+2*T[1]+T[2],tag='cross cap')
    empty=d or (0,)*7;U=list(product(*(range(t-x+1) for t,x in zip(g,empty))))
    for q in U:
        if not sum(q):continue
        if mode==0 and sum(x!=0 for x in q)>1 and sum(q)>3:continue
        cs={w:prod(C(a-b,c) for a,b,c in zip(w,empty,q)) for w in W if all(a>=b for a,b in zip(w,empty))}
        for u in range(1,6):
            row={p(j,w):-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]}
            M.row(row,tag='mixed union')
    for j in range(5):
        for q in U:
            if not sum(q):continue
            if mode==0 and sum(x!=0 for x in q)>2:continue
            v=tuple(a+b for a,b in zip(q,empty));row={p(j,w):1 for w in V[j] if all(a>=b for a,b in zip(w,v))}
            row.update({p(j+1,w):-1 for w in V[j+1] if all(a>=b for a,b in zip(w,v))});M.row(row,tag='orthant dominance')
        for wt in WTS:
            total=P.weight(wt,g);emp=P.weight(wt,empty)
            for t in range(emp+1,total+1):
                row={p(j,w):1 for w in V[j] if P.weight(wt,w)>=t};row.update({p(j+1,w):-1 for w in V[j+1] if P.weight(wt,w)>=t})
                M.row(row,tag='sum dominance')
    for wt in WTS:
        total=P.weight(wt,g);emp=P.weight(wt,empty)
        if total==emp:continue
        vals={j:sorted(set(P.weight(wt,w) for w in V[j])) for j in V}
        for j in range(5):
            for k in range(j+1,5):
                a=5-j;b=5-k
                for t in range(1,total-emp+1):
                    row={p(j,w):max(0,b*(total-P.weight(wt,w))-a*t) for w in V[j]}
                    row.update({p(k,w):-a*max(0,total-P.weight(wt,w)-t) for w in V[k]});M.row(row,tag='coverage Jensen')
        for j in range(1,5):
            for k in range(j,5):
                if j+k<5:continue
                l=j+k-5
                for s in range(emp+1,max(vals[j])+1):
                    for t in range(max(emp+1,total+emp+1-s),max(vals[k])+1):
                        row=defaultdict(int)
                        for w in V[j]:
                            if P.weight(wt,w)>=s:row[p(j,w)]+=1
                        for w in V[k]:
                            if P.weight(wt,w)>=t:row[p(k,w)]+=1
                        for w in V[l]:
                            if P.weight(wt,w)>=s+t-total:row[p(l,w)]-=1
                        M.row(row,1,tag='projected overlap')
    EG={}
    for i,m in enumerate(g):
        if not m:
            if i in SINGLE:EG[i]={0:None}
            continue
        full=m<=4
        if not full and i not in SINGLE:continue
        keys=hist(m) if full else avoidance(m);M.group(('hist',i),keys);ii=lambda H:M.idx[(('hist',i),H)]
        euler=lambda H:sum((-1)**j*(H[j][0] if full else H[j]) for j in range(6))
        for j in range(6):
            for h in range(m+1) if full else (0,):
                row={ii(H):(H[j][h] if full else H[j]) for H in keys}
                row.update({p(j,w):-C(5,j) for w in V[j] if w[i]==h});M.eq(row,tag='exact colour histogram')
        if i in SINGLE:
            by=defaultdict(list)
            for H in keys:by[euler(H)].append(ii(H))
            EG[i]=dict(by)
    keys=[x for x in product(*(sorted(EG[i]) for i in SINGLE)) if sum(x)%5==0];assert keys
    M.group(('Euler triple',),keys)
    for j,i in enumerate(SINGLE):
        for e,ids in EG[i].items():
            if ids is None:continue
            row={M.idx[(('Euler triple',),x)]:1 for x in keys if x[j]==e}
            row.update({idx:-1 for idx in ids});M.eq(row,tag='Euler congruence coupling')
    return M

def verify_case(T,g,c):
    assert tuple(c['T'])==T and tuple(c['g'])==g and c['d'] is None
    M=build(T,g,c['mode']);gap=M.exact(dense_ray(c,len(M.rows)));assert gap==c['gap'] and gap>0
    return gap

def verify_total(T,certdir,generate=False):
    ts=cases(T);closed=0;unresolved=[]
    for g in ts:
        found=False
        for mode in (0,1):
            p=certdir/('p3fullcolorcert_'+'_'.join(map(str,T+g))+f'_{mode}.json')
            if p.exists():c=json.loads(p.read_text())
            elif generate:
                M=build(T,g,mode);a=M.solve(time_limit=600)
                if a[0]!='EXCLUDED':continue
                scale,gap,y=a[3];c={'T':T,'g':g,'d':None,'mode':mode,'scale':scale,'gap':gap,'y':y};p.write_text(json.dumps(c))
            else:continue
            gap=verify_case(T,g,c);print('EXACT FULLCOL',T,g,mode,gap,flush=True)
            found=True;closed+=1;break
        if not found:unresolved.append(g)
    print('FULLCOL CENSUS',T,len(ts),closed,'OPEN',unresolved,flush=True)
    return not unresolved

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('T',nargs=4,type=int);ap.add_argument('--certdir',type=Path,default=Path('.'));ap.add_argument('--generate',action='store_true');a=ap.parse_args();a.certdir.mkdir(exist_ok=True,parents=True);assert verify_total(tuple(a.T),a.certdir,a.generate)
