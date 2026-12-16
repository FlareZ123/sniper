"""Independent exact replay for IG-O2, with individual-rate local-rank certificates.
Python 3; networkx is used only for the published atlas index crosswalk.
All probability calculations are exact; no numerical root-finder is used.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
from collections import defaultdict, Counter
from functools import lru_cache
from pathlib import Path
import hashlib, json, sys
import networkx as nx
N=6; FULL=63; PAIRS=list(combinations(range(N),2))
SOURCE={0:26896,1:929,2:12295,3:9313,4:4696,5:21009,6:30992,7:13452,8:29448,10:126,13:15426,14:28679,16:1752,18:21041,19:22216,20:4001,22:18152,24:16927,27:5848,28:23202,32:26850,33:13010,36:12857,38:639,40:3811,43:2923,45:2895,48:11083,49:22232,50:6715,51:15768,54:6717,59:23217,60:3943,62:22189,63:31458,65:32152,66:6719,68:20979,69:17023,72:22134,74:15770,77:24117,78:23431,79:23221,80:22253,82:32153,85:24182,89:28611,90:31545,92:22390,93:30963,94:6127,95:12263,97:26351,98:31219,100:22007,101:16283,102:24501,103:30447,104:4095,106:22519,107:30587,108:22527,109:30591,110:32763,111:32767}
NEG_OLD={3,4,5,13,16,18,68}
def bits(s): return [i for i in range(N) if s>>i&1]
def neigh(m): return [sum(1<<j for j in range(N) if i!=j and m>>PAIRS.index(tuple(sorted((i,j))))&1) for i in range(N)]
def mis(ns):
    return [s for s in range(1,64) if all(not(ns[i]&s) for i in bits(s)) and all((s>>i&1) or ns[i]&s for i in range(N))]
def emask(g):return sum(1<<k for k,(i,j) in enumerate(PAIRS) if g.has_edge(i,j))
def permute(m,p):return sum(1<<PAIRS.index(tuple(sorted((p[i],p[j])))) for k,(i,j) in enumerate(PAIRS) if m>>k&1)
def connected(m):
    ns=neigh(m); seen=1
    while True:
        t=seen
        for i in bits(seen):t|=ns[i]
        if t==seen:return seen==FULL
        seen=t

def orbit_partition(reps):
    # Adjacent vertex swaps generate S6. BFS gives disjoint entire orbits.
    p=[list(range(N)) for _ in range(N-1)]
    for i in range(N-1):p[i][i],p[i][i+1]=p[i][i+1],p[i][i]
    seen=set()
    for m in reps:
        assert m not in seen and connected(m)
        q=[m];seen.add(m)
        for a in q:
            for b in (permute(a,t) for t in p):
                if b not in seen:seen.add(b);q.append(b)
    assert seen=={m for m in range(1<<15) if connected(m)}
    return len(seen)
class I:
    def __init__(self,a,b=None):self.a=Q(a);self.b=Q(a if b is None else b);assert self.a<=self.b
    def __add__(x,y):
        if not isinstance(y,I):y=I(y)
        return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,I):y=I(y)
        v=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(x,y):
        if not isinstance(y,I):y=I(y)
        assert y.a>0 or y.b<0
        return x*I(1/y.b,1/y.a)
    def abs(x):return max(abs(x.a),abs(x.b))
# Direct target-clock integral: for each order of the clocks of a target MIS,
# independent exponential factors of outside vertices contribute to the
# denominator until their first selected neighbor. DP over the remaining MIS.
def law(ns, X, D):
    k=len(D[0]); z=[I(0)]*k; out={}
    for t in mis(ns):
        @lru_cache(None)
        def f(r):
            if not r:return I(1), z
            active=r
            for v in bits(FULL^t):
                if not(ns[v]&(t^r)):active|=1<<v
            den=sum(X[i] for i in bits(active))
            dd=[sum(D[i][j] for i in bits(active)) for j in range(k)]
            a=I(0);b=z[:]
            for i in bits(r):
                if active==1<<i:w=I(1);dw=z
                else:
                    w=X[i]/den
                    dw=[(den*D[i][j]-X[i]*dd[j])/(den*den) for j in range(k)]
                u,du=f(r^(1<<i));a=a+w*u
                b=[v+w*d+u*e for v,d,e in zip(b,du,dw)]
            return a,b
        out[t]=f(t)
    return out

def matmul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def inverse(A):
    n=len(A); a=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        t=next((i for i in range(j,n) if a[i][j]),None)
        if t is None:return None
        a[t],a[j]=a[j],a[t];v=a[j][j];a[j]=[x/v for x in a[j]]
        for i in range(n):
            if i!=j:
                v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[j])]
    return [r[n:] for r in a]
def contraction_norm(B,J):
    BJ=matmul(B,J)
    return max(sum((I(i==j)-x).abs() for j,x in enumerate(row)) for i,row in enumerate(BJ))
def v_orbits(aut, pts, act):
    left=set(pts);out=[]
    while left:
        x=min(left); orb=sorted({act(p,x) for p in aut}); assert set(orb)<=left
        left-=set(orb);out.append(orb)
    return out

def positive(row, scale, rad):
    ns=neigh(row['edge_mask']);T=mis(ns)
    aut=[p for p in permutations(range(N)) if permute(row['edge_mask'],p)==row['edge_mask']]
    V=v_orbits(aut,range(N),lambda p,i:p[i]); M=v_orbits(aut,T,lambda p,s:sum(1<<p[i] for i in bits(s)))
    vo={v:i for i,o in enumerate(V) for v in o}; c=[Q(i,scale) for i in row['centers']]; r=Q(rad,scale)
    piv=row['pivots']; assert len(c)==len(V) and len(piv)==len(M)-1 and len(set(piv))==len(piv)
    assert all(0<=p<len(V) for p in piv) and min(c)>r
    reps=[o[0] for o in M[:-1]]
    D=[[int(vo[i]==j) for j in piv] for i in range(N)]
    center=[I(c[vo[i]]) for i in range(N)]
    box=[I(c[vo[i]]-r,c[vo[i]]+r) if vo[i] in piv else I(c[vo[i]]) for i in range(N)]
    L=law(ns,center,D);LJ=law(ns,box,D)
    assert sum(v[0].a for v in L.values())==1
    F=[L[t][0]-Q(1,len(T)) for t in reps];J=[LJ[t][1] for t in reps]
    B=[[Q(x,scale) for x in rr] for rr in row['inverse']]; assert len(B)==len(reps) and all(len(rr)==len(reps) for rr in B)
    eta=max(x[0].abs() for x in matmul(B,[[v] for v in F]));q=contraction_norm(B,J)
    assert eta/r<Q(1,10) and q<Q(1,10) and eta+q*r<r
    # Novel: certify nonsymmetric derivative rank on entire orbit-rate root box.
    E=[[int(i==j) for j in range(N)] for i in range(N)]
    CL=law(ns,center,E); IL=law(ns,box,E)
    targets=T[:-1]; A=[[x.a for x in CL[t][1]] for t in targets]; IA=[IL[t][1] for t in targets]
    upper=min(N-1,len(T)-1)
    rows=[];cols=[]
    for i in range(len(targets)):
        if len(rows)==upper:break
        for j in range(N-1):
            if j in cols:continue
            rr=rows+[i];cc=cols+[j]
            K=[[A[u][v] for v in cc] for u in rr]; Z=inverse(K)
            if Z is not None and contraction_norm(Z,[[IA[u][v] for v in cc] for u in rr])<1:
                rows,cols=rr,cc;break
    rank=len(rows);tw=len(set(ns)); assert rank<=min(tw-1,len(T)-1)
    return len(T),rank,min(tw-1,len(T)-1),float(eta/r),float(q),rows,cols

# Integer polynomials in six indeterminates. Encode exponent vector in base 128.
# Degree <= 2*63; no carry is possible.
VAR=[1<<(7*i) for i in range(N)]
def add(a,b,sgn=1):
    d=defaultdict(int,a)
    for m,c in b.items():d[m]+=sgn*c
    return {m:c for m,c in d.items() if c}
def mul(a,b):
    d=defaultdict(int)
    for m,c in a.items():
        for n,e in b.items():d[m+n]+=c*e
    return {m:c for m,c in d.items() if c}
def lin(s):return {VAR[i]:1 for i in bits(s)}
@lru_cache(None)
def denprod(ss):
    p={0:1}
    for s in sorted(ss):p=mul(p,lin(s))
    return p

def negative(row):
    ns=neigh(row['edge_mask']);targets=mis(ns)
    # Separate denominator for each target, from the direct target DP.
    def poly(t):
        @lru_cache(None)
        def f(r):
            if not r:return frozenset(),{0:1}
            active=r
            for v in bits(FULL^t):
                if not(ns[v]&(t^r)):active|=1<<v
            if len(bits(active))==1:return f(0)
            children=[(i,*f(r^(1<<i))) for i in bits(r)]
            ss=frozenset.union(*(S for i,S,P in children));assert active not in ss
            out={}
            for i,S,P in children:out=add(out,mul(mul({VAR[i]:1},P),denprod(ss-S)))
            return ss|{active},out
        return f(t)
    a,b,c,d,sgn=row['minor'];assert sgn in [-1,1]
    S,A=poly(targets[a]);T,B=poly(targets[b]);U,C=poly(targets[c]);V,D=poly(targets[d]);
    L=Counter(S)+Counter(T);R=Counter(U)+Counter(V)
    P=mul(A,B);Qp=mul(C,D)
    for s,n in (R-L).items():
        for _ in range(n):P=mul(P,lin(s))
    for s,n in (L-R).items():
        for _ in range(n):Qp=mul(Qp,lin(s))
    M=add(P,Qp,-1);assert M and all(sgn*c>0 for c in M.values())
    return len(M),sum(abs(c) for c in M.values()),sorted(M.items())

def main():
    f=Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('atlas32cert.json'));raw=f.read_bytes();assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='d60d0cab843fc8ae3f1ecb76e9069dea20d2ba83'
    data=json.loads(raw);rows=data['rows']; assert len(rows)==45 and {r['index'] for r in rows}==set(range(112))-SOURCE.keys()
    allg=[(i,g) for i,g in enumerate(nx.graph_atlas_g()) if len(g)==6 and nx.is_connected(g)]
    assert len(allg)==112 and all(emask(allg[i][1])==m for i,m in SOURCE.items())
    for r in rows:assert allg[r['index']][0]==r['atlas_index'] and emask(allg[r['index']][1])==r['edge_mask']
    print('source graph mask crosswalk verified; connected labeled graphs',orbit_partition([emask(g) for _,g in allg]),flush=True)
    neg=[];pos=[];mon=0;nd={};rd={}
    for r in rows:
        if 'minor' in r:
            k,s,p=negative(r);mon+=k;neg.append(r['index']);nd[r['index']]=[k,s,p];print('negative',r['index'],k,flush=True)
        else:
            a=positive(r,data['scale'],data['radius']);pos.append(r['index']);rd[r['index']]=a;print('positive',r['index'],a[:5],flush=True)
    assert neg==[11,15,29,30,34,35,44,52,53,57,71] and len(pos)==34
    print('PASS 34 positive, 11 negative, reduced-denominator monomials',mon)
    print('FULL LAW RANK',[(i,a[0],a[1]) for i,a in rd.items() if a[1]==a[0]-1]);print('RANK GAPS',[(i,a[:3]) for i,a in rd.items() if a[1]<a[2]])
    print('max eta/r',max(a[3] for a in rd.values()),'max q',max(a[4] for a in rd.values()))
    Path('egu8_results.json').write_text(json.dumps({'negative':{i:v[:2] for i,v in nd.items()},'rank':rd},indent=2)+'\n')
if __name__=='__main__':main()
