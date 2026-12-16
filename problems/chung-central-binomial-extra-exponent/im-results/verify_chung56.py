import sys, json, math, hashlib, itertools
sys.set_int_max_str_digits(0)

def check(obj):
    B=obj['B']; r=B+2; K=1<<B; R=obj['R']; rows=obj['data']
    assert len(R)==r
    # Cost of each block is the number of borrows in that block.
    def cost(c):
        return 0 if c in (0,K) else B-((c&-c).bit_length()-1)
    expected={c for c in itertools.product(range(K+1),repeat=r)
              if c not in ((0,)*r,(K,)*r) and sum(map(cost,c))<=B}
    seen=set(); ls=set(); L0=1
    for c,p,l,d,e in rows:
        c=tuple(c); comp=tuple(K-x for x in c)
        assert c in expected and c not in seen and comp not in seen
        seen.update((c,comp))
        assert p>2 and p%2==1 and l>1 and d%l==0
        h=d//l; L0=math.lcm(L0,h)
        assert l not in ls and math.gcd(l,math.prod(ls))==1; ls.add(l)
        assert len(e)==r and all((a-R[i])%h==0 for i,a in enumerate(e))
        assert pow(2,d,p)==1
        x=[pow(2,a,p) for a in e]
        assert (2+sum(x))%p==0 and (K+sum(a*b for a,b in zip(c,x)))%p==0
    assert seen==expected
    assert math.gcd(L0,math.prod(ls))==1
    # Incremental CRT, pairwise coprime large factors and one common small part.
    M=L0; A=[x%L0 for x in R]
    for c,p,l,d,e in rows:
        inv=pow(M,-1,l)
        A=[x+M*((a-x)*inv%l) for x,a in zip(A,e)]
        M*=l
    # Give the exponents increasing disjoint blocks of binary positions.
    A=[x+(B+2)*(i+1)*M for i,x in enumerate(A)]
    assert A[0]>=B+1 and all(y-x>=B+1 for x,y in zip(A,A[1:]))
    for c,p,l,d,e in rows:
        assert M%d==0 and all((a-u)%d==0 for a,u in zip(A,e))
        x=[pow(2,a%d,p) for a in A]
        assert (2+sum(x))%p==0 and (K+sum(a*b for a,b in zip(c,x)))%p==0
    digest=hashlib.sha256(json.dumps(obj,sort_keys=True,separators=(',',':')).encode()).hexdigest()
    print(f'B={B}; r={r}; patterns={len(expected)}; rows={len(rows)}; L0={L0}; M digits={len(str(M))}; sha256={digest}')
    return M,A

if __name__=='__main__':
    for name in sys.argv[1:]:
        with open(name) as f: check(json.load(f))
