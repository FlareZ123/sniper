"""Exact selected gamma-theta obstructions. H=complement G; masks are N_H."""
from itertools import combinations, product

def deficits(N):
    return [(u,v) for u,v in combinations(range(len(N)),2) if not N[u]&N[v]]

def winning(N,k=3):
    n=len(N); A=(1<<n)-1; S=[]
    for C in combinations(range(n),k):
        common=A
        for i in C: common &= N[i]
        if common==0: S.append(sum(1<<v for v in C))
    good=set(S); sizes=[len(good)]
    while True:
        bad=[]
        for C in good:
            unocc=A^C
            while unocc:
                r=unocc&-unocc; unocc^=r
                legal=C&~N[r.bit_length()-1]
                while legal:
                    v=legal&-legal; legal^=v
                    if C^v^r in good: break
                else:
                    bad.append(C); break
        if not bad:return sizes
        good.difference_update(bad); sizes.append(len(good))
        if not good:return sizes

def three_colorable(N):
    n=len(N); C=[-1]*n; C[0]=0
    def rec():
        if -1 not in C:return True
        masks=[sum(1<<c for c in set(C[j] for j in range(n) if N[i]>>j&1) if c>=0) if C[i]<0 else -1 for i in range(n)]
        v=max((i for i in range(n) if C[i]<0),key=lambda i:(masks[i].bit_count(),N[i].bit_count()))
        for c in range(3):
            if not masks[v]>>c&1:
                C[v]=c
                if rec():return True
                C[v]=-1
        return False
    return rec()

def extend(N,S):
    n=len(N);return [x|((1<<n) if S>>i&1 else 0) for i,x in enumerate(N)]+[S]

def add_edge(N,u,v):
    M=N.copy();M[u]|=1<<v;M[v]|=1<<u;return M

def triangle(N):
    return any(N[u]>>v&1 and N[u]>>w&1 and N[v]>>w&1 for u,v,w in combinations(range(len(N)),3))

def build_cayley(d,D):
    V=list(product(range(3),repeat=d));D=set(D)|{tuple(-x%3 for x in v) for v in D}
    return [sum(1<<j for j,y in enumerate(V) if tuple((a-b)%3 for a,b in zip(x,y)) in D) for x in V]

def basis_caps(d):
    P=[v for v in product(range(3),repeat=d) if any(v) and next(x for x in v if x)==1]
    basis={tuple(int(i==j) for i in range(d)) for j in range(d)}
    candidates=[v for v in P if v not in basis]
    for bits in range(1<<len(candidates)):
        yield list(basis|{v for i,v in enumerate(candidates) if bits>>i&1})

def exact_small_cayley():
    for d in (1,2,3):
        count=complete=non3=0
        for D in basis_caps(d):
            count+=1
            N=build_cayley(d,D)
            if deficits(N):continue
            complete+=1
            if any(all(N[u]>>v&1 for u,v in combinations(Q,2)) for Q in combinations(range(len(N)),4)):continue
            if any(all(sum(a*b for a,b in zip(f,v))%3!=0 for v in D) for f in product(range(3),repeat=d)):continue
            non3+=1
            assert not winning(N)[-1]
        print('ternary d=',d,'all basis-containing sets',count,'pair complete',complete,'non-3-col K4-free pair complete',non3,flush=True)
        assert count==[1,4,1024][d-1] and complete==[1,4,1017][d-1] and non3==0

def main():
    N=[102,149,523,564,170,89,417,338,704,268]
    assert deficits(N)==[(8,9)] and winning(N)==[86] and triangle(N) and not three_colorable(N)
    repairs=[]
    for u,v in combinations(range(10),2):
        if N[u]>>v&1:continue
        M=add_edge(N,u,v)
        if not deficits(M):
            repairs.append((u,v,winning(M)))
            assert not winning(M)[-1]
    assert [(u,v) for u,v,_ in repairs]==[(2,8),(3,8),(6,9),(7,9)]
    print('single edge repairs:',repairs,flush=True)
    ex=[]
    for S in range(1<<10):
        if S&768!=768:continue
        M=extend(N,S); w=winning(M)
        if w[-1]:ex.append((S,len(deficits(M)),w))
    assert [(s,d) for s,d,_ in ex]==[(768,4),(769,2),(770,2),(784,2),(800,2)]
    print('winning one-vertex repairs:',ex,flush=True)
    M=extend(extend(N,769),1041)
    assert deficits(M)==[(4,11)] and winning(M)==[154]
    print('two-extension one-defect graph:',M,flush=True)
    checked=0;best=100;numcomplete=0
    for s,_,_ in ex:
        M=extend(N,s)
        for t in range(1<<11):
            K=extend(M,t)
            d=len(deficits(K));checked+=1
            if d==0:
                numcomplete+=1;assert not winning(K)[-1]
            elif d<best and winning(K)[-1]:best=d
    assert (checked,numcomplete,best)==(10240,1008,1)
    print('all two-vertex repair possibilities after winning first repair:',checked,'pair-complete',numcomplete,'best winning deficit',best,flush=True)
    exact_small_cayley()

if __name__=='__main__':main()
