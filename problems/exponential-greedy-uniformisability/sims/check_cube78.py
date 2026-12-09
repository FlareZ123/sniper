"""Independent integer polynomial cube certificates for IG-O2.
Data: columns index, graph-mask, pivot orbit indices, centers (positive),
or index, graph-mask, signed minor (negative), extracted from frozen A32.
All computations use integers; no interval derivative or stored inverse.
"""
from itertools import combinations, permutations
from collections import defaultdict
from functools import lru_cache
from pathlib import Path
import json, sys
N=6; FULL=63; PAIRS=list(combinations(range(N),2)); PERMS=list(permutations(range(N)))
# Base 128 digit packing, total degree <= 2*63 < 128.
VAR=[1<<(7*i) for i in range(N)]
ONE={0:1}

def bits(s): return [i for i in range(N) if s>>i&1]
def neigh(m):
    n=[1<<i for i in range(N)]
    for k,(i,j) in enumerate(PAIRS):
        if m>>k&1: n[i]|=1<<j;n[j]|=1<<i
    return n

def mis(ns):
    return [s for s in range(1,64) if all((s&ns[i])==1<<i for i in bits(s)) and all(s&v for v in ns)]

def permute(m,p):return sum(1<<PAIRS.index(tuple(sorted((p[i],p[j])))) for k,(i,j) in enumerate(PAIRS) if m>>k&1)
def sact(s,p):return sum(1<<p[i] for i in bits(s))
def orbits(items,act,aut):
    left=set(items);out=[]
    while left:
        o=sorted({act(min(left),p) for p in aut}); assert set(o)<=left
        left-=set(o);out.append(o)
    return out

def add(a,b,m=1):
    c=defaultdict(int,a)
    for k,v in b.items():c[k]+=m*v
    return {k:v for k,v in c.items() if v}
def scale(a,m):return {k:m*v for k,v in a.items() if m*v}
def mul(a,b):
    c=defaultdict(int)
    for i,v in a.items():
        for j,w in b.items():c[i+j]+=v*w
    return {k:v for k,v in c.items() if v}
def prod(ps):
    p=ONE
    for a in ps:p=mul(p,a)
    return p

def paths(ns,t):
    # Direct chamber orders of the target MIS (not global first-choice DP).
    for p in permutations(bits(t)):
        a=FULL;out=[]
        for i in p:
            assert a>>i&1
            if a.bit_count()>1:out.append((i,a))
            a&=~ns[i]
        assert a==0
        yield out

def polynomials(ns,X,targets):
    pp=[list(paths(ns,t)) for t in targets]
    L={s for P in pp for path in P for i,s in path}
    lin={s:{} for s in L}
    for s in L:
        for i in bits(s):lin[s]=add(lin[s],X[i])
    @lru_cache(None)
    def dprod(s):return prod(lin[a] for a in sorted(s))
    D=dprod(frozenset(L));out=[]
    for P in pp:
        R={}
        for path in P:
            R=add(R,mul(prod(X[i] for i,s in path),dprod(frozenset(L-{s for i,s in path}))))
        out.append(R)
    return D,out

def det(A):
    n=len(A)
    if n==0:return 1
    return sum((-1)**i*A[0][i]*det([r[:i]+r[i+1:] for r in A[1:]]) for i in range(n))
def adj(A):
    n=len(A)
    return [[(-1)**(i+j)*det([r[:i]+r[i+1:] for k,r in enumerate(A) if k!=j]) for j in range(n)] for i in range(n)]

def positive(row,radius=100):
    idx,m,piv,c=row;ns=neigh(m);T=mis(ns)
    aut=[p for p in PERMS if permute(m,p)==m];V=orbits(range(N),lambda i,p:p[i],aut);O=orbits(T,sact,aut)
    vmap={v:j for j,vs in enumerate(V) for v in vs}
    k=len(piv);assert k==len(O)-1 and len(set(piv))==k and all(0<=a<len(c) for a in piv) and len(c)==len(V)
    assert min(c)>radius>0
    X=[{0:c[vmap[i]],**({VAR[piv.index(vmap[i])]:radius} if vmap[i] in piv else {})} for i in range(N)]
    D,P=polynomials(ns,X,T)
    S={}
    for p in P:S=add(S,p)
    assert S==D
    F=[add(scale(P[T.index(o[0])],len(T)),D,-1) for o in O[:-1]]
    J=[[p.get(VAR[j],0) for j in range(k)] for p in F];d=det(J);A=adj(J);assert d
    assert [[sum(A[i][u]*J[u][j] for u in range(k)) for j in range(k)] for i in range(k)]==[[d*(i==j) for j in range(k)] for i in range(k)]
    norms=[]
    for i in range(k):
        P={VAR[i]:d}
        for a,f in zip(A[i],F):P=add(P,f,-a)
        z=sum(abs(v) for v in P.values());assert z<abs(d),(idx,z/abs(d));norms.append(z)
    return max(norms)/abs(d),[len(p) for p in F],V,O

def negative(row):
    idx,m,minor=row;ns=neigh(m);T=mis(ns);D,P=polynomials(ns,[{v:1} for v in VAR],T)
    S={}
    for p in P:S=add(S,p)
    assert S==D
    a,b,c,d,sign=minor;M=add(mul(P[a],P[b]),mul(P[c],P[d]),-1)
    assert M and all(sign*v>0 for v in M.values())
    return len(M)

SOURCE6={0:26896,1:929,2:12295,3:9313,4:4696,5:21009,6:30992,7:13452,8:29448,10:126,13:15426,14:28679,16:1752,18:21041,19:22216,20:4001,22:18152,24:16927,27:5848,28:23202,32:26850,33:13010,36:12857,38:639,40:3811,43:2923,45:2895,48:11083,49:22232,50:6715,51:15768,54:6717,59:23217,60:3943,62:22189,63:31458,65:32152,66:6719,68:20979,69:17023,72:22134,74:15770,77:24117,78:23431,79:23221,80:22253,82:32153,85:24182,89:28611,90:31545,92:22390,93:30963,94:6127,95:12263,97:26351,98:31219,100:22007,101:16283,102:24501,103:30447,104:4095,106:22519,107:30587,108:22527,109:30591,110:32763,111:32767}

def coverage(rows):
    # Source masks transcribed from the 17 literal Atlas Part files at
    # 3f2953680a144ca3e470cb9416fadbe4f468b239. Independently generate all
    # graph orbits by one-vertex extension, not by accepting the atlas count.
    import networkx as nx
    atlas=[sum(1<<k for k,e in enumerate(PAIRS) if g.has_edge(*e)) for g in nx.graph_atlas_g() if len(g)==6 and nx.is_connected(g)]
    S=SOURCE6;R={r[0]:r[1] for r in rows}
    assert len(rows)==len(R)==45 and not set(S)&set(R) and set(S)|set(R)==set(range(112))
    assert len(atlas)==112 and all(atlas[i]==m for i,m in (S|R).items())
    reps=[0]
    for n in range(2,7):
        pairs=list(combinations(range(n),2)); pp=list(permutations(range(n)))
        maskperm=[[pairs.index(tuple(sorted((p[i],p[j])))) for i,j in pairs] for p in pp]
        seen={};new=[]
        for g in reps:
            E=[e for k,e in enumerate(combinations(range(n-1),2)) if g>>k&1]
            base=sum(1<<pairs.index(e) for e in E)
            for s in range(1<<(n-1)):
                h=base+sum(1<<pairs.index((i,n-1)) for i in range(n-1) if s>>i&1)
                if h in seen:continue
                new.append(h); inds=[k for k in range(len(pairs)) if h>>k&1]
                for p in maskperm:
                    x=sum(1<<p[k] for k in inds)
                    assert x not in seen or seen[x]==h
                    seen[x]=h
        assert len(seen)==1<<len(pairs)
        print('order',n,'extensions',len(reps)*(1<<(n-1)),'unlabelled',len(new),'labeled',len(seen))
        reps=new
    def connected(m):
        N=neigh(m);a=1
        while True:
            b=a
            for i in bits(a):b|=N[i]
            if b==a:return a==63
            a=b
    assert len({seen[m] for m in atlas})==112 and {seen[m] for m in atlas}=={h for h in reps if connected(h)}
    assert sum(connected(m) for m in seen)==26704
    print('PASS 67 source +45 new masks, all 112 connected orbits, 26704 labeled connected')

if __name__=='__main__':
    data=json.loads(Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('cube78rows.json')).read_text())
    coverage(data)
    pos=[];neg=[]
    for r in data:
        if len(r)==4:
            a,n,V,O=positive(r);pos.append(a);print('positive',r[0],a,n,flush=True)
        else:
            a=negative(r);neg.append(a);print('negative',r[0],a,flush=True)
    assert len(pos)==34 and len(neg)==11
    print('PASS',len(pos),len(neg),'max cube norm',max(pos),'negative monomials',sum(neg))
