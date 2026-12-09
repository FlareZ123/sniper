from itertools import combinations
from math import comb
from random import Random


def code(t):
    k = (t + 1) // 2
    T = 2*k
    cols = list(combinations(range(T-1),k))
    d = len(cols)
    rows = [sum((1<<j) for j,c in enumerate(cols) if v in c) for v in range(T)]
    r = comb(T-2,k-2)
    assert all(d-(a^b).bit_count()==r for a,b in combinations(rows,2))
    q = (T-1).bit_length()
    if k%2:
        targets = list(range(1,T))+[0]
    else:
        # T is divisible by 4, so the first T syndromes are a union of 2-flat cosets.
        targets = list(range(1,T))+[0]
        assert __import__('functools').reduce(int.__xor__,targets)==0
    # Solve equations dot(mask, row_v)=target bit using GF(2) elimination.
    masks=[]
    for bit in range(q):
        piv={}
        for row,y in zip(rows,targets):
            b=(y>>bit)&1
            while row:
                p=row.bit_length()-1
                if p not in piv:
                    piv[p]=(row,b);break
                a,c=piv[p]; row^=a;b^=c
            else:
                assert b==0
        z=0
        for p,(row,b) in sorted(piv.items()):
            if ((row&z).bit_count()&1)!=b:z|=1<<p
        masks.append(z)
    def H(z):return sum(((z&m).bit_count()&1)<<j for j,m in enumerate(masks))
    assert [H(z) for z in rows]==targets
    return rows[:t],masks,d,r,q,H


def run():
    rng=Random(20261202)
    pair_checks=cliques=vertices=threshold_checks=0
    for t in range(3,13):
        rows,masks,d,r,q,H=code(t)
        pair_checks+=comb(t,2)
        if d<=10:
            shifts=[z for z in range(1<<d) if H(z)==0]
            assert len(shifts)>=1<<(d-q)
            seen=set(); palette=set()
            for I in combinations(range(d+1),d):
                for z in shifts:
                    labels=[sum((1 if (z^a)>>j&1 else -1)*5**i for j,i in enumerate(I)) for a in rows]
                    assert len(set(labels))==t and not set(labels)&seen
                    seen.update(labels)
                    for a,b in combinations(labels,2):palette.add(a+b)
                    cliques+=1;vertices+=t
            assert len(palette)<=2**r*comb(d+1,r)
        else:
            for _ in range(50):
                z=rng.getrandbits(d)
                for a,b in combinations(rows,2):
                    assert d-((z^a)^(z^b)).bit_count()==r
                    pair_checks+=1
        C=sum(comb(t-2*u,2) for u in range(1,(t-2)//2+1))
        assert C==sum(min(i-1,t-j) for i in range(1,t+1) for j in range(i+1,t+1))
        for rep in range(25):
            xs=sorted(rng.sample(range(-100,101),t))
            es=sorted({a+b for a,b in combinations(xs,2)})
            for h in [es[0]-1]+es:
                mono=sum((b+c<=h) or (a+b>h) for a,b,c in combinations(xs,3))
                assert mono>=C
                threshold_checks+=1
        assert sum((b+c<=t+1) or (a+b>t+1) for a,b,c in combinations(range(1,t+1),3))==C
    for t in range(5,101):
        a=set(range(0,2*t,2)); b=set(range(1,2*t,2));assert not a&b
        assert len({x+y for A in [a,b] for x,y in combinations(A,2)})==2*t-2
    print('PASS',pair_checks,'row-pair checks;',cliques,'disjoint constructed cliques;',vertices,'distinct vertex labels (per instance);',threshold_checks,'threshold checks; 96 two-clique cases')

if __name__=='__main__':run()
