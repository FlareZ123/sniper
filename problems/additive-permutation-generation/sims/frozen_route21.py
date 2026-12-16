"""Exact diagnostics for linked reversible defect switches with one frozen hole.
Depends on routed_orbits21.py in this directory (Agent21 previous certificate).
"""
from itertools import product, combinations
import random
from routed_orbits21 import PORTS, route_mask, flat, complete, port_mask, pair, query, canonical, all_perfect, holes

ACTIVE=(1,2,3,4,5)
FROZEN_PORTS=tuple(i for i,e in enumerate(PORTS) if 0 not in e)


def graph_certificate():
    edges=[PORTS[i] for i in FROZEN_PORTS]
    bases=[sum(1<<j for j,(u,v) in enumerate(edges) if ((s>>(u-1))^(s>>(v-1)))&1) for s in range(1,31)]
    cert={}
    for mask in range(256):
        if mask!=255 and not any(mask&b==b for b in bases):continue
        mm=sum(1<<i for j,i in enumerate(FROZEN_PORTS) if mask>>j&1)
        rt=route_mask(mm);assert rt is not None
        cert[mask]=[FROZEN_PORTS.index(rt[i]) if i in rt else 8 for i in FROZEN_PORTS]
    print(f'frozen mask certificate: {len(cert)}/256 allowed masks, PASS',flush=True)
    return cert


def primitive(labels):
    # Forbid every nonconstant signed relation. Meet-in-the-middle exact,
    # used only for modest-size diagnostic examples.
    a=list(labels);k=len(a)//2
    left={}
    for p in product((-1,0,1),repeat=k):
        s=sum(c*x for c,x in zip(p,a[:k]));flag=p[0] if all(c==p[0] for c in p) else 2
        left.setdefault(s,set()).add(flag)
    for q in product((-1,0,1),repeat=len(a)-k):
        s=-sum(c*x for c,x in zip(q,a[k:]));flag=q[0] if all(c==q[0] for c in q) else 2
        if s in left and (flag==2 or any(u!=flag for u in left[s])):return False
    return True


def initial_ok(P,V):
    # At time zero only the separate constant relations on P and V are allowed.
    a=[x for _,x in P];k=len(a)//2
    targets={-sum(c*x for c,x in zip(q,V)) for q in product((-1,0,1),repeat=3) if len(set(q))>1}
    sums={sum(c*x for c,x in zip(p,a[:k])) for p in product((-1,0,1),repeat=k)}
    for q in product((-1,0,1),repeat=len(a)-k):
        s=sum(c*x for c,x in zip(q,a[k:]))
        if any(t-s in sums for t in targets):return False
    return True


def active_mask(hs,r,frozen):
    mask=port_mask(hs,r)
    if frozen is not None:
        f=flat(hs).index(frozen)
        mask &= sum(1<<j for j,e in enumerate(PORTS) if f not in e)
    return mask


def router(hs,r,frozen):
    mask=active_mask(hs,r,frozen)
    if complete(hs):return {j:j for j in range(12) if mask>>j&1}
    rt=route_mask(mask);assert rt is not None
    return rt


def initial_port(U,V,hs,r,frozen):
    mask=active_mask(hs,r,frozen)
    for j in range(12):
        if not(mask>>j&1):continue
        (a,x),(b,y)=pair(hs,j)
        if (x==U[a])!=(y==U[b]):return j
    raise AssertionError('no active cross port')


def pivot(J,hs,p,r,frozen,idx):
    assert active_mask(hs,r,frozen)>>p&1
    (a,x),(b,y)=pair(hs,p);c,z=query(hs,p)
    W=idx[c][z];assert W in J
    E=list(W);E[a]=x;E[b]=y;E=tuple(E);assert sum(E)==0
    h=[list(A) for A in hs]
    h[a].remove(x);h[a].append(W[a]);h[b].remove(y);h[b].append(W[b])
    h=tuple(tuple(sorted(A)) for A in h)
    if frozen is not None:assert frozen in flat(h)
    nv=flat(h);rev=PORTS.index(tuple(sorted((nv.index((a,W[a])),nv.index((b,W[b]))))))
    assert active_mask(h,r,frozen)>>rev&1
    J.remove(W);J.add(E)
    for i in range(3):del idx[i][W[i]];idx[i][E[i]]=E
    return h,rev,W,E


def index(J):return [{e[i]:e for e in J} for i in range(3)]


def forward(H,J,P,U,V,frozen,F,L):
    # U has already been removed from J, V is fresh. For the first stage
    # P consists of all U coordinates; later U contributes only its two free holes.
    r=(len(H)-1)//2;assert U not in J and V in J
    assert primitive([x for _,x in P]);assert not set(flat(((U[0],),(U[1],),(U[2],))))-P-({frozen} if frozen is not None else set())
    if not initial_ok(P,V):return []
    root_free={(i,U[i]) for i in range(3)}-({frozen} if frozen is not None else set())
    outside=P-root_free
    hs=tuple(tuple(sorted((U[i],V[i]))) for i in range(3));p=initial_port(U,V,hs,r,frozen)
    J=J-{V};idx=index(J);orig=index(H);used=F|{V};ans=[]
    for t in range(1,L+1):
        q=router(hs,r,frozen)[p];c,z=query(hs,q);W=orig[c][z]
        if W in used:break
        hs,p,W0,E=pivot(J,hs,q,r,frozen,idx);assert W0==W;used.add(W)
        current=outside|(set(flat(hs))-({frozen} if frozen is not None else set()))
        if not primitive([x for _,x in current]):break
        assert not complete(hs)
        assert current==set(flat(holes(J,len(H))))
        assert len(J)==len(H)-len(current)//3
        newest=set(pair(hs,p));tag=3-sum(i for i,x in newest)
        fnew=(tag,W[tag]);assert newest=={(i,W[i]) for i in range(3)}-{fnew}
        ans.append((J.copy(),current,W,fnew,used.copy(),hs,p,t))
    return ans


def reverse(J,hs,p,frozen,n):
    r=(n-1)//2;J=J.copy();idx=index(J);steps=0
    while not complete(hs):
        hs,q,W,E=pivot(J,hs,p,r,frozen,idx)
        sig=router(hs,r,frozen);p=next(i for i,j in sig.items() if j==q);steps+=1
    roots=[e for e in product(*hs) if sum(e)==0];assert len(roots)==2
    if frozen is None:return J|set(roots),None,None,steps
    u=next(e for e in roots if e[frozen[0]]==frozen[1]);v=next(e for e in roots if e!=u)
    return J|{v},u,{(i,u[i]) for i in range(3)}-{frozen},steps


def radix_matching(level,rng):
    fine=list(all_perfect(9));H=((0,0,0),)
    for d in range(level):
        H=tuple(tuple(9*a[i]+b[i] for i in range(3)) for a in H for b in rng.choice(fine))
    assert all(sum(e)==0 for e in H)
    assert all(len({e[i] for e in H})==len(H) for i in range(3))
    return H


def run_witness(level,m,rng):
    H=radix_matching(level,rng);n=len(H)
    U=next(e for e in rng.sample(H,min(len(H),100)) if primitive(e));P={(i,U[i]) for i in range(3)}
    J=set(H)-{U};F={U};frozen=None;hist=[]
    for d in range(2,m+1):
        for trial in range(1000):
            V=rng.choice(H)
            if V in F:continue
            paths=forward(H,J,P,U,V,frozen,F,5)
            if paths:break
        else:raise AssertionError(('no witness',n,d))
        J2,P2,U2,f2,F2,hs,p,t=rng.choice(paths)
        hist.append((J.copy(),P.copy(),U,V,frozen,hs,p,t));J,P,U,frozen,F=J2,P2,U2,f2,F2
    # Recover all frozen values from final active holes. Predecessor mark is
    # forced by the U reconstructed in the child inverse.
    mark=None
    for d,(prev,prevP,u,v,f,hs,p,t) in reversed(list(enumerate(hist,2))):
        active=set(flat(hs))-({f} if f is not None else set())
        if f is not None:
            counts=[sum(i==a for i,x in active) for a in range(3)]
            rec=(counts.index(1),-sum(x for i,x in active));assert rec==f
            rec_hs=tuple(tuple(sorted(x for i,x in active|{rec} if i==a)) for a in range(3));assert rec_hs==hs
        if mark is not None:assert set(pair(hs,p))==mark
        J,ru,mark,t0=reverse(J,hs,p,f,n);assert t0==t
        if f is None:assert J==set(H)
        else:assert J==prev and ru==u and set(flat(holes(J,n)))==prevP
    print(f'linked witness n={n}, deficit={m}, route lengths={[h[-1] for h in hist]}, exact reverse PASS',flush=True)


if __name__=='__main__':
    graph_certificate()
    rng=random.Random(2104100314)
    for level,m in [(4,3),(5,3),(5,4)]:
        run_witness(level,m,rng)
