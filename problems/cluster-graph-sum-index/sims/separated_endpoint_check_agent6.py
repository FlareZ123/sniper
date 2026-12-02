from itertools import combinations

def R(A):
    return {x+y for x,y in combinations(A,2)}

def large(m,b):
    yield tuple(range(b,b+m))
    for i in range(1,m):
        yield tuple(x for x in range(b,b+m+1) if x!=b+i)

width=alignment=small=upper=0
for m in range(6,31):
    L=2*m-3
    for D in large(m,0):
        for p in range(1,2*m+1):
            X=set(D)|{x+p for x in D}
            if len(X)<=m+2: assert p<=2
            if p==2: assert len(X)>=m+2
            width+=1
    for b in range(-4,5):
        for F in large(m,0):
            rf=R(F)
            for O in large(m,b):
                ro={x+1 for x in R(O)}
                W=rf|ro
                if len(W)<=L+1:
                    assert b in (-1,0)
                    assert min(W)>=2*b+2 if b==-1 else min(W)>=1
                    alignment+=1
                    for p,q in ((1,2),(2,1)):
                        for a in range(-10,-p):
                            twice_d=2*a+p-q-1
                            if twice_d%2: continue
                            d=twice_d//2
                            if d+q>=b: continue
                            H={x+y for x in (a,a+p) for y in O}|{x+y for x in F for y in (d,d+q)}
                            if len(H)>m+2: continue
                            assert len(H)==m+2
                            M=max(H); t=m+2; w=2*a+p; l=min(W)
                            assert M-t+4<=l
                            assert w<l-1
                            assert M-t+5<2*l-w
                            small+=1
for j in range(3,7):
    for k in range(3,7):
        for J in combinations(range(-2,8),j):
            for K in combinations(range(-2,8),k):
                M=max(max(R(J)),max(R(K))+1)
                t=j+k
                assert J[0]+K[0]+1<=M-t+3
                assert max(J[0]+K[1]+1,J[1]+K[0]+1)<=M-t+4
                assert J[1]+K[1]+1<=M-t+5
                upper+=1
print(f'PASS width={width} feasible_large_alignment={alignment} tiny_cases={small} third_clique_bounds={upper}')
