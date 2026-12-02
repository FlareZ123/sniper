"""Exact rank-one fort/zero-forcing automata and closed Cameron-Li certificates.
Pure Python 3; no external dependencies. All arithmetic integers or explicit infinity.
"""
from functools import lru_cache
from collections import Counter,defaultdict
from itertools import product,combinations
import random,math
OPS=list(product(range(2),repeat=3))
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
            for op in range(8):
                t=merge(a,b,op)
                if t is not None and t not in seen:seen.add(t);U.append(t)
        i+=1
    return U

def quotient(U,leaf,merge,accept):
    idx={s:i for i,s in enumerate(U)};n=len(U)
    T=[[[idx.get(merge(a,b,op),-1) for b in U] for a in U] for op in range(8)]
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
            sig=(cl[i],tuple(cl[T[op][i][j]] if T[op][i][j]>=0 else -1 for op in range(8) for j in ids))
            if sig not in D:D[sig]=len(D)
            new[i]=D[sig]
        old=len(set(cl[i] for i in ids));cl=new
        if old==len(D):break
    K=len(D);rep=[next(i for i in ids if cl[i]==k) for k in range(K)]
    def val(t):return cl[t] if t>=0 else -1
    Q=[[[val(T[op][i][j]) for j in rep] for i in rep] for op in range(8)]
    for op in range(8):
        for i in ids:
            for j in ids:
                assert Q[op][cl[i]][cl[j]]==val(T[op][i][j])
    for i in ids:assert ac[i]==ac[rep[cl[i]]]
    for i in range(n):
        for op in range(8):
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
        for op in range(8):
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
            for op in range(8):
                t=boolprod(a,b,op)
                if insert_antichain(R,t):queue.append(t)
    di={d:i for i,d in enumerate(D)}
    FM=[[[1<<di[preimage(T,d,op,b)] for b in range(k)] for d in D] for op in range(8)]
    C={1};queue=[1];i=0
    while i<len(queue):
        a=queue[i];i+=1
        if a not in C:continue
        for op in range(8):
            for r in R:
                p=0
                for d in bits(a):
                    for b in bits(r):p|=FM[op][d][b]
                if insert_antichain(C,p):queue.append(p)
    # independently check final closure conditions
    assert all(any(r&v==r for r in R) for a in R for b in R for op in range(8) for v in [boolprod(a,b,op)])
    for a in C:
        for op in range(8):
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
                    for op in range(8):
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
            expect=[1,4,7,6,7,10,3,7,5,1,4,3] if strong else [1,4,5,3,4,3,0,2]
            assert M==len(expect) and [len(rows[i]) for i in range(1,M+1)]==expect
            assert all(not rows[i] for i in range(M+1,2*M+1))
            print('CLOSED',n,'largest retained',M,flush=True)
            return
    raise AssertionError('not closed')

def adj(n,ed):
    A=[0]*n
    for i,j in ed:A[i]|=1<<j;A[j]|=1<<i
    return A

def forts(A):
    F=[]
    for x in range(1,1<<len(A)):
        if any(f&x==f for f in F):continue
        if all(x>>v&1 or (A[v]&x).bit_count()!=1 for v in range(len(A))):F.append(x)
    return F

def ex_graph(T):
    n=0;ed=[]
    def rec(t):
        nonlocal n
        if t is None:
            u=n;n+=1;return [u]
        op,A,B=t;j,L,R=OPS[op]
        X=rec(A);Y=rec(B)
        if j:ed.extend(product(X,Y))
        return (X if L else [])+(Y if R else [])
    rec(T);return adj(n,ed)

def exprs(n):
    if n==1:yield None;return
    for i in range(1,n):
        for A in exprs(i):
            for B in exprs(n-i):
                for op in range(8):yield(op,A,B)

def rexpr(n,rng):
    if n==1:return None
    i=rng.randrange(1,n)
    return(rng.randrange(8),rexpr(i,rng),rexpr(n-i,rng))

def dp_count(T,leaf,merge,accept):
    def inside(t):
        if t is None:return (None,dict((s,1) for s in leaf))
        op,L,R=t;X=inside(L);Y=inside(R);D=defaultdict(int)
        for a,x in X[1].items():
            for b,y in Y[1].items():
                s=merge(op,a,b)
                if s is not None:D[s]+=x*y
        return((op,X,Y),dict(D))
    I=inside(T);out=[]
    def back(I,C):
        t,D=I
        if t is None:out.append(tuple(C.get(s,0) for s in leaf));return
        op,L,R=t;CL=defaultdict(int);CR=defaultdict(int)
        for a,x in L[1].items():
            for b,y in R[1].items():
                s=merge(op,a,b)
                if s is not None:
                    z=C.get(s,0);CL[a]+=z*y;CR[b]+=z*x
        back(L,CL);back(R,CR)
    C={s:int(accept(s)) for s in I[1]}
    total=sum(x*C[s] for s,x in I[1].items());back(I,C);return total,out

def dp_min(T,ST,SU,leaf):
    def upd(D,s,c,n):
        if s not in D or c<D[s][0]:D[s]=(c,n)
        elif c==D[s][0]:D[s]=(c,D[s][1]+n)
    def inside(t):
        if t is None:return(None,{s:(i,1) for i,s in enumerate(leaf)})
        op,A,B=t;X=inside(A);Y=inside(B);D={}
        for a,(x,c) in X[1].items():
            for b,(y,d) in Y[1].items():upd(D,ST[op][a][b],x+y,c*d)
        return((op,X,Y),D)
    I=inside(T);global0={}
    for s,(x,c) in I[1].items():
        if saccept(SU[s]):upd(global0,0,x,c)
    z,c=global0[0];out=[]
    def back(I,C):
        t,D=I
        if t is None:
            out.append(tuple((C[s][0]+i,C[s][1]) if s in C else (INF,0) for i,s in enumerate(leaf)));return
        op,L,R=t;CL={};CR={}
        for a,(x,c) in L[1].items():
            for b,(y,d) in R[1].items():
                s=ST[op][a][b]
                if s in C:
                    u,v=C[s];upd(CL,a,u+y,v*d);upd(CR,b,u+x,v*c)
        back(L,CL);back(R,CR)
    back(I,{s:(0,1) for s in I[1] if saccept(SU[s])});return(z,c),out

def direct_seed(A,F):
    n=len(A);S=[i for i in range(1<<n) if all(i&f for f in F)]
    z=min(x.bit_count() for x in S);mins=[x for x in S if x.bit_count()==z];Sset=set(S)
    mi=[x for x in S if all((x^(1<<i)) not in Sset for i in bits(x))]
    out=[]
    for i in range(n):
        tmp=[]
        for v in (0,1):
            X=[x for x in S if (x>>i&1)==v];m=min((x.bit_count() for x in X),default=INF)
            tmp.append((m,sum(x.bit_count()==m for x in X)))
        out.append(tuple(tmp))
    return(z,len(mins)),out,mi

def diagnostics(Q,A,leaf,SU,ST):
    sidx={m:i for i,m in enumerate(SU)};sl=[sidx[sleaf(i)] for i in (0,1)]
    subs=[sum(1<<j for j,t in enumerate(SU) if t&m==t and t!=m) for m in SU]
    def mind(D):return sum(1<<i for i in bits(D) if not subs[i]&D)
    @lru_cache(maxsize=100000)
    def image(op,D,b):return sum(1<<i for i in set(ST[op][d][b] for d in bits(D)))
    ml=[(sl[0],0),(sl[1],1<<sl[0])]
    def mm(op,X,Y):
        a,d=X;b,e=Y;x=ST[op][a][b]
        D=image(op,d,b)|image(REV[op],e,a)
        if D>>x&1:return None
        return x,mind(D)
    def ma(S):
        x,D=S
        return saccept(SU[x]) and not any(saccept(SU[i]) for i in bits(D))
    def qm(op,a,b):
        x=Q[op][a][b];return x if x>=0 else None
    def test(T):
        G=ex_graph(T);F=forts(G);n=len(G)
        f,marg=dp_count(T,leaf,qm,lambda s:A>>s&1)
        assert f==len(F)
        assert [x[1] for x in marg]==[sum(bool(x>>i&1) for x in F) for i in range(n)]
        z,zm,mi=direct_seed(G,F);assert dp_min(T,ST,SU,sl)==(z,zm)
        m,mv=dp_count(T,ml,mm,ma)
        assert m==len(mi)
        assert [x[1] for x in mv]==[sum(bool(x>>i&1) for x in mi) for i in range(n)]
        assert [x[1]>0 for x in marg]==[x[1]>0 for x in mv]
        return n
    cnt=Counter();mark=0
    for n in range(1,5):
        for T in exprs(n):mark+=test(T);cnt[n]+=1
    assert cnt=={1:1,2:8,3:128,4:2560} and mark==10641
    rng=random.Random(261208);mark2=0
    for _ in range(500):
        n=rng.randrange(1,13);mark2+=test(rexpr(n,rng))
    assert mark2==3288
    print('diagnostic expressions',sum(cnt.values())+500,'marked',mark+mark2,'PASS')

def run():
    U=closure([fleaf(x) for x in 'NC'],fmerge)
    SU=closure([sleaf(x) for x in (0,1)],merge_masks)
    assert (len(U),sum(map(faccept,U)),len(SU),sum(map(saccept,SU)))==(340,47,83,21)
    Q,A,leaf,p,FT=quotient(U,[fleaf(x) for x in 'NC'],fmerge,faccept)
    SQ,SA,sl,p2,ST=quotient(SU,[sleaf(x) for x in (0,1)],merge_masks,saccept)
    assert (len(Q[0]),A.bit_count(),p,len(SQ[0]),SA.bit_count(),p2)==(30,6,112,12,7,33)
    print('fort states',len(U),p,len(Q[0]),'seed states',len(SU),p2,len(SQ[0]))
    certificate(Q,A,leaf,SQ,SA,sl,False);certificate(Q,A,leaf,SQ,SA,sl,True)
    diagnostics(Q,A,leaf,SU,ST)
    # decorated (four-label) reachable count, not used in certificate
    assert len(closure([fleaf(x) for x in 'NQCD'],fmerge))==805
    print('all PASS')

if __name__=='__main__':run()
