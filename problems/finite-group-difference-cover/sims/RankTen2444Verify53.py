#!/usr/bin/env python3
"""Exact standard-library replay of partial (24,44) certificates; not a complete proof."""
import collections,itertools,json,math,sys
import RankTen2248Verify53 as V
import QuotientEvenVerify53 as Q
V.A,V.B,V.N,V.E=24,44,1024,32

def modes(p,im):
    t=sum(j%2 for j in p)
    if t==4:return []
    if t and t < (16 if im==(0,) else 4 if len(im)==4 else 8):return []
    c0=min(t%8,(-t)%8)**2;c1=min((t-4)%8,(4-t)%8)**2
    out=[]
    for mask in range(128):
        I=(0,)+tuple(i for i in range(1,8) if mask>>(i-1)&1)
        if set(i%4 for i in I)!=set(im) or any(i^j not in I for i in I for j in I):continue
        n1=sum(((i&1)*((i>>1)&1))^((i>>2)&1) for i in I)
        if V.N*t >= V.N//len(I)*((len(I)-n1)*c0+n1*c1)+t*t-c0:out.append(I)
    return out

def cell3(x,m,v):return v[5]+4*(sum((j//2)*w for j,w in zip(m[2],x[3:]))%2)

def residuals(p,m,v):
    u,b,c,z,tau,cell,g=v;k,t,lev,ds,R=m;j=k-1;q=sum(j*j for j in p)
    f={'EEres':z*z-2*j*z-2*(j%2)*tau+2*j*j+2*(j%2)-q,
       'AEresT':u*z-z-tau,'BEresT':b*z-z-tau,
       'AEresA':u*z-(j+j%2)*u,'BEresB':b*z-(j+j%2)*b}
    if t:
        f.update(ATresT=u*tau-2*tau,BTresT=b*tau-2*tau)
        if j%2:f.update(ATresA=u*tau-2*u,BTresB=b*tau-2*b,TTresT=tau*tau-4*tau)
    return f

def cols(p,im,m,I=None,strict=False):
    if I is None:yield from V.columns(p,im,m);return
    x0=(0,)*len(m[3]);mass=residuals(p,m,V.values(x0,p,im,m))
    for x in V.columns(p,im,m):
        v=V.values(x,p,im,m);c=cell3(x,m,v)
        if c not in I:continue
        if strict and ((m[1]-v[4])//4)%2 != (((c&1)*((c>>1)&1))^((c>>2)&1)):continue
        f=residuals(p,m,v)
        if any(abs(a)>mass[n] for n,a in f.items()):continue
        yield x

def check(rec,p,im):
    assert tuple(rec['p'])==p and tuple(rec['img'])==im
    I=tuple(rec['I']) if 'I' in rec else None
    if rec['status']=='analytic':assert I is None and not modes(p,im);return 0,0
    if I is not None:assert I in modes(p,im)
    assert rec['status'] in ('closed','empty','open')
    if rec['status']=='open':return 0,0
    m=V.model(p);x0=(0,)*len(m[3]);v0=V.values(x0,p,im,m);f0=residuals(p,m,v0)
    degree=rec['degree'];wd=rec['weighted_degree'];assert 1<=wd<=degree<=12
    if rec['status']=='empty':assert not any(cols(p,im,m,I,rec.get('strict',False)));return 0,0
    weights={tuple(n):a for n,a in rec['cert']['weights']};assert len(weights)==len(rec['cert']['weights']) and all(type(a)==int for a in weights.values())
    terms=collections.defaultdict(list);gap=0
    for name,a in weights.items():
        kind=name[0]
        if kind in ('cell3','E2','T2','EEres0'):
            assert I is not None
            if kind=='cell3':assert len(name)==2 and name[1] in I;target=V.N//len(I);value=int(name[1]==0)
            elif kind=='E2':assert len(name)==1;target=V.N*sum(j*j for j in p);value=v0[3]**2
            elif kind=='T2':assert len(name)==1;target=V.N*m[1];value=v0[4]**2
            else:assert len(name)==1;target=0;value=f0['EEres']
            eq=True;terms[()].append((name,a))
        elif kind in f0 or kind=='sub3':
            assert I is not None
            if kind=='sub3':assert name[1] in (4,5,6,7) and any((name[1]&i).bit_count()%2 for i in I);multi=name[2:];f=1
            else:multi=name[1:];f=f0[kind]
            assert len(multi)==len(m[3]) and all(0<=j<=n for j,n in zip(multi,m[3])) and 1<=sum(multi)<=wd
            eq=False;target=0;value=f*math.prod(V.K(n,j,0) for n,j in zip(m[3],multi) if j);terms[multi].append((name,a))
        else:
            eq,target=V.row_kind_target(name,p,im,m,degree,wd);value=V.row_value(name,x0,p,im,m,v0)
            multi=name[2:] if kind=='sub' else name[1:] if kind in ('K','G','AO','BO') else ()
            terms[multi].append((name,a))
        assert eq or a>=0
        gap+=a*(target-value)
    assert gap==rec['cert']['gap'] and gap>0,(rec['idx'],gap,rec['cert']['gap'])
    data=[]
    for multi,tt in terms.items():
        active=tuple((i,tuple(V.K(n,j,w) for w in range(n+1))) for i,(n,j) in enumerate(zip(m[3],multi)) if j)
        data.append((active,tt))
    count=0
    for x in cols(p,im,m,I,rec.get('strict',False)):
        v=V.values(x,p,im,m);u,b,c,z,tau,cell,g=v;f=residuals(p,m,v);c3=cell3(x,m,v)
        f.update(K=1,G=g,AO=u*tau,BO=b*tau,count=1,G0=g,R0=u*b,AO_B=u*b*tau,E2=z*z,T2=tau*tau,EEres0=f['EEres'])
        val=0
        for active,tt in data:
            coef=math.prod(table[x[i]] for i,table in active)
            if not coef:continue
            subt=0
            for name,a in tt:
                kind=name[0]
                if kind=='cell':w=int(cell==name[1])
                elif kind=='cell3':w=int(c3==name[1])
                elif kind=='sub':w=int((name[1]&cell).bit_count()%2==0)
                elif kind=='sub3':w=int((name[1]&c3).bit_count()%2==0)
                elif kind=='PD':
                    i=m[2].index(name[1])+3;w=u*b*(m[3][i]-2*x[i])
                else:w=f[kind]
                subt+=a*w
            val+=coef*subt
        assert val<=0,(rec['idx'],I,x,val)
        count+=1
    assert count==rec['columns'],(rec['idx'],I,count,rec['columns']);return count,gap

def load(path):return [json.loads(s) for s in open(path) if s.startswith('{')]

def inventory(base,ref,strict=()):
    C=Q.cases(24,44,1024);assert len(C)==1590 and [r['idx'] for r in base]==list(range(len(C)))
    grouped=collections.defaultdict(list)
    for r in ref:grouped[r['idx']].append(r)
    assert set(grouped)=={r['idx'] for r in base if r['status']=='open'}
    left=[]
    for idx,rr in grouped.items():
        p,im=C[idx];I=modes(p,im)
        if not I:assert len(rr)==1 and rr[0]['status']=='analytic'
        else:assert sorted(tuple(r['I']) for r in rr)==sorted(I)
        if any(r['status']=='open' for r in rr):left.append(idx)
    remaining=sorted(idx for idx in left if sum(j%2 for j in C[idx][0]) not in (8,12))
    print('parent inventory:',len(C),'base open',len(grouped),'refined open',len(left),'after analytic t8/t12',len(remaining),'by t',dict(sorted(collections.Counter(sum(j%2 for j in C[i][0]) for i in remaining).items())),flush=True)
    print('remaining',remaining,flush=True)
    if strict:
        targets={(r['idx'],tuple(r['I'])) for r in ref if r['status']=='open' and r['idx'] in remaining}
        assert len(strict)==len(targets) and {(r['idx'],tuple(r['I'])) for r in strict}==targets and all(r['strict'] for r in strict)
        residual=sorted({r['idx'] for r in strict if r['status']=='open'})
        print('strict open modes',sum(r['status']=='open' for r in strict),'strict residual parents',residual,flush=True)
    return C

if __name__=='__main__':
    base,ref=map(load,sys.argv[1:3])
    strict=load(sys.argv[3]) if sys.argv[3]!='-' else []
    C=inventory(base,ref,strict);records=base+ref+strict
    worker=int(sys.argv[4]) if len(sys.argv)>4 else 0;workers=int(sys.argv[5]) if len(sys.argv)>5 else 1
    cols_total=0;gaps=[];checked=0
    for i in range(worker,len(records),workers):
        r=records[i];n,g=check(r,*C[r['idx']]);cols_total+=n;checked+=r['status']!='open'
        if g:gaps.append(g)
        if i%100==worker:print('progress',i,cols_total,checked,flush=True)
    print('PASS worker',worker,'of',workers,'records',checked,'columns',cols_total,'min gap',min(gaps,default=0),flush=True)
