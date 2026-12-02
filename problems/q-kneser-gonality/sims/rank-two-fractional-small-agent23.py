"""Exact finite checks for the sharp rank-two fractional extremals."""
from itertools import product, permutations, combinations
from collections import Counter

def field(q):
    def add(a,b): return a^b if q==4 else (a+b)%q
    def neg(a): return a if q==4 else -a%q
    def mul(a,b):
        if q!=4:return a*b%q
        z=0
        while b:
            if b&1:z^=a
            b>>=1;a<<=1
            if a&4:a^=7
        return z
    return add,neg,mul

def geometry(q):
    add,neg,mul=field(q)
    def norm(x):
        a=next(v for v in x if v)
        b=next(b for b in range(1,q) if mul(a,b)==1)
        return tuple(mul(b,v) for v in x)
    def line(x,y):
        return frozenset([x]+[norm(tuple(add(a,mul(t,b)) for a,b in zip(y,x))) for t in range(q)])
    points={norm(x) for x in product(range(q),repeat=4) if any(x)}
    return norm,line,points

def q4_no_axes():
    norm,line,pts=geometry(4)
    P=(1,0,0,0);A0=(0,1,0,0);B0=(0,0,1,0);C0=(0,0,0,1)
    A1=(1,1,0,0);B1=(1,0,1,0);C1=(1,0,0,1)
    fixed={P,A0,A1,B0,B1,C0,C1}
    third=[line(A0,B0),line(A1,C0),line(B1,C1)]
    assert all(not x&y for x,y in combinations(third,2))
    forced=set([line(P,A0),line(P,B0),line(P,C0)]+third)
    stats=Counter()
    for extra in product(*(sorted(L-fixed) for L in third)):
        T=fixed|set(extra);assert len(T)==10
        cand={line(x,y) for x,y in combinations(T,2) if len(line(x,y)&T)==3}
        stats[len(cand-forced)]+=1
        assert len(cand-forced)<4
    assert sum(stats.values())==27
    print("q4 no axes:",dict(stats))

def q3_tetrahedron():
    norm,line,points=geometry(3)
    lines=sorted({line(x,y) for x,y in combinations(points,2)},key=lambda L:sorted(L))
    T={tuple(int(i==j) for i in range(4)) for j in range(4)}
    E=[line(x,y) for x,y in combinations(T,2)]
    X=set.union(*(set(L) for L in E));assert len(X)==16
    sat=[L for L in lines if not L&X];assert len(sat)==8
    stats=Counter()
    for S in combinations(sat,3):
        if any(L&K for L,K in combinations(S,2)):continue
        stats["sat_triples"]+=1
        U=points-set.union(*(set(L) for L in S))-T
        need={P:1 if P in X else 2 for P in U}
        cand=[L for L in lines if L<=U]
        def rec(need,avail,nsel):
            if not any(need.values()):
                assert nsel==9
                stats["supports"]+=1
                return
            if nsel>=9:return
            choices=[]
            for P,n in need.items():
                if n:
                    opt=[i for i in avail if P in cand[i] and all(need[v]>0 for v in cand[i])]
                    if len(opt)<n:return
                    choices.append((len(opt),P,n,opt))
            _,P,n,opt=min(choices,key=lambda t:t[0])
            for group in combinations(opt,n):
                rest=need.copy()
                for i in group:
                    for v in cand[i]:rest[v]-=1
                if min(rest.values())>=0:
                    rec(rest,[i for i in avail if P not in cand[i] and all(rest[v]>0 for v in cand[i])],nsel+n)
        rec(need,list(range(len(cand))),0)
    assert stats==Counter(sat_triples=8)
    print("q3 tetrahedron:",dict(stats))

def q5_quaternion():
    q=5;I=(1,0,0,1);A=(1,0,0,4);B=(0,1,1,0);C=(0,1,4,0)
    def sc(a,M):return tuple(a*x%q for x in M)
    def det(M):return (M[0]*M[3]-M[1]*M[2])%q
    def mul(M,N):
        a,b,c,d=M;e,f,g,h=N
        return ((a*e+b*g)%q,(a*f+b*h)%q,(c*e+d*g)%q,(c*f+d*h)%q)
    def diff(M,N):return tuple((a-b)%q for a,b in zip(M,N))
    def act(M,x):
        a,b,c,d=M;e,f=x
        return ((a*e+b*f)%q,(c*e+d*f)%q)
    Q={sc(s,M) for M,ss in [(I,(1,4)),(A,(2,3)),(B,(2,3)),(C,(1,4))] for s in ss}
    assert len(Q)==8 and all(det(M)==1 for M in Q) and all(mul(M,N) in Q for M in Q for N in Q)
    U=(1,1,2,3);U2=mul(U,U)
    assert mul(U2,U)==I and U!=I and all(mul(mul(U,M),U2) in Q for M in Q)
    G=Q|{mul(U,M) for M in Q}|{mul(U2,M) for M in Q}
    assert len(G)==24 and all(mul(M,N) in G for M in G for N in G)
    assert all(det(diff(M,N)) for M,N in combinations(G,2))
    norm,line,points=geometry(q)
    P1=[(1,x) for x in range(q)]+[(0,1)]
    def graph(M):return frozenset(norm(x+act(M,x)) for x in P1)
    def connector(x,y):return line(norm(x+(0,0)),norm((0,0)+y))
    R=frozenset(norm(x+(0,0)) for x in P1);S=frozenset(norm((0,0)+x) for x in P1)
    spread={R,S}|{graph(M) for M in G}
    assert len(spread)==26 and len(set.union(*(set(L) for L in spread)))==156
    assert all(not L&K for L,K in combinations(spread,2))
    ordinary={graph(M) for M in Q}
    connectors={connector(x,norm(act(M,x))) for M in Q for x in P1}
    assert len(connectors)==12
    saturated=spread-ordinary-{R,S};assert len(saturated)==16
    w={L:125 for L in saturated}|{L:124 for L in ordinary}|{L:123 for L in [R,S]}|{L:1 for L in connectors}
    assert len(w)==38 and sum(w.values())==26*125
    assert all(sum(a for L,a in w.items() if P in L)==125 for P in points)
    assert sum(sum(P in L for L in w)==3 for P in points)==12
    assert len({norm(M) for M in Q})==4
    print("q5 quaternion: 38 lines, 156 point equations, 12 triple points")

def pencil(q):
    add,neg,mul=field(q)
    def det(M):return add(mul(M[0],M[3]),neg(mul(M[1],M[2])))
    def diff(M,N):return tuple(add(a,neg(b)) for a,b in zip(M,N))
    def image(M,y):
        a,b,c,d=M;u,v=y
        return add(mul(a,u),mul(b,v)),add(mul(c,u),mul(d,v))
    mats=list(product(range(q),repeat=4))
    P1=[(0,1),(1,0),(1,1)]+[(1,t) for t in range(2,q)]
    D=q+1;N=2*q
    def ev(M,x,y):
        r,s=x;u,v=image(M,y)
        return add(mul(neg(s),u),mul(r,v))
    def bits(M):
        return sum(1<<(j*q*q+z[0]*q+z[1]) for j,y in enumerate(P1) for z in [image(M,y)])
    def extend(ordinary):
        occupied=0
        for M in ordinary:
            m=bits(M);assert not m&occupied;occupied|=m
        target=((1<<(D*q*q))-1)^occupied
        cand=[(M,bits(M)) for M in mats if all(det(diff(M,K)) for K in ordinary)]
        assert all(not b&occupied for M,b in cand)
        rows=[[] for _ in range(D*q*q)]
        for i,(M,b) in enumerate(cand):
            while b:
                x=b&-b;b^=x;rows[x.bit_length()-1].append(i)
        def solve(U):
            if not U:return []
            best=None;V=U
            while V:
                x=V&-V;V^=x
                options=[i for i in rows[x.bit_length()-1] if cand[i][1]&U==cand[i][1]]
                if not options:return None
                if best is None or len(options)<len(best):best=options
                if len(best)==1:break
            for i in best:
                r=solve(U^cand[i][1])
                if r is not None:return [cand[i][0]]+r
            return None
        result=solve(target)
        if result is not None:assert len(result)==q*q-N
        return result
    stats=Counter();examples={}
    for rem in permutations(range(3,D)):
        perm=(0,1,2)+rem
        V=[tuple(ev(M,P1[i],P1[perm[i]]) for i in range(D)) for M in mats]
        valid=[(i,v) for i,v in enumerate(V) if i==0 or det(mats[i])]
        buckets={}
        for i,v in valid:
            mask=sum(1<<j for j,x in enumerate(v) if x)
            if v[0] not in (0,1):continue
            for c in product(*[(1,)]+[(x,) if x else range(1,q) for x in v[1:]]):
                buckets.setdefault(c,[]).append((i,mask))
        for c,L in buckets.items():
            stats["parameter_cases"]+=1
            if len(L)<N:continue
            stats["enough_candidates"]+=1
            ids=[i for i,m in L];mask=[m for i,m in L];assert ids[0]==0
            adj=[sum(1<<j for j,k in enumerate(ids) if i!=k and det(diff(mats[i],mats[k]))) for i in ids]
            def rec(C,chosen,counts):
                left=N-len(chosen)
                if left==0:
                    assert all(x==q for x in counts)
                    patterns=len({mask[j] for j in chosen})
                    stats["solutions"]+=1;stats["patterns_"+str(patterns)]+=1
                    ordinary=[mats[ids[j]] for j in chosen];extra=extend(ordinary)
                    stats["completion_yes" if extra is not None else "completion_no"]+=1
                    if extra is not None:
                        stats["completed_patterns_"+str(patterns)]+=1
                        examples.setdefault(patterns,(perm,c,ordinary,extra))
                    return
                if C.bit_count()<left:return
                for k in range(D):
                    if counts[k]>q or counts[k]+left<q:return
                    have=sum(1 for j in range(len(ids)) if C>>j&1 and mask[j]>>k&1)
                    if counts[k]+have<q or len(chosen)-counts[k]+C.bit_count()-have<q:return
                while C:
                    bit=C&-C;C^=bit;j=bit.bit_length()-1
                    cs=[x+((mask[j]>>k)&1) for k,x in enumerate(counts)]
                    if all(x<=q for x in cs) and all(len(chosen)+1-x<=q for x in cs):
                        rec(C&adj[j],chosen+[j],cs)
            rec(adj[0],[0],[0]*D)
    expected={3:(8,8,12,6,{2:3,6:3}),4:(162,42,41,41,{2:6,4:15,8:20}),5:(6144,65,35,35,{2:10,10:25})}[q]
    assert tuple(stats[k] for k in ("parameter_cases","enough_candidates","solutions","completion_yes"))==expected[:4]
    assert {int(k.rsplit("_",1)[1]):v for k,v in stats.items() if k.startswith("completed_patterns_")}==expected[4]
    print(q,dict(stats))
    for k,v in sorted(examples.items()):print("completed pattern category",k,":",v)

if __name__=="__main__":
    q4_no_axes();q3_tetrahedron();q5_quaternion()
    for q in (3,4,5):pencil(q)
