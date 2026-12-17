"""Generate small actual lattice lifts of a parity grid with corner switches.
MILP only finds integer witnesses; all geometry/area/switch identities are
checked exactly after rounding and before accepting each witness.
"""
from collections import defaultdict
from itertools import product, combinations
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def neg(a):return (-a[0],-a[1])
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def dot2(a,b):return 2*a[0]*b[0]+2*a[1]*b[1]+a[0]*b[1]+a[1]*b[0]
DIR=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
SUP=((0,1,-1),(1,0,1),(1,1,1),(0,1,1),(1,0,-1),(1,1,-1))

def parity_tiles(X,Y,p,c,split0=False,split1=False):
    q=X+Y-c; tiles=[]
    for i in range(X):
        for j in range(Y):
            v=((i,j),(i+1,j),(i+1,j+1),(i,j+1)); s=i+j
            if s==p-1:tiles.append((v[1],v[2],v[3]))
            elif s==q-1:tiles.append((v[0],v[1],v[3]))
            elif p<=s and s+2<=q:
                if (split0 and i==j==0) or (split1 and i==X-1 and j==Y-1):
                    tiles.extend(((v[0],v[1],v[3]),(v[1],v[2],v[3])))
                else:tiles.append(v)
    return tiles

class UF:
    def __init__(self,n):self.a=list(range(n))
    def find(self,i):
        while self.a[i]!=i:self.a[i]=self.a[self.a[i]];i=self.a[i]
        return i
    def join(self,i,j):self.a[self.find(i)]=self.find(j)

def setup(X,Y,p,c,split0=False,split1=False):
    tiles=parity_tiles(X,Y,p,c,split0,split1); q=X+Y-c
    at=defaultdict(list); onedge=defaultdict(list); ac={}; missing={}
    for i,vs in enumerate(tiles):
        for j,v in enumerate(vs):
            prev=vs[j-1]; nxt=vs[(j+1)%len(vs)]; key=(i,j)
            at[v].append(key);onedge[frozenset((v,nxt))].append(key)
            ac[key]=dot2(sub(prev,v),sub(nxt,v))>0
            if ac[key]:missing[key]=add(sub(v,prev),sub(nxt,v));assert missing[key] in DIR
    switchable=[]; fixed=[]
    for v,ks in at.items():
        bd= (v[0] in (0,X) or v[1] in (0,Y) or sum(v) in (p,q))
        acute=[k for k in ks if ac[k]]
        if not bd:
            if len(ks)==4:assert len(acute)==2;fixed.extend(acute)
            else:assert len(ks)==3 and not acute
            continue
        # Directed boundary sides meeting v (use odd edges; omitted side
        # at a 60-degree corner is reconstructed by the acute slot).
        bdirs=[]
        for e,ee in onedge.items():
            if len(ee)==1 and v in e:
                i,j=ee[0];bdirs.append(sub(tiles[i][(j+1)%len(tiles[i])],tiles[i][j]))
        assert len(bdirs)==2
        same=bdirs[0]==bdirs[1]
        if same:
            if len(ks)==3:
                cand=[k for k in acute if missing[k]==bdirs[0]];assert len(cand)==1;fixed+=cand
            else:assert len(ks)==2 and len(acute)==1
        elif len(ks)==1:
            if acute:fixed+=acute
        else:
            assert len(ks)==2 and len(acute)==2 and all(missing[k] in bdirs for k in acute)
            switchable.append((v,tuple(sorted(acute))))
    return tiles,at,onedge,ac,missing,fixed,sorted(switchable)

def lift(data,bits,n,seed):
    tiles,at,onedge,ac,missing,fixed,switchable=data
    expanded=set(fixed)|{ks[b] for (v,ks),b in zip(switchable,bits)}
    # Each labelled tile corner has incoming and outgoing endpoints.
    idx={k:i for i,k in enumerate((i,j,t) for i,vs in enumerate(tiles) for j in range(len(vs)) for t in (0,1))}
    uf=UF(len(idx))
    for i,vs in enumerate(tiles):
        for j in range(len(vs)):
            if (i,j) not in expanded:uf.join(idx[i,j,0],idx[i,j,1])
    for e,ks in onedge.items():
        if len(ks)==2:
            (i,j),(k,l)=ks;jn=(j+1)%len(tiles[i]);ln=(l+1)%len(tiles[k]);assert tiles[i][j]==tiles[k][ln] and tiles[i][jn]==tiles[k][l]
            uf.join(idx[i,j,1],idx[k,ln,0]);uf.join(idx[i,jn,0],idx[k,l,1])
    root={r:i for i,r in enumerate(sorted(set(uf.find(i) for i in range(len(idx)))))}
    vi=lambda i,j,t:root[uf.find(idx[i,j,t])]
    nv=len(root); ed=defaultdict(list)
    for i,vs in enumerate(tiles):
        for j,v in enumerate(vs):
            jn=(j+1)%len(vs)
            a,b=vi(i,j,1),vi(i,jn,0);d=sub(vs[jn],v);ed[tuple(sorted((a,b)))].append((a,b,d,1,(i,j)))
            if (i,j) in expanded:
                a,b=vi(i,j,0),vi(i,j,1);d=missing[i,j];assert a!=b;ed[tuple(sorted((a,b)))].append((a,b,d,0,(i,j)))
    es=list(ed.values()); ne=len(es);N=2*nv+ne
    rows=[]; rhs=[]
    def eq(items,value):rows.append(items);rhs.append(value)
    lo=np.full(N,-n,dtype=float);hi=np.full(N,n,dtype=float)
    for k,ee in enumerate(es):
        a,b,d,odd,key=ee[0]
        assert len(ee) in (1,2)
        if len(ee)==2:
            aa,bb,dd,oo,_=ee[1];assert (aa,bb,dd,oo)==(b,a,neg(d),odd)
        lo[2*nv+k]=0 if odd else 1;hi[2*nv+k]=n
        for t in range(2):eq({2*b+t:1,2*a+t:-1,2*nv+k:-2*d[t]},odd*d[t])
        if len(ee)==1:
            x,y,s=SUP[DIR.index(d)]
            for v in (a,b):eq({2*v:x,2*v+1:y},s*n)
    C=lil_matrix((len(rows)+nv,N),dtype=float)
    for i,row in enumerate(rows):
        for j,v in row.items():C[i,j]=v
    for i in range(nv):C[len(rows)+i,2*i]=1;C[len(rows)+i,2*i+1]=1
    lb=np.array(rhs+[-n]*nv);ub=np.array(rhs+[n]*nv)
    rng=np.random.default_rng(seed); obj=np.zeros(N);obj[2*nv:]=rng.integers(-10,11,ne)
    sol=milp(obj,integrality=np.ones(N),bounds=Bounds(lo,hi),constraints=LinearConstraint(C.tocsr(),lb,ub),options={'time_limit':5})
    if sol.x is None:return None
    z=tuple(map(int,np.rint(sol.x)));assert all(sum(z[j]*v for j,v in row.items())==v for row,v in zip(rows,rhs))
    xy=[(z[2*i],z[2*i+1]) for i in range(nv)];assert all(max(abs(x),abs(y),abs(x+y))<=n for x,y in xy)
    polys=[]; shapes=[]; mass=[]; lengths={}
    for i,vs in enumerate(tiles):
        poly=[]
        for j,v in enumerate(vs):
            a,b=xy[vi(i,j,0)],xy[vi(i,j,1)]
            poly.append(a)
            if (i,j) in expanded:
                poly.append(b);dv=sub(b,a);d=missing[i,j];l=dv[0]//d[0] if d[0] else dv[1]//d[1];assert l>0 and l%2==0 and dv==(l*d[0],l*d[1]);lengths[i,j]=l
        K=sum(det(a,b) for a,b in zip(poly,poly[1:]+poly[:1]));assert K>0
        xs=[a[0] for a in poly];ys=[a[1] for a in poly];ss=[sum(a) for a in poly]
        x=max(xs)-min(xs);y=max(ys)-min(ys);p=min(ss)-min(xs)-min(ys);c=max(xs)+max(ys)-max(ss)
        assert K==2*x*y-c*c-p*p and K%4==(1 if len(vs)==3 else 2)
        polys.append(poly);shapes.append((x,y,c,p));mass.append(K)
    assert sum(mass)==6*n*n
    return shapes,mass,lengths

def polar(a,b):
    x,y,c,p=a;X,Y,C,P=b
    return x*Y+y*X-c*C-p*P

if __name__=='__main__':
    ncases=npairs=nswitch=0
    for X,Y,p,c,s0,s1,n in [(4,4,1,1,False,False,25),(4,6,2,2,False,False,30),(4,4,0,0,True,False,30),(4,6,0,2,True,False,30)]:
        data=setup(X,Y,p,c,s0,s1);switchable=data[-1];lifts=[]
        for bits in product((0,1),repeat=len(switchable)):
            for m in (n,n+2):
                sol=lift(data,bits,m,0)
                if sol is not None:lifts.append((bits,m,sol));ncases+=1
        for (u,n0,(a,ma,la)),(v,n1,(b,mb,lb)) in combinations(lifts,2):
            gap=0
            for k,(_,ks) in enumerate(switchable):
                if u[k]!=v[k]:gap+=la[ks[u[k]]]*lb[ks[v[k]]]
            lhs=sum(polar(x,y) for x,y in zip(a,b));assert lhs==6*n0*n1-gap,(X,Y,p,c,u,v,lhs,6*n0*n1,gap)
            assert all(polar(x,y)>0 and polar(x,y)**2>=kx*ky for x,y,kx,ky in zip(a,b,ma,mb))
            npairs+=1;nswitch+=bool(gap)
        print('box',X,Y,p,c,s0,s1,'switchable',len(switchable),'lifts',len(lifts))
    print('PASS actual lifts',ncases,'pairs',npairs,'with switch',nswitch)
