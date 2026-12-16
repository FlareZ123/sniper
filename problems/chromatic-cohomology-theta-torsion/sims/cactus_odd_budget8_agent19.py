#!/usr/bin/env python3
"""Exact 2-local graded module operations for the rooted-cactus budget problem.
No fixed precision: Fraction coefficients with odd denominators are in Z_(2).
Orders are 0 (free) or powers of two.  Action columns are sparse.
"""
from dataclasses import dataclass
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import product, combinations
from functools import lru_cache
try:
    import cactus_odd_budget5_agent19 as budget5
except ImportError:
    import budget5  # local development filename

def val(x):
    n=abs(x.numerator)
    if not n:return 1000000
    assert x.denominator%2
    return (n&-n).bit_length()-1

def div(a,b):
    if b==1:return a
    if b==-1:return -a
    if isinstance(a,int) and isinstance(b,int) and a%b==0:return a//b
    r=Q(a,b) if isinstance(a,int) and isinstance(b,int) else Q(a)/Q(b)
    assert r.denominator%2,(a,b,r)
    return int(r) if r.denominator==1 else r

def norm(x,o):
    if not x:return 0
    if o:
        return (x.numerator*pow(x.denominator,-1,o))%o
    return int(x) if x.denominator==1 else x

def scale(d,c):return {j:v*c for j,v in d.items() if v*c}

def addto(d,e,c=1):
    for j,v in e.items():
        x=d.get(j,0)+c*v
        if x:d[j]=x
        elif j in d:del d[j]

def sparsevec(v,axes):return {j:w for j,x in v.items() if (w:=norm(x,axes[j][1]))}

def apply(A,v,axes=None):
    out={}
    for i,c in v.items():addto(out,dict(A[i]),c)
    return sparsevec(out,axes) if axes is not None else out

@dataclass(frozen=True)
class M:
    axes:tuple
    acts:tuple
    def __len__(self):return len(self.axes)
    def profile(self):return tuple(Counter(self.axes).items())
    def maxord(self):return max((o for _,o in self.axes),default=0)

def make(axes,acts,sort=True):
    axes=tuple(axes);acts=tuple(tuple(tuple(sorted(sparsevec(dict(c),axes).items())) for c in A) for A in acts)
    if not axes:return M((),tuple(() for _ in acts))
    for A in acts:
        for i,col in enumerate(A):
            di,oi=axes[i]
            for j,w in col:
                dj,oj=axes[j]
                assert dj==di+1 and (not oi or (oj and norm(oi*w,oj)==0))
    off=min(d for d,o in axes)
    perm=sorted(range(len(axes)),key=lambda i:(axes[i][0],axes[i][1])) if sort else range(len(axes))
    inv={i:j for j,i in enumerate(perm)}
    return M(tuple((axes[i][0]-off,axes[i][1]) for i in perm),tuple(tuple(tuple(sorted((inv[j],c) for j,c in A[i])) for i in perm) for A in acts))

def from_old(t):
    return make([(d,o) for d,o,_ in t], [[{} if a is None else {a[0]:a[1]} for d,o,a in t]])
STATES={s:from_old(t) for s,t in budget5.STATES.items()}
K4=STATES['K4']; K3=STATES['K3']

def interval(o,l):
    return make([(i,o) for i in range(l)], [[{i+1:1} if i+1<l else {} for i in range(l)]])

def tensor(a,b):
    na,nb=len(a),len(b)
    axes=[(d+e,min(x,y) if x and y else x or y) for d,x in a.axes for e,y in b.axes]
    acts=[]
    for A in a.acts:acts.append([[(j*nb+k,c) for j,c in A[i]] for i in range(na) for k in range(nb)])
    for B in b.acts:acts.append([[(i*nb+j,c) for j,c in B[k]] for i in range(na) for k in range(nb)])
    return make(axes,acts)

def forget(m,keep):return M(m.axes,tuple(m.acts[k] for k in keep))

def poly_relations(m,terms):
    """terms = (coefficient, ((active_action,power),...))"""
    out=[]
    for i in range(len(m)):
        c={}
        for b,powers in terms:
            v={i:b}
            for k,n in powers:
                for _ in range(n):v=apply(m.acts[k],v,m.axes)
                if not v:break
            addto(c,v)
        c=sparsevec(c,m.axes)
        if c:out.append(c)
    return out

def rel_eq(m,a,b):return poly_relations(m,[(1,((a,1),)),(-1,((b,1),))])
def rel_edge(m,a,b):return poly_relations(m,[(1,((a,k),(b,3-k))) for k in range(4)])

def diag_rows(n,columns):
    """DVR row elimination; U old->new, V new->old; implicit column clearing."""
    rows=[{} for _ in range(n)]
    for j,c in enumerate(columns):
        for i,v in c.items():
            if v:rows[i][j]=v
    U=[{i:1} for i in range(n)];V=[{i:1} for i in range(n)];orders=[];chosen=[]
    for k in range(n):
        best=None
        # First unit (or otherwise minimum valuation) in active rows.
        for i in range(k,n):
            for j,v in rows[i].items():
                s=val(v)
                t=(s,abs(v),len(rows[i]),i,j)
                if best is None or t<best:best=t
                if s==0 and abs(v)==1:break
            if best is not None and best[0]==0 and best[1]==1:break
        if best is None:
            orders.extend([0]*(n-k));break
        s,_,_,i,j=best
        rows[i],rows[k]=rows[k],rows[i];U[i],U[k]=U[k],U[i];V[i],V[k]=V[k],V[i]
        piv=1<<s;f=div(piv,rows[k][j]);orders.append(piv);chosen.append(j)
        if f!=1:
            rows[k]=scale(rows[k],f);U[k]=scale(U[k],f);V[k]=scale(V[k],div(1,f))
        for i in range(k+1,n):
            if j in rows[i]:
                f=div(rows[i][j],piv)
                addto(rows[i],rows[k],-f);addto(U[i],U[k],-f);addto(V[k],V[i],f)
                assert j not in rows[i]
    # Exact two-sided diagonal lattice certificate. U and V are inverse.
    UC=[{} for _ in range(n)]
    for i,row in enumerate(U):
        for j,w in row.items():UC[j][i]=w
    for k,v in enumerate(V):assert apply(UC,v)=={k:1}
    chosen_set=set(chosen);pivot_vectors={}
    for j,c in enumerate(columns):
        uc=apply(UC,c)
        for i,w in uc.items():assert orders[i] and val(w)>=val(orders[i])
        if j in chosen_set:pivot_vectors[j]=uc
    for k,j in enumerate(chosen):
        uc=pivot_vectors[j]
        assert uc.get(k,0)==orders[k] and not any(i>k for i in uc)
    return orders,U,V

def quotient(m,rels,keep=None):
    if keep is None:keep=range(len(m.acts))
    if not rels:return forget(m,keep)
    rows=defaultdict(list);cols=defaultdict(list)
    for i,(d,o) in enumerate(m.axes):
        rows[d].append(i)
        if o:cols[d].append({i:o})
    for c in rels:
        if not c:continue
        d=m.axes[next(iter(c))][0]
        assert all(m.axes[i][0]==d for i in c)
        cols[d].append(c)
    newax=[];newV=[];oldU=[{} for _ in m.axes]
    for d,axes in sorted(rows.items()):
        inv={i:j for j,i in enumerate(axes)}
        orders,U,V=diag_rows(len(axes),[{inv[i]:v for i,v in c.items()} for c in cols[d]])
        for k,o in enumerate(orders):
            if o==1:continue
            j=len(newax);newax.append((d,o));newV.append({axes[i]:v for i,v in V[k].items()})
            for i,v in U[k].items():oldU[axes[i]][j]=v
    newact=[]
    for a in keep:
        A=m.acts[a]; ac=[]
        for v in newV:
            ac.append(apply(oldU,apply(A,v,m.axes),newax))
        newact.append(ac)
    return make(newax,newact)

@lru_cache(None)
def fusion(a,b):
    m=tensor(a,b)
    return quotient(m,rel_eq(m,0,1),[0])

@lru_cache(None)
def edge(a):
    m=tensor(K4,a)
    return quotient(m,rel_edge(m,0,1),[0])

@lru_cache(None)
def cycle(children,odd):
    # children are the modules at nonroot vertices. All actions retained
    # until closure (small residual cycles only). Interleaved edge quotients
    # prevent the full product from growing unnecessarily.
    m=K4
    for a in children:
        m=tensor(m,a);n=len(m.acts)
        m=quotient(m,rel_edge(m,n-2,n-1))
    n=len(m.acts)
    m=quotient(m,rel_edge(m,n-1,0))
    if odd:
        assert n%2==1
        # kernel of a bare odd cycle: x_0^3 times product of G_2 for
        # consecutive two-edge paths (0,1,2),(2,3,4),... .
        terms=[(1,((0,3),))]
        for j in range(0,n-1,2):
            terms=[(c,pp+((j,a),(j+1,b),(j+2,2-a-b))) for c,pp in terms for a in range(3) for b in range(3-a)]
        m=quotient(m,poly_relations(m,terms))
    return forget(m,[0])

def split_support(m):
    if not len(m):return []
    assert len(m.acts)==1
    par=list(range(len(m)))
    def root(i):
        while par[i]!=i:par[i]=par[par[i]];i=par[i]
        return i
    for i,c in enumerate(m.acts[0]):
        for j,v in c:par[root(j)]=root(i)
    groups=defaultdict(list)
    for i in range(len(m)):groups[root(i)].append(i)
    out=[]
    for g in groups.values():
        inv={i:j for j,i in enumerate(g)}
        out.append(make([m.axes[i] for i in g], [[{inv[j]:c for j,c in m.acts[0][i]} for i in g]]))
    return out

def powers(m):
    A=m.acts[0];ans=[[{i:1} for i in range(len(m))]]
    for k in range(1,5):ans.append([apply(A,v,m.axes) for v in ans[-1]])
    assert all(not x for x in ans[4]),m
    return ans

def direct_chain(m):
    if not len(m) or len(m)>4:return None
    if tuple(d for d,o in m.axes)!=tuple(range(len(m))):return None
    o=m.axes[0][1]
    if any(p!=o for d,p in m.axes):return None
    if all(len(c)==1 and c[0][0]==i+1 and val(c[0][1])==0 for i,c in enumerate(m.acts[0][:-1])) and not m.acts[0][-1]:
        return interval(o,len(m))
    return None

def coord_split(m):
    P=powers(m);by=defaultdict(list)
    for i,(d,o) in enumerate(m.axes):by[d].append(i)
    for l in range(4,0,-1):
        for i,(s,o) in enumerate(m.axes):
            if P[l][i]:continue
            for j,c in P[l-1][i].items():
                if m.axes[j]!=(s+l-1,o) or val(c)!=0:continue
                if any(norm(P[l][k].get(j,0),o) for k in by[s-1]):continue
                return interval(o,l),quotient(m,[P[k][i] for k in range(l)])
    return None

@lru_cache(None)
def decomp(m):
    if not len(m):return ()
    comps=split_support(m)
    if len(comps)>1:return tuple(s for c in comps for s in decomp(c))
    c=direct_chain(m)
    if c is not None:return (c,)
    t=coord_split(m)
    if t is None:return (m,)
    a,b=t
    assert Counter(o for d,o in m.axes)==Counter(o for d,o in a.axes)+Counter(o for d,o in b.axes)
    return (a,)+decomp(b)


class Search:
    def __init__(self):
        self.mods=[];self.cost=[];self.index={};self.byco=defaultdict(list);self.count=Counter()
        for n,b in [('K1',1),('K3',1),('K2',2),('X1',3),('X3',3),('Y3',4),('L',4)]:
            self.insert(STATES[n],b)
    def insert(self,m,b):
        assert m.maxord()<=2
        if m==K4 or all(o for d,o in m.axes):return False
        powers(m)
        if m in self.index:return False
        j=len(self.mods);self.mods.append(m);self.cost.append(b);self.index[m]=j;self.byco[b].append(j)
        return True
    def process(self,m,b,kind):
        self.count[(b,kind)]+=1
        assert m.maxord()<=2,(b,kind,m)
        powers(m)
        for s in decomp(m):
            if self.insert(s,b):
                E=edge(s);assert E.maxord()<=2
                for t in decomp(E):self.insert(t,b)
    def comps(self,total,n):
        if n==0:
            if total==0:yield ()
            return
        for co in range(1,total-n+2):
            for j in self.byco[co]:
                for rest in self.comps(total-co,n-1):yield (j,)+rest
    def run(self):
        expected={5:(6,18,23),6:(37,32,51),7:(76,295,291)}
        for b in range(5,8):
            for a,z in self.comps(b,2):
                if a>z or max(self.cost[a],self.cost[z])<3:continue
                self.process(fusion(self.mods[a],self.mods[z]),b,'fusion')
            for n in range(2,b+1):
                odd=(n+1)%2
                if n+odd>b:continue
                for cs in self.comps(b-odd,n):
                    if cs>cs[::-1] or max(self.cost[j] for j in cs)<3:continue
                    self.process(cycle(tuple(self.mods[j] for j in cs),odd),b,'cycle')
            got=(self.count[b,'fusion'],self.count[b,'cycle'],len(self.mods))
            print('budget',b,'fusion,cycle,representatives',got,flush=True)
            assert got==expected[b],(b,got,expected[b])

def witness():
    # t,p,s form the triangle; s,a,b,c form the square.
    # K3 caps on t,p,a,b; X3 seed at c; s unrestricted.
    names=('K3','K3','K4','K3','K3','X3')
    edges=((0,1),(1,2),(0,2),(2,3),(3,4),(4,5),(2,5))
    # The saturated triangle relation vanishes because x_t^3=0.
    p=budget5.local(names,tuple(range(6)),edges,0)
    h=Counter(p)
    print('independent integral core Smith',sorted(h.items()),flush=True)
    assert [z for z in p if z[1]%4==0]==[(7,4)]
    # Verify a second direct local route with exact retained actions.
    S=cycle((K3,K3,STATES['X3']),0)
    T=cycle((K3,S),1)
    Z=fusion(T,K3)
    assert Counter(o for d,o in Z.axes if o)==Counter(s&-s for d,s in p if s%2==0)
    print('ordinary minimum 8; pure 4-scaled decorated upper bound 2.')

if __name__=='__main__':
    Search().run();witness()
