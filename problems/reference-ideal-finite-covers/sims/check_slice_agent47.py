"""Finite diagnostics for predecessor-forest codimension bounds; no proof premise."""
from itertools import combinations
from random import Random
from collections import defaultdict
from check_coarse_dilworth_agent47 import closure, partition, packing


def ideals(n, lt):
    pred = [sum(1<<j for j in range(n) if lt[j]>>i&1) for i in range(n)]
    return [I for I in range(1<<n) if all(not(I>>i&1) or pred[i]&I == pred[i] for i in range(n))]


def make_code(X, chains, less, N):
    """Use a deterministic sink-root and shortest-path rule."""
    included = [x for c in chains for x in c if X>>x&1]
    maxima = {x for x in included if not any(less(x,y) for y in included)}
    positions = {i:j for i,c in enumerate(chains) for j,x in enumerate(c) if x in maxima}
    active = {i for i,j in positions.items() if j>=N-1}
    adj = {i:{j for j in active if i!=j and less(chains[i][positions[i]-N+1], chains[j][positions[j]])} for i in active}
    reach = {i:{i}|adj[i] for i in active}
    for _ in active:
        for i in active: reach[i] |= set().union(*(reach[j] for j in tuple(reach[i])))
    roots = sorted(i for i in active if i==min(j for j in reach[i] if i in reach[j]) and all(i in reach[j] for j in reach[i]))
    depth = {i:0 for i in roots}
    while len(depth)<len(active):
        new={i:1+min(depth[j] for j in adj[i] if j in depth) for i in active-depth.keys() if adj[i]&depth.keys()}
        assert new
        depth.update(new)
    code=[]
    for i,c in enumerate(chains):
        if i not in positions: code.append(('a',))
        elif i not in active: code.append(('b',positions[i]))
        elif i in roots: code.append(('r',))
        else:
            j=min(j for j in adj[i] if depth[j]==depth[i]-1)
            p=max(h for h,z in enumerate(c) if less(z,chains[j][positions[j]]))
            delta=positions[i]-p
            assert 1<=delta<=N-1
            code.append(('d',j,delta))
    segments=[chains[i][positions[i]-N+1:positions[i]+1] for i in roots]
    assert all(X>>x&1 for c in segments for x in c)
    assert all(not less(x,y) and not less(y,x) for c,d in combinations(segments,2) for x in c for y in d)
    return tuple(code), tuple(positions[i] for i in roots), segments


def exercise(n, lt, rng):
    less=lambda i,j:bool(lt[i]>>j&1)
    ch=partition(n,less); w=len(ch); allI=ideals(n,lt)
    OJ=[(rng.choice(allI),rng.choice(allI)) for _ in range(5)]
    OJ += [(0,0),((1<<n)-1,0)]
    samples=0; monotonicity=0; fibers=0
    for N in (2,3):
        k=packing(n,lt,N); b=w*(N-1)
        for O,J in OJ:
            for R in (1,2,4):
                ball=[I for I in allI if (I^J).bit_count()<=R]
                H=0
                for I in ball: H|=I^J
                hc=[[x for x in c if H>>x&1] for c in ch]
                for stride in (1,2,3):
                    entries=defaultdict(list)
                    groups=defaultdict(list)
                    for I in ball:
                        B=I&~O; A=O&~I
                        signs=tuple(any(A>>x&1 for x in c) for c in hc)
                        P=[[x for x in c if not O>>x&1][stride-1::stride] if not neg else [] for c,neg in zip(hc,signs)]
                        Q=[[x for x in c[::-1] if O>>x&1][stride-1::stride] if neg else [] for c,neg in zip(hc,signs)]
                        pm=sum(1<<x for c in P for x in c); qm=sum(1<<x for c in Q for x in c)
                        X=B&pm; Y=A&qm
                        cp,rp,sp=make_code(X,P,less,N)
                        cm,rm,sm=make_code(Y,Q,lambda a,b:less(b,a),N)
                        assert len(rp)+len(rm)<=k
                        assert all(not less(x,y) and not less(y,x) for c in sp for d in sm for x in c for y in d)
                        if B.bit_count()>b and A.bit_count()>b:
                            assert len(rp)+len(rm)+(not rp)+(not rm)<=k
                        code=(signs,cp,cm)
                        entries[code].append((rp,rm,X.bit_count(),Y.bit_count(),I))
                        groups[(signs,X,Y)].append(I)
                        ep=(B&H).bit_count()-stride*X.bit_count()
                        em=(A&H).bit_count()-stride*Y.bit_count()
                        assert ep>=0 and em>=0 and ep+em<=w*(stride-1)
                        samples+=1
                    for same in groups.values():
                        for I,K in combinations(same,2):
                            assert (I^K).bit_count()<=w*(stride-1)
                            fibers+=1
                    for arr in entries.values():
                        for a,c in combinations(arr,2):
                            rp,rm,p,m,_=a; sp,sm,q,z,_=c
                            dif=[(x,y) for x,y in zip(rp+rm,sp+sm) if x!=y]
                            if len(dif)!=1: continue
                            x,y=dif[0]
                            if rp!=sp:
                                assert m==z and (q-p)*(y-x)>0
                            else:
                                assert p==q and (z-m)*(y-x)>0
                            monotonicity+=1
    return samples,monotonicity,fibers


def main():
    rng=Random(4712087)
    data={(5,closure(5,mask)) for mask in range(1<<10)}
    data.update((8,closure(8,rng.getrandbits(28))) for _ in range(120))
    totals=[0,0,0]
    for n,lt in sorted(data):
        for i,x in enumerate(exercise(n,lt,rng)): totals[i]+=x
    print('PASS',len(data),'finite posets;',totals[0],'encodings;',totals[1],'strict root comparisons;',totals[2],'covering-fiber pairs')

if __name__=='__main__': main()
