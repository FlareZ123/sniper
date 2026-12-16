"""Literal integer verification of positive certificates and q=72 laws.
Run shell_extend14.py 144 4 > census.log first; optionally give census.log
as argument to compare the entire survivor set. Requires numpy, sympy.
"""
import collections, itertools as it, math, sys
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import main as moment_data, null, features
from mak_macro_shells_agent14 import h0_matrix

def parse(s):
    co,pat=s.split(':');co=int(co);assert co>0
    l=int(pat.startswith('^'));r=int(pat.endswith('$'));pat=pat.strip('^$')
    p=tuple(int(c)-1 for c in pat if c.isdigit());k=len(p);assert 1<=k<=4 and set(p)==set(range(k))
    i=-1;mask=0;prev=False
    for c in pat:
        if c.isdigit():
            if prev:mask|=1<<i
            i+=1;prev=True
        else:assert c=='-';prev=False
    return co,(k,mask,l,r,p)

def design(n,cols,ws):
    A=np.zeros((len(ws),len(cols)),dtype=np.int16);idx=collections.defaultdict(dict)
    for i,(k,mask,l,r,p) in enumerate(cols):idx[k,mask,l,r][p]=i
    for k in range(1,5):
        if k>n:break
        perm=list(it.permutations(range(k)));facs=np.array([math.factorial(k-i-1) for i in range(k)]);tables={}
        for (kk,m,l,r),d in idx.items():
            if kk==k:tables[m,l,r]=np.array([d[p] for p in perm])
        for pos in it.combinations(range(n),k):
            t=ws[:,pos];lehmer=np.sum(np.sum((t[:,:,None]>t[:,None,:])&np.triu(np.ones((k,k),dtype=bool),k=1),axis=2)*facs,axis=1)
            actual=sum((pos[i+1]==pos[i]+1)<<i for i in range(k-1));left=int(pos[0]==0);right=int(pos[-1]==n-1)
            for (m,l,r),tab in tables.items():
                if m&~actual or l>left or r>right:continue
                A[np.arange(len(ws)),tab[lehmer]]+=1
    return A

def mak(v):
    return sum(1+sum(x>y for y in v[i+2:])+sum(b>y for y in v[:i]) for i,(x,b) in enumerate(zip(v,v[1:])) if x>b)

def formulas(w):
    a=w[0];v=w[1:];m=len(v);L=sum(x<a for x in v);H=m-L;I=int(v[0]<a);J=int(v[-1]<a);C=sum(x>a>y for x,y in zip(v,v[1:]));DH=sum(x>y>a for x,y in zip(v,v[1:]));M=mak(v);G=M+L+DH-C;eps=int(v[0]>a>v[1])-int(v[0]>v[1]>a);t=sum(a<x<v[-1] for x in v)
    D=mak(w)+L*(1-J)-C+J-I
    return [G+1-2*I,G+eps,G+1-2*I+eps,D,D+1-2*J,M+L*I+C+(1-J)*(t-L),M+H-L-1+L*I+(L+1)*J-DH,G,M+(2*L+1)*I+H-L-1-DH]

def conditional(w):
    v=w[:-1];x=w[-1];m=len(v);M=mak(v);front=M-sum(a>b for a,b in zip(v,v[1:]))+(m-1)*int(v[0]<v[1]);t=sum(y<x for y in v)
    ans=[]
    for G in (M,front):
        for p in (v[0],v[-1]):
            k=sum(y<p for y in v)+1
            for s,l,h in it.product(range(2),repeat=3):
                d=s*(m+1-k)+(k-1-t if l else t) if t<k else (1-s)*k+(m-t if h else t-k)
                ans.append(G+d)
    return ans

def main(census=None):
    p,N,Q,b,K,V,A=moment_data();_,pv,_=null(Q);J=N*K;L,pv1,_=null(J.T*sp.Matrix(A[4][np.ix_(p,p)]-A[3][np.ix_(p,p)])*J)
    Z=sp.Matrix.hstack(sp.eye(32)[:,list(pv)],K[:,list(pv1)],K*L);assert abs(Z.det())==1
    X=np.zeros((50,15),dtype=np.int64);X[p,:]=np.array(N*Z[:,:15],dtype=np.int64);H=h0_matrix();G=np.array(Q[list(pv),list(pv)],dtype=np.int64)
    rows=[];certs=[];raw=[]
    for line in (Path(__file__).parent/'shell_positive14.txt').read_text().splitlines():
        if not line or line.startswith('#'):continue
        q,s,cs=line.split('|');q=int(q);u=tuple(map(int,s.split()));assert len(u)==34;y=np.array(u[:15]);c=np.array(u[15:]);assert y@G@y==q
        rows.append((q,*u));certs.append([parse(t) for t in cs.split()]);raw.append(X@y+H@c)
    assert len(set(rows))==len(rows)==52 and collections.Counter(r[0] for r in rows)=={48:10,72:18,96:2,120:14,144:8}
    if census:
        got={tuple(map(int,l.split()[1:])) for l in Path(census).read_text().splitlines() if l.startswith('SOLUTION ')}
        assert got==set(rows)
    raw=np.array(raw).T;schemas=set(t[:4] for cert in certs for _,t in cert);cols=sorted((k,m,l,r,p) for k,m,l,r in schemas for p in it.permutations(range(k)));idx={t:i for i,t in enumerate(cols)};B=np.zeros((len(cols),len(rows)),dtype=np.int64)
    for j,cert in enumerate(certs):
        for co,t in cert:B[idx[t],j]+=co
    W=[];K72=[];Kcond=[]
    for n in (5,6):
        N2=n*(n-1)//2
        for w in it.permutations(range(n)):
            W.append(features(w));K72.append(formulas(w)+[N2-v for v in formulas(w[::-1])]);Kcond.append(conditional(w)+[N2-v for v in conditional(w[::-1])])
    W=np.array(W);fs=W[:,50,None]+W[:,:50]@raw;K72=np.array(K72);Kcond=np.array(Kcond)
    known={tuple(fs[:,j]) for j,r in enumerate(rows) if r[0]==72};assert len(known)==18 and set(map(tuple,K72.T))==known
    assert not (set(map(tuple,K72[:,list(range(7))+list(range(9,16))].T))&set(map(tuple,Kcond.T)))
    print('PASS 18 q=72 signatures; new 14 disjoint from endpoint-conditional laws',flush=True)
    for n in range(4,10):
        words=it.permutations(range(n));cnt=0
        while True:
            ws=list(it.islice(words,8192))
            if not ws:break
            W=np.array([features(w) for w in ws]);F=W[:,50,None]+W[:,:50]@raw;M=design(n,cols,np.array(ws,dtype=np.int8));assert np.array_equal(M@B,F),(n,cnt)
            cnt+=len(ws)
        print('PASS',n,cnt,cnt*len(rows),flush=True)
    print('PASS exact positive integral representations; all-order equality follows by separated deletion')
if __name__=='__main__':main(*sys.argv[1:])
