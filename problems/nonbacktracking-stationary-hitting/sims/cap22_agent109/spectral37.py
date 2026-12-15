"""Root-coupled full-local spectral moments for separated degree profiles."""
from fractions import Fraction as F
from functools import lru_cache
from cap22_profiles109 import up,down
from local_bound109 import Local

@lru_cache(None)
def gap(D,flags,k,dc,refine):
    m=len(D);n=m+bool(k);w=[max(1,d) for d in dc];rho=None
    def row(i):
        others=[j for j in range(m) if i!=j];known=[]
        if refine is not None:
            v,neigh=refine
            if i==v:known=[j for j in others if j not in neigh];others=[]
            else:
                known=[v] if i not in neigh else [];others=[j for j in others if j!=v]
        return (8-D[i])*w[i]+sum(w[j] for j in known)+sum(sorted((w[j] for j in others),reverse=True)[:dc[i]-len(known)])
    for _ in range(12):
        v=[row(i) for i in range(m)];r=max(F(v[i],w[i]) for i in range(m));rho=r if rho is None else min(rho,r);w=[max(1,x) for x in v]
    ell=9-rho
    if ell<=0:return None
    if not k:return down(ell)
    a=F(n*k,m);V=F(n,m)*(k-F(k*k,m));u=F(n)
    muv=(sum(D[i] for i in range(m) if flags[i])-k*(k-1)-F(2*k*k,m)+F(k**3,m*m))/(k-F(k*k,m))
    muv=max(ell,min(u,muv));assert ell<=u
    def ok(z):
        if z>=min(a,ell):return False
        bound=V/(ell-z) if ell==u else V*((u-muv)/(ell-z)+(muv-ell)/(u-z))/(u-ell)
        return a-z>bound
    if not ok(F(0)):return None
    l=F(0);h=min(a,ell)
    for _ in range(18):
        z=(l+h)/2
        if ok(z):l=z
        else:h=z
    return down(l) if l>0 else None

@lru_cache(None)
def resistance(d,e,adj,lam):
    if lam is None or lam<=0:return F(1) if adj else F(100)
    mu=F(d+e+2*adj,2);V=F((d+adj)**2+(e+adj)**2+d+e-2*adj,2)-mu*mu
    if lam>=mu:return up(2/lam)
    h=mu+V/(mu-lam)
    return up(2*(1/h-(mu-h)/(h*h)+(V+(mu-h)**2)/(h*h*lam)))

@lru_cache(None)
def local_gap(L):return gap(L.ordinary,L.flags,L.k,L.dc,L.refine)

class SpectralLocal(Local):
    def upper(self,i,j):
        return min(super().upper(i,j),resistance(self.D[i],self.D[j],1,local_gap(self)),F(1))

@lru_cache(None)
def shore_gap(S):return gap(tuple(8-b for b in S.bs),S.flags,S.t,S.dc,S.refine)

@lru_cache(None)
def shore_upper(S,i,j,edge=True):
    lam=shore_gap(S)
    if lam is None or lam<=0:return F(1) if edge else F(100)
    di,dj=S.D[i]-S.b[i],S.D[j]-S.b[j]
    if edge:adj=(1,)
    elif j==S.m:adj=(S.flags[i],)
    elif S.refine is not None and S.v in (i,j):adj=(int((j if i==S.v else i) in S.neigh),)
    else:adj=(0,1)
    return min(F(1) if edge else F(100),max(resistance(di,dj,a,lam) for a in adj))

@lru_cache(None)
def moment_energy(S,x):
    """Certified full-local inverse quadratic bound for arbitrary balanced x."""
    lam=shore_gap(S)
    if lam is None or lam<=0:return None
    assert sum(x)==0
    norm=sum(v*v for v in x)
    if norm==0:return F(0)
    n=S.s;m=S.m;degrees=tuple(d-b for d,b in zip(S.D,S.b));rows=[];q=F(0)
    for i in range(n):
        if i==m:
            known=tuple(j for j in range(m) if S.flags[j]);pool=()
        else:
            known=();pool=tuple(j for j in range(m) if j!=i)
            if S.refine is not None:
                if i==S.v:known=tuple(S.neigh);pool=()
                else:known=(S.v,) if i in S.neigh else ();pool=tuple(j for j in pool if j!=S.v)
            if S.flags[i]:known+=(m,)
        d=degrees[i]-len(known);assert 0<=d<=len(pool)
        fixed=sum(x[j] for j in known);values=sorted(x[j] for j in pool)
        low=fixed+sum(values[:d]);high=fixed+sum(values[-d:] if d else [])
        rows.append((degrees[i]*x[i]-high,degrees[i]*x[i]-low))
        q+=sum((x[i]-x[j])**2 for j in known)+sum(sorted((x[i]-x[j])**2 for j in pool)[:d])
    q=max(q/2,lam*norm)
    hs=tuple(F(i) for i in range(3,14))+(q/norm,)
    ans=norm/lam
    for h in hs:
        q2=sum(max((a-h*v)**2,(b-h*v)**2) for (a,b),v in zip(rows,x))
        ans=min(ans,2*norm/h-q/(h*h)+q2/(h*h*lam))
    return up(ans)

@lru_cache(None)
def cross_energy(S,i):
    h=tuple(F(int(j==i))-F(b,S.K) for j,b in enumerate(S.b));z=moment_energy(S,h)
    return min(S.Ehi[i],z) if z is not None else S.Ehi[i]
