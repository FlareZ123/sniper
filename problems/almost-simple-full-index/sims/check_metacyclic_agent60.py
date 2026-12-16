"""Exact finite regression for the metacyclic defect and witness theorems.
No external dependencies. Python >= 3.9. The unbounded theorem is analytic.
"""
from math import gcd, lcm, prod
from functools import reduce


def prime_factors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def val(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def order(k, m):
    if m == 1:
        return 1
    x, t = k % m, 1
    while x != 1:
        x = x*k % m
        t += 1
    return t


def defect(m, k, n=None):
    n0 = order(k, m)
    if n is None:
        n = n0
    assert n % n0 == 0
    ps = list(prime_factors(m))
    ts = {p: order(k, p) for p in ps}
    D = n//n0
    for p in ps:
        a, b = val(m,p), val(n0,p)
        if p == 2:
            e = min(a, b+1) if a >= 2 and k % 4 == 3 else a
        elif ts[p] == 1:
            e = a
        else:
            E = max([0] + [val(t,p) for t in ts.values() if t % ts[p]])
            e = min(a, b-E)
        D *= p**e
    return D


def centralizer_gcd(m, k, n=None):
    if n is None:
        n = order(k,m)
    return reduce(gcd, (d*n//order(k,d) for y in range(n)
                        for d in [gcd(m,pow(k,y,m)-1)]))


def brute(m,k,n,s):
    """Independent literal multiplication; b**n=a**s, carry is essential."""
    powers = [pow(k,t,m) for t in range(n)]
    elements = [(x,y) for x in range(m) for y in range(n)]
    def mul(g,h):
        x,y = g; u,v = h
        return ((x+powers[y]*u + s*((y+v)//n))%m, (y+v)%n)
    D=0; Z=0
    for g in elements:
        c=sum(mul(g,h)==mul(h,g) for h in elements)
        D=gcd(D,c)
        Z+=c==m*n
    return D,Z


def is_prime(n):
    return n >= 2 and list(prime_factors(n)) == [n]


def fresh_prime(modulus, lower):
    r = ((lower-1)//modulus+1)*modulus+1
    while not is_prime(r):
        r += modulus
    return r


def residue_of_order(t,p):
    assert (p-1)%t == 0
    for u in range(1,p):
        k=pow(u,(p-1)//t,p)
        if pow(k,t,p)==1 and all(pow(k,t//r,p)!=1 for r in prime_factors(t)):
            return k
    raise AssertionError((p,t))


def crt(pairs):
    m=prod(p for p,_ in pairs)
    return sum(k*(m//p)*pow(m//p,-1,p) for p,k in pairs)%m


def graph_family(neighbors, classes):
    """Literal modular-order witnesses from a supplied proper coloring."""
    h=len(neighbors)
    ts=[]
    for _ in range(h):ts.append(fresh_prime(2,ts[-1] if ts else 2))
    ps=[]
    for t in ts:ps.append(fresh_prime(t,max(ts+ps)))
    ys=[p*prod(t for j,t in enumerate(ts) if neighbors[i]>>j&1)
        for i,p in enumerate(ps)]
    ss=[]
    for y in ys:ss.append(fresh_prime(y,max(ts+ps+ss)))
    pairs=[(p,residue_of_order(t,p)) for p,t in zip(ps,ts)]
    pairs += [(s,residue_of_order(y,s)) for s,y in zip(ss,ys)]
    m=prod(ps+ss); n=prod(ps+ts); k=crt(pairs)
    assert pow(k,n,m)==1 and all(pow(k,n//p,m)!=1 for p in ps+ts)
    assert gcd(k-1,m)==1
    cs=[]
    for I in classes:
        y=prod(p for j,p in enumerate(ps) if I>>j&1)*prod(t for j,t in enumerate(ts) if not I>>j&1)
        assert all(not(neighbors[i]&I) for i in range(h) if I>>i&1)
        d=gcd(m,pow(k,y,m)-1)
        assert d==prod(ss[i] if I>>i&1 else ps[i] for i in range(h))
        # ord_d(k)=y, verified via the s_i and p_j components.
        assert pow(k,y,d)==1 and all(pow(k,y//p,d)!=1 for p in prime_factors(y))
        c=d*n//y
        assert c==prod(ss[i]*ts[i] if I>>i&1 else ps[i]**2 for i in range(h))
        cs.append(c)
    assert reduce(gcd,cs)==1
    orders=ts+ys
    for i,p in enumerate(ps):
        assert [j for j,t in enumerate(orders) if t%p==0]==[h+i]
        for j in range(h):
            if neighbors[i]>>j&1:assert ys[i]%ts[j]==0
    return m,n,k


def witness_family(h):
    return graph_family([((1<<h)-1)^(1<<i) for i in range(h)], [1<<i for i in range(h)])


def abstract_graph_check(h):
    """Exhaustive graphs and all exact divisor activation patterns."""
    edges=[(i,j) for i in range(h) for j in range(i+1,h)]
    full=(1<<h)-1
    patterns=graphs=0
    for graph in range(1<<len(edges)):
        adj=[0]*h
        for k,(i,j) in enumerate(edges):
            if graph>>k&1:adj[i]|=1<<j;adj[j]|=1<<i
        covers=set(); independent={I for I in range(full+1)
                                  if all(not(adj[i]&I) for i in range(h) if I>>i&1)}
        for T in range(full+1):
            allowed=sum(1<<i for i in range(h) if adj[i]&~T==0)
            S=allowed
            while True:
                killed=S&~T
                assert killed in independent
                covers.add(killed|(T<<h)|((full^S)<<(2*h)))
                patterns+=1
                if S==0:break
                S=(S-1)&allowed
        for I in independent:
            # S=I, T=V\I is always allowed.
            assert I|((full^I)<<h)|((full^I)<<(2*h)) in covers
        if h<=4:
            # Exact minimum set cover of all three prime types, versus exact coloring DP.
            target=(1<<(3*h))-1
            seen={0}; layer={0}; w=0
            while target not in seen:
                w+=1
                layer={u|v for u in layer for v in covers}-seen
                assert layer
                seen.update(layer)
            color_dp=[0]+[h+1]*full
            for J in range(1,full+1):
                color_dp[J]=1+min(color_dp[J^I] for I in independent if I and I&J==I)
            assert w==max(2,color_dp[full]),(h,graph,w,color_dp[full])
        graphs+=1
    return graphs,patterns


if __name__=='__main__':
    count=centerfree=0
    for m in range(2,401):
        for k in range(1,m):
            if gcd(m,k)!=1:continue
            D=defect(m,k)
            assert D==centralizer_gcd(m,k),(m,k,D)
            count+=1
            centerfree+=gcd(m,k-1)==1
    literal=nonsplit=0
    for m in range(2,13):
        for k in range(1,m):
            if gcd(m,k)!=1:continue
            n0=order(k,m)
            for mult in (1,2,3):
                n=n0*mult
                for s in range(m):
                    if (k-1)*s%m:continue
                    D,Z=brute(m,k,n,s)
                    assert D==defect(m,k,n)==centralizer_gcd(m,k,n),(m,k,n,s,D)
                    assert Z==gcd(m,k-1)*mult
                    literal+=1
                    nonsplit+=s!=0  # nonzero carry, not necessarily genuinely nonsplit
    for m,n,k,want in [(301,21,9,7),(301,21,23,7),(301,21,4,1),(301,42,2,1),(38227,42,2,1)]:
        assert order(k,m)==n and defect(m,k)==centralizer_gcd(m,k)==want
    for h in range(2,7):
        m,n,k=witness_family(h)
        print('witness family h=',h,'m=',m,'n=',n,'k=',k)
    # Cycle C5: three classes; edgeless: two complementary classes.
    graph_family([18,5,10,20,9],[5,10,16])
    graph_family([0]*3,[7,0])
    graph_stats=[abstract_graph_check(h) for h in range(1,6)]
    print('abstract graph census:',graph_stats)
    print('PASS:',count,'faithful actions;',centerfree,'center-free;',literal,'literal carry presentations;',nonsplit,'nonzero carries; source examples 5; witness h=2..6')
