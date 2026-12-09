#!/usr/bin/env python3
"""Exact weighted two-forcing-chain fort-abundance certificate."""
from collections import Counter, deque
from itertools import product
import sys
OPS=list(product(range(3),range(3),range(3)))
def code(x,y,h):return x+4*y+16*h
def decode(s):return s&3,(s>>2)&3,(s>>4)&1
def init(e):
    out=[]
    for a,b in product((0,1),repeat=2):
        def enc(c,d):return code(3 if c else e*d,3 if d else e*c,bool(c or d))
        m=0
        for c in range(a+1):
            for d in range(b+1):m|=1<<(enc(c,d)+32*((c,d)!=(a,b)))
        out.append((enc(a,b),m))
    return out

def local(s,op,b):
    r,e,f=op;x,y,h=decode(s)
    z=3 if b else min(2,e*(x==3)+f*(y==3))
    a=x if x==3 else min(2,x+e*b)
    c=y if y==3 else min(2,y+f*b)
    if (a,c,z)[r]==1:return -1
    return code(z,c,h or b) if r==0 else (code(a,z,h or b) if r==1 else code(a,c,h or b))

def advance(state,tab,b):
    s,m=state;s=tab[b][s]
    if s<0:return None
    n=0
    while m:
        l=m&-m;j=l.bit_length()-1;m-=l
        for c in range(b+1):
            k=tab[c][j&31]
            if k>=0:n|=1<<(k+32*(bool(j&32) or c!=b))
    return s,n

def accept(st):
    s,m=st;x,y,h=decode(s)
    if not h or x==1 or y==1:return False
    return not any((m>>j)&1 and j&32 and j&16 and (j&3)!=1 and ((j>>2)&3)!=1 for j in range(64))

def swapf(s):x,y,h=decode(s);return code(y,x,h)
def swapst(st):
    s,m=st
    return swapf(s),sum(1<<(swapf(j&31)+(j&32)) for j in range(64) if (m>>j)&1)

def build():
    tab=[[[local(s,op,b) for s in range(32)]for b in (0,1)]for op in OPS]
    states=[];ids={}
    def reg(s):
        if s not in ids:ids[s]=len(states);states.append(s)
        return ids[s]
    initrows=[Counter(reg(s) for s in init(e)) for e in range(3)]
    tr=[]
    for s in states:
        tr.append([tuple(reg(t) if t is not None else -1 for t in (advance(s,T,b) for b in (0,1))) for T in tab])
    ac=list(map(accept,states));good={i for i,a in enumerate(ac) if a}
    while True:
        g=good|{i for i,row in enumerate(tr) if any(j in good for ts in row for j in ts)}
        if g==good:break
        good=g
    cl=[int(a) if i in good else -1 for i,a in enumerate(ac)]
    while True:
        d={};nc=[]
        for i,row in enumerate(tr):
            if i not in good:nc.append(-1);continue
            sig=cl[i],tuple(tuple(sorted(cl[j] for j in ts if j>=0 and cl[j]>=0)) for ts in row)
            nc.append(d.setdefault(sig,len(d)))
        if len(set(nc))==len(set(cl)):break
        cl=nc
    K=len(d);mt=[None]*K;ma=[None]*K;perm=[None]*K
    for i,c in enumerate(nc):
        if c<0:continue
        row=[tuple(sorted(nc[j] for j in ts if j>=0 and nc[j]>=0)) for ts in tr[i]]
        p=nc[ids[swapst(states[i])]]
        if mt[c] is not None:assert mt[c]==row and ma[c]==ac[i] and perm[c]==p
        mt[c]=row;ma[c]=int(ac[i]);perm[c]=p
    assert all(perm[perm[i]]==i for i in range(K))
    opperm=[OPS.index((1-r if r<2 else 2,f,e)) for r,e,f in OPS]
    for i in range(K):
        assert ma[i]==ma[perm[i]]
        for o,ts in enumerate(mt[i]):assert tuple(sorted(perm[j] for j in ts))==mt[perm[i]][opperm[o]]
    vi=[]
    for row in initrows:
        a=[0]*K
        for i,m in row.items():
            if nc[i]>=0:a[nc[i]]+=m
        vi.append(tuple(a))
    print('automaton',len(states),len(good),K,sum(ma),flush=True)
    return vi,mt,tuple(ma),perm

def le(a,b):return all(x<=y for x,y in zip(a,b))
def backward(mt,ma):
    def back(b,o):return tuple(sum(b[j] for j in row[o]) for row in mt)
    mins={ma};q=deque([ma]);generated=1
    while q:
        b=q.popleft()
        if b not in mins:continue
        for o in range(len(OPS)):
            t=back(b,o);generated+=1
            if any(le(s,t) for s in mins):continue
            mins={s for s in mins if not le(t,s)};mins.add(t);q.append(t)
            assert generated<1000000
    B=sorted(mins);assert any(le(b,ma) for b in B)
    for b in B:
        for o in range(len(OPS)):assert any(le(s,back(b,o)) for s in B)
    print('backward',len(B),generated,max(map(max,B)),flush=True)
    return B

def step(v,mt,o):
    a=[0]*len(v)
    for i,x in enumerate(v):
        if x:
            for j in mt[i][o]:a[j]+=x
    return tuple(a)

def output(v,a):return sum(x*y for x,y in zip(v,a))
def direct(v,a,active,mt,ma,nmax):
    n=len(a);forts=[]
    for F in range(1,1<<n):
        if any(F&g==g for g in forts):continue
        if all(F>>i&1 or sum(a[i][j] for j in range(n) if F>>j&1)!=1 for i in range(n)):forts.append(F)
    assert output(v,ma)==len(forts),(a,output(v,ma),forts)
    count=1
    if n==nmax:return count
    for o,(r,e,f) in enumerate(OPS):
        b=[row+[0] for row in a]+[[0]*(n+1)]
        for i,w in zip(active,(e,f)):b[i][n]=b[n][i]=w
        act=list(active)
        if r<2:act[r]=n
        count+=direct(step(v,mt,o),b,act,mt,ma,nmax)
    return count

INF=10**9

def bits(m):
    while m:
        l=m&-m;m-=l;yield l.bit_length()-1

def seedinit(e,a,b):
    return sum(1<<code(3 if c else e*d,3 if d else e*c,bool(c or d)) for c in range(2-a) for d in range(2-b))
def seedbuild():
    tabs=[[[local(s,op,b) for s in range(32)]for b in (0,1)]for op in OPS]
    def move(s,tab,b):
        x=0
        for i in bits(s):
            for c in range(2-b):
                j=tab[c][i]
                if j>=0:x|=1<<j
        return x
    def accept(s):return not any(i&16 and i&3!=1 and (i>>2)&3!=1 for i in bits(s))
    states=[];idmap={}
    def reg(s):
        if s not in idmap:idmap[s]=len(states);states.append(s)
        return idmap[s]
    initial=[[(reg(seedinit(e,a,b)),a+b) for a,b in product((0,1),repeat=2)] for e in range(3)]
    tr=[]
    for s in states:tr.append([tuple(reg(move(s,tab,b)) for b in (0,1)) for tab in tabs])
    ac=list(map(accept,states));good={i for i,a in enumerate(ac) if a}
    while True:
        g=good|{i for i,row in enumerate(tr) if any(j in good for ts in row for j in ts)}
        if g==good:break
        good=g
    cl=[int(a) if i in good else -1 for i,a in enumerate(ac)]
    while True:
        d={};nc=[]
        for i,row in enumerate(tr):
            if i not in good:nc.append(-1);continue
            sig=cl[i],tuple(tuple(cl[j] for j in ts) for ts in row)
            nc.append(d.setdefault(sig,len(d)))
        if len(set(nc))==len(set(cl)):break
        cl=nc
    K=len(d);mt=[None]*K;ma=[None]*K;perm=[None]*K
    for i,c in enumerate(nc):
        if c<0:continue
        row=[tuple(nc[j] for j in ts) for ts in tr[i]]
        p=nc[idmap[sum(1<<swapf(j) for j in bits(states[i]))]]
        if mt[c] is not None:assert mt[c]==row and ma[c]==ac[i] and perm[c]==p
        mt[c]=row;ma[c]=int(ac[i]);perm[c]=p
    assert all(perm[perm[i]]==i for i in range(K))
    opperm=[OPS.index((1-r if r<2 else 2,f,e)) for r,e,f in OPS]
    for i in range(K):
        assert ma[i]==ma[perm[i]]
        for o,ts in enumerate(mt[i]):assert tuple(perm[j] if j>=0 else -1 for j in ts)==mt[perm[i]][opperm[o]]
    vi=[]
    for row in initial:
        a=[INF]*K
        for i,cost in row:
            if nc[i]>=0:a[nc[i]]=min(a[nc[i]],cost)
        vi.append(tuple(a))
    D=[sum(1<<i for i,a in enumerate(ma) if a)];seen=set(D)
    for d in D:
        for o in range(len(OPS)):
            for b in (0,1):
                t=sum(1<<i for i in range(K) if mt[i][o][b]>=0 and (d>>mt[i][o][b])&1)
                if t not in seen:seen.add(t);D.append(t)
    print('seed automaton',len(states),len(good),K,sum(ma),'features',len(D),flush=True)
    return vi,mt,tuple(ma),perm,D

def direct_seed(v,a,active,mt,ma,nmax):
    n=len(a);z=n
    for S in range(1<<n):
        if S.bit_count()>=z:continue
        w=((1<<n)-1)^S
        while w:
            force=0
            for i in range(n):
                if w>>i&1:continue
                js=[j for j in range(n) if w>>j&1 and a[i][j]]
                if len(js)==1 and a[i][js[0]]==1:force|=1<<js[0]
            if not force:break
            w&=~force
        if not w:z=S.bit_count()
    assert min(v[i] for i,x in enumerate(ma) if x)==z,(a,z,v)
    count=1
    if n==nmax:return count
    for o,(r,e,f) in enumerate(OPS):
        b=[row+[0] for row in a]+[[0]*(n+1)]
        for i,w in zip(active,(e,f)):b[i][n]=b[n][i]=w
        act=list(active)
        if r<2:act[r]=n
        x=[INF]*len(v)
        for i,c in enumerate(v):
            if c==INF:continue
            for bit,j in enumerate(mt[i][o]):
                if j>=0:x[j]=min(x[j],c+bit)
        count+=direct_seed(x,b,act,mt,ma,nmax)
    return count

def main():
    import tempfile, subprocess
    from pathlib import Path
    global OPS
    mode=sys.argv[1] if len(sys.argv)>1 else 'strong'
    assert mode in ('zf2','pw2','strong')
    if mode=='zf2':OPS=[(0,1,c) for c in range(3)]+[(1,c,1) for c in range(3)]
    fv,ft,fa,fp=build();B=backward(ft,fa)
    nmax=6 if mode=='zf2' else 5
    visits=sum(direct(v,[[0,e],[e,0]],(0,1),ft,fa,nmax) for e,v in enumerate(fv));print('fort direct',visits,flush=True)
    if mode=='strong':
        sv,st,sa,sp,D=seedbuild();visits=sum(direct_seed(v,[[0,e],[e,0]],(0,1),st,sa,5) for e,v in enumerate(sv));print('seed direct',visits,flush=True)
    else:sv=[() for _ in fv];st=[];sa=();sp=[];D=[]
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'input';exe=Path(d)/'verify'
        with open(p,'w') as f:
            def line(a):f.write(' '.join(map(str,a))+'\n')
            line([len(fa),len(OPS),len(B),len(fv),len(sa),len(D)])
            line(fp);line(fa)
            for row in ft:
                for t in row:line([len(t),*t])
            for b in B:line(b)
            for v in fv:line(v)
            line(sp);line(sa)
            for row in st:
                for t in row:line(t)
            for d0 in D:line([d0.bit_count(),*bits(d0)])
            for v in sv:line(v)
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_suffix('.cpp')),'-o',str(exe)],check=True)
        subprocess.run([str(exe),str(p),'30'],check=True)
if __name__=='__main__':main()
