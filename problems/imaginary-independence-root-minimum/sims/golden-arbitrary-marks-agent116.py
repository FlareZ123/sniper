#!/usr/bin/env python3
"""All mark graphs: exact outer shape, rectangle and whole-Q certificates."""
from itertools import product, permutations, combinations, combinations_with_replacement
from collections import defaultdict
from functools import lru_cache
from pathlib import Path
import argparse, importlib.util, json, time
spec=importlib.util.spec_from_file_location('highcore',Path(__file__).with_name('golden-highcore-agent116.py'))
g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
ch=g.ch;yr=g.yr

def bits(mask):
    while mask:
        m=mask&-mask;yield m.bit_length()-1;mask^=m

def adj(D,edge):
    a=[1<<i for i in range(D)]
    for k,(i,j) in enumerate(combinations(range(D),2)):
        if edge>>k&1:a[i]|=1<<j;a[j]|=1<<i
    return tuple(a)

def move(a,p):
    z=[0]*len(a)
    for i,m in enumerate(a):z[p[i]]=sum(1<<p[j] for j in bits(m))
    return tuple(z)

@lru_cache(None)
def mark_graphs(D):
    P=list(permutations(range(D)));out=[]
    for e in range(1<<(D*(D-1)//2)):
        a=adj(D,e)
        if not any(move(a,p)<a for p in P):out.append(a)
    return out

@lru_cache(None)
def clique_masks(a):
    return tuple(s for s in range(1<<len(a)) if all(s&a[i]==s for i in bits(s)))

@lru_cache(None)
def signature(rows,za):
    c=len(rows);d=len(za);ss=clique_masks(za)
    deg={s:sum((m&s)==s for m in rows) for s in ss}
    return tuple(sum(ch(deg[s],a) for s in ss if s.bit_count()==b) for a in range(c+1) for b in range(d+1))

@lru_cache(None)
def outer(C,D,emin,emax,zid):
    full=(1<<D)-1;za=mark_graphs(D)[zid]
    P=[p for p in permutations(range(D)) if move(za,p)==za]
    if max(s.bit_count() for s in clique_masks(za))>C:return []
    perm=[[sum(1<<p[j] for j in bits(mask)) for mask in range(1<<D)] for p in P];out=[]
    for rows in combinations_with_replacement(range(full),C):
        if not emin<=sum(m.bit_count() for m in rows)<=emax:continue
        if any(tuple(sorted(p[m] for m in rows))<rows for p in perm):continue
        sig=signature(rows,za);om=max(a+b for a in range(C+1) for b in range(D+1) if sig[a*(D+1)+b])
        if om<=C:out.append((rows,sig))
    return out

def supports(C,D,emin,emax,zid,subset=None):
    out=outer(C,D,emin,emax,zid);za=mark_graphs(D)[zid]
    if subset is not None:out=[out[i] for i in subset]
    cap=defaultdict(dict);full=set();clcap={};zcl=set(clique_masks(za))
    for rows,sig in out:
        full.add(sig);n=C+D;allmask=(1<<n)-1
        cm=[0]*(1<<n);om=[0]*(1<<n);maxcl=[]
        for a in range(1<<C):
            nbr=(1<<D)-1
            for i in bits(a):nbr &= rows[i]
            for b in zcl:
                m=a|(b<<C)
                if b&nbr==b:
                    cm[m]=1
                    if m.bit_count()==C:maxcl.append(m)
        for m in range(1<<n):
            if cm[m]:om[m]=m.bit_count()
            else:om[m]=max(om[m^(1<<i)] for i in bits(m))
        comp=[allmask^m for m in maxcl]
        for b in range(1<<D):
            inds=list(bits(b));d=len(inds)
            rowproj=[sum(1<<j for j,i in enumerate(inds) if m>>i&1) for m in rows]
            zproj=tuple(sum(1<<j for j,k in enumerate(inds) if za[i]>>k&1) for i in inds)
            for a in range(1<<C):
                m=a|(b<<C);c=a.bit_count();bound=8-max(om[m&v] for v in comp)
                if cm[m]:clcap[c,d]=max(clcap.get((c,d),-1),bound)
                local=tuple(sorted(rowproj[k] for k in bits(a)));p=signature(local,zproj)
                key=(c,d,om[m],p);cap[key][sig]=max(cap[key].get(sig,-1),bound)
    return full,cap,clcap,len(out)

def model(q,B,emin,emax,zid,subset=None,fullstate=None):
    r=12;C=12-B;D=11-q;N=(B,C,D)
    full,compat,clcap,outer_count=supports(C,D,emin,emax,zid,subset)
    if not full:return None
    ps=sorted(compat);T=[t for t in product(range(B+1),range(C+1),range(D+1)) if 0<sum(t)<=r]
    states=[];xs={};ys={};labels=[];xc={};yc={}
    for c,d,om,p in ps:
        for b in range(B+1):
            if b+om>r:continue
            res=tuple(sum(p[u*(d+1)+v]*yr(u+v,b)[k] for u in range(c+1) for v in range(d+1)) for k in range(4))
            states.append((b,c,d,om,p,res))
    def moment(s,t):
        b,c,d,om,p,res=s;i,j,k=t
        return ch(b,i)*p[j*(d+1)+k] if j<=c and k<=d else 0
    for a in range(q+1):
        xc[a]=[i for i,(b,c,d,om,p,z) in enumerate(states) if (a!=0 or (b,c,d)==N) and a+max(k for k in range(d+1) if p[k])<=q and a+b+om<=r and (a!=0 or p in full) and any(v>=a for v in compat[c,d,om,p].values())]
        for i in xc[a]:xs[a,i]=len(labels);labels.append(('x',a,i))
    for t in T:
        dmax=min(q-t[2],r-sum(t),clcap.get(t[1:],-1))
        if dmax<0:continue
        yc[t]=list(range(dmax+1))
        for d in yc[t]:ys[t,d]=len(labels);labels.append(('y',t,d))
    E=[];eb=[];U=[];ub=[];enames=[];unames=[]
    def eq(row,rhs,name):E.append(row);eb.append(rhs);enames.append(name)
    def le(row,rhs,name):U.append(row);ub.append(rhs);unames.append(name)
    for a in xc:eq({xs[a,i]:1 for i in xc[a]},ch(q,a),('xcount',a))
    global_idx={states[i][4]:xs[0,i] for i in xc[0]}
    for a in range(1,q+1):
        groups=defaultdict(list)
        for i in xc[a]:
            b,c,d,om,p,_=states[i]
            supp=tuple(sorted(global_idx[g0] for g0,v in compat[c,d,om,p].items() if v>=a))
            groups[supp].append(xs[a,i])
        for supp,group in groups.items():
            if len(supp)==len(global_idx):continue
            le({**dict.fromkeys(group,1),**dict.fromkeys(supp,-ch(q,a))},0,('compat',a,supp))
    mt={t:[moment(s,t) for s in states] for t in yc}
    for t in yc:
        mv=mt[t]
        for a in xc:
            row={xs[a,i]:mv[i] for i in xc[a] if mv[i]}
            row.update({ys[t,d]:-ch(d,a) for d in yc[t] if d>=a})
            if row:eq(row,0,('moment',a,t))
    seen=set()
    for t in yc:
        v=mt[t];levels=sorted(set(v)-{0})
        for n in levels:
            ge=tuple(i for i,z in enumerate(v) if z>=n)
            if ge in seen:continue
            seen.add(ge);gs=set(ge)
            for a in range(q):
                right=[i for i in xc[a+1] if i in gs]
                if not right:continue
                left=[i for i in xc[a] if i in gs]
                le({**{xs[a+1,i]:a+1 for i in right},**{xs[a,i]:-(q-a) for i in left}},0,('xtail',a,t,n))
    for t in yc:
        for i in range(3):
            s=tuple(x+(j==i) for j,x in enumerate(t))
            if s not in yc:continue
            for d in yc[s][1:]:le({**{ys[s,c]:t[i]+1 for c in yc[s] if c>=d},**{ys[t,c]:-(N[i]-t[i]) for c in yc[t] if c>=d}},0,('ytail',t,i,d))
    if fullstate is not None:
        i=xc[q][fullstate];eq({xs[q,i]:1},1,('wholeq',fullstate))
    def residue(a,s):
        b,c,d,om,p,_=s
        return tuple(sum(p[u*(d+1)+v]*yr(a+u+v,b)[k] for u in range(c+1) for v in range(d+1)) for k in range(4))
    rr={xs[a,j]:residue(a,states[j]) for a in xc for j in xc[a]}
    for i in range(4):eq({v:z[i] for v,z in rr.items() if z[i]},0,('res',i))
    return labels,E,eb,U,ub,enames,unames,states,xc,yc,xs,ys,outer_count

SPLITS={(9,0,0):[1,1,3,5],(9,1,0):[5,5],(9,2,0):[2,3,5],(9,2,1):[5,5],(9,4,0):[5,5]}
def cases7():
    out=[];counts={}
    assert len(mark_graphs(4))==11
    for B in (11,10,9):
        counts[B]=0
        for z in range(11):
            C=12-B;shapes=outer(C,4,0,3*C,z);counts[B]+=len(shapes)
            ids=sorted(range(len(shapes)),key=lambda i:(sum(m.bit_count() for m in shapes[i][0]),sum(ch(sum((m&s)==s for m in shapes[i][0]),2) for s in range(16) if s.bit_count()==2),shapes[i][0]))
            covered=[]
            for j in range(0,len(ids),10):
                group=ids[j:j+10];sizes=SPLITS.get((B,z,j//10),[len(group)]);assert sum(sizes)==len(group);k=0
                for n in sizes:
                    sub=group[k:k+n];out.append([7,B,z,sub,None]);covered+=sub;k+=n
            assert sorted(covered)==list(range(len(shapes)))
    assert counts=={11:1,10:78,9:1142} and len(out)==139
    return out

def cases8():
    out=[[8,11,0,[0],None]]
    out += [[8,10,0,[0],k] for k in (1,2,3,4,6,7,8,9,10,11)]
    out += [[8,10,0,[i],k] for i in (1,2) for k in range(1,9)]
    out += [[8,10,0,[3],k] for k in range(5)]+[[8,10,0,[4],None]]
    out += [[8,10,1,[0],k] for k in range(1,5)]+[[8,10,1,[1],None]]
    out += [[8,10,1,[2],k] for k in range(1,5)]+[[8,10,1,g0,None] for g0 in ([3,4],[5],[6])]
    out += [[8,10,2,[0],k] for k in range(5)]+[[8,10,2,g0,None] for g0 in ([1,2],[3,4,5,6])]
    assert len(out)==52 and len(mark_graphs(3))==4
    rem=[];counts={}
    for B in (11,10):
        counts[B]=0;C=12-B
        for z in range(4):
            shapes=outer(C,3,0,2*C,z);counts[B]+=len(shapes)
            for i in range(len(shapes)):
                branches=[k for q,b,m,ids,k in out if b==B and m==z and i in ids]
                if None in branches:assert branches==[None];continue
                d=model(8,B,0,2*C,z,[i]);assert len(branches)==len(set(branches)) and all(0<=k<len(d[8][8]) for k in branches)
                rem.extend((B,z,i,k) for k in range(len(d[8][8])) if k not in branches)
    assert counts=={11:1,10:19}
    assert rem==[(10,0,0,0),(10,0,0,5),(10,0,1,0),(10,0,2,0),(10,1,0,0),(10,1,2,0)]
    return out

def cases():return cases7()+cases8()
def build(case):
    q,B,z,ids,k=case;return model(q,B,0,(12-B)*(10-q),z,ids,k)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path);ap.add_argument('--generate',action='store_true');ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);args=ap.parse_args()
    assert 0<=args.shard<args.shards
    required=cases()[args.shard::args.shards]
    if args.generate:
        certs=[]
        for case in required:
            t=time.monotonic();c=g.generate(build(case),180);certs.append({'case':case,**c})
            args.certificate.write_text(json.dumps(certs,separators=(',',':')))
            print('generated',case,c['margin'],round(time.monotonic()-t,2),flush=True)
    certs=json.loads(args.certificate.read_text());assert [c['case'] for c in certs]==required
    for c in certs:
        d=build(c['case']);lo,hi,m=g.check(d,g.expand(c['eq'],len(d[1])),g.expand(c['ub'],len(d[3])))
        assert (lo,hi,m)==(c['lo'],c['hi'],c['margin']) and m>0
        print(c['case'],m,flush=True)
    print('PASS',len(required),'exact arbitrary-mark certificates, shard',args.shard,flush=True)
if __name__=='__main__':main()
