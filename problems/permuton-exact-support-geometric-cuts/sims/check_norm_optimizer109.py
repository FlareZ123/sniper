"""Exact rational QP regressions for the positive-gain cycle comparison.
The optimizer is obtained by enumerating active-set bases in a low-dimensional
transportation parametrization, without floating-point optimization.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
import random


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def solve(a,b):
    """Square rational system, returning None when singular."""
    n=len(b)
    t=[[Q(x) for x in row]+[Q(rhs)] for row,rhs in zip(a,b)]
    for i in range(n):
        pivot=next((j for j in range(i,n) if t[j][i]),None)
        if pivot is None: return None
        t[i],t[pivot]=t[pivot],t[i]
        v=t[i][i]
        t[i]=[x/v for x in t[i]]
        for j in range(n):
            if j!=i and t[j][i]:
                v=t[j][i]
                t[j]=[x-v*y for x,y in zip(t[j],t[i])]
    return tuple(row[-1] for row in t)


def transport_affine(n):
    """Row and column sums 1; free top-left (n-1)^2 cells."""
    d=(n-1)**2
    a=[]; b=[]
    for i in range(n):
        for j in range(n):
            if i<n-1 and j<n-1:
                a.append(tuple(int(k==i*(n-1)+j) for k in range(d))); b.append(0)
            elif i<n-1:
                a.append(tuple(-int(k//(n-1)==i) for k in range(d))); b.append(1)
            elif j<n-1:
                a.append(tuple(-int(k%(n-1)==j) for k in range(d))); b.append(1)
            else:
                a.append((1,)*d); b.append(2-n)
    return a,b


def exact_minimum(n,c,cap,q):
    """Min sum x_ij^2 with row/col sums 1, 0<=x<=cap, c*x>=q."""
    a,b=transport_affine(n); d=(n-1)**2
    H=[[sum(row[i]*row[j] for row in a) for j in range(d)] for i in range(d)]
    h=[sum(row[i]*v for row,v in zip(a,b)) for i in range(d)]
    # inequalities M*y>=r. Upper cap 1 redundant by row sums.
    ineq=[(row,-v) for row,v in zip(a,b)]
    ineq.extend((tuple(-x for x in row),v-u) for row,v,u in zip(a,b,cap) if u<1)
    ineq.append((tuple(sum(c[k]*a[k][j] for k in range(n*n)) for j in range(d)),q-dot(c,b)))
    best=None; ties=set()
    for k in range(d+1):
        for inds in combinations(range(len(ineq)),k):
            rows=[ineq[i][0] for i in inds]; rhs=[ineq[i][1] for i in inds]
            mat=[H[i]+[row[i] for row in rows] for i in range(d)]+[list(row)+[0]*k for row in rows]
            sol=solve(mat,[-v for v in h]+rhs)
            if sol is None: continue
            y=sol[:d]
            if any(dot(row,y)<rhs for row,rhs in ineq): continue
            x=tuple(v+dot(row,y) for row,v in zip(a,b))
            e=dot(x,x)
            if best is None or e<best[0]:
                best=(e,x); ties={x}
            elif e==best[0]: ties.add(x)
    assert best is not None and len(ties)==1, (n,c,cap,q,ties)
    return best[1]


def cycles(n,c,f,g):
    adj=[[] for _ in range(2*n)]
    for i in range(n):
        for j in range(n):
            k=i*n+j
            if g[k]>f[k]: adj[i].append((n+j,c[k]))
            elif g[k]<f[k]: adj[n+j].append((i,-c[k]))
    out=[]
    for s in range(2*n):
        def dfs(u,visited,gain):
            for v,w in adj[u]:
                if v==s:
                    out.append(gain+w)
                elif v>s and v not in visited:
                    dfs(v,visited|{v},gain+w)
        dfs(s,{s},0)
    return out


def check_qp():
    rng=random.Random(109261211)
    count=pairs=cycles_count=endpoints=0
    for n,trials in [(2,120),(3,18)]:
        ps=list(permutations(range(n)))
        for _ in range(trials):
            witness=rng.choice(ps)
            cap=tuple(int(j==witness[i] or rng.random()<0.8) for i in range(n) for j in range(n))
            c=tuple(rng.randrange(-3,4) for _ in range(n*n))
            values=[sum(c[i*n+p[i]] for i in range(n)) for p in ps if all(cap[i*n+p[i]] for i in range(n))]
            low,high=min(values),max(values)
            qs=sorted(set([Q(low),Q(high),Q(2*low+high,3),Q(low+2*high,3)]))
            xs=[exact_minimum(n,c,cap,q) for q in qs]
            count+=len(xs)
            for i,j in combinations(range(len(xs)),2):
                f,g=xs[i],xs[j]
                assert dot(c,f)<=dot(c,g)
                cs=cycles(n,c,f,g)
                assert all(x>0 for x in cs),(n,c,cap,qs[i],qs[j],cs)
                if f!=g: assert cs
                pairs+=1; cycles_count+=len(cs); endpoints+=int(j==len(xs)-1)
    return count,pairs,cycles_count,endpoints


def check_gate_energies():
    """Dyadic exact exponents for p=2, p=3, and p=3/2 matched gates."""
    count=0
    for i in range(30):
        k=Q(1,2**(i+6))
        for j in range(i+8,i+28):
            beta=Q(1,2**j)
            for p in (2,3):
                alpha=k*beta**(p-1)
                assert 0<alpha<=beta
                assert alpha*beta*(1/beta)**p==k
                count+=1
            # p=3/2, alpha square of a dyadic. n=2(j-i-6) gives
            # sqrt(alpha)*2^(n/2)=k. Area and mass imply energy^2=k^2.
            alpha=Q(1,2**(2*j)); n=2*(j-i-6)
            area=alpha**2/2**n
            assert alpha**3/area==k**2
            assert n>0 and alpha*2**(n-1)<k**2
            count+=1
    return count


if __name__=='__main__':
    print('exact QP solutions / threshold pairs / directed cycles / endpoint pairs:', *check_qp())
    print('exact p-energy gate checks:',check_gate_energies())
