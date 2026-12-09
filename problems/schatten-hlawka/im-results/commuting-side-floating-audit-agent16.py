#!/usr/bin/env python3
"""Floating-point corroboration for the commuting-density trace bound.
Requires NumPy. This is not a proof; fixed seed makes samples reproducible.
"""
import numpy as np

def unitary(n, rng):
    z=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
    q,r=np.linalg.qr(z); d=np.diag(r); phase=np.ones_like(d)
    nz=np.abs(d)>0; phase[nz]=d[nz]/np.abs(d[nz])
    return q@np.diag(phase.conj())

def trace_norm(a):
    return float(np.linalg.svd(a,compute_uv=False).sum())

def bures_squared(h,d):
    vals,vecs=np.linalg.eigh(d)
    dh=(vecs*np.sqrt(np.maximum(vals,0)))@vecs.conj().T
    x=dh@h@dh; lam=np.linalg.eigvalsh((x+x.conj().T)/2)
    return float(np.trace(h).real+np.trace(d).real-2*np.sqrt(np.maximum(lam,0)).sum())

def one_case(rows,cols,family,rng):
    n,rank=max(rows,cols),min(rows,cols)
    weights=rng.lognormal(0,2,size=(family,rank))
    weights[rng.random((family,rank))<0.2]=0
    if not np.any(weights): weights[0,0]=1
    frames=[]
    for _ in range(family):
        if rows>cols:
            v=np.zeros((n,n),complex); v[:rank,:rank]=unitary(rank,rng)
            if n>rank: v[rank:,rank:]=unitary(n-rank,rng)
        else: v=unitary(n,rng)
        frames.append(v)
    mats=[]
    for i in range(family):
        pad=np.diag(np.r_[weights[i],np.zeros(n-rank)])@frames[i].conj().T
        mats.append(pad[:rows,:cols])
    nd=sum(trace_norm(a) for a in mats)-trace_norm(sum(mats))
    E=sum(trace_norm(mats[i])+trace_norm(mats[j])-trace_norm(mats[i]+mats[j])
          for i in range(family) for j in range(i+1,family))
    d=weights.sum(axis=0); active=d>0; d=d[active]; b=weights[:,active]
    cols_v=[v[:,:rank][:,active] for v in frames]; p=b/d
    c=[sum(p[i,l]*cols_v[i][:,l] for i in range(family)) for l in range(len(d))]
    C=np.column_stack([np.sqrt(d[l])*c[l] for l in range(len(d))])
    H=C.conj().T@C; D=np.diag(d); denom=d[:,None]+d[None,:]; diff=H-D
    Q=float(np.sum(np.abs(diff[denom>0])**2/denom[denom>0]))
    V=sum(b[i,l]*b[j,l]/d[l]*np.linalg.norm(cols_v[i][:,l]-cols_v[j][:,l])**2
          for l in range(len(d)) for i in range(family) for j in range(i+1,family))
    b2=bures_squared(H,D); tol=2e-7*max(1,nd,E,Q,V,b2)
    assert nd<=5*E+tol and V<=2*E+tol and Q<=4*E+tol and b2<=2*Q+tol
    assert abs(nd-(V+b2)/2)<=5*tol
    return (nd/(5*E) if E>tol else 0,V/(2*E) if E>tol else 0,
            Q/(4*E) if E>tol else 0,b2/(2*Q) if Q>tol else 0)

def random_density(n,rng):
    rank=int(rng.integers(1,n+1))
    x=rng.normal(size=(n,rank))+1j*rng.normal(size=(n,rank))
    h=x@x.conj().T
    return h/np.trace(h).real

def general_bures(a,b):
    vals,vecs=np.linalg.eigh(a); ah=(vecs*np.sqrt(np.maximum(vals,0)))@vecs.conj().T
    x=ah@b@ah; lam=np.linalg.eigvalsh((x+x.conj().T)/2)
    return float(np.trace(a).real+np.trace(b).real-2*np.sqrt(np.maximum(lam,0)).sum())

def comparison_lipschitz(rng):
    maxn=maxe=0
    for _ in range(500):
        n,m=int(rng.integers(2,6)),3; weights=rng.lognormal(size=m)
        rho=[random_density(n,rng) for _ in range(m)]; sigma=[]
        for _i in range(m):
            d=rng.exponential(size=n); d[rng.random(n)<0.2]=0
            if d.sum()==0: d[0]=1
            d/=d.sum(); sigma.append(np.diag(d))
        w=[unitary(n,rng) for _ in range(m)]
        original=[weights[i]*rho[i]@w[i] for i in range(m)]
        comparison=[weights[i]*sigma[i]@w[i] for i in range(m)]
        def deficits(xs):
            nd=sum(trace_norm(a) for a in xs)-trace_norm(sum(xs))
            e=sum(trace_norm(xs[i])+trace_norm(xs[j])-trace_norm(xs[i]+xs[j])
                  for i in range(m) for j in range(i+1,m))
            return nd,e
        n0,e0=deficits(original); n1,e1=deficits(comparison)
        q=sum(weights[i]*general_bures(rho[i],sigma[i]) for i in range(m))
        if q>1e-14:
            maxn=max(maxn,abs(np.sqrt(max(n0,0))-np.sqrt(max(n1,0)))/np.sqrt(2*q))
            maxe=max(maxe,abs(np.sqrt(max(e0,0))-np.sqrt(max(e1,0)))/np.sqrt(2*(m-1)*q))
        assert np.sqrt(max(n0,0))<=np.sqrt(5*max(e0,0))+(2*np.sqrt(5)+np.sqrt(2))*np.sqrt(max(q,0))+1e-6
    return maxn,maxe

def main():
    rng=np.random.default_rng(20261130); maxima=np.zeros(4)
    shapes=[(n,n) for n in range(2,7)]+[(2,5),(5,2),(3,6),(6,3),(4,7),(7,4)]
    for _ in range(1000):
        rows,cols=shapes[int(rng.integers(len(shapes)))]
        family=int(rng.integers(2,6))
        maxima=np.maximum(maxima,one_case(rows,cols,family,rng))
    print("PASS: 1,000 rank-deficient square/rectangular families.")
    print("max ratios n/5E,V/2E,Q/4E,Bures^2/(2Q):",*[f"{x:.6f}" for x in maxima])
    nl,el=comparison_lipschitz(rng)
    print("PASS: 500 arbitrary-versus-commuting comparison triples.")
    print(f"max normalized Lipschitz ratios n,E: {nl:.6f}, {el:.6f}")

if __name__=="__main__": main()
