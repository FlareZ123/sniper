#!/usr/bin/env python3
"""One nonsurjective diagonal: constructive saturation and literal minrank checks over F2."""
from common_thread47 import *

def block_masks(qs):
    off=[0]
    for q in qs:off.append(off[-1]+q)
    return off,[((1<<q)-1)<<off[i] for i,q in enumerate(qs)]

def linear_sum(vs,c):return reduce(xor,(v for j,v in enumerate(vs) if c>>j&1),0)

def saturate(K,qs,d):
    """Take d-dimensional thread whose coordinate rank is min(d, projection rank)."""
    if not d:return ()
    sb,cm=interval_basis(K,qs);k=len(qs)
    rs=[sum(bool(I>>i&1) for v,I in sb) for i in range(k)]
    assert d<=max(rs)
    masks=[I for v,I in sb]+[1<<i for i in range(k) for _ in range(max(0,d-rs[i]))]
    labels=arc_labels(masks,k,d)
    thread=tuple(reduce(xor,(v for (v,I),g in zip(sb,labels) if g>>j&1),0) for j in range(d))
    assert rank(thread)==d
    assert all(rank(tuple(v&m for v in thread))==min(d,rs[i]) for i,m in enumerate(cm))
    return thread

def mod_space(x,L):
    for v in sorted(L,reverse=True):
        if x>> (v.bit_length()-1)&1:x^=v
    return x

def solve_span(vs,x):
    """Return coefficient vector (and verify) for x in span(vs)."""
    piv={}
    for i,v in enumerate(vs):
        c=1<<i
        while v:
            j=v.bit_length()-1
            if j in piv:a,b=piv[j];v^=a;c^=b
            else:piv[j]=(v,c);break
    c=0
    while x:
        a,b=piv[x.bit_length()-1];x^=a;c^=b
    return c

def data(As,Bs,ps,qs):
    P,t=augment(As[0],ps[0],qs[0]);g=t-qs[0];ts=[t]+qs[1:];k=len(qs)
    off,cms=block_masks(ts);gm=((1<<g)-1)<<qs[0]
    Ps=[P]+As[1:]
    rows=tuple((a<<off[i])^(b<<off[i+1]) for i in range(k-1) for a,b in zip(Ps[i],Bs[i]))
    H=nullspace(rows,off[-1]);orig=tuple((a<<off[-2])^b for a,b in zip(Ps[-1],Bs[-1]));K0=nullspace(rows+orig+tuple(1<<(qs[0]+j) for j in range(g)),off[-1])
    u=rank(tuple(v&gm for v in H));M=[rank(tuple(v&m for v in H)) for m in cms];c=[rank(tuple(v&m for v in K0)) for m in cms]
    d0=min(min(a,b+u) for a,b in zip(M,c))
    tau=max(max(ts),max(ps[i]+qs[(i+1)%k]-rank(Bs[i]) for i in range(k)))
    return P,g,ts,off,cms,rows,orig,H,K0,u,d0,tau

def thread_at(As,Bs,ps,qs,r,dat):
    P,g,ts,off,cms,rows,orig,H,K0,u,d0,tau=dat;k=len(qs)
    d=max(0,sum(ts)-(k-1)*r)
    if d>d0:return False
    if not d:return True
    e=min(d,u);l=d-e
    L0=saturate(K0,ts,l)
    assert all(rank(tuple(v&m for v in L0))==l for m in cms)
    if not e:return True
    L=[basis(v&m for v in L0) for m in cms];imB=basis(columns(Bs[-1],qs[0]));total=off[-1]
    def quotient(v):
        middle=reduce(xor,(mod_space(v&m,U) for m,U in zip(cms,L)),0)
        z=(v>>qs[0])&((1<<g)-1)
        rho=mod_space(matvec(As[-1],v>>off[-2]),imB)
        return z^(middle<<g)^(rho<<(g+total))
    Qs=tuple(quotient(v) for v in H);Kprime=basis(Qs)
    Lprime=saturate(Kprime,[g]+ts+[ps[-1]],e)
    LX=tuple(linear_sum(H,solve_span(Qs,v)) for v in Lprime)
    T=L0+LX
    assert len(T)==d and all(rank(tuple(v&m for v in T))==d for m in cms)
    assert all(matvec(rows,v)==0 for v in T)
    gm=((1<<g)-1)<<qs[0];assert rank(tuple(v&gm for v in T))==e
    assert all(matvec(orig,v)==0 for v in L0)
    rho=rank(imB+tuple(matvec(As[-1],v>>off[-2]) for v in T))-len(imB)
    sl=r-(ps[-1]+qs[0]-rank(Bs[-1]))
    assert e<=sl+rho
    return True

def run():
    rng=Random(471251);n=ne=nc=0
    for _ in range(12000):
        k=rng.randrange(2,7);qs=[rng.randrange(1,5) for i in range(k)];ps=[rng.randrange(1,5) for i in range(k)]
        As=[tuple(rng.randrange(1<<q) for _ in range(p)) for p,q in zip(ps,qs)];Bs=[tuple(rng.randrange(1<<qs[(i+1)%k]) for _ in range(ps[i])) for i in range(k)]
        K,_=signed_kernel(As,Bs,qs);_,cms=block_masks(qs)
        m=max(rank(tuple(v&c for v in K)) for c in cms)
        saturate(K,qs,rng.randrange(m+1));n+=1
    for _ in range(25000):
        k=rng.randrange(2,6);qs=[rng.randrange(1,4) for i in range(k)];ps=[rng.randrange(1,4)]+[rng.randrange(1,q+1) for q in qs[1:]]
        As=[rng.choice([A for A in matrices(ps[0],qs[0]) if rank(A)<ps[0]])]+[rng.choice([A for A in matrices(p,q) if rank(A)==p]) for p,q in zip(ps[1:],qs[1:])]
        Bs=[tuple(rng.randrange(1<<qs[(j+1)%k]) for _ in range(ps[j])) for j in range(k)]
        dat=data(As,Bs,ps,qs);P,g,ts,off,cms,rows,orig,H,K0,u,d0,tau=dat
        scores=[]
        for D in matrices(ps[-1],g):
            C=tuple(a^(b<<qs[0]) for a,b in zip(orig,D));K=nullspace(rows+C,off[-1]);s=min(rank(tuple(v&m for v in K)) for m in cms)
            r0=ps[-1]+ts[0]-rank(hstack(Bs[-1],D,qs[0]));scores.append((r0,s))
        r=max(tau,(sum(ts)-d0+k-2)//(k-1));assert thread_at(As,Bs,ps,qs,r,dat)
        assert any(r0<=r and s>=max(0,sum(ts)-(k-1)*r) for r0,s in scores)
        if r>tau:assert not any(r0<=r-1 and s>=max(0,sum(ts)-(k-1)*(r-1)) for r0,s in scores)
        ne+=1
        if max(0,sum(ts)-(k-1)*r)>0:nc+=1
        if _<2200:
            assert fan(As,Bs,ps,qs,r)
            if r>tau:assert not fan(As,Bs,ps,qs,r-1)
    print(f'PASS {n} simultaneous saturation checks; {ne} literal one-nonsurjective extension optimizations ({nc} positive required threads); 2200 independent fan comparisons')
if __name__=='__main__':run()
