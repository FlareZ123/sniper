#!/usr/bin/env python3
"""Exact depth-free local interleaving CNF and literal witness replay."""
from pathlib import Path
from itertools import combinations
import argparse,json,heapq,runpy
CNF=runpy.run_path(str(Path(__file__).with_name('parallel-depth-agent80.py')))['CNF']

def setval(F,conds,bits,r):
    for i,v in enumerate(bits):F.add(*[-x for x in conds],v if ((r-1)>>i)&1 else -v)
def neq(bits,r):return tuple(-x if ((r-1)>>i)&1 else x for i,x in enumerate(bits))
def atmost1(F,ls):
    for a,b in combinations(ls,2):F.add(-a,-b)
def exactly(F,ls,k):
    if k<0 or k>len(ls):F.add();return
    if k==0:
        for x in ls:F.add(-x)
        return
    if k==len(ls):
        for x in ls:F.add(x)
        return
    prev=[]
    for x in ls:
        cur=[]
        for j in range(1,min(k+1,len(prev)+1)+1):
            z=F.var();cur.append(z);a=prev[j-1] if j<=len(prev) else None;b=prev[j-2] if j>=2 and j-1<=len(prev) else None
            if a:F.add(-a,z)
            if j==1:F.add(-x,z)
            elif b:F.add(-x,-b,z)
            if a:F.add(-z,a,x)
            else:F.add(-z,x)
            if j>1:
                if a and b:F.add(-z,a,b)
                elif b:F.add(-z,b)
                elif a:F.add(-z,a)
                else:F.add(-z)
        prev=cur
    F.add(prev[k-1]);F.add(-prev[k])

def encode(P,file,limit=None,monotone=True,static=True,comparisons=False):
    N=len(P);n=N//2;assert N%2==0 and sorted(P)==list(range(1,N+1));B=(N-1).bit_length();I=sum(a>b for i,a in enumerate(P) for b in P[i+1:]);assert I%3==0;M=I//3
    K=[0]+[sum(r>2*j for r in P[:2*j]) for j in range(1,n)]+[0];s=M-sum(K);assert s>=0,(M,K)
    if limit is not None:s=min(s,limit)
    F=CNF();C=[0]+[k+s for k in K[1:-1]]+[0];T=[[] for _ in range(n+1)];extras=[]
    for j in range(1,n):
        T[j]=[F.var() for _ in range(s)];extras.extend(T[j])
        for a,b in zip(T[j],T[j][1:]):F.add(-b,a)
    exactly(F,extras,M-sum(K))
    def active(j,k):return [] if k<=K[j] else [T[j][k-K[j]-1]]
    def endcond(j,k):
        if k<K[j] or k>C[j]:return None
        out=active(j,k) if k else []
        if k<C[j]:out=out+[-T[j][k-K[j]]]
        return out
    L=[[] for _ in range(n+1)];R=[[] for _ in range(n+1)]
    pos={r:i for i,r in enumerate(P)};bounds={}
    for r,i in pos.items():
        le=sum(q>r for q in P[:i]);ri=sum(q<r for q in P[i+1:]);bounds[r]=(i-le,i+ri)
    for j in range(1,n):
        for k in range(1,C[j]+1):
            l=[F.var() for _ in range(B)];r=[F.var() for _ in range(B)];L[j].append(l);R[j].append(r)
            if static:
                for q,(lo,hi) in bounds.items():
                    if not(lo<=2*j-2 and 2*j<=hi):F.add(*neq(l,q))
                    if not(lo<=2*j-1 and 2*j+1<=hi):F.add(*neq(r,q))
            if monotone:
                cond=[T[j][0]] if s else []
                for q in range(1,N+1):
                    if pos[q]<2*j or q>2*j:F.add(*cond,*neq(l,q))
                    if pos[q]>=2*j or q<=2*j:F.add(*cond,*neq(r,q))
    paths=[];nodes=edges=0
    for i in range(1,n+1):
        amax,bmax=C[i-1],C[i];V={};inc={};out={};desc=[]
        for a in range(amax+1):
            for b in range(bmax+1):
                V[a,b]=([F.var() for _ in range(B)],[F.var() for _ in range(B)]);inc[a,b]=[];out[a,b]=[]
                c1=endcond(i-1,a);c2=endcond(i,b)
                if c1 is not None and c2 is not None:
                    e=F.var();out[a,b].append(e)
                    for c in c1+c2:F.add(-e,c)
                    for bits,q in zip(V[a,b],(2*i-1,2*i)):setval(F,[e],bits,q)
        for a in range(amax+1):
            for b in range(bmax+1):
                x,y=V[a,b]
                if a<amax:
                    e=F.var();out[a,b].append(e);inc[a+1,b].append(e);desc.append((e,a,b,'L'));xx,yy=V[a+1,b]
                    for c in active(i-1,a+1):F.add(-e,c)
                    for u,v in zip(x,L[i-1][a]):F.eq_if([e],u,v)
                    for u,v in zip(xx,y):F.eq_if([e],u,v)
                    for u,v in zip(yy,R[i-1][a]):F.eq_if([e],u,v)
                    if comparisons:F.ge_if(e,yy,x);F.ge_if(e,yy,y)
                if b<bmax:
                    e=F.var();out[a,b].append(e);inc[a,b+1].append(e);desc.append((e,a,b,'R'));xx,yy=V[a,b+1]
                    for c in active(i,b+1):F.add(-e,c)
                    for u,v in zip(y,R[i][b]):F.eq_if([e],u,v)
                    for u,v in zip(xx,L[i][b]):F.eq_if([e],u,v)
                    for u,v in zip(yy,x):F.eq_if([e],u,v)
                    if comparisons:F.ge_if(e,x,xx);F.ge_if(e,y,xx)
        for v in V:
            inn,oo=inc[v],out[v];atmost1(F,inn);atmost1(F,oo)
            if v==(0,0):
                F.add(*oo)
                for bits,r in zip(V[v],P[2*i-2:2*i]):setval(F,[],bits,r)
            else:
                for e in inn:F.add(-e,*oo)
                for e in oo:F.add(-e,*inn)
        nodes+=len(V);edges+=len(desc);paths.append(desc)
    F.write(file);meta={'P':P,'K':K,'C':C,'T':T,'paths':paths,'M':M};Path(file+'.json').write_text(json.dumps(meta));print('CNF',n,'M',M,'K',sum(K),'slack',s,'nodes',nodes,'edges',edges,'vars',F.n,'clauses',len(F.cl),file,flush=True)

def replay(file,sol):
    meta=json.loads(Path(file+'.json').read_text());P=meta['P'];n=len(P)//2;M=meta['M'];K=meta['K'];T=meta['T'];A=set()
    for line in Path(sol).read_text().splitlines():
        if line.startswith('v '):A.update(int(x) for x in line.split()[1:] if int(x)>0)
    counts=[K[j]+sum(v in A for v in T[j]) for j in range(n+1)];assert sum(counts)==M
    adj={};deg={}
    for j in range(1,n):
        for k in range(1,counts[j]+1):adj[j,k]=set();deg[j,k]=0
    for i,desc in enumerate(meta['paths'],1):
        e={(a,b):d for v,a,b,d in desc if v in A};a=b=0;seq=[]
        while (a,b) in e:
            if e[a,b]=='L':a+=1;seq.append((i-1,a))
            else:b+=1;seq.append((i,b))
        assert (a,b)==(counts[i-1],counts[i]) and len(e)==a+b
        for x,y in zip(seq,seq[1:]):
            if y not in adj[x]:adj[x].add(y);deg[y]+=1
    q=[x for x,v in deg.items() if not v];heapq.heapify(q);p=P[:];w=[]
    while q:
        j,k=heapq.heappop(q);i=2*j-2;a,b,c,d=p[i:i+4];assert a>c and b>c and b>d,(j,k,[a,b,c,d]);p[i:i+4]=[c,a,d,b];w.append(j)
        for x in adj[j,k]:
            deg[x]-=1
            if not deg[x]:heapq.heappush(q,x)
    assert len(w)==M and p==list(range(1,2*n+1));print('FOUND',n,len(w),'counts',counts);print(*w)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('input');ap.add_argument('file');ap.add_argument('--replay');ap.add_argument('--no-monotone',action='store_true');ap.add_argument('--no-static',action='store_true');ap.add_argument('--comparisons',action='store_true');a=ap.parse_args()
    if a.replay:replay(a.file,a.replay)
    else:encode(list(map(int,Path(a.input).read_text().split())),a.file,monotone=not a.no_monotone,static=not a.no_static,comparisons=a.comparisons)
