#!/usr/bin/env python3
"""One-private branch: joint free/private atom histogram with fixed totals."""
from collections import defaultdict, Counter
from functools import lru_cache
from pathlib import Path
import importlib.util,sys,time,json
spec=importlib.util.spec_from_file_location('base',str(Path(__file__).with_name('golden-conditional-union-agent19.py')));B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)
C=B.C
@lru_cache(None)
def parts(a,m,b):
    if a==0 or m==0:return ((),)
    out=[()]
    for i in range(1,min(a,b)+1):out.extend((i,)+p for p in parts(a-i,m-1,i))
    return tuple(out)

def build(n,d,A,mode=0):
    # d extra singleton-private atoms; A avoids P, Z meets P and R.
    Z=n-1-d-A;assert d>=0 and A>=0 and Z>=0 and d<=n-9 and A<=n-2
    M=B.Model();V={j:([(0,0)] if j==0 else [(A,Z)] if j==7 else [(a,b) for a in range((A if j>=2 else 0)+1) for b in range(Z+1) if a<=n-9+j and a+b+d<=n-9+j]) for j in range(8)}
    if any(not v for v in V.values()):return None,None,None
    for j in V:M.group(('p',j),V[j])
    p=lambda j,a,b:M.idx[(('p',j),(a,b))]
    def accum(d,e,m=1):
        for i,v in e.items():d[i]+=m*v
    for t in range(4):
        M.eq({p(j,a,b):C(7,j)*(B.poly(a,8-j)[t]+B.poly(1+d+a+b,7-j)[t]) for j in V for a,b in V[j]},tag='root')
    M.row({p(6,a,b):-7*(d+1+a+b) for a,b in V[6]},113-8*n+A,tag='cross cap')
    # global mixed union transforms, both colors
    for r in range(A+1):
        for s in range(Z+1):
            if r+s==0:continue
            for u in range(1,8):
                dct=defaultdict(int)
                for j in range(u+1):
                    for a,b in V[j]:
                        v=C(a,r)*C(b,s)
                        if v:dct[p(j,a,b)]-=(-1)**(u-j)*C(u,j)*v
                M.row(dct,tag='mixed union')
    # upper-orthant dominance plus sum tails and convex linear projections
    funcs=[(i,j) for i in range(4) for j in range(4) if i+j and (i==0 or j==0 or i==1 or j==1)]
    for j in range(7):
        for i in range(A+1):
            for k in range(Z+1):
                if i+k==0:continue
                dc={p(j,a,b):1 for a,b in V[j] if a>=i and b>=k};dc.update({p(j+1,a,b):-1 for a,b in V[j+1] if a>=i and b>=k});M.row(dc,tag='orthant dominance')
        for u,v in funcs:
            for t in range(1,u*A+v*Z+1):
                dc={p(j,a,b):1 for a,b in V[j] if u*a+v*b>=t};dc.update({p(j+1,a,b):-1 for a,b in V[j+1] if u*a+v*b>=t});M.row(dc,tag='linear dominance')
    # Global exact disjoint occupancy at free pairs and private singleton-supports.
    for j,color,total in ((1,1,Z),(2,0,A)):
        m=C(7,j);maxv=max(x[color] for x in V[j]);keys=parts(total,m,maxv);M.group(('occ',j),keys)
        H={part:Counter(part) for part in keys}
        for part in keys:H[part][0]=m-len(part)
        for c in range(maxv+1):
            dc={M.idx[(('occ',j),part)]:H[part][c] for part in keys if H[part][c]};dc.update({p(j,a,b):-m for a,b in V[j] if (a,b)[color]==c});M.eq(dc,tag='occupancy')
    # Pointwise full union overlap, using projected scalar weighted counts.
    for j in range(1,7):
        for k in range(j,7):
            if j+k<7:continue
            l=j+k-7
            for u,v in ((1,0),(0,1),(1,1)):
                T=u*A+v*Z
                for i in range(1,T+1):
                    for h in range(max(1,T+1-i),T+1):
                        dc=defaultdict(int)
                        for a,b in V[j]:
                            if u*a+v*b>=i:dc[p(j,a,b)]+=1
                        for a,b in V[k]:
                            if u*a+v*b>=h:dc[p(k,a,b)]+=1
                        for a,b in V[l]:
                            if u*a+v*b>=i+h-T:dc[p(l,a,b)]-=1
                        M.row(dc,1,tag='full union overlap')
    # optional pairwise joint conditional transitions for both colors.
    if mode:
        Q={}
        for k in range(2,7):
            for j in range(1,k):
                if mode==1 and j!=k-1:continue
                keys=[(a,b,c,e) for a,b in V[k] for c,e in V[j] if c<=a and e<=b]
                Q[k,j]=keys;M.group(('q',k,j),keys)
                q=lambda a,b,c,e:M.idx[(('q',k,j),(a,b,c,e))]
                for a,b in V[k]:
                    dc={q(aa,bb,c,e):1 for aa,bb,c,e in keys if (aa,bb)==(a,b)};dc[p(k,a,b)]=-1;M.eq(dc,tag='joint marginal')
                for c,e in V[j]:
                    dc={q(a,b,cc,ee):1 for a,b,cc,ee in keys if (cc,ee)==(c,e)};dc[p(j,c,e)]=-1;M.eq(dc,tag='joint marginal')
                # Double counting inside fixed T: mixed selections with at least one free atom require two R vertices.
                for a,b in V[k]:
                    for r in range(a+1):
                        for s in range(b+1):
                            if r+s==0:continue
                            m=2 if r else 1
                            dc={q(aa,bb,c,e):C(k,m)*C(c,r)*C(e,s) for aa,bb,c,e in keys if (aa,bb)==(a,b) and C(c,r)*C(e,s)}
                            dc[p(k,a,b)]=-C(j,m)*C(a,r)*C(b,s);M.row(dc,tag='joint conditional moment cap')
                    # exact rounded count of sub-subsets above upper-orthant thresholds
                    for r in range(a+1):
                        for s in range(b+1):
                            if r+s==0:continue
                            ub=C(k,j)
                            for rr in range(r+1):
                                for ss in range(s+1):
                                    if rr+ss==0:continue
                                    m=2 if rr else 1
                                    ub=min(ub,C(k-m,j-m)*C(a,rr)*C(b,ss)//(C(r,rr)*C(s,ss)))
                            if ub==C(k,j):continue
                            dc={q(aa,bb,c,e):C(k,j) for aa,bb,c,e in keys if (aa,bb)==(a,b) and c>=r and e>=s};dc[p(k,a,b)]=-ub;M.row(dc,tag='conditional rounded joint')
    return M,V,Z

def run(n,d,A,mode=0,limit=60):
    t=time.time();M,V,Z=build(n,d,A,mode)
    if M is None:return ('structurally empty',None)
    r=M.solve(time_limit=limit)
    print(n,d,A,Z,mode,len(M.names),len(M.rows),r[:2],round(time.time()-t,2),flush=True)
    if r[0]=='EXCLUDED':
        scale,gap,y=r[3];return ('EXCLUDED',{'n':n,'d':d,'A':A,'mode':mode,'scale':scale,'gap':gap,'y':y})
    return (r[0],None)
def verify(path):
    import base64,zlib
    raw=zlib.decompress(base64.b64decode(Path(path).read_bytes()));pos=0;seen=[]
    def varint():
        nonlocal pos
        x=shift=0
        while True:
            b=raw[pos];pos+=1;x|=(b&127)<<shift
            if b<128:return x
            shift+=7
    while pos<len(raw):
        n,d,A,mode,scale,gap,m=[varint() for _ in range(7)]
        assert n==17 and scale==1 and mode==int((d,A) in ((0,11),(0,12),(0,13)))
        M,_,_=build(n,d,A,mode);y=[0]*len(M.rows);i=0
        for _ in range(m):
            i+=varint();v=varint();assert 0<=i<len(y) and y[i]==0 and v>0;y[i]=-v
        g=M.exact(y);assert g==gap and g>0
        seen.append((d,A));print('PASS',d,A,mode,g)
    expected=[(d,A) for d in range(17-8) for A in range(min(17-2,17-1-d)+1)]
    assert pos==len(raw) and seen==expected and len(seen)==116
    print('ALL 116 CASES PASS')

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--verify':
        verify(sys.argv[2] if len(sys.argv)>2 else Path(__file__).with_suffix('.b64'));sys.exit(0)
    n=int(sys.argv[1]);mode=int(sys.argv[2]) if len(sys.argv)>2 else 0;shard=int(sys.argv[3]) if len(sys.argv)>3 else 0;shards=int(sys.argv[4]) if len(sys.argv)>4 else 1
    cases=[(d,A) for d in range(n-8) for A in range(min(n-2,n-1-d)+1)]
    for i,(d,A) in enumerate(cases):
        if i%shards!=shard:continue
        status,c=run(n,d,A,mode)
        if c:json.dump(c,open(f'p1cert_{n}_{d}_{A}_{mode}.json','w'))
