"""Deterministic replay of colored-cograph deficits and modular fort transfer."""
import itertools,random
from functools import lru_cache
from collections import Counter,defaultdict
import block_cycle_relevance_agent26 as base
from block_cycle_relevance_agent26 import adj,augment,get_counts,randgraph

def colored_cotrees(limit):
    by={1:[('a',),('u',)]}
    for n in range(2,limit+1):
        res=[]
        for op in ('U','J'):
            cand=[(k,t) for k in range(1,n) for t in by[k] if t[0]!=op]
            def rec(rem,i,cs):
                if rem==0:
                    if len(cs)>=2:res.append((op,tuple(cs)))
                    return
                for j in range(i,len(cand)):
                    k,t=cand[j]
                    if k>rem:break
                    cs.append(t);rec(rem-k,j,cs);cs.pop()
            rec(n,0,[])
        by[n]=res
    return by

def cotree_graph(t):
    es=[];arms=0;n=0
    def rec(t):
        nonlocal n,arms
        if t[0] in ('a','u'):
            q=n;n+=1
            if t[0]=='a':arms|=1<<q
            return [q]
        vs=[]
        for c in t[1]:
            ws=rec(c)
            if t[0]=='J':es.extend(itertools.product(vs,ws))
            vs.extend(ws)
        return vs
    rec(t)
    return adj(n,es),arms

def Qlist(A):
    n=len(A);full=(1<<n)-1;Q=[0]*(1<<n)
    for X in range(1,1<<n):
        U=full^X;q=0
        while U:
            u=U&-U;U-=u;v=u.bit_length()-1
            if (A[v]&X).bit_count()==1:q|=u
        Q[X]=q
    return Q

def coro_counts(A,arms):
    n=len(A);Q=Qlist(A);s=0;g=0;f=0
    for X in range(1,1<<n):
        q=Q[X]
        if q&~arms:continue
        if X.bit_count()==1:s+=1;f+=1;continue
        R=q|(X&arms)
        Y=(X-1)&X;small=False;large=False
        while Y:
            if Q[Y]&~R==0:
                if Y.bit_count()>=2:large=True;break
                else:small=True
            Y=(Y-1)&X
        if not large:
            g+=1
            if not small:f+=1
    return g,s,f

def connected_mask(A,M):
    if not M:return False
    s=M&-M;U=s
    while U:
        t=U&-U;U-=t
        new=A[t.bit_length()-1]&M&~s;s|=new;U|=new
    return s==M

def two_conn(A):
    n=len(A);M=(1<<n)-1
    return n>=3 and connected_mask(A,M) and all(connected_mask(A,M^(1<<i)) for i in range(n))

def bit(ext,y,p):return 1<<(ext*6+y*2+p)

def leafstate(lab):
    selected=lab in 'CDc'
    if lab in 'Qz':V=2
    elif lab in 'Nn':V=5
    else:V=7
    M=0;C=0
    for a in range(3):
        if selected:
            M|=bit(a,1,0)
            if lab=='D' or a!=1:M|=bit(a,0,1)
            if lab=='c':C|=bit(a,0,1)
        elif lab in 'Qz' or a!=1:
            M|=bit(a,0,0)
    if lab!='c':C=M
    return (int(selected),V,M,C,lab if lab in 'ncz' else '')

@lru_cache(None)
def merge_masks(M,N,j):
    o=0
    for a,y1,y2 in itertools.product(range(3),repeat=3):
        ext1=min(2,a+y2) if j else a
        ext2=min(2,a+y1) if j else a
        p1=(M>>(ext1*6+y1*2))&3
        p2=(N>>(ext2*6+y2*2))&3
        if not p1 or not p2:continue
        y=min(2,y1+y2);p=0
        if p1&1 and p2&1:p|=1
        if p1&2 or p2&2:p|=2
        o|=p<<(a*6+y*2)
    return o

def merge_state(A,B,j):
    x,V,M,C,t=A;y,W,N,D,u=B
    assert not(t and u)
    w=0
    for a in range(3):
        if V>>(min(2,a+y) if j else a)&1 and W>>(min(2,a+x) if j else a)&1:w|=1<<a
    return (min(2,x+y),w,merge_masks(M,N,j),merge_masks(C,D,j),t or u)

def reach_states():
    U=[leafstate(x) for x in 'NQCD'];us=set(U);i=0
    while i<len(U):
        a=U[i]
        for b in U[:i+1]:
            for j in (0,1):
                s=merge_state(a,b,j)
                if s[1] and s not in us:U.append(s);us.add(s)
        i+=1
    T=[leafstate(x) for x in 'ncz'];ts=set(T);i=0
    while i<len(T):
        a=T[i]
        for b in U:
            for j in (0,1):
                s=merge_state(a,b,j)
                if s[1] and s not in ts:T.append(s);ts.add(s)
        i+=1
    return U,T

def accept_mark(s):
    x,V,M,C,t=s
    if not(V&1) or not x or M&(bit(0,1,1)|bit(0,2,1)):return (0,0,0,0)
    if t=='n':return (1,0,0,0)
    if t=='z':return (0,0,0,1)
    if t=='c':
        return (0,0,1,0) if C&(bit(0,1,0)|bit(0,1,1)|bit(0,2,0)|bit(0,2,1)) else (0,1,0,0)
    raise ValueError(t)

def binary_cotree(t):
    n=0
    def rec(t):
        nonlocal n
        if t[0] in ('a','u'):
            q=n;n+=1;return q
        vs=[rec(c) for c in t[1]]
        j=int(t[0]=='J');out=vs[0]
        for x in vs[1:]:out=(j,out,x)
        return out
    return rec(t)

def cotree_outputs(T,P):
    inside={}
    def calc(t):
        if isinstance(t,int):
            b,e,c,d=P[t]
            v={Uidx[leafstate(l)]:w for l,w in zip('NQCD',(1,d,e,c)) if w}
        else:
            j,A,B=t;u=calc(A);v0=calc(B);v=defaultdict(int)
            for a,x in u.items():
                for b,y in v0.items():
                    z=UT[j][a][b]
                    if z>=0:v[z]+=x*y
            v=dict(v)
        inside[t]=v;return v
    calc(T)
    Bsum=sum(p[0] for p in P);out=[None]*len(P)
    def child_context(j,C,sib):
        ctx=[]
        for row in TT[j]:
            v=[0,0,0,0]
            for i,w in sib.items():
                t=row[i]
                if t<0:continue
                q=C[t]
                for a in range(4):v[a]+=w*q[a]
            ctx.append(tuple(v))
        return ctx
    def back(t,C):
        if isinstance(t,int):
            nb=C[Tidx[leafstate('n')]][0]
            ne,nc=C[Tidx[leafstate('c')]][1:3]
            nd=C[Tidx[leafstate('z')]][3]
            out[t]=(Bsum-P[t][0]+nb,ne,nc,nd);return
        j,A,B=t
        back(A,child_context(j,C,inside[B]))
        back(B,child_context(j,C,inside[A]))
    back(T,ACC)
    return out

def init():
    global Ustates,Tstates,Uidx,Tidx,UT,TT,ACC
    Ustates,Tstates=reach_states()
    Uidx={s:i for i,s in enumerate(Ustates)};Tidx={s:i for i,s in enumerate(Tstates)}
    UT=[[[Uidx.get(merge_state(a,b,j),-1) for b in Ustates] for a in Ustates] for j in (0,1)]
    TT=[[[Tidx.get(merge_state(a,b,j),-1) for b in Ustates] for a in Tstates] for j in (0,1)]
    ACC=[accept_mark(s) for s in Tstates]
    assert (len(Ustates),len(Tstates))==(108,482)
    assert Counter(s[4] for s in Tstates)=={'n':89,'c':334,'z':59}
    assert [sum(a[i] for a in ACC) for i in range(4)]==[14,20,14,9]

def induced_delete(A,arms,i):
    ix=[j for j in range(len(A)) if j!=i]
    B=adj(len(ix),[(u,v) for u in range(len(ix)) for v in range(u+1,len(ix)) if A[ix[u]]>>ix[v]&1])
    return B,sum(1<<j for j,v in enumerate(ix) if arms>>v&1)

def run():
    by=colored_cotrees(7);counts=Counter();n2=0
    for n,ts in by.items():
        for t in ts:
            H,a=cotree_graph(t);g,s,f=coro_counts(H,a);D=n+a.bit_count()-3*g
            counts[-1 if D<0 else D]+=1
            assert D<=2 and (D<=0 or s>=1)
            if D==2:
                candidates=[i for i in range(n) if a>>i&1 and H[i]==0]
                assert candidates
                good=False
                for i in candidates:
                    B,b=induced_delete(H,a,i);gg,ss,_=coro_counts(B,b)
                    good|=(len(B)+b.bit_count()-3*gg==0 and ss==0)
                assert good
            if n>1 and connected_mask(H,(1<<n)-1):
                assert D<=1
                if D>0:assert any(a>>i&1 and H[i].bit_count()==n-1 for i in range(n))
            if two_conn(H):
                n2+=1;assert 3*f>n+a.bit_count()
    assert n2==2759 and [len(by[i]) for i in range(1,8)]==[2,6,20,80,340,1570,7540]
    assert {k:v for k,v in counts.items() if v}=={-1:9473,0:58,1:22,2:5}
    print('colored cotrees',sum(map(len,by.values())),'two-connected',n2,'deficits',counts)
    init()
    rng=random.Random(261207);base.rng=rng;checks=0;cases=Counter()
    for _ in range(300):
        k=rng.randrange(2,8);t=rng.choice(by[k]);H,_=cotree_graph(t)
        B=[randgraph(rng.randrange(1,4)) for i in range(k)]
        P=[]
        for A in B:
            b,a,e,d=get_counts(A);P.append((b,e,a-e,d))
        got=cotree_outputs(binary_cotree(t),P)
        for i in range(k):
            Q=B.copy();Q[i]=[0];A=augment(H,Q)
            b,a,e,d=get_counts(A,i)
            assert got[i]==(b,e,a-e,d),(H,B,i,got[i],(b,e,a-e,d))
            checks+=1
        cases[k]+=1
    assert checks==1326
    print('modular states',len(Ustates),len(Tstates),'rooted comparisons',checks,'cases',cases,'PASS')

if __name__=='__main__':run()
