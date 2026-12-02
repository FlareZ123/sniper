"""Exact weighted rank-one fort/zero-forcing automata and closed Cameron-Li certificates.
Pure Python 3; no external dependencies. All arithmetic integers or explicit infinity.
"""
from functools import lru_cache
from collections import Counter,defaultdict
from itertools import product,combinations
import random,math
OPS=list(product(range(3),range(2),range(2)))
REV=[OPS.index((j,R,L)) for j,L,R in OPS]
INF=math.inf

def bits(m):
    while m:
        u=m&-m;m-=u;yield u.bit_length()-1

def bit(a,y,h,p):return 1<<(12*a+4*y+2*h+p)
FLAGS=[[sum(1<<w for w in set(i|j for i in bits(a) for j in bits(b))) for b in range(16)] for a in range(16)]

@lru_cache(maxsize=300000)
def merge_masks(M,N,op):
    j,L,R=OPS[op];out=0
    for a,y1,y2 in product(range(3),repeat=3):
        q1=min(2,L*a+j*y2);q2=min(2,R*a+j*y1)
        p1=(M>>(12*q1+4*y1))&15;p2=(N>>(12*q2+4*y2))&15
        if p1 and p2:
            y=min(2,L*y1+R*y2)
            out|=FLAGS[p1][p2]<<(12*a+4*y)
    return out

def fleaf(lab):
    # N,Q,C,D as in arbitrary decorated-core theorem
    x=int(lab in 'CD');V=7 if x else (2 if lab=='Q' else 5);M=0
    for a in range(3):
        if x:
            M|=bit(a,1,1,0)
            if lab=='D' or a!=1:M|=bit(a,0,0,1)
        elif lab=='Q' or a!=1:M|=bit(a,0,0,0)
    return x,bool(x),V,M

def fmerge(A,B,op):
    x,H,V,M=A;y,I,W,N=B;j,L,R=OPS[op];w=0
    for a in range(3):
        if V>>min(2,L*a+j*y)&1 and W>>min(2,R*a+j*x)&1:w|=1<<a
    if not w:return None
    return min(2,L*x+R*y),H or I,w,merge_masks(M,N,op)

def faccept(s):
    x,H,V,M=s
    return bool(H and V&1 and not any(M&bit(0,y,1,1) for y in range(3)))

def sleaf(seed):
    M=0
    for a in range(3):
        if a!=1:M|=bit(a,0,0,0)
        if not seed:M|=bit(a,1,1,0)
    return M

def saccept(M):return not any(M&bit(0,y,1,0) for y in range(3))

def closure(leaf,merge):
    U=list(leaf);seen=set(U);i=0
    while i<len(U):
        a=U[i]
        for b in U[:i+1]:
            for op in range(len(OPS)):
                t=merge(a,b,op)
                if t is not None and t not in seen:seen.add(t);U.append(t)
        i+=1
    return U

def quotient(U,leaf,merge,accept):
    idx={s:i for i,s in enumerate(U)};n=len(U)
    T=[[[idx.get(merge(a,b,op),-1) for b in U] for a in U] for op in range(len(OPS))]
    ac=[accept(s) for s in U];P=set(i for i,v in enumerate(ac) if v)
    while True:
        Q=P.copy()
        for tab in T:
            for i,row in enumerate(tab):
                for j,k in enumerate(row):
                    if k in P:Q.update((i,j))
        if Q==P:break
        P=Q
    ids=sorted(P);cl=[int(ac[i]) if i in P else -1 for i in range(n)]
    while True:
        D={};new=[-1]*n
        for i in ids:
            sig=(cl[i],tuple(cl[T[op][i][j]] if T[op][i][j]>=0 else -1 for op in range(len(OPS)) for j in ids))
            if sig not in D:D[sig]=len(D)
            new[i]=D[sig]
        old=len(set(cl[i] for i in ids));cl=new
        if old==len(D):break
    K=len(D);rep=[next(i for i in ids if cl[i]==k) for k in range(K)]
    def val(t):return cl[t] if t>=0 else -1
    Q=[[[val(T[op][i][j]) for j in rep] for i in rep] for op in range(len(OPS))]
    for op in range(len(OPS)):
        for i in ids:
            for j in ids:
                assert Q[op][cl[i]][cl[j]]==val(T[op][i][j])
    for i in ids:assert ac[i]==ac[rep[cl[i]]]
    for i in range(n):
        for op in range(len(OPS)):
            for j in range(n):
                assert T[op][i][j]==T[REV[op]][j][i]
    A=sum(1<<k for k,i in enumerate(rep) if ac[i])
    return Q,A,[cl[idx[x]] for x in leaf],len(P),T

def insert_antichain(S,x):
    if any((y&x)==y for y in S):return False
    S.difference_update(y for y in list(S) if y&x==x);S.add(x);return True

def preimage(T,mask,op,b):
    return sum(1<<i for i in range(len(T[0])) if T[op][i][b]>=0 and mask>>T[op][i][b]&1)

def features(T,A):
    D=[A];seen={A};i=0
    while i<len(D):
        a=D[i];i+=1
        for op in range(len(OPS)):
            for b in range(len(T[0])):
                p=preimage(T,a,op,b)
                if p not in seen:seen.add(p);D.append(p)
    return D

def supports(T,A,leaf,D):
    k=len(T[0]);Qbits=[[[0 if z<0 else 1<<z for z in row] for row in tab] for tab in T]
    def boolprod(a,b,op):
        out=0
        for i in bits(a):
            for j in bits(b):out|=Qbits[op][i][j]
        return out
    v=sum(1<<i for i in set(leaf));R={v};queue=[v];i=0
    while i<len(queue):
        a=queue[i];i+=1
        if a not in R:continue
        for b in list(R):
            for op in range(len(OPS)):
                t=boolprod(a,b,op)
                if insert_antichain(R,t):queue.append(t)
    di={d:i for i,d in enumerate(D)}
    FM=[[[1<<di[preimage(T,d,op,b)] for b in range(k)] for d in D] for op in range(len(OPS))]
    C={1};queue=[1];i=0
    while i<len(queue):
        a=queue[i];i+=1
        if a not in C:continue
        for op in range(len(OPS)):
            for r in R:
                p=0
                for d in bits(a):
                    for b in bits(r):p|=FM[op][d][b]
                if insert_antichain(C,p):queue.append(p)
    # independently check final closure conditions
    assert all(any(r&v==r for r in R) for a in R for b in R for op in range(len(OPS)) for v in [boolprod(a,b,op)])
    for a in C:
        for op in range(len(OPS)):
            for r in R:
                p=0
                for d in bits(a):
                    for b in bits(r):p|=FM[op][d][b]
                assert any(c&p==c for c in C)
    return R,C

def prodrow(T,a,b,op):
    out=[0]*len(a);tab=T[op]
    for i,x in enumerate(a):
        if not x:continue
        for j,y in enumerate(b):
            q=tab[i][j]
            if y and q>=0:out[q]+=x*y
    return tuple(out)

def minprod(T,a,b,op):
    out=[INF]*len(a);tab=T[op]
    for i,x in enumerate(a):
        if x==INF:continue
        for j,y in enumerate(b):
            q=tab[i][j]
            if y!=INF and q>=0:out[q]=min(out[q],x+y)
    return tuple(out)

def certificate(Q,A,leaf,SQ,SA,sleafids,strong):
    D=features(Q,A);R,C=supports(Q,A,leaf,D);SD=features(SQ,SA)
    assert (len(R),len(D),len(C),len(SD))==(16,31,16,13)
    C=sorted(C);di=[tuple(bits(d)) for d in D];ci=[tuple(bits(c)) for c in C];si=[tuple(bits(d)) for d in SD]
    def make(v,w):
        P=tuple(sum(v[i] for i in d) for d in di)
        F=tuple(sum(P[i] for i in c) for c in ci)
        Z=tuple(min((w[i] for i in d),default=INF) for d in si) if strong else ()
        return v,w,P,F,Z
    def dominates(a,b,ds):
        _,_,p,f,z=a;_,_,P,F,Z=b
        if any(x>y for x,y in zip(p,P)):return False
        df=min(y-x for x,y in zip(f,F))
        if not strong:return 3*df>=ds
        if any(x==INF and y!=INF for x,y in zip(z,Z)):return False
        dz=min(y-x for x,y in zip(z,Z) if y!=INF)
        return 2*df+dz>=ds
    v=[0]*len(Q[0]);w=[INF]*len(SQ[0])
    for i in leaf:v[i]+=1
    for c,i in enumerate(sleafids):w[i]=min(w[i],c)
    rows={1:[make(tuple(v),tuple(w) if strong else ())]}
    for n in range(2,31):
        cand=set();nprod=0
        for i in range(1,n//2+1):
            j=n-i
            for ai,(a,x,*_) in enumerate(rows.get(i,[])):
                for bi,(b,y,*_) in enumerate(rows.get(j,[])):
                    if i==j and ai>bi:continue
                    for op in range(len(OPS)):
                        nprod+=1;cand.add((prodrow(Q,a,b,op),minprod(SQ,x,y,op) if strong else ()))
        S=[];strict=0
        for v,w in sorted(cand,key=lambda q:(sum(q[0]),q)):
            t=make(v,w)
            if any(dominates(a,t,n-i) for i in range(1,n) for a in rows.get(i,[])):
                strict+=1;continue
            if any(dominates(a,t,0) for a in S):continue
            S=[a for a in S if not dominates(t,a,0)];S.append(t)
        rows[n]=S
        for v,w,*_ in S:
            f=sum(v[i] for i in bits(A))
            assert (2*f+min(w[i] for i in bits(SA)) if strong else 3*f)>=n
        print('strong' if strong else 'fort-only',n,nprod,len(cand),strict,len(S),flush=True)
        M=max(i for i,s in rows.items() if s)
        if n>=2*M:
            expect=[1,4,7,6,7,10,3,7,6,1,4,5] if strong else [1,4,5,3,4,3,0,2]
            assert M==len(expect) and [len(rows[i]) for i in range(1,M+1)]==expect
            assert all(not rows[i] for i in range(M+1,2*M+1))
            print('CLOSED',n,'largest retained',M,flush=True)
            return
    raise AssertionError('not closed')

def diagnostics(Q,A,leaf,SQ,SA,sl):
    v0=[0]*len(Q[0]);w0=[INF]*len(SQ[0])
    for i in leaf:v0[i]+=1
    for c,i in enumerate(sl):w0[i]=min(w0[i],c)
    def build(t):
        if t is None:return [[0]],[0],v0,w0
        op,a,b=t;j,L,R=OPS[op];X,U,v,w=build(a);Y,V,p,q=build(b);n=len(X);m=len(Y)
        G=[r+[0]*m for r in X]+[[0]*n+r for r in Y]
        for u in U:
            for vtx in V:G[u][n+vtx]=G[n+vtx][u]=j
        return G,(U if L else [])+([n+x for x in V] if R else []),prodrow(Q,v,p,op),minprod(SQ,w,q,op)
    def direct(t):
        G,_,v,w=build(t);n=len(G);F=[]
        for x in range(1,1<<n):
            if any(f&x==f for f in F):continue
            if all(x>>u&1 or sum(G[u][j] for j in bits(x))!=1 for u in range(n)):F.append(x)
        assert len(F)==sum(v[i] for i in bits(A))
        z=min(x.bit_count() for x in range(1<<n) if all(x&f for f in F))
        assert z==min(w[i] for i in bits(SA))
    def exprs(n):
        if n==1:yield None;return
        for i in range(1,n):
            for a in exprs(i):
                for b in exprs(n-i):
                    for op in range(len(OPS)):yield op,a,b
    def rand(n):
        if n==1:return None
        i=rng.randrange(1,n);return rng.randrange(len(OPS)),rand(i),rand(n-i)
    total=0
    for n in range(1,5):
        for t in exprs(n):direct(t);total+=1
    rng=random.Random(261202)
    for _ in range(500):direct(rand(rng.randrange(1,13)));total+=1
    assert total==9441
    print('DIRECT PASS',total,flush=True)

def run():
    U=closure([fleaf(x) for x in 'NC'],fmerge)
    SU=closure([sleaf(x) for x in (0,1)],merge_masks)
    assert (len(U),len(SU))==(341,83)
    Q,A,leaf,p,FT=quotient(U,[fleaf(x) for x in 'NC'],fmerge,faccept)
    SQ,SA,sl,p2,ST=quotient(SU,[sleaf(x) for x in (0,1)],merge_masks,saccept)
    assert (len(Q[0]),A.bit_count(),p,len(SQ[0]),SA.bit_count(),p2)==(30,6,113,12,7,33)
    print('fort states',len(U),p,len(Q[0]),'seed states',len(SU),p2,len(SQ[0]))
    certificate(Q,A,leaf,SQ,SA,sl,False);certificate(Q,A,leaf,SQ,SA,sl,True)
    diagnostics(Q,A,leaf,SQ,SA,sl)

if __name__=='__main__':run()
