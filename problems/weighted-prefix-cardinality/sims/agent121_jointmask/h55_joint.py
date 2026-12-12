#!/usr/bin/env python3
"""Staged exact H5[5] replay for b^2. The histogram screen is a safe relaxation."""
from h54_joint import *
from masks import words
from histpad import rows_for,scalar
from collections import Counter,defaultdict
from fractions import Fraction as Q
from functools import lru_cache
POOL55=[w for a in range(1,6)for b in range(2,6)for w in words(a,b)]
TYPES=[(a,b)for a in range(1,6)for b in range(2,6)]
TI={t:i for i,t in enumerate(TYPES)}
@lru_cache(None)
def type_of(w):return w.count('a'),w.count('b')
def score55(w):
    a,b=type_of(w);return g(5-a,5-b)
@lru_cache(128)
def hist_rows(i,f,r,k):
    H=tuple(sum(w.count('a')==a for w in BS[i])for a in range(1,6))
    return hist_rows0(H,f,r,k)
@lru_cache(128)
def hist_rows0(H,f,r,k):return rows_for(H,f,r,k,5)[:6]
@lru_cache(128)
def fixed_layers(i,L):
    F=list(BS[i])+['bb'];out=[[]for _ in range(L+1)];out[0]=[('',False,False)]
    for b in range(1,L+1):
        for w in F:
            h=w.count('b')
            if h<=b:
                for u,first,last in out[b-h]:out[b].append((u+w,(w=='bb')if not u else first,w=='bb'))
    return out

def optional_layers(F,base,v,L):
    B=v.count('b');out=[[]for _ in range(L+1)]
    for b in range(B,L+1):
        for u,first,last in base[b-B]:out[b].append((u+v,first if u else False,False))
        for u,first,last in out[b-B]:out[b].append((u+v,first,False))
        for w in F:
            h=w.count('b')
            if h<=b:
                for u,first,last in out[b-h]:out[b].append((u+w,first,w=='bb'))
    return out

def keyrows(i,F,V,f,r,bf,br,L):
    members=clique_members(f,r);fixed=Counter()
    base=fixed_layers(i,L)if L else None
    if L:
        for b in range(1,L+1):
            for w,first,last in base[b]:fixed.update(keys(w,not first and not last,members,bf,br))
    else:
        for w in F:fixed.update(keys(w,w!='bb',members,bf,br))
    if any(n>1 for n in fixed.values()):return None,None
    occ=defaultdict(list);keep=[];types=defaultdict(list)
    for v in V:
        own=Counter();B=v.count('b')
        if L and B<=L:
            layers=optional_layers(F,base,v,L)
            for b in range(B,L+1):
                for w,first,last in layers[b]:own.update(keys(w,not first and not last,members,bf,br))
        else:own.update(keys(v,True,members,bf,br))
        if any(n>1 or key in fixed for key,n in own.items()):continue
        j=len(keep);keep.append(v)
        for key in own:occ[key].append(j)
        a,b=type_of(v)
        if a<=3:types[a,b].append(j)
    groups={tuple(v)for v in list(occ.values())+list(types.values())if len(v)>1}
    rows=[({i:1 for i in group},1)for group in sorted(groups)]
    return keep,rows

def hist_check(V,Hrows,W,target):
    C=Counter(type_of(v)for v in V);caps=[min(1,C[t])if t[0]<=3 else C[t]for t in TYPES]
    return row_bound(Hrows,W,target,caps)

def prepare55(i,f,r,k,bf,br,upto=5):
    F=list(BS[i])+['bb'];rev=[w[::-1]for w in F];target=1705-sum(map(score55,F));assert target>0
    R=sp2(F,f,bf);T=sp2(rev,r,br)
    if R is None or T is None:return None,'phase'
    V=[v for v in POOL55 if add2(F,R,v,f,bf)is not None and add2(rev,T,v[::-1],r,br)is not None]
    Hrows,HW,HT,HC,HTypes,HF=hist_rows(i,f,r,k);assert HT==target and HTypes==TYPES
    ok,U,sol=hist_check(V,Hrows,HW,target)
    if ok:return None,'literal-hist'
    for L in (0,4,5):
        if L>upto:break
        V,rows=keyrows(i,F,V,f,r,bf,br,L)
        if V is None:return None,'fixed'
        W=list(map(score55,V))
        if sum(W)<target:return None,'sum'
        ok,U,sol=hist_check(V,Hrows,HW,target)
        if ok:return None,'core-hist'+str(L)
        rows+=mass_rows(F,V,k)
        ok,U,sol=row_bound(rows,W,target)
        if ok:return None,'dual'+str(L)
        # Only for last stage, lift useful aggregate rows into the literal LP.
        if L==upto:
            ix=defaultdict(list)
            for j,v in enumerate(V):ix[TI[type_of(v)]].append(j)
            for a,b in Hrows:
                if sum(c*len(ix[j])for j,c in a.items())<=b:continue
                rows.append(({i:c for j,c in a.items()for i in ix[j]},b))
            ok,U,sol=row_bound(rows,W,target)
            if ok:return None,'lifted'+str(L)
            return (F,V,rows,W,target,U,sol),'open'
    raise AssertionError('bad stage')

def job55(t):
    i,f,r,k=t;H=Counter();opened=[]
    for bf,br in [(0,0),(0,1),(1,0)]:
        prep,st=prepare55(i,f,r,k,bf,br,4)
        H[st]+=1
        if prep is not None:
            F,V,rows,W,target,U,sol=prep;opened.append((i,f,r,k,bf,br,U,target,len(V),len(rows)))
    return H,opened

if __name__=='__main__':
    ks=set(map(int,sys.argv[1].split(',')))if len(sys.argv)>1 else {10}
    R=[t for t in json.load(open('h55_maskrows.json'))if t[-1]in ks];lo=int(sys.argv[2])if len(sys.argv)>2 else 0;hi=int(sys.argv[3])if len(sys.argv)>3 else len(R)
    R=R[lo:hi];start=time.time();counts=Counter();opened=[];workers=int(os.environ.get('WORKERS','1'))
    with ProcessPoolExecutor(max_workers=workers)as e:
        for j,(h,o) in enumerate(e.map(job55,R,chunksize=4),1):
            counts.update(h);opened+=o
            if j%100==0 or j==len(R):print(j,len(R),counts,'elapsed',round(time.time()-start,1),flush=True)
    json.dump(opened,open(f'h55open_{"-".join(map(str,sorted(ks)))}_{lo}_{hi}.json','w'))
