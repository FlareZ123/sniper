"""Exact clipped-core MAK positivity compiler (Agent 62).
All graph weights, potentials, literal tests and span tests are exact.
"""
from collections import Counter, deque
from itertools import permutations, combinations
from fractions import Fraction
import argparse, pathlib, subprocess

PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
TYPES={p:i for i,p in enumerate(permutations(range(3)))}

def std(t): return tuple(sum(y<x for y in t) for x in t)
def typ(t): return TYPES[std(t)]
def expand(key):
    w=[0]*50
    assert len(key)==34
    for p,x in zip(PIV,key): w[p]=int(x,36)-12
    return tuple(w)
def normalize(t):return tuple((g,sum(h==g and v<u for h,v in t)) for g,u in t)
def extensions(win,tag):
    if tag%2:
        assert all(g!=tag for g,_ in win)
        yield win+((tag,0),)
    else:
        for k in range(1+sum(g==tag for g,_ in win)):
            yield tuple((g,u+int(g==tag and u>=k)) for g,u in win)+((tag,k),)

class Context:
    def __init__(self,order,strip):
        self.h=max(2,strip+1);self.m=2*self.h;self.strip=strip
        self.markers=tuple((2*x+1,0) for x in order)
        assert len(order)==self.m
        self.gaps=tuple(range(0,2*self.m+1,2))
        self.a,self.b=self.markers[:2];self.c,self.d=self.markers[-2:]
        self.pos={x:2*i for i,x in enumerate(self.markers)}
        self.left=self.markers[:strip];self.right=self.markers[self.m-strip:]
        self.removed=set(self.left+self.right)
        self.leftpairs=tuple(zip(self.markers[:strip],self.markers[1:strip+1]))
        self.rightpairs=tuple(zip(self.markers[self.m-strip-1:-1],self.right)) if strip else ()
    def position(self,x): return self.pos.get(x,2*self.h-1)
    def cost(self,t,p):
        a,b,c,d=self.a,self.b,self.c,self.d;x=t[-1];f=[];k=0
        if p==0:f.append(48+int(a>d))
        if x not in (a,d):f.append(18+typ((a,x,d)))
        if x not in (a,b):f.append(24+typ((a,b,x)))
        if x not in (c,d):f.append(36+typ((x,c,d)))
        px=self.position(x)
        for u,v in self.leftpairs:k+=int(px>self.pos[v] and u>v and u>x)
        if x not in self.left:
            for u,v in self.rightpairs:k+=int(px<self.pos[u] and u>v and x<v)
        if len(t)>=2:
            y=t[-2];k+=int(y>x);py=self.position(y)
            if a not in (y,x):f.append(30+typ((a,y,x)))
            if d not in (y,x):f.append(42+typ((y,x,d)))
            for u,v in self.leftpairs:k+=int(py>self.pos[u] and y>x and u<x)
            if y not in self.left:
                for u,v in self.rightpairs:k+=int(px<self.pos[v] and y>x and y>v)
        if len(t)>=3:
            base=6 if p==self.m-1 else 0 if len(t)==3 and t[:2]==(a,b) else 12
            f.append(base+typ(t[-3:]))
            if x not in self.removed:
                for i in range(len(t)-2):
                    if t[i] in self.removed:continue
                    k+=int(t[i]>t[i+1] and t[i]>x)+int(t[-2]>x and t[i]<x)
        return k,tuple(f)
    def pattern(self,t):
        # Full window or terminal suffix. All context anchors are selected.
        if t:
            before=tuple(x for x in self.markers if self.pos[x]<self.position(t[0]))
            after=tuple(x for x in self.markers if self.pos[x]>self.position(t[-1]))
            w=before+t+after;assert len(set(w))==len(w) and set(self.markers)<=set(w)
            s=len(before);mask=sum(1<<i for i in range(s,s+len(t)-1))
        else:w=self.markers;mask=0
        for i,(u,v) in enumerate(zip(w,w[1:])):
            if u in self.pos and v in self.pos and self.pos[v]==self.pos[u]+2 and self.pos[u]!=2*self.h-2:mask|=1<<i
        return std(w),mask,True,True

def graph(order,L,strip,patterns=False):
    C=Context(order,strip);start=(0,());states=[start];index={start:0};edges=[];end=[]
    for i,(p,win) in enumerate(states):
        if p==C.m:end.append(i);continue
        choices=[(C.markers[p][0],p+1)] if p!=C.h else [(g,p) for g in C.gaps]+[(C.markers[p][0],p+1)]
        for tag,np in choices:
            for full in extensions(win,tag):
                k,f=C.cost(full,p);ns=(np,normalize(full[-(L-1):]));j=index.get(ns)
                if j is None:j=len(states);index[ns]=j;states.append(ns)
                edges.append((i,j,k,f,C.pattern(full) if patterns else None))
    sink=len(states);states.append((C.m+1,()))
    edges.extend((i,sink,0,(),C.pattern(states[i][1]) if patterns else None) for i in end)
    return C,states,edges,sink

def potential(g,W):
    _,states,E,t=g;n=len(states)
    edges=[(u,v,k+sum(W[i] for i in f)) for u,v,k,f,_ in E]
    # Queue Bellman-Ford, retaining the length of the actual improving walk.
    # An improving walk with >=n edges must contain a negative cycle:
    # otherwise its repeated-vertex prefix would not have improved that vertex.
    adj=[[] for _ in states]
    for u,v,k in edges:adj[u].append((v,k))
    dist=[None]*n;dist[0]=0;length=[0]*n;inq=[False]*n;inq[0]=True;q=deque([0])
    while q:
        u=q.popleft();inq[u]=False
        for v,k in adj[u]:
            z=dist[u]+k
            if dist[v] is None or z<dist[v]:
                dist[v]=z;length[v]=length[u]+1
                if length[v]>=n:return None,'negative-cycle'
                if not inq[v]:
                    if q and z<dist[q[0]]:q.appendleft(v)
                    else:q.append(v)
                    inq[v]=True
    assert all(x is not None for x in dist)
    assert all(k+dist[u]-dist[v]>=0 for u,v,k in edges)
    if dist[t]<0:return None,'negative-path'
    return dist,'pass'

def raw(w):
    n=len(w);a,b,c,d=w[0],w[1],w[-2],w[-1];f=[0]*50
    f[typ(w[:3])]+=1;f[6+typ(w[-3:])]+=1;f[48+int(a>d)]+=1
    for i in range(1,n-3):f[12+typ(w[i:i+3])]+=1
    for y in w[1:-1]:f[18+typ((a,y,d))]+=1
    for y in w[2:]:f[24+typ((a,b,y))]+=1
    for y in w[:-2]:f[36+typ((y,c,d))]+=1
    for i in range(1,n-1):f[30+typ((a,w[i],w[i+1]))]+=1
    for i in range(n-2):f[42+typ((w[i],w[i+1],d))]+=1
    return tuple(f)

def clip(w,L,strip=0):
    n=len(w);k=sum(x>y for x,y in zip(w,w[1:]))
    for i in range(n):
        for j in range(i+2,n):
            if j-i+1>L and i>=strip and j<n-strip:continue
            k+=int(w[i]>w[i+1] and w[i]>w[j])+int(w[j-1]>w[j] and w[i]<w[j])
    return k

def path_features(w,L,strip):
    n=len(w);h=max(2,strip+1);m=w[:h]+w[-h:];C=Context(std(m),strip)
    tags=[2*sum(y<x for y in m)+int(x in m) for x in w];f=[0]*50;k=0
    for j in range(n):
        s=max(0,j-L+1);t=tuple((tags[i],sum(tags[z]==tags[i] and w[z]<w[i] for z in range(s,j+1))) for i in range(s,j+1))
        p=min(j,h) if j<n-h else 2*h+j-n
        b,cols=C.cost(t,p);k+=b
        for i in cols:f[i]+=1
    return k,tuple(f)

def echelon(columns):
    basis={}
    for col in columns:
        v=list(map(Fraction,col))
        for i,u in sorted(basis.items()):
            if v[i]:
                t=v[i];v=[a-t*b for a,b in zip(v,u)]
        i=next((i for i,x in enumerate(v) if x),None)
        if i is not None:
            t=v[i];basis[i]=[x/t for x in v]
    return basis

def contains(basis,v):
    v=list(map(Fraction,v))
    for i,u in sorted(basis.items()):
        if v[i]:
            t=v[i];v=[a-t*b for a,b in zip(v,u)]
    return not any(v)

def spaces():
    rows=[raw(w) for n in (4,5) for w in permutations(range(n))];cols=list(zip(*rows))
    base=list(range(24))+list(range(30,36))+list(range(42,50))
    left=echelon([cols[i] for i in base+list(range(24,30))]);right=echelon([cols[i] for i in base+list(range(36,42))])
    assert len(left)==len(right)==30
    return rows,left,right

def score(w,W):return clip(w,len(w))+sum(x*y for x,y in zip(W,raw(w)))

def certificate(W,L,strip):
    h=max(2,strip+1);m=2*h;cert=Counter()
    for order in permutations(range(m)):
        g=graph(order,L,strip,True);C,states,E,t=g;D,why=potential(g,W)
        assert why=='pass',(order,why)
        for u,v,k,f,pat in E:
            c=k+sum(W[i] for i in f)+D[u]-D[v]
            assert c>=0
            if c:cert[pat]+=c
        if D[t]:cert[C.pattern(())]+=D[t]
    # Long-core complement, one unique padding per outer pair and orientation.
    k=strip;ell=2*k+L+1; i=k;j=k+L
    anchor_mask=sum(1<<z for z in range(k-1))+sum(1<<z for z in range(ell-k,ell-1))
    left_mask=anchor_mask+sum(1<<z for z in range(i,j-1))
    right_mask=anchor_mask+sum(1<<z for z in range(i+1,j))
    for p in permutations(range(ell)):
        if p[i]>p[i+1] and p[i]>p[j]:cert[p,left_mask,bool(k),bool(k)]+=1
        if p[j-1]>p[j] and p[i]<p[j]:cert[p,right_mask,bool(k),bool(k)]+=1
    for n in range(4,m):
        for w in permutations(range(n)):
            s=score(w,W);assert s>=0
            if s:cert[w,(1<<(n-1))-1,True,True]+=s
    return cert

def verify_certificate(cert,W,maxn):
    bypat={}
    for (p,mask,l,r),c in cert.items():bypat.setdefault(p,[]).append((mask,l,r,c))
    checked=0
    for n in range(4,maxn+1):
        for w in permutations(range(n)):
            ans=0
            for k in range(4,n+1):
                for ix in combinations(range(n),k):
                    p=std(tuple(w[i] for i in ix));mask=sum(1<<j for j in range(k-1) if ix[j+1]==ix[j]+1)
                    for need,l,r,c in bypat.get(p,()):
                        if need&mask==need and (not l or ix[0]==0) and (not r or ix[-1]==n-1):ans+=c
            assert ans==score(w,W),(w,ans,score(w,W));checked+=1
    return checked

def obstruction14():
    W=[0]*50;B=(4,2,2,4,2,0);T=(0,1,-1,-1,1,0);rev=[typ(p[::-1]) for p in permutations(range(3))]
    for i in range(6):W[i]=T[i]+B[i];W[6+i]=T[i]-B[rev[i]];W[12+i]=T[i]
    return tuple(W)

def valley_chain(s,m):
    blocks=[];nextval=s
    for i in range(s+1):
        if i:blocks.append(s-i)
        blocks.extend(range(nextval,nextval+m));nextval+=m
    return tuple(blocks)

def catalogue():
    s=subprocess.check_output(['node',str(pathlib.Path(__file__).with_name('conditional_twin_seeds67.js'))],text=True)
    return [tuple(l.split('|')) for l in s.splitlines() if l.strip()]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--catalogue',action='store_true');ap.add_argument('--strip',type=int,default=1);ap.add_argument('--span',type=int,default=3);ap.add_argument('--maxn',type=int,default=7);ap.add_argument('--key',action='append',default=[]);ap.add_argument('--cert-key',action='append',default=[]);ap.add_argument('--only',nargs='*');a=ap.parse_args();L=a.span;k=a.strip;m=2*max(2,k+1)
    assert L>=3 and k>=0
    checked=0
    for n in range(m,a.maxn+1):
        for w in permutations(range(n)):
            assert path_features(w,L,k)==(clip(w,L,k),raw(w)),(w,L,k);checked+=1
    print('literal paths verified',checked,'span',L,'strip',k,flush=True)
    W14=obstruction14();w=valley_chain(5,L+k+4);assert clip(w,L,k)+sum(x*y for x,y in zip(W14,raw(w)))<0
    data=[('key'+str(i),key) for i,key in enumerate(a.key)]
    if a.catalogue:data+=catalogue()
    if a.only is not None:data=[(name,key) for name,key in data if name in a.only]
    data+= [('MAK-check','c'*34),('A14-check',None)]
    rows,left,right=spaces();W={};joint={}
    for name,key in data:
        W[name]=expand(key) if key else W14;val=[sum(x*y for x,y in zip(W[name],row)) for row in rows];joint[name]=not contains(left,val) and not contains(right,val)
    active=set(W);failure={};N=E=0
    for order in permutations(range(m)):
        g=graph(order,L,k);N+=len(g[1]);E+=len(g[2])
        for name in sorted(active):
            _,why=potential(g,W[name])
            if why!='pass':active.remove(name);failure[name]=(why,order)
    assert 'MAK-check' in active and 'A14-check' not in active
    active.remove('MAK-check');failure.pop('A14-check')
    print('graph states, edges',N,E,flush=True)
    print('passes',len(active),'of',len(data)-2,'joint',sum(joint[n] for n in active),flush=True)
    print('joint pass labels',sorted(n for n in active if joint[n]),flush=True)
    print('pass labels',sorted(active),flush=True);print('fail labels',sorted(failure),flush=True)
    for key in a.cert_key:
        Z=expand(key);cert=certificate(Z,L,k);cnt=verify_certificate(cert,Z,min(a.maxn,7));print('explicit positive certificate',key,'terms',len(cert),'literal checks',cnt,flush=True)

if __name__=='__main__':main()
