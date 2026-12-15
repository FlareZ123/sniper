#!/usr/bin/env python3
"""Finite exact diagnostics for Jeong--Miller point process clumps.
No random simulation is used as proof. Integer/fraction checks support
the analytic relative-likelihood, rank and component arguments.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, gcd, lcm, factorial
from functools import reduce
from random import Random

def subsets(xs):
    xs=tuple(xs)
    for m in range(1<<len(xs)):
        yield tuple(xs[i] for i in range(len(xs)) if m>>i&1)

def connected(E):
    if not E: return False
    seen={0}
    while True:
        new=seen|{j for j in range(len(E)) if any(E[j]&E[i] for i in seen)}
        if new==seen: return len(seen)==len(E)
        seen=new

def components(E):
    left=set(range(len(E)))
    out=[]
    while left:
        comp={left.pop()}
        while True:
            new={j for j in left if any(E[j]&E[i] for i in comp)}
            if not new: break
            comp|=new
            left-=new
        out.append(comp)
    return out

def weight(E,p):
    return p**len(set().union(*E))

def hazard_checks(E,n,p):
    """Check all conditional prefix hazards exactly, including residuals."""
    q=p**len(E[0]) if E else F(0)
    lam=sum((weight([a,b],p) for a,b in combinations(E,2) if a&b),F(0))
    c3=sum((weight(c,p) for c in combinations(E,3) if connected(c)),F(0))
    full=range(n)
    ss=[(set(a),p**len(a)*(1-p)**(n-len(a))) for a in subsets(full)]
    mass=F(1); deficits=F(0); count=0
    for i,e in enumerate(E):
        joint=sum((v for a,v in ss if e<=a),F(0))
        r=joint/mass
        upper=sum((weight([e,f],p) for f in E[:i] if e&f),F(0))
        assert 0<=q-r<=upper
        deficits+=q-r
        ss=[(a,v) for a,v in ss if not e<=a]
        mass-=joint
        count+=1
    assert abs(deficits-lam)<=6*c3+p*lam
    # Residual events may have different sizes or identical grounds.
    # Force every possible U in the small graph.
    for U in subsets(full):
        U=set(U)
        residual=[e-U for e in E if e-U]
        remain=[x for x in full if x not in U]
        ss=[(set(a),p**len(a)*(1-p)**(len(remain)-len(a))) for a in subsets(remain)]
        mass=F(1)
        for i,e in enumerate(residual):
            qe=p**len(e)
            joint=sum((v for a,v in ss if e<=a),F(0))
            r=joint/mass
            upper=sum((weight([e,f],p) for f in residual[:i] if e&f),F(0))
            assert 0<=qe-r<=upper
            ss=[(a,v) for a,v in ss if not e<=a]
            mass-=joint
            count+=1
    return count

def clump_checks(E,p):
    m=len(E)
    if not m: return 0
    q=p**len(E[0])
    pairs=[(i,j,weight([E[i],E[j]],p)) for i,j in combinations(range(m),2) if E[i]&E[j]]
    blocks=[(1<<i,q) for i in range(m)]+[((1<<i)|(1<<j),w) for i,j,w in pairs]
    dist={0:F(1)}
    for mask,w in blocks:
        new=defaultdict(F)
        for a,v in dist.items():
            new[a]+=v*(1-w)
            new[a|mask]+=v*w
        dist=new
    assert sum(dist.values())==1
    count=0
    for mask,prob in dist.items():
        labels=[i for i in range(m) if mask>>i&1]
        comps=components([E[i] for i in labels])
        if any(len(c)>2 for c in comps): continue
        singles=sum(len(c)==1 for c in comps)
        included={tuple(sorted(labels[i] for i in c)) for c in comps if len(c)==2}
        rhs=q**singles*(1-q)**(m-len(labels))
        for i,j,w in pairs:
            rhs*=w+(1-w)*q*q if (i,j) in included else 1-w
        assert prob==rhs
        count+=1
        # The union-size factorization on disjoint components.
        assert len(set().union(*(E[i] for i in labels)))==(
            singles*len(E[0])+sum(len(E[i]|E[j]) for i,j in included))
    return count

def rank(rows):
    a=[list(r) for r in rows]
    if not a: return 0
    r=0
    for j in range(len(a[0])):
        k=next((i for i in range(r,len(a)) if a[i][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        for i in range(r+1,len(a)):
            if a[i][j]:
                x,y=a[r][j],a[i][j]
                a[i]=[x*u-y*v for u,v in zip(a[i],a[r])]
                g=reduce(gcd,(abs(u) for u in a[i]),0)
                if g>1: a[i]=[u//g for u in a[i]]
        r+=1
        if r==len(a): break
    return r

def normalized(row):
    # Proportional rows in a fixed coefficient multiset are equal/opposite.
    return tuple(row) if next(x for x in row if x)>0 else tuple(-x for x in row)

def possible_rows(n,coeff,sign_quotient=False):
    rows=set()
    for S in combinations(range(n),len(coeff)):
        for v in set(permutations(coeff)):
            row=[0]*n
            for i,c in zip(S,v): row[i]=c
            rows.add(normalized(row) if sign_quotient else tuple(row))
    return sorted(rows)

def rank_check(rows,h):
    E=[{j for j,c in enumerate(row) if c} for row in rows]
    if not connected(E): return 0
    v=len(set().union(*E))
    r=rank(rows)
    assert v<=r*(h-1)+1
    if v==r*(h-1)+1:
        assert r==len(rows)
        assert v==len(rows)*(h-1)+1
    return 1

def shortest_cycle_check(E):
    # Find a shortest bipartite cycle by deleting one incidence edge.
    if not E: return 0
    m=len(E)
    adj=defaultdict(set)
    for i,e in enumerate(E):
        for x in e:
            adj[i].add(m+x);adj[m+x].add(i)
    best=None
    for a in range(m):
        for b in list(adj[a]):
            prev={a:None};Q=deque([a])
            while Q and b not in prev:
                x=Q.popleft()
                for y in adj[x]:
                    if (x==a and y==b) or (x==b and y==a) or y in prev: continue
                    prev[y]=x;Q.append(y)
            if b not in prev: continue
            path=[];x=b
            while x is not None:
                path.append(x);x=prev[x]
            if best is None or len(path)<len(best): best=path
    if best is None: return 0
    t=len(best)//2
    if t>=3:
        labels=[x for x in best if x<m]
        h=len(E[0])
        assert len(set().union(*(E[i] for i in labels)))==t*(h-1)
        return 1
    return 0

def forest_component_check(E):
    if not E: return 0
    h=len(E[0]);comps=components(E)
    if any(len(set().union(*(E[i] for i in c)))!=len(c)*(h-1)+1 for c in comps):
        return 0
    H=Counter(map(len,comps));Z=Counter()
    for t in range(1,len(E)+1):
        for es in combinations(E,t):
            if connected(es): Z[t]+=1
    for t in range(1,len(E)+1):
        assert 0<=Z[t]-H[t]<=(t+1)*Z[t+1]
    return 1

def binary_checks():
    count=0
    for n in (4,9,16):
        for u,v in product(range(-4,5),repeat=2):
            if not u or not v or gcd(u,v)!=1: continue
            E=defaultdict(list)
            for x,y in product(range(n+1),repeat=2):
                if x!=y and (u!=v or x<y):
                    E[u*x+v*y].append({x,y})
            for es in E.values():
                assert len({tuple(sorted(e)) for e in es})==len(es)
                deg=Counter(x for e in es for x in e)
                assert max(deg.values(),default=0)<=2
                for c in components(es):
                    assert len(set().union(*(es[i] for i in c)))==len(c)+1
                count+=1
    return count

def crt_checks():
    count=0
    for coeff in [(2,3,6),(6,10,15),(2,3,5,30),(-2,3,6),(1,1,1),(-1,-1,1,1),(4,6,9)]:
        gs=[reduce(gcd,[abs(v) for j,v in enumerate(coeff) if i!=j]) for i in range(len(coeff))]
        assert all(gcd(u,g)==1 for u,g in zip(coeff,gs))
        assert all(gcd(a,b)==1 for a,b in combinations(gs,2))
        G=lcm(*gs)
        vals=[F(i+1,i+2) for i in range(len(gs))]
        rhs=sum(vals)**2+sum((g-1)*f*f for g,f in zip(gs,vals))
        for b in range(G):
            lhs=sum((sum(g*f for u,g,f in zip(coeff,gs,vals) if (b-u*x)%g==0)**2
                     for x in range(G)),F(0))/G
            assert lhs==rhs
            count+=1
    return count

def density(coeff,y):
    # Exact positive-part formula for sum of signed uniform coordinates.
    r=len(coeff);absu=[abs(u) for u in coeff]
    d=sum(-u for u in coeff if u<0)
    prod=reduce(lambda a,b:a*b,absu,1)
    return sum(((-1)**len(J)*max(y+d-sum(J),0)**(r-1)
                for J in subsets(absu)),F(0))/(factorial(r-1)*prod)

def beta3(coeff,theta):
    # Integrate piecewise quadratic profile exactly using Simpson's rule.
    g=[gcd(*[abs(u) for j,u in enumerate(coeff) if j!=i]) for i in range(3)]
    aut=reduce(lambda a,b:a*b,(factorial(x) for x in Counter(coeff).values()),1)
    cuts={F(0),F(1)}
    others=[]
    for i,u in enumerate(coeff):
        rem=[v for j,v in enumerate(coeff) if i!=j]
        others.append(rem)
        d=sum(-v for v in rem if v<0)
        for J in subsets([abs(v) for v in rem]):
            x=(theta+d-sum(J))/u
            if 0<x<1: cuts.add(x)
    def f(x):
        fs=[density(rem,theta-u*x) for rem,u in zip(others,coeff)]
        return (sum(fs)**2+sum((gi-1)*fi*fi for gi,fi in zip(g,fs)))/(2*aut*aut)
    c=sorted(cuts)
    return sum(((b-a)*(f(a)+4*f((a+b)/2)+f(b))/6 for a,b in zip(c,c[1:])),F(0))

def pair_count3(n,coeff,b):
    # Enumerate ordered solutions, both unrestricted and injective.
    u,v,w=coeff; labels=set()
    unrestricted=[Counter() for _ in range(3)]
    injective=[Counter() for _ in range(3)]
    for x in range(n+1):
        for y in range(n+1):
            t=b-u*x-v*y
            if t%w: continue
            z=t//w
            if not 0<=z<=n: continue
            for i,a in enumerate((x,y,z)): unrestricted[i][a]+=1
            if len({x,y,z})<3: continue
            for i,a in enumerate((x,y,z)): injective[i][a]+=1
            labels.add(tuple(sorted(zip((x,y,z),coeff))))
    inc=[Counter() for _ in range(4)]
    for lab in labels:
        a=[x for x,c in lab]
        for t in range(1,4):
            inc[t].update(combinations(a,t))
    # Inclusion-exclusion counts each pair with intersection size one.
    B=sum((-1)**(t-1)*t*sum(comb(d,2) for d in inc[t].values()) for t in range(1,4))
    return B,len(labels),inc[1],unrestricted,injective

def profile_checks():
    assert beta3((1,1,1),F(3,2))==F(7,96)
    count=1
    for coeff,theta in [((1,1,1),F(3,2)),((2,3,6),F(11,2)),((-2,3,6),F(7,2)),((1,-1,2),F(1))]:
        beta=beta3(coeff,theta)
        assert beta>0
        rem=[[v for j,v in enumerate(coeff) if j!=i] for i in range(3)]
        gs=[gcd(*map(abs,v)) for v in rem]
        G=lcm(*gs)
        aut=reduce(lambda a,b:a*b,(factorial(x) for x in Counter(coeff).values()),1)
        # A two-uniform density has sup <=1/max(|a|,|b|)
        # and Lipschitz constant <=1/|ab|.  On each residue class,
        # the squared sum divided by 2 aut^2 is thus bounded/Lipschitz.
        M0=sum(F(g,max(map(abs,v))) for g,v in zip(gs,rem))
        L0=sum(F(g*abs(u),abs(v[0]*v[1])) for g,u,v in zip(gs,coeff,rem))
        sup=M0*M0/(2*aut*aut);lip=M0*L0/(aut*aut)
        for n in (60,120,240,480):
            b=int(theta*n)
            assert F(b,n)==theta
            B,M,deg,U,I=pair_count3(n,coeff,b)
            predicted={}
            for x in range(n+1):
                vals=[]
                for i,(u,g,v) in enumerate(zip(coeff,gs,rem)):
                    dstar=n*g*density(v,theta-F(u*x,n)) if (b-u*x)%g==0 else F(0)
                    # Exact line-lattice rounding: the real interval of
                    # integer parameters has length dstar, so count error <=1.
                    assert abs(U[i][x]-dstar)<=1,(coeff,n,i,x,U[i][x],dstar)
                    # At most three collisions, except the opposite-
                    # coefficient collapse when the remaining RHS is zero.
                    if not (sum(v)==0 and b-u*x==0):
                        assert abs(I[i][x]-dstar)<=4
                    vals.append(dstar)
                    count+=2
                predicted[x]=sum(vals)/aut
                assert sum(I[i][x] for i in range(3))==aut*deg[(x,)]
            ideal=sum(v*v for v in predicted.values())/(2*n**3)
            # Residue-class Riemann bound, from a mesh G/n:
            # two endpoint pieces plus Lipschitz error, divided by G.
            assert abs(ideal-beta)<=G*(2*sup+lip)/n
            # Explicit finite error decomposition, using the exact
            # overlap overcount correction and coordinate rounding errors.
            d2=sum(F(deg[(x,)]**2,2) for x in range(n+1))
            assert d2>=B
            coord_error=sum(abs(deg[(x,)]**2-predicted[x]**2)/2 for x in range(n+1))
            assert abs(F(B,n**3)-beta)<=((d2-B)+coord_error)/n**3+G*(2*sup+lip)/n
            count+=3
    return count

def main():
    p=F(1,3)
    hazards=clumps=forests=cycles=0
    for h in (2,3):
        universe=[set(e) for e in combinations(range(5),h)]
        for es in subsets(universe):
            if not es: continue
            hazards+=hazard_checks(es,5,p)
            clumps+=clump_checks(es,p)
            forests+=forest_component_check(es)
            cycles+=shortest_cycle_check(es)
    for es in [[{0,1},{0,1},{1,2}],[{0,1,2},{0,1,2},{2,3,4}],[{0,1,2},{2,3,4},{0,4,5}]]:
        n=1+max(set().union(*es))
        hazards+=hazard_checks(es,n,p)
        clumps+=clump_checks(es,p)
        cycles+=shortest_cycle_check(es)
    ranks=0
    for n,coeff,sgn,tmax in [(5,(1,1,-1),False,4),(6,(1,1,-1,-1),True,3)]:
        rows=possible_rows(n,coeff,sgn)
        for t in range(1,tmax+1):
            for es in combinations(rows,t): ranks+=rank_check(es,len(coeff))
    rng=Random(12)
    # Deterministic seeded exact pattern tests; not a statistical validation.
    for h in range(3,7):
        coeff=tuple(range(1,h+1))
        for _ in range(2000):
            n=rng.randrange(h,3*h+1)
            rows=set()
            for _ in range(rng.randrange(1,8)):
                a=rng.sample(range(n),h); row=[0]*n
                for i,c in zip(a,coeff): row[i]=c
                rows.add(tuple(row))
            ranks+=rank_check(sorted(rows),h)
            cycles+=shortest_cycle_check([{i for i,c in enumerate(row) if c} for row in rows])
    print(f"PASS: {hazards} exact conditional hazards; {clumps} clump likelihoods; "
          f"{forests} forest component identities; {cycles} shortest-cycle structures; "
          f"{ranks} connected rank patterns; {binary_checks()} binary affine graphs; "
          f"{crt_checks()} gcd-residue averages; {profile_checks()} bulk profile identities")

if __name__=="__main__": main()
