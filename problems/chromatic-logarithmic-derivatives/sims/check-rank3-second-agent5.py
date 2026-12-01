# Independent small-graph dual and orbit replay, plus 65 witness jets.
# Python 3, networkx >=3.0
from itertools import combinations, permutations
from fractions import Fraction as F
import networkx as nx
E=((0,1),(2,3),(0,2),(1,3),(0,3),(1,2))
I={e:i for i,e in enumerate(E)}
PERMS=[tuple(I[tuple(sorted((p[u],p[v])))] for u,v in E) for p in permutations(range(4))]
def canon(w):
    return min(tuple(w[i] for i in p) for p in PERMS)
def comps(m,d):
    if d==1: yield (m,);return
    for a in range(m+1):
        for t in comps(m-a,d-1):yield (a,)+t
def cuts(w):
    return [sum(x for x,(a,b) in zip(w,E) if bool(s>>a&1)!=bool(s>>b&1)) for s in range(1,8)]
def reps(m):
    for a in range(m//6+1):
      for f in range(a,m-5*a+1):
       for b in range(a,m//4+1):
        for e in range(max(b,f) if b==a else b,m-a-f-3*b+1):
         for c in range(b,m-a-f-b-e+1):
          d=m-a-f-b-e-c
          if c>d or c==b and d<e:continue
          w=(a,f,b,e,c,d)
          if min(cuts(w))>=3:yield w
          if a!=f and b!=e and c!=d:
           w=(a,f,b,e,d,c)
           if min(cuts(w))>=3:yield w
def R(w,z):
    m=sum(w)
    return 1-sum(z**(c-1) for c in cuts(w))+sum(z**(m-u-2)+z**(m-u-1) for u in w)-(z**(m-3)+3*z**(m-2)+2*z**(m-1))
def whitney(g):
    ed=list(g.edges); v=list(g.nodes); idx={x:i for i,x in enumerate(v)}; co=[0]*(len(v)+1)
    for s in range(1<<len(ed)):
        par=list(range(len(v)))
        def root(i):
            while par[i]!=i:i=par[i]
            return i
        for j,(a,b) in enumerate(ed):
            if s>>j&1:par[root(idx[a])]=root(idx[b])
        c=len({root(i) for i in range(len(v))});co[c]+=(-1)**s.bit_count()
    return co
def dualw(g):
    ok,em=nx.check_planarity(g);assert ok
    f={};mark=set();nf=0
    for u,v in em.edges():
        if (u,v) not in mark:
            face=em.traverse_face(u,v,mark);nf+=1
            for a,b in zip(face,face[1:]+face[:1]):f[a,b]=nf-1
    assert nf==4
    w=[0]*6
    for a,b in g.edges():
        i,j=f[a,b],f[b,a];assert i!=j
        w[I[tuple(sorted((i,j)))]]+=1
    return tuple(w)
def check_small():
    t=0;oc=0
    for m in range(6,16):
        s={canon(w) for w in comps(m,6) if min(cuts(w))>=3}
        r=[canon(w) for w in reps(m)]
        assert len(r)==len(set(r)) and set(r)==s
        oc+=len(s)
    for g0 in nx.graph_atlas_g():
        if len(g0)==0 or not nx.is_connected(g0) or g0.number_of_edges()-len(g0)+1!=3:continue
        g=g0.copy()
        while True:
            br=list(nx.bridges(g))
            if not br:break
            g=nx.contracted_nodes(g,*br[0],self_loops=False)
        w=dualw(g);m=sum(w);assert m==g.number_of_edges() and min(cuts(w))>=3
        co=whitney(g)
        for y in range(1,len(g)+2):
            z=F(1,1+y);signed=(-1)**len(g)*sum(a*(-y)**j for j,a in enumerate(co))
            assert signed==F((1+y)**m,y*y)*R(w,z)
        t+=1
    print('PASS small atlas rank3:',t,'orbit representatives m=6..15:',oc)
# exact jets (value, first derivative, second derivative), evaluated at y=17/111.
def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,s):return tuple(x*s for x in a)
def powjet(y,k):return (y**k,k*y**(k-1),k*(k-1)*y**(k-2))
def directjets(lengths,y):
    # K4 path-endpoint expansion, independent of plane dual formula
    m=sum(lengths);one=(F(1),F(0),F(0));u=[add(powjet(1+y,l),(-1,0,0)) for l in lengths];s=(F(0),)*3
    for mask in range(64):
        par=list(range(4))
        def root(i):
            while par[i]!=i:i=par[i]
            return i
        for i,(a,b) in enumerate(E):
            if mask>>i&1:par[root(a)]=root(b)
        c=mask.bit_count()-4+len({root(i) for i in range(4)})
        q=scale(powjet(y,c),(-1)**c)
        for i in range(6):
            if not mask>>i&1:q=mul(q,u[i])
        s=add(s,q)
    return mul(powjet(y,-2),s)
def check_witnesses():
    count=0;bp=0
    for w in reps(65):
        # independent witness list is supplied as a text file from C++ output
        if w not in WITNESSES:continue
        y=F(17,111);a,b,c=directjets((w[1],w[0],w[3],w[2],w[5],w[4]),y)
        assert a>0 and a*c-b*b>0
        assert a==F(128,111)**65/y**2*R(w,F(111,128))
        count+=1
        ds=[sum(v for v,e in zip(w,E) if i in e) for i in range(4)]
        bp+=all(d%2==0 for d in ds)
    assert count==len(WITNESSES)==65 and bp==8
    print('PASS independent exact witness jets:',count,'bipartite:',bp)
if __name__=='__main__':
    import sys
    WITNESSES=set()
    for l in open(sys.argv[1]):
        if l.startswith('WITNESS'):
            WITNESSES.add(tuple(map(int,l.split('w=')[1].strip().strip(',').split(','))))
    check_small();check_witnesses()
