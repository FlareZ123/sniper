"""Independent degree-profile certificate for two-edge cuts of genuine D=8 caps.

A37: direct resistance-average bound and improved two-port moment estimates.
Only exact Fraction arithmetic is used. Dependencies pinned to A109's order-22
degree-profile implementation; no graph catalogue or floating-point acceptance.
"""
from fractions import Fraction as F
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
import argparse, random, time

from cap22_profiles109 import Shore, graphical, floor, up, down, chord
from spectral37 import SpectralLocal as Local, local_gap, resistance as moment_resistance

A=F(1674427,8769900)
B=F(4172173,26309700)
def target(n,k):
    return (n-1)*A-F(k,2)*B

@lru_cache(None)
def profiles(n,s,k):
    """K=2 only: independent enumeration of the two slot multiplicities.
    The chosen cut minimizes the smaller shore among all two-edge cuts."""
    a=min(s,n-s); m=s-int(k>0); out=[]
    L=8 if s==9 else 4 if min(s-1,n-s+1)<a else 2
    for b0 in range(3) if k else (0,):
        if k and (k-b0<1 or k+2-2*b0<L): continue
        z=2-b0
        for p in {0:[()],1:[(1,)],2:[(2,),(1,1)]}[z]:
            if any(10-2*b<L for b in p):continue
            bs=p+(0,)*(m-len(p))
            groups=[(b,bs.count(b)) for b in sorted(set(bs),reverse=True)]
            for ns in product(*(range(c+1) for _,c in groups)) if k else [(0,)*len(groups)]:
                if sum(ns)!=(k-b0 if k else 0):continue
                fs=tuple(f for (_,c),t in zip(groups,ns) for f in [1]*t+[0]*(c-t))
                dc=tuple(m-9+b+f for b,f in zip(bs,fs))
                if graphical(dc):
                    yield_shore=Shore(s,k,2,b0,bs,fs,dc)
                    # All shapes represented modulo equal-cross-degree permutations.
                    # At most two joining edges; ordinary shore cores are connected.
                    out.append(yield_shore)
    return tuple(out)


def ports(S):
    return tuple(i for i,b in enumerate(S.b) for _ in range(b))

def alpha_bounds(L):
    """1 - sum incident edge resistances/2; account for fixed degree."""
    lows=[]; highs=[]
    for i in range(L.m):
        known,pool=L.knownpool(i); d=L.d[i]-len(known)
        ml=sum(L.low(i,j) for j in known)+sum(sorted(L.low(i,j) for j in pool)[:d])
        mh=sum(L.upper(i,j) for j in known)+sum(sorted((L.upper(i,j) for j in pool),reverse=True)[:d])
        if L.flags[i]:
            ml+=L.low(i,L.m); mh+=L.upper(i,L.m)
        lows.append(1-mh/2); highs.append(1-ml/2)
    if L.k:
        ii=[i for i in range(L.m) if L.flags[i]]
        lows.append(1-sum(L.upper(i,L.m) for i in ii)/2)
        highs.append(1-sum(L.low(i,L.m) for i in ii)/2)
    return tuple(lows),tuple(highs)

def linear_max(lo,hi,c,total=F(1)):
    """Max c.x with interval bounds and prescribed sum, by exchange."""
    x=total-sum(lo); v=sum(a*b for a,b in zip(lo,c))
    assert 0<=x<=sum(b-a for a,b in zip(lo,hi)),(lo,hi,x)
    for i in sorted(range(len(c)),key=lambda i:c[i],reverse=True):
        t=min(x,hi[i]-lo[i]); v+=t*c[i]; x-=t
    assert x==0
    return v

def alpha_dot_bound(al,ah,gl,gh):
    """Upper bound on alpha.g using the convex chord over each alpha interval."""
    offsets=[]; slopes=[]
    for l,h,a,b in zip(al,ah,gl,gh):
        def z(x):return max(x*a,x*b)
        if l==h:slopes.append(F(0)); offsets.append(z(l))
        else:
            c=(z(h)-z(l))/(h-l)
            slopes.append(c); offsets.append(z(l)-c*l)
    return sum(offsets)+linear_max(al,ah,slopes)

@lru_cache(None)
def resistance_bounds(L):
    rl=[[F(0)]*L.n for _ in range(L.n)]
    rh=[[F(0)]*L.n for _ in range(L.n)]
    for i,j in combinations(range(L.n),2):
        a,b=L.D[i],L.D[j]
        lo=floor(a,b)
        if j==L.m:
            x=tuple(F(int(h==i))-F(L.flags[h],L.k) for h in range(L.m))
            hi=up(F(1,L.k)+L.energy(x))
            if L.flags[i]:hi=min(F(1),hi)
            else:lo=max(lo,down(F(1,a)+F(1,b)))
        else:
            x=tuple(F(int(h==i)-int(h==j)) for h in range(L.m))
            hi=L.energy(x)
        lam=local_gap(L)
        if lam is not None and lam>0:
            adj=(L.flags[i],) if j==L.m else ((int((j if i==L.v else i) in L.neigh),) if L.refine is not None and L.v in (i,j) else (0,1))
            hi=min(hi,max(moment_resistance(a,b,e,lam) for e in adj))
        assert lo<=hi,(L.D,i,j,lo,hi)
        rl[i][j]=rl[j][i]=lo; rh[i][j]=rh[j][i]=hi
    return rl,rh

@lru_cache(None)
def direct_bound(L):
    al,ah=alpha_bounds(L)
    rl,rh=resistance_bounds(L)
    # J0 is root independent. Use a single root or a uniform mixture, whichever
    # gives the smallest certified alpha dot resistance bound.
    moments=[alpha_dot_bound(al,ah,tuple(rl[i][j] for i in range(L.n)),
                             tuple(rh[i][j] for i in range(L.n))) for j in range(L.n)]
    moments.append(alpha_dot_bound(al,ah,tuple(sum(v)/L.n for v in rl),
                                   tuple(sum(v)/L.n for v in rh)))
    # Foster: sum of edge leverages = n-1. Chord plus degree constraints.
    best=None
    for s in (F(i,40) for i in range(10,81)):
        z=(L.n-1)*s
        for i in range(L.m):
            known,pool=L.knownpool(i)
            def q(j):
                lo=L.low(i,j);hi=max(lo,L.upper(i,j))
                return chord(lo,hi,s)
            z+=(sum(q(j) for j in known)+sum(sorted((q(j) for j in pool),reverse=True)[:L.d[i]-len(known)]))/2
        if L.k:
            z+=sum(chord(L.low(i,L.m),L.upper(i,L.m),s) for i in range(L.m) if L.flags[i])
        best=z if best is None else min(best,z)
    return best/2+min(moments)

def q4(r):
    """sum edge current^4 <= this increasing envelope.
    Any edge other than a direct port-port edge has |q| <= 7r/8 by harmonicity
    (degrees <=8); direct edge, if present, contributes r^4."""
    return min(r,r**3,F(49,64)*r**3+F(15,64)*r**4)

@lru_cache(None)
def terms(S):
    L=Local(tuple(8-b for b in S.bs),S.flags,S.t,generic=True)
    a,b=ports(S);bridge=False
    if S.k and S.t==1 and S.m in (a,b) and a!=b:
        v=b if a==S.m else a; u=S.flags.index(1)
        a,b=v,u
        L=Local(tuple(L.d),generic=True);bridge=True
    rl,rh=resistance_bounds(L)
    r0,r1=rl[a][b],rh[a][b]
    al,ah=alpha_bounds(L)
    # Positive port alpha cannot be thrown away: |t-r/2|=r/2 at both ports.
    neg=sum(max(F(0),-v) for v in al)
    coefficient=(1-neg+sum(max(F(0),al[i]) for i in {a,b}))/4
    ell=min(floor(x,y) for i,x in enumerate(L.D) for y in L.D[i+1:])
    # Independent Green-function formula C1=r^2-sum G_uv q^2.
    # Average the two ground choices, which leaves this sum unchanged.
    # This upper-bounds every present-edge averaged G_uv, even when the
    # precise ordinary adjacency is not known.
    gmax=F(0)
    for i,j in combinations(range(L.n),2):
        if j==L.m and not L.flags[i]:continue
        u=(rh[i][a]+rh[i][b]+rh[j][a]+rh[j][b]-2*rl[i][j])/4
        if a in (i,j) and b in (i,j):u=F(0)
        elif a in (i,j) or b in (i,j):u=min(u,r1/2)
        gmax=max(gmax,u)
    old=L.bound()+int(bridge)
    new=min(old,direct_bound(L)+int(bridge))
    return new,old,r0,r1,ell,coefficient,gmax,bridge

def c1_lower(T,l,h):
    _,_,_,_,ell,c,g,_=T
    # Lower bound quadratic on [l,h], with separate endpoint choices
    # for signed terms. The Green expression is also a lower bound.
    return max(ell*l/2+c*(l*l if c>=0 else h*h),l*l-g*h)

def correction(P,Q,subdivisions):
    _,_,a0,a1,_,_,_,bridge=P
    _,_,b0,b1,_,_,_,bb=Q
    assert not bb
    best=None
    for i,j in product(range(subdivisions),repeat=2):
        a=a0+(a1-a0)*F(i,subdivisions);aa=a0+(a1-a0)*F(i+1,subdivisions)
        b=b0+(b1-b0)*F(j,subdivisions);bb=b0+(b1-b0)*F(j+1,subdivisions)
        t=c1_lower(P,a,aa)+c1_lower(Q,b,bb)
        D=2+int(bridge)+a+b; DD=2+int(bridge)+aa+bb
        cubic=F(2,3)*(aa**3+bb**3)+(q4(aa)+q4(bb))/3
        if bridge:
            z=1+2*(aa*aa+bb*bb)-2*a*b+cubic
            c=z/(D*D)-2*t/(DD if t>=0 else D)
        else:
            z=F(3,2)*(aa*aa+bb*bb)-a*b+cubic
            c=F(1,2)+z/(D*D)-2*t/(DD if t>=0 else D)
        best=c if best is None else max(best,c)
    return best

def special(n,S,T):
    # A97 establishes the genuine caps through order 18; use only that range.
    if S.b0==2:
        assert S.k in (4,6) and max(T.bs)==1
        assert S.s<=18 and T.s+1<=18
        return "root-articulation",target(S.s,S.k-2)+target(T.s+1,2)
    if S.k==2 and S.b0==1 and S.flags[S.bs.index(1)] and max(T.bs)==2:
        assert S.m<=18 and T.s<=18
        return "triangle-articulation",target(S.m,6)+target(T.s,6)+F(10,9)
    return None

def concentrated(n,S,T,P,Q):
    # A vertex carrying both ordinary ports is an articulation. Use the
    # established smaller genuine-cap theorem on the opposite augmented shore.
    if len(S.ports)==1 and S.b0==0:
        assert T.s+1<=18
        return "ordinary-articulation",P[0]+target(T.s+1,2)
    # A degree-one rooted shore bridge, and coincident ports on one core,
    # leave a genuine root-six block and a root-two cap with one edge subdivided.
    # The latter has only the three exact small-cap complement types below.
    if P[-1] and P[3]==0 and Q[3]>0 and T.s+1 in (10,11):
        assert S.m<=18
        return "subdivision",target(S.m,6)+small_cap_j0(T.s+1,True)
    if P[-1] and Q[3]==0 and P[3]>0 and S.s in (10,11):
        assert T.s<=18
        return "subdivision",target(T.s,6)+small_cap_j0(S.s,True)
    return None

def run(n,subdivisions):
    start=time.monotonic();counts=Counter(); margins={};residuals=[]
    for k,s in product((2,4,6),range(9,n-8)):
        row=Counter()
        for S,T in product(profiles(n,s,k),profiles(n,n-s,0)):
            if len(S.ports)==len(T.ports)==1:continue # parallel joining edges
            row["pairs"]+=1; exact=special(n,S,T)
            if exact:
                cat,z=exact; row[cat]+=1
            else:
                P,Q=terms(S),terms(T)
                delta=correction(P,Q,subdivisions)
                z=P[0]+Q[0]+delta
                old=P[1]+Q[1]+delta
                if z>=target(n,k) and subdivisions<16:
                    delta=correction(P,Q,16);z=P[0]+Q[0]+delta
                cat="direct"
                row["direct-bound-better"]+=int(P[0]+Q[0]<P[1]+Q[1])
                row["direct-bound-needed"]+=int(P[1]+Q[1]+delta>=target(n,k)>z)
                if z>=target(n,k):
                    h=concentrated(n,S,T,P,Q)
                    if h and h[1]<z:cat,z=h
                row[cat]+=1
            margin=target(n,k)-z
            margins[cat]=min(margins.get(cat,margin),margin)
            if margin<0 or (margin==0 and cat=="direct"):
                row["residual"]+=1
                residuals.append((k,s,S.data(),T.data(),str(margin),float(margin)))
        counts.update(row)
        print("ROW",n,k,s,dict(row),flush=True)
    print("SUMMARY",n,dict(counts),[(k,str(v),float(v)) for k,v in margins.items()],
          "seconds",round(time.monotonic()-start,3),flush=True)
    for r in residuals:print("RESIDUAL",r,flush=True)
    return not residuals

# Independent exact small-graph checks of the new algebra and harmonic bound.
def solve(L):
    n=len(L);M=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(L)]
    for i in range(n):
        j=next(j for j in range(i,n) if M[j][i])
        M[i],M[j]=M[j],M[i];q=M[i][i];M[i]=[x/q for x in M[i]]
        for j in range(n):
            if i!=j:
                q=M[j][i];M[j]=[x-q*y for x,y in zip(M[j],M[i])]
    return [r[n:] for r in M]

def green(n,edges,g):
    ii=[i for i in range(n) if i!=g];ix={i:j for j,i in enumerate(ii)}
    L=[[0]*(n-1) for _ in ii]
    for i,j in edges:
        if i!=g:L[ix[i]][ix[i]]+=1
        if j!=g:L[ix[j]][ix[j]]+=1
        if i!=g and j!=g:L[ix[i]][ix[j]]-=1;L[ix[j]][ix[i]]-=1
    P=solve(L);U=[[F(0)]*n for _ in range(n)]
    for i,j in product(ii,repeat=2):U[i][j]=P[ix[i]][ix[j]]
    return U

@lru_cache(None)
def small_cap_j0(n,subdivide=False):
    """Exhaustive root-two caps of orders 10 and 11, up to relabeling.
    Complement at n=10: root star plus an edge. At n=11: after deleting
    complement root, four paths with eight endpoints and two internal vertices.
    Subdivide both possible root edges (duplicates harmless)."""
    if n==10:
        misses=[{(0,i) for i in range(1,8)}|{(8,9)}]
    else:
        assert n==11
        misses=[]
        for lengths in [(4,2,2,2),(3,3,2,2)]:
            C=set();j=1
            for l in lengths:
                C|={(0,j),(0,j+l-1)}|{(i,i+1) for i in range(j,j+l-1)}
                j+=l
            assert j==n
            misses.append(C)
    out=[]
    for C in misses:
        edges=set(combinations(range(n),2))-C
        degrees=[sum(i in e for e in edges) for i in range(n)]
        assert degrees==[2]+[8]*(n-1)
        for e in [x for x in edges if 0 in x] if subdivide else [None]:
            es=edges-{e}|{(0,n),(e[1],n)} if e else edges
            U=green(n+int(subdivide),es,0)
            out.append(sum((U[i][i]-U[i][j])**2+(U[j][j]-U[i][j])**2 for i,j in es))
    return max(out)

def regression():
    assert small_cap_j0(10,True)==F(31334,14283)
    assert small_cap_j0(11,True)==F(83407916,35820225)
    rng=random.Random(370121)
    for trial in range(80):
        n=rng.randrange(3,10)
        es=set((rng.randrange(i),i) for i in range(1,n))
        es|={(i,j) for i,j in combinations(range(n),2) if rng.random()<.30}
        es=sorted(es);a,b=rng.sample(range(n),2)
        U=green(n,es,b);V=green(n,es,a)
        R=[[U[i][i]+U[j][j]-2*U[i][j] for j in range(n)] for i in range(n)]
        t=[U[i][a] for i in range(n)];r=t[a]
        alpha=[F(1)]*n
        for i,j in es:alpha[i]-=R[i][j]/2;alpha[j]-=R[i][j]/2
        assert sum(alpha)==1
        assert sum(x*y for x,y in zip(alpha,t))==r/2
        q=[t[i]-t[j] for i,j in es]
        assert sum(x*x for x in q)==r
        C1=sum((t[i]*(U[i][i]-U[i][j])-t[j]*(U[j][j]-U[i][j]))*z
               for (i,j),z in zip(es,q))
        assert C1==r*r-sum(U[i][j]*z*z for (i,j),z in zip(es,q))
        assert C1==r*r-sum((U[i][j]+V[i][j])*z*z/2 for (i,j),z in zip(es,q))
        assert sum(z**4 for z in q)<=q4(r)
        # alpha port lower formula, using exact alpha and minimum leverage.
        c=(1-sum(max(F(0),-x) for x in alpha)+sum(max(F(0),alpha[i]) for i in (a,b)))/4
        assert C1>=min(R[i][j] for i,j in es)*r/2+c*r*r
        J=sum((U[i][i]-U[i][j])**2+(U[j][j]-U[i][j])**2 for i,j in es)
        for g in range(n):
            assert J==sum(R[i][j]**2 for i,j in es)/2+sum(alpha[i]*R[i][g] for i in range(n))
        # Verify the exact identity against another grounded inverse.
        assert J==sum((V[i][i]-V[i][j])**2+(V[j][j]-V[i][j])**2 for i,j in es)
    print("EXACT_REGRESSION",80,flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--n",type=int,required=True,choices=range(21,27))
    p.add_argument("--subdivisions",type=int,default=8)
    p.add_argument("--require",action="store_true")
    args=p.parse_args()
    regression()
    ok=run(args.n,args.subdivisions)
    print("CERTIFIED" if ok else "UNRESOLVED",args.n,flush=True)
    if args.require:assert ok
