#!/usr/bin/env python3
import importlib.util,sys,time,json
from pathlib import Path
from collections import defaultdict, Counter
from functools import lru_cache
spec=importlib.util.spec_from_file_location('base',str(Path(__file__).with_name('golden-conditional-union-agent19.py')));B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)
C=B.C
@lru_cache(None)
def partitions(a,m,b):
    if a==0 or m==0:return ((),)
    out=[()]
    for i in range(1,min(a,b)+1):
        out.extend((i,)+p for p in partitions(a-i,m-1,i))
    return tuple(out)

def build(n,s=2,profiles=True,rounded=True):
    M,V,Q=B.build(n,s)
    p=lambda k,a:M.idx[(('p',k),a)]
    def cell(k,l,a,b):
        if l==k:return {p(k,a):1} if a==b else {}
        if l<s:return {p(k,a):1} if b==0 else {}
        if k==8:return {p(l,b):1} if a==n else {}
        return {M.idx[(('q',k,l),(a,b))]:1} if b<=a else {}
    def accum(d,e,m=1):
        for i,v in e.items():d[i]+=m*v
    if rounded:
        for k in range(s+1,9):
            for l in range(s,k):
                d0=C(k,l); f=C(k-s,l-s)
                for a in V[k]:
                    for t in range(1,a+1):
                        bound=min(d0,min(f*C(a,r)//C(t,r) for r in range(1,t+1)))
                        if bound==d0:continue
                        d=defaultdict(int)
                        for b in V[l]:
                            if b>=t:accum(d,cell(k,l,a,b),d0)
                        d[p(k,a)]-=bound;M.row(d,tag='rounded conditional occupancy')
    if profiles:
        for k in range(s+1,9):
            d0=C(k,s)
            keys=[];H={}
            for a in V[k]:
                for part in partitions(a,d0,min(a,max(V[s]))):
                    keys.append((a,part));c=Counter(part);c[0]=d0-len(part);H[a,part]=c
            M.group(('occ',k),keys)
            g=lambda a,part:M.idx[(('occ',k),(a,part))]
            for a in V[k]:
                d=defaultdict(int);d[p(k,a)]-=1
                for aa,part in keys:
                    if aa==a:d[g(aa,part)]+=1
                M.eq(d,tag='occupancy parent')
                for b in V[s]:
                    d=defaultdict(int);accum(d,cell(k,s,a,b),-d0)
                    for aa,part in keys:
                        if aa==a and H[aa,part][b]:d[g(aa,part)]+=H[aa,part][b]
                    M.eq(d,tag='occupancy marginal')
    return M,V,Q

def run(n,s):
    t=time.time();M,V,Q=build(n,s)
    print('model',n,s,len(M.names),len(M.groups),len(M.rows),'build',time.time()-t,flush=True)
    r=M.solve(verbose=True,time_limit=240)
    print('RESULT',r[:2],'elapsed',time.time()-t,flush=True)
    if r[0]=='EXCLUDED':
        scale,gap,y=r[3]; print('exact',scale,gap,'nonzero rows',len(y),flush=True)
        json.dump({'n':n,'s':s,'scale':scale,'gap':gap,'y':y},open(f'occ_certificate_{n}_{s}.json','w'))
    elif r[2] is not None:
        x=r[2]
        for k in range(9):print('p',k,[(a,round(x[M.idx[(('p',k),a)]]*C(8,k),6)) for a in V[k] if x[M.idx[(('p',k),a)]]>1e-7],flush=True)
def verify(path):
    import base64,zlib
    raw=zlib.decompress(base64.b64decode(Path(path).read_bytes())); pos=0; seen=[]
    def varint():
        nonlocal pos
        x=shift=0
        while True:
            b=raw[pos];pos+=1;x|=(b&127)<<shift
            if b<128:return x
            shift+=7
    while pos<len(raw):
        mode,n,s,scale,gap,m=[varint() for _ in range(6)]
        assert mode in (0,1)
        M,_,_=(build(n,s) if mode==0 else B.build(n,s))
        y=[0]*len(M.rows);i=0
        for _ in range(m):
            i+=varint();v=varint();assert 0<=i<len(y) and y[i]==0 and v>0;y[i]=-v
        g=M.exact(y);assert scale>0 and g==gap and g>0
        print('PASS',mode,n,s,len(M.names),len(M.groups),len(M.rows),g,scale)
        seen.append((mode,n,s))
    assert pos==len(raw) and seen==[(0,17,2),(0,18,2),(1,19,3),(1,20,3)]

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--verify':verify(sys.argv[2] if len(sys.argv)>2 else Path(__file__).with_suffix('.b64'))
    else:run(int(sys.argv[1]),int(sys.argv[2]))
