#!/usr/bin/env python3
"""Three-private cardinality census and fixed-total exact occupancy cuts.

Run in sims/. Without --generate, checks JSON/JSONL certificates in --certdir.
--generate discovers new duals (SciPy/HiGHS); every accepted dual is tested using
integer arithmetic. Numerical failure or positive slack alone never closes a case.
"""
from functools import lru_cache
from pathlib import Path
import argparse,copy,json
import order26_labelled_agent17 as L

C=L.C
def total_of(p):
    a,b0,b1,b2,c0,c1,c2,z=p
    B=b0+b1+b2-3*a; D2=c0+c1+c2-3*a-2*B; D3=z-a-B-D2
    assert min(a,B,D2,D3)>=0
    return (a,B,D2,D3)

def base(k,cuts):
    MIN=L.CLUTTERS[k]; M,V,_=L.build(MIN,0)
    for tag in cuts:L.appendcut(M,V,MIN,tag)
    n=15-len(MIN); cap=max(V[L.R,1]); a0=V[L.R,0]==[0]
    T=tuple(sorted(set(map(total_of,L.profiles(n,cap,a0,True)))))
    f=[]
    for wt in ((1,0,0),(-3,3,0),(3,-6,3)):
        f.append({M.idx[(('p',L.R,j),h)]:wt[j]*h for j in range(3) for h in V[L.R,j] if wt[j]*h})
    rows=[]
    for d in f:rows.extend((d,{i:-v for i,v in d.items()}))
    return M,V,T,f,rows

def dense_ray(c,n):
    y=[0]*n
    for i,v in c['y']:
        assert 0<=i<n and y[i]==0 and isinstance(v,int) and v<0
        y[i]=v
    assert c['scale']>0
    return y

def affine(M,rows,c):
    y=dense_ray(c,len(M.rows)+len(rows)); z=[0]*len(M.names); b=0
    for j,(d,m) in enumerate(zip(M.rows+rows,y)):
        if not m:continue
        if j<len(M.rows):b+=m*M.rhs[j]
        for i,v in d.items():z[i]+=m*v
    b-=sum(max(z[i] for i in g) for g in M.groups)
    u=y[len(M.rows):];coef=[u[i]-u[i+1] for i in range(0,len(u),2)]
    return b,coef

def verify_census(k,entries):
    header=entries[0];end=entries[-1];assert header['k']==k
    M,V,T,f,rows=base(k,header['cuts']);assert header['count']==len(T)
    active=set(range(len(T)));survivors=[];closed=0
    for c in entries[1:-1]:
        if 'survivor' in c:
            i=c['survivor'];assert i in active and tuple(c['T'])==T[i]
            active.remove(i);survivors.append(i);continue
        i=c['target'];assert i in active
        b,coef=affine(M,rows,c);gap=b+sum(h*t for h,t in zip(coef,T[i]))
        assert gap==c['gap'] and gap>0
        covered={j for j in active if b+sum(h*t for h,t in zip(coef,T[j]))>0}
        assert i in covered and len(covered)==c['covered']
        active-=covered;closed+=len(covered)
    assert end['complete']==(not active) and end['closed']==closed
    assert end['survivors']==survivors and end['unprocessed']==sorted(active)
    return len(T),closed,[T[i] for i in survivors],len(active),header['cuts']

@lru_cache(None)
def restricted(T,n,cap,a0,full):
    return tuple(p for p in L.profiles(n,cap,a0,full) if
                 (total_of(p)==T if full else all(a<=b for a,b in zip(total_of(p),T))))

def setup(k,T,basecuts):
    M,V,Ts,f,rows=base(k,basecuts);assert T in Ts
    for d,b in zip(rows,[x for t in T[:3] for x in (t,-t)]):M.row(d,b,tag='fixed total')
    info=[]
    for u in range(32):
        pp=restricted(T,sum(T),max(V[u,1]),V[u,0]==[0],u==31);assert pp
        ix={};inds=[];weights=[]
        for j in range(4):
            for h in V[u,j]:
                ix[j,h]=len(inds);inds.append(M.idx[(('p',u,j),h)]);weights.append(C(3,j))
        arr=tuple((ix[0,a],*(ix[1,b] for b in (b0,b1,b2)),
                   *(ix[2,b] for b in (c0,c1,c2)),ix[3,z])
                  for a,b0,b1,b2,c0,c1,c2,z in pp)
        info.append((pp,arr,inds,weights))
    for u in range(32):
        pp,arr,inds,weights=info[u];allowed={i for q in arr for i in q}
        for i,idx in enumerate(inds):
            if i not in allowed:M.row({idx:1},0,tag='impossible local cell')
        for wt,t in zip(((1,0,0,0),(-3,3,0,0),(3,-6,3,0),(-1,3,-3,1)),T):
            d={M.idx[(('p',u,j),h)]:wt[j]*h for j in range(4) for h in V[u,j] if wt[j]*h}
            M.row(d,t,tag='local cardinality cap')
            M.row({i:-v for i,v in d.items()},0,tag='local cardinality lower')
    return M,V,info

def rowbound(info,tag):
    name,u,ci=tag;assert name=='local occupancy'
    pp,arr,inds,weights=info[u];assert len(ci)==len(inds) and all(isinstance(v,int) for v in ci)
    d={i:v*w for i,v,w in zip(inds,ci,weights) if v}
    b=max(sum(ci[i] for i in q) for q in arr)
    return d,b

def verify_cut(k,T,basecuts,c):
    assert c['k']==k and tuple(c['T'])==T and c['status']=='EXCLUDED'
    M,V,info=setup(k,T,basecuts)
    for tag in c['cuts']:
        d,b=rowbound(info,tag);M.row(d,b,tag='restricted profile')
    gap=M.exact(dense_ray(c,len(M.rows)));assert gap==c['gap'] and gap>0
    return gap

def generate_base(k,rounds=10):
    M,V,_=L.build(L.CLUTTERS[k],0);cuts=[];seen=set()
    a=M.solve(time_limit=600)
    for it in range(rounds):
        if a[0]!='FEASIBLE':break
        ct=0
        for u in sorted(range(32),key=lambda u:-u.bit_count()):
            c=L.local_cut(M,V,a[2],u,L.CLUTTERS[k],seen,limit=80)
            if c:
                d,b,tag=c;M.row(d,b,tag='local profile');cuts.append(tag);ct+=1
        if not ct:break
        a=M.solve(time_limit=600)
    return cuts,a

def generate_census(k,certdir):
    cuts,a=generate_base(k); M,V,T,f,rows=base(k,cuts)
    if a[0]=='EXCLUDED':
        # The stronger unconditional base proof is already sufficient, but
        # use its exact dual on the complete fixed-total census as well.
        scale,gap,y=a[3]
        c={'target':0,'scale':scale,'gap':gap,'y':y,'covered':len(T)}
        assert affine(M,rows,c)[0]==gap
        entries=[{'k':k,'cuts':cuts,'count':len(T)},c,
                 {'complete':True,'closed':len(T),'survivors':[],'unprocessed':[],'iterations':1}]
    else:
        active=set(range(len(T)));survivors=[];closed=0;nn=0
        if a[2] is not None:
            center=[sum(v*a[2][i] for i,v in d.items()) for d in f]
            center.append(15-len(L.CLUTTERS[k])-sum(center))
        else:center=[0]*4
        norm=[sum((x-y)**2 for x,y in zip(t,center)) for t in T]
        entries=[{'k':k,'cuts':cuts,'count':len(T)}]
        while active:
            i=max(active,key=lambda i:(norm[i],-i)) if nn%5 else min(active,key=lambda i:(norm[i],i))
            rhs=[v for t in T[i][:3] for v in (t,-t)];nn+=1
            a=M.solve(list(zip(rows,rhs)),time_limit=600)
            if a[0]=='EXCLUDED':
                scale,gap,y=a[3];c={'target':i,'scale':scale,'gap':gap,'y':y}
                b,coef=affine(M,rows,c);assert b+sum(h*t for h,t in zip(coef,T[i]))==gap
                covered={j for j in active if b+sum(h*t for h,t in zip(coef,T[j]))>0}
                assert i in covered;active-=covered;closed+=len(covered);c['covered']=len(covered);entries.append(c)
            else:
                active.remove(i);survivors.append(i);entries.append({'survivor':i,'T':T[i],'status':a[0]})
            print('census',k,'remaining',len(active),'closed',closed,'survivors',len(survivors),flush=True)
        entries.append({'complete':True,'closed':closed,'survivors':survivors,'unprocessed':[],'iterations':nn})
    p=certdir/('p3totals_'+str(k)+'.jsonl');p.write_text(''.join(json.dumps(c)+'\n' for c in entries))
    return entries

def generate_cut(k,T,basecuts,prior=(),rounds=12):
    M,V,info=setup(k,T,basecuts);seen=set();tags=[]
    for tag in prior:
        d,b=rowbound(info,tag);key=(tuple(sorted(d.items())),b)
        if key not in seen:
            seen.add(key);M.row(d,b,tag='restricted profile');tags.append(tag)
    a=M.solve(time_limit=600)
    for it in range(rounds):
        if a[0]!='FEASIBLE':break
        ct=0
        for u in sorted(range(32),key=lambda u:-u.bit_count()):
            # Reuse the earlier exact separator with the smaller true domain.
            saved=L.profiles
            try:
                L.profiles=lambda n,cap,a0,full:info[u][0]
                c=L.local_cut(M,V,a[2],u,L.CLUTTERS[k],seen,limit=80)
            finally:L.profiles=saved
            if c:
                d,b,tag=c;assert (d,b)==rowbound(info,tag)
                M.row(d,b,tag='restricted profile');tags.append(tag);ct+=1
        if not ct:break
        a=M.solve(time_limit=600)
    out={'k':k,'T':T,'cuts':tags,'status':a[0]}
    if a[0]=='EXCLUDED':
        scale,gap,y=a[3];out.update(scale=scale,gap=gap,y=y)
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('clutters',nargs='+',type=int)
    ap.add_argument('--certdir',type=Path,default=Path('.'));ap.add_argument('--generate',action='store_true')
    ap.add_argument('--require-complete',action='store_true');args=ap.parse_args();d=args.certdir;d.mkdir(parents=True,exist_ok=True)
    for k in args.clutters:
        path=d/('p3totals_'+str(k)+'.jsonl')
        if not path.exists():
            if not args.generate:raise FileNotFoundError(path)
            generate_census(k,d)
        entries=[json.loads(s) for s in path.read_text().splitlines()]
        n,closed,ts,pending,basecuts=verify_census(k,entries);prior=[];unresolved=[]
        for T in ts:
            p=d/('p3cutcert_'+str(k)+'_'+'_'.join(map(str,T))+'.json')
            if p.exists():c=json.loads(p.read_text())
            elif args.generate:
                c=generate_cut(k,T,basecuts,prior[-160:]);p.write_text(json.dumps(c))
            else:unresolved.append(T);continue
            if c['status']=='EXCLUDED':
                gap=verify_cut(k,T,basecuts,c);closed+=1;print('EXACT',k,T,gap,flush=True)
            else:unresolved.append(T)
            prior.extend(c['cuts'][-32:]);prior=prior[-160:]
        print('CENSUS',k,n,'CLOSED',closed,'PENDING',pending,'UNRESOLVED',unresolved,flush=True)
        if args.require_complete:assert closed==n and not pending and not unresolved
if __name__=='__main__':main()
