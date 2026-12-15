from fractions import Fraction as F
from itertools import product

def deficit(words,k,L):
    left,right=words[:L],words[L:]
    A=[{j for j,c in enumerate(left) if c==i} for i in range(k)]
    B=[{j for j,c in enumerate(right) if c==i} for i in range(k)]
    def holes(X,Y):
        return L-len({x+y for x in X for y in Y if x+y<L})
    return sum(holes(a,a)+holes(b,b)-2*holes(a,b) for a,b in zip(A,B))

def check(k,L,cap):
    configs=list(product(range(k),repeat=2*L))
    values=[deficit(w,k,L) for w in configs]
    p=F(1,k); r=1-p*p
    exact=2*k*sum((1-p if s%2==0 else 1)*r**((s+1)//2)-r**(s+1) for s in range(L))
    assert F(sum(values),len(values))==exact, (k,L,exact)
    assert 2*k*((2-p-p*p)/p**2-r/p**2)==2*k**3-2*k**2
    good=[(w,v) for w,v in zip(configs,values) if all(w[:L].count(i)<=cap and w[L:].count(i)<=cap for i in range(k))]
    assert good
    comparisons=0
    for a,(w,v) in enumerate(good):
        for z,u in good[a+1:]:
            d=sum(x!=y for x,y in zip(w,z))
            assert abs(v-u)<=6*cap*d
            comparisons+=1
    print(f'k={k}, L={L}, cap={cap}: {len(configs)} configurations, {comparisons} capped-pair checks, E D={exact}')
    return len(configs),comparisons

if __name__=='__main__':
    totals=[check(*args) for args in [(2,4,2),(2,5,3),(3,3,2),(4,2,1)]]
    print('PASS',sum(x for x,y in totals),'configurations;',sum(y for x,y in totals),'capped pair comparisons')
