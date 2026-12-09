"""Independent exact finite diagnostics for the decorated-clique formula."""
from functools import lru_cache
from itertools import combinations, product


def order_formula(xs, active):
    q = sum(x//2 for x in xs)
    odd = sum((x%2)<<i for i,x in enumerate(xs))
    r = odd.bit_count()
    b = (odd & ~active).bit_count()
    return q+(r-(b+2)//3)//2


def brute_order(n, active):
    # Materialize each square separately, avoiding generator-capture ambiguity.
    gens = [tuple(2 if i==j else 0 for i in range(n)) for j in range(n)]
    gens += [tuple(int(i in e) for i in range(n))
             for e in combinations(range(n),3)]
    gens += [tuple(int(i in e) for i in range(n))
             for e in combinations(range(n),2)
             if all((active>>i)&1 for i in e)]
    @lru_cache(None)
    def dp(xs):
        return max([0]+[1+dp(tuple(x-g for x,g in zip(xs,v)))
                       for v in gens if all(x>=g for x,g in zip(xs,v))])
    return dp


def submasks(mask):
    s=mask
    while True:
        yield s
        if s==0: break
        s=(s-1)&mask


def check_v(n, alphas, vs):
    full=(1<<n)-1
    best=[10**9]*(n+2)
    for odd in range(1<<n):
        xs=tuple((odd>>i)&1 for i in range(n))
        for active in range(1<<n):
            o=order_formula(xs,active)
            if any(order_formula(tuple(x+int(j==i) for j,x in enumerate(xs)),active)!=o+1
                   for i in range(n)):
                continue
            bad=full^active
            single=sum(1<<i for i in range(n) if (bad>>i)&1
                       and order_formula(xs,active|(1<<i))>o)
            # Compare the full activation truth table with a disjunction of singleton activations.
            if any((order_formula(xs,active|s)>o)!=bool(s&single) for s in submasks(bad)):
                continue
            cost=sum(alphas[i] for i in range(n) if (active>>i)&1)
            cost+=sum(vs[i] for i in range(n) if (single>>i)&1)
            for k in range(o+1,n+2):
                best[k]=min(best[k],2*(k-1-o)+odd.bit_count()+cost)
    C=min(sum(alphas)-1,min(alphas[i]+vs[j] for i in range(n) for j in range(n) if i!=j))
    assert all(best[k]==2*k+C for k in range(1,n+2)),(n,alphas,vs,best,C)
    return n+1


def main():
    N=0
    for n in range(2,7):
        for active in range(1<<n):
            dp=brute_order(n,active)
            for xs in product(range(4),repeat=n):
                assert dp(xs)==order_formula(xs,active),(n,active,xs,dp(xs),order_formula(xs,active))
                N+=1
    V=0
    for n in range(2,8):
        for a,v in [(3,3),(1,0),(2,1),(4,7)]:
            V+=check_v(n,[a]*n,[v]*n)
        V+=check_v(n,list(range(1,n+1)),list(range(n)))
        V+=check_v(n,[1+i%3 for i in range(n)],[2+((2*i+1)%5) for i in range(n)])
    print(f'PASS {N} literal packing states; {V} complete abstract v-number minima')

if __name__=='__main__': main()
