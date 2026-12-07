#!/usr/bin/env python3
"""Exact F2 tests for the one-dimensional augmented thread decision.
Uses polynomial subspace propagation and an independent full-map fan search.
"""
from three_mixed_path47 import *

def basis(vs):
    piv={}
    for x in vs:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return tuple(piv.values())

def contains(L,v):return rank(L+(v,))==len(L)
def subset(L,D):return all(contains(D,v) for v in L)
def matvec(A,v):return sum(((x&v).bit_count()%2)<<i for i,x in enumerate(A))
def columns(A,n):return tuple(matvec(A,1<<j) for j in range(n))
def fromcols(cols,m):return tuple(sum(((v>>i)&1)<<j for j,v in enumerate(cols)) for i in range(m))
def nullspace(A,n):
    rows=list(A);j=0;ps=[]
    for c in range(n):
        i=next((i for i in range(j,len(rows)) if rows[i]>>c&1),None)
        if i is None:continue
        rows[j],rows[i]=rows[i],rows[j]
        for k in range(len(rows)):
            if k!=j and rows[k]>>c&1:rows[k]^=rows[j]
        ps.append(c);j+=1
    return tuple((1<<c)|sum(((rows[j]>>c)&1)<<p for j,p in enumerate(ps)) for c in range(n) if c not in ps)

def augment(A,p,q):
    cols=list(columns(A,q));I=basis(cols)
    for i in range(p):
        v=1<<i
        if not contains(I,v):cols.append(v);I=basis(I+(v,))
    return fromcols(cols,p),len(cols)

def all_inside(As,Bs,ps,qs):
    k=len(ps);off=[0]
    for q in qs:off.append(off[-1]+q)
    rows=[]
    for i,(A,B) in enumerate(zip(As,Bs)):
        j=(i+1)%k
        rows.extend((a<<off[i])^(b<<off[j]) for a,b in zip(A,B))
    K=nullspace(rows,off[-1]);return all(any((x>>off[i])&((1<<q)-1) for x in K) for i,q in enumerate(qs))

def project_inside(L,P,B,q):
    """Image y of linear relation P x=B y, x in L, y in embedded J."""
    cols=tuple(matvec(P,x) for x in L)+columns(B,q)
    eq=fromcols(cols,len(P));K=nullspace(eq,len(L)+q)
    return basis(x>>len(L) for x in K)

def propagate(components,P,B,q,t_next,tight):
    out=[]
    imB=basis(columns(B,q))
    allow_out=False
    for L,D in components:
        LV=project_inside(L,P,B,q);DV=project_inside(D,P,B,q)
        kl=len(L)-rank(tuple(matvec(P,x) for x in L))
        kd=len(D)-rank(tuple(matvec(P,x) for x in D))
        if kl>kd:DV=()
        if len(LV)>len(DV):out.append((LV,DV))
        if not tight or any(not contains(imB,matvec(P,x)) for x in L):allow_out=True
    if allow_out and t_next>q:out.append((tuple(1<<j for j in range(t_next)),tuple(1<<j for j in range(q))))
    return out

def poly_thread(As,Bs,ps,qs,r):
    if all_inside(As,Bs,ps,qs):return True
    k=len(ps);aug=[augment(A,p,q) for A,p,q in zip(As,ps,qs)]
    Ps,ts=map(tuple,zip(*aug));tight=[r==ps[i]+qs[(i+1)%k]-rank(Bs[i]) for i in range(k)]
    for cut in range(k):
        j=(cut+1)%k
        if ts[j]==qs[j]:continue
        comps=[(tuple(1<<h for h in range(ts[j])),tuple(1<<h for h in range(qs[j])))]
        for _ in range(k-1):
            v=(j+1)%k;comps=propagate(comps,Ps[j],Bs[j],qs[v],ts[v],tight[j]);j=v
            if not comps:break
        if not comps:continue
        imB=basis(columns(Bs[cut],qs[(cut+1)%k]))
        if any(not tight[cut] or any(not contains(imB,matvec(Ps[cut],x)) for x in L) for L,D in comps):return True
    return False

def literal_thread(As,Bs,ps,qs,r,inside_only=False):
    k=len(ps);aug=[augment(A,p,q) for A,p,q in zip(As,ps,qs)];Ps,ts=map(tuple,zip(*aug))
    if inside_only:ts=qs
    imBs=[basis(columns(Bs[i],qs[(i+1)%k])) for i in range(k)]
    def edge(i,x,y):
        j=(i+1)%k;u=matvec(Ps[i],x)
        if y<(1<<qs[j]):return u==matvec(Bs[i],y)
        return r>ps[i]+qs[j]-rank(Bs[i]) or not contains(imBs[i],u)
    for start in range(1,1<<ts[0]):
        cur={start}
        for i in range(k-1):
            cur={y for y in range(1,1<<ts[i+1]) if any(edge(i,x,y) for x in cur)}
            if not cur:break
        if any(edge(k-1,x,start) for x in cur):return True
    return False

def fan(As,Bs,ps,qs,r):
    k=len(ps);root=ps[0];cur={Bs[0]}
    for i in range(1,k):
        j=(i+1)%k;p=ps[i];q=qs[i];v=qs[j];A=As[i];B=Bs[i]
        bottom=hstack(A,B,q);dest=(As[0],) if j==0 else matrices(root,v)
        nxt=set()
        for N in cur:
            for M in dest:
                top=hstack(N,M,q);cost=rank(top+bottom)+max(root-rank(top),p-rank(bottom))+max(q-rank(N+A),v-rank(M+B))
                if cost<=r:nxt.add(M)
        cur=nxt
        if not cur:return False
    return True

def check(As,Bs,ps,qs):
    k=len(ps);ts=[p+q-rank(A) for A,p,q in zip(As,ps,qs)]
    tau=max(max(ts),max(ps[i]+qs[(i+1)%k]-rank(Bs[i]) for i in range(k)))
    a=all_inside(As,Bs,ps,qs);b=literal_thread(As,Bs,ps,qs,tau,True)
    assert a==b,(As,Bs,ps,qs,a,b)
    r,rem=divmod(sum(ts)-1,k-1)
    if rem or r<tau:return 0
    a=poly_thread(As,Bs,ps,qs,r);b=literal_thread(As,Bs,ps,qs,r);c=fan(As,Bs,ps,qs,r)
    assert a==b==c,(As,Bs,ps,qs,r,a,b,c)
    return 1

def run():
    rng=Random(471240);n=m=0
    for ps in product(range(1,3),repeat=3):
        for qs in product(range(1,3),repeat=3):
            if sum(ps)+sum(qs)>8:continue
            shapes=[(ps[i],qs[i]) for i in range(3)]+[(ps[i],qs[(i+1)%3]) for i in range(3)]
            for vals in product(*(matrices(p,q) for p,q in shapes)):
                m+=check(vals[:3],vals[3:],ps,qs);n+=1
    for _ in range(8000):
        k=rng.randrange(2,6);ps=[rng.randrange(1,4) for _ in range(k)];qs=[rng.randrange(1,4) for _ in range(k)]
        As=[tuple(rng.randrange(1<<q) for _ in range(p)) for p,q in zip(ps,qs)];Bs=[tuple(rng.randrange(1<<qs[(i+1)%k]) for _ in range(ps[i])) for i in range(k)]
        m+=check(As,Bs,ps,qs);n+=1
    print(f'PASS {n} inside support decisions; {m} d=1 thread/poly/fan decisions')
if __name__=='__main__':run()
