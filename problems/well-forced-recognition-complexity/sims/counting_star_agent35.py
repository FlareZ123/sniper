from itertools import product
import random

def build(v, clauses, t):
    n=4*v+1
    rails=[((1+4*i,2+4*i),(3+4*i,4+4*i)) for i in range(v)]
    rows=[]
    for T,F in rails: rows += [T,F,(0,T[0],F[0])]
    for clause in clauses:
        rows.append(tuple(sorted({0}|{z for a in clause for z in rails[abs(a)-1][a<0]})))
    logical=[r for r in rows for _ in range(t)]+[(0,)]
    k=len(logical); N=n+k
    masks=[sum(1<<j for j in r)|(1<<(n+i)) for i,r in enumerate(logical)]
    masks.append(((1<<k)-1)<<n)
    return n,k,N,rails,logical,masks

def closure(seed,rows):
    while True:
        old=seed
        for r in rows:
            w=r&~seed
            if w and not w&(w-1): seed |= w
        if seed==old:return seed

def is_min(seed,rows,N):
    full=(1<<N)-1
    if closure(seed,rows)!=full:return False
    p=seed
    while p:
        b=p&-p;p-=b
        if closure(seed^b,rows)==full:return False
    return True

def predicted(v,clauses,t):
    n,k,N,rails,logical,rows=build(v,clauses,t)
    out=set();sols=0
    for a in product((False,True),repeat=v):
        if not all(any(a[abs(x)-1]==(x>0) for x in c) for c in clauses):continue
        sols+=1
        Y={0}|{z for i,val in enumerate(a) for z in rails[i][not val]}
        p=sum(1<<(n+i) for i,r in enumerate(logical[:-1]) if Y.intersection(r))
        opts=[]
        for i,val in enumerate(a):
            R=rails[i][val]
            ids=[j for j,r in enumerate(logical) if r==R]
            assert len(ids)==t
            opts.append([sum(1<<z for z in R)]+[(1<<z)|(1<<(n+j)) for z in R for j in ids])
        for choice in product(*opts):out.add(p|sum(choice))
    assert len(out)==sols*(1+2*t)**v
    assert all(x.bit_count()==2*v+t*(2*v+len(clauses)) for x in out)
    return out,rows,N,n

def main():
    cases=[(1,[],2),(1,[(1,)],2),(1,[(-1,)],2),(1,[(1,-1)],2),(1,[(1,),(-1,)],2),(1,[],3)]
    exhaustive=0;witnesses=0
    for v,c,t in cases:
        expected,rows,N,n=predicted(v,c,t)
        actual={s for s in range(1<<N) if s.bit_count()>n and is_min(s,rows,N)}
        assert actual==expected,(v,c,t,actual^expected)
        exhaustive+=1<<N
    rng=random.Random(351773)
    for v in [1,2,3]:
        for _ in range(12):
            c=[tuple(rng.choice((-1,1))*rng.randint(1,v) for _ in range(rng.randint(1,3))) for _ in range(rng.randint(0,4))]
            t=4*v+2
            e,rows,N,n=predicted(v,c,t)
            for s in rng.sample(sorted(e),min(100,len(e))):
                assert is_min(s,rows,N),(v,c,t,s)
                witnesses+=1
            L=2*v+t*(2*v+len(c))
            assert len(e)<2**(L-n)
    print(f'PASS: {len(cases)} complete small cases; {exhaustive} seed masks; {witnesses} direct generated-witness minimality checks; 36 valid-parameter counting/modulus checks')
if __name__=='__main__':main()
