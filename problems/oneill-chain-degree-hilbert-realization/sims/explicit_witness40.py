"""Finite threshold ideal and adjacent-length witness checks for O'Neill 6.8."""
from collections import defaultdict, deque
from itertools import product, combinations
from functools import lru_cache
import sympy as sp


def vectors(k,N):
    if k==0:
        yield ()
    else:
        for a in range(N+1):
            for b in vectors(k-1,N-a): yield (a,)+b


def add(x,y): return tuple(a+b for a,b in zip(x,y))
def res(x,y): return tuple(max(a-b,0) for a,b in zip(x,y))
def dist(x,y): return max(sum(res(x,y)),sum(res(y,x)))
def grade(gs,x,e=1):return (sum(a*z for (a,b),z in zip(gs,x)),sum(b*z for (a,b),z in zip(gs,x))%e)


def moves(gs,e,N,mode):
    k=len(gs); lift=mode=='homogeneous'
    groups=defaultdict(list)
    for x in vectors(k+lift,N):
        g=grade(gs,x[:k],e)
        if mode in ('equal','homogeneous'): g+= (sum(x),)
        groups[g].append(x)
    return [(x,y) for xs in groups.values() for x,y in combinations(xs,2) if not any(min(a,b) for a,b in zip(x,y))]


def mono(xs,x):return sp.prod(a**n for a,n in zip(xs,x))

def eliminate(gens,elim,keep):
    B=sp.groebner(gens,*elim,*keep,order='lex',domain=sp.QQ)
    return [p.as_expr() for p in B.polys if not p.as_expr().has(*elim)]


def colon(gens,f,xs):
    t=sp.Dummy('intersect')
    common=eliminate([t*g for g in gens]+[(1-t)*f],(t,),xs)
    out=[]
    for h in common:
        q,r=sp.div(h,f,*xs,domain=sp.QQ)
        assert r==0
        out.append(q)
    return out


def monomial_core(gens,xs):
    if not gens:return []
    ts=tuple(sp.Dummy(f't{i}') for i in range(len(xs)))
    ss=tuple(sp.Dummy(f's{i}') for i in range(len(xs)))
    subs={x:t*x for x,t in zip(xs,ts)}
    H=[g.subs(subs,simultaneous=True) for g in gens]+[t*s-1 for t,s in zip(ts,ss)]
    core=eliminate(H,ts+ss,xs)
    monoms=[]
    for p in core:
        terms=sp.Poly(p,*xs,domain=sp.QQ).terms()
        assert len(terms)==1,(gens,core)
        monoms.append(terms[0][0])
    return monoms


def redundant_ideal(gs,e,N,mode,u,v):
    k=len(gs); lift=mode=='homogeneous'; xs=sp.symbols('x:'+str(k+lift))
    gs_bin=[mono(xs,x)-mono(xs,y) for x,y in moves(gs,e,N,mode)]
    if lift:
        L=max(sum(u),sum(v)); u=u+(L-sum(u),);v=v+(L-sum(v),)
    f=mono(xs,u)-mono(xs,v)
    J=colon(gs_bin,f,xs)
    if lift: J=eliminate(J,(xs[-1],),xs[:-1])
    return monomial_core(J,xs[:k])


@lru_cache(None)
def fiber(gs,e,n,t):
    k=len(gs);g=gs[0][0]
    if k==1:return ((n//g,),) if n%g==0 and (n//g*gs[0][1])%e==t else ()
    return tuple((a,)+z for a in range(n//g+1) for z in fiber(gs[1:],e,n-a*g,(t-a*gs[0][1])%e))


def reached(fs,x,y,N,mode):
    if mode=='homogeneous': fs=[z for z in fs if sum(z)<=max(sum(x),sum(y))]
    if mode=='equal':fs=[z for z in fs if sum(z)==sum(x)]
    todo=[x]; seen={x}
    for a in todo:
        if a==y:return True
        for b in fs:
            if b not in seen and dist(a,b)<=N and (mode!='monotone' or sum(a)<=sum(b)):
                seen.add(b);todo.append(b)
    return False


def adjacent_bad_direct(fs,x,y,j):
    l,r=sum(x),sum(y)
    return any(l<sum(z)<r for z in fs) or any(sum(a)==l and sum(b)==r and dist(a,b)<j for a in fs for b in fs)


def adjacent_bad_linear(gs,e,u,v,c,j,short):
    # Evaluate the finite union of linear systems with c fixed, independently of
    # any path or distance calculation in the full fiber.
    G=grade(gs,add(u,c),e); l=sum(u)+sum(c); D=sum(v)-sum(u)
    for t in range(1,D):
        if any(sum(z)==l+t for z in fiber(gs,e,*G)):return True
    for p,q in short:
        if sum(q)-sum(p)!=D:continue
        gp=grade(gs,p,e); w=(G[0]-gp[0],(G[1]-gp[1])%e)
        if w[0]>=0 and any(sum(z)==l-sum(p) for z in fiber(gs,e,*w)):return True
    return False


def verify(gs,e):
    k=len(gs); count=adj=globalchecks=0
    for mode in ('ordinary','equal','homogeneous'):
        candidates=[]
        for u,v in moves(gs,e,5,'equal' if mode=='equal' else 'ordinary'):
            j=dist(u,v)
            if j>=2:candidates.append((j,u,v))
        # Check all small disjoint bases up to a deterministic cap, including
        # some deliberately already-redundant endpoints by using N=j as well.
        for j,u,v in candidates[:12]:
            for N in (j-1,j):
                monoms=redundant_ideal(gs,e,N,mode,u,v)
                for c in product(range(3),repeat=k):
                    x,y=add(u,c),add(v,c);fs=fiber(gs,e,*grade(gs,x,e))
                    pred=any(all(a<=b for a,b in zip(m,c)) for m in monoms)
                    want=reached(fs,x,y,N,mode)
                    assert pred==want,(gs,e,mode,u,v,c,N,monoms)
                    count+=1
    for u,v in moves(gs,e,6,'ordinary'):
        if sum(u)==sum(v):continue
        if sum(u)>sum(v):u,v=v,u
        j=dist(u,v); short=[]
        for p,q in moves(gs,e,j-1,'ordinary'):
            if sum(p)>sum(q):p,q=q,p
            if sum(p)!=sum(q):short.append((p,q))
        for c in product(range(3),repeat=k):
            x,y=add(u,c),add(v,c);fs=fiber(gs,e,*grade(gs,x,e))
            assert adjacent_bad_linear(gs,e,u,v,c,j,short)==adjacent_bad_direct(fs,x,y,j),(gs,e,u,v,c)
            adj+=1
    for n in range(1,70 if e==1 else 36):
      for t in range(e):
        fs=fiber(gs,e,n,t)
        if not fs:continue
        ls=sorted(set(map(sum,fs)))
        upper=max((dist(x,y) for x in fs for y in fs),default=0)
        direct=next(N for N in range(upper+1) if all(reached(fs,x,y,N,'monotone') for x in fs for y in fs if sum(x)<=sum(y)))
        eq=next(N for N in range(upper+1) if all(reached(fs,x,y,N,'equal') for x in fs for y in fs if sum(x)==sum(y)))
        bridge=max((min(dist(x,y) for x in fs for y in fs if sum(x)==l and sum(y)==r) for l,r in zip(ls,ls[1:])),default=0)
        assert direct==max(eq,bridge),(gs,e,n,t,direct,eq,bridge)
        globalchecks+=1
    return count,adj,globalchecks

if __name__=='__main__':
    totals=[0,0,0]
    for gs,e in [(((2,0),(3,0)),1),(((3,0),(4,0),(5,0)),1),(((4,0),(6,0),(9,0)),1),(((3,0),(5,0),(7,0)),1),(((2,0),(2,1),(3,0)),2)]:
        cs=verify(gs,e);totals=[a+b for a,b in zip(totals,cs)]
        print(gs,e,cs,flush=True)
    print('Totals: ideal membership, adjacent badness, full monotone threshold:',totals)
