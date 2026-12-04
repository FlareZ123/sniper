"""Exact rank-one-root cyclic block completion diagnostic, over prime fields.

Decision algorithm tracks zero and O(k) affine or linear-minus-linear components.
Independent comparison uses full fan rank test and small literal completions.
All rows/columns in the generated nonzero instances have reduced domino rank.
"""
from itertools import product
from random import Random
from unanchored_cycle_agent47 import eye,rref,rank,basis,inside

def z(n): return [0]*n
def plus(a,b,p): return [(x+y)%p for x,y in zip(a,b)]
def minus(a,b,p): return [(x-y)%p for x,y in zip(a,b)]
def lc(c,rows,n,p): return [sum(a*b for a,b in zip(c,col))%p for col in zip(*rows)] if rows else z(n)
def lin_solve(A,b,n,p):
    R,piv=rref([row+[v] for row,v in zip(A,b)],p)
    if n in piv: return None
    x=z(n)
    for i,j in enumerate(piv): x[j]=R[i][-1]
    K=[]
    for j in range(n):
        if j in piv: continue
        y=z(n); y[j]=1
        for i,k in enumerate(piv): y[k]=-R[i][j]%p
        K.append(y)
    return x,K

def rel_image(S,q,n,o,L,p):
    # Image of affine a in o+span(L) along S, together with kernel dimension
    d=len(S); f=len(L)
    A=[[v[j] for v in S]+[-v[j]%p for v in L] for j in range(q)]
    sol=lin_solve(A,o,d+f,p)
    if sol is None:return None
    x,K=sol
    B=[v[q:] for v in S]
    b=lc(x[:d],B,n,p)
    raw=[lc(y[:d],B,n,p) for y in K]
    R=basis(raw,p)
    # S,L are bases, so coefficient map into relation pairs is injective.
    return b,R,len(K)-len(R)

# Component formats: ("aff", offset, basis) with zero absent,
# or ("diff", Lbasis, Dbasis) for linear L minus linear D.
def comp_has(C,x,p):
    kind,L,D=C
    if kind=="aff": return inside(minus(x,L,p),D,p)
    return inside(x,L,p) and not inside(x,D,p)

def comp_outside(C,R,p):
    kind,L,D=C
    if kind=="aff": return not inside(L,R,p) or any(not inside(v,R,p) for v in D)
    return len(L)>len(D) and any(not inside(v,R,p) for v in L)

def make_linear(L,D,cs):
    if len(L)>len(D): cs.append(("diff",L,D))

def projected_component(C,S,q,n,p):
    kind,L,D=C; cs=[]; zero=False
    if kind=="aff":
        im=rel_image(S,q,n,L,D,p)
        if im is None: return False,[]
        b,B,_=im
        if inside(b,B,p):
            zero=True
            make_linear(B,[],cs)
        else: cs.append(("aff",b,B))
    else:
        im=rel_image(S,q,n,z(q),L,p)
        ex=rel_image(S,q,n,z(q),D,p)
        assert im is not None and ex is not None
        _,B,k=im; _,E,l=ex
        if k>l:
            zero=True
            make_linear(B,[],cs)
        else:
            assert k==l
            make_linear(B,E,cs)
    return zero,cs

def root_rank_one(A,B,p,r,check_components=False):
    k=len(A); assert len(A[0])==1
    psize=[len(a) for a in A]; qsize=[len(a[0]) for a in A]
    ra=[rank(a,p) for a in A]; rb=[rank(b,p) for b in B]
    tau=max(max(psize[i]+qsize[i]-ra[i],psize[i]+qsize[(i+1)%k]-rb[i]) for i in range(k))
    if r<tau:return False
    start=B[0][0]; target=A[0][0]
    zero=not any(start)
    cs=[] if zero else [("aff",start,[])]
    exhaustive={tuple(start)}
    for i in range(1,k):
        q,n=qsize[i],qsize[(i+1)%k]; m=psize[i]
        h,hp=q-ra[i],n-rb[i]; R=r-m
        X=basis(A[i],p); Y=basis(B[i],p)
        S=[a+b for a,b in zip(A[i],B[i])]
        assert rank(S,p)==m
        if not (zero or cs):return False
        if R>max(h,hp):
            nz=True; nc=[]
            make_linear(eye(n),[],nc)
        else:
            nz=False; nc=[]
            for C in cs:
                zz,cc=projected_component(C,S,q,n,p)
                nz|=zz; nc.extend(cc)
            if zero:
                im=rel_image(S,q,n,z(q),[],p)
                assert im is not None
                _,L,_=im; make_linear(L,[],nc)
            # Tight exterior branch
            left=(h!=R) or any(comp_outside(C,X,p) for C in cs)
            if left:
                if hp==R: make_linear(eye(n),Y,nc)
                else:
                    nz=True; make_linear(eye(n),[],nc)
        if check_components:
            new=set()
            for a in exhaustive:
                for b in product(range(p),repeat=n):
                    if fan_cost([list(a)],[list(b)],A[i],B[i],p)<=r:new.add(b)
            predicted={b for b in product(range(p),repeat=n) if (not any(b) and nz) or any(comp_has(C,list(b),p) for C in nc)}
            assert predicted==new,(i,A,B,r,p,predicted,new)
            exhaustive=new
        zero,cs=nz,nc
    return (not any(target) and zero) or any(comp_has(C,target,p) for C in cs)

def fan_cost(N,M,A,B,p):
    top=[x+y for x,y in zip(N,M)]
    bot=[x+y for x,y in zip(A,B)]
    return rank(top+bot,p)+max(len(N)-rank(top,p),len(A)-rank(bot,p))+max(len(N[0])-rank(N+A,p),len(M[0])-rank(M+B,p))

def fan_dp(A,B,p,r):
    k=len(A); d=len(A[0]); start=tuple(tuple(row) for row in B[0]); target=tuple(tuple(row) for row in A[0]); states={start}
    for i in range(1,k):
        n=len(B[i][0])
        cand=[target] if i==k-1 else [tuple(tuple(v[j*n:(j+1)*n]) for j in range(d)) for v in product(range(p),repeat=d*n)]
        states={b for b in cand if any(fan_cost([list(x) for x in a],[list(x) for x in b],A[i],B[i],p)<=r for a in states)}
        if not states:return False
    return target in states

def reduced(A,B,p):
    k=len(A)
    return all(rank([a+b for a,b in zip(A[i],B[i])],p)==len(A[i]) and rank(A[i]+B[(i-1)%k],p)==len(A[i][0]) for i in range(k))

def lower(A,B,p):
    k=len(A)
    return max(max(len(A[i])+len(A[i][0])-rank(A[i],p),len(B[i])+len(B[i][0])-rank(B[i],p)) for i in range(k))

def literal_minrank(A,B,p):
    k=len(A); ps=[len(a) for a in A]; qs=[len(a[0]) for a in A]
    ro=[sum(ps[:i]) for i in range(k)]; co=[sum(qs[:i]) for i in range(k)]
    C=[[None]*sum(qs) for _ in range(sum(ps))]
    for i in range(k):
        for j in range(ps[i]):
            for h,v in enumerate(A[i][j]):C[ro[i]+j][co[i]+h]=v
            for h,v in enumerate(B[i][j]):C[ro[i]+j][co[(i+1)%k]+h]=v
    miss=[(i,j) for i in range(len(C)) for j in range(len(C[0])) if C[i][j] is None]
    ans=min(sum(ps),sum(qs))
    for v in product(range(p),repeat=len(miss)):
        for (i,j),x in zip(miss,v):C[i][j]=x
        ans=min(ans,rank(C,p))
    return ans

def all_mats(p,m,n):
    return [[list(v[i*n:(i+1)*n]) for i in range(m)] for v in product(range(p),repeat=m*n)]

def tests():
    ex=lit=0
    # exhaustive small reduced cycles; root row rank one
    for p,ps,qs in [(2,(1,1,1),(1,1,1)),(2,(1,2,1),(1,1,1)),(2,(1,1,1),(2,1,1)),(2,(1,2,1),(2,1,1)),(3,(1,1,1),(1,1,1)),(2,(1,1,1,1),(1,1,1,1))]:
        lists=[]
        for i,m in enumerate(ps):
            lists.extend([all_mats(p,m,qs[i]),all_mats(p,m,qs[(i+1)%len(ps)])])
        ct=0
        for pairs in product(*lists):
            A=list(pairs[::2]); B=list(pairs[1::2])
            if not reduced(A,B,p):continue
            tau=lower(A,B,p)
            x=root_rank_one(A,B,p,tau,True)
            assert root_rank_one(A,B,p,tau+1,True)
            assert x==fan_dp(A,B,p,tau)
            if len(ps)==3:
                assert literal_minrank(A,B,p)==tau+(not x)
                lit+=1
            ex+=1;ct+=1
        print("exhaustive",p,ps,qs,ct,flush=True)
    rng=Random(47151204); rd=0
    for p in (2,3,5,7):
        for _ in range(120):
            for retry in range(200):
                k=rng.randrange(3,8);qs=[rng.randrange(1,4) for _ in range(k)]
                ps=[1]+[rng.randrange(1,1+min(4,qs[i]+qs[(i+1)%k])) for i in range(1,k)]
                A=[[[rng.randrange(p) for _ in range(qs[i])] for _ in range(ps[i])] for i in range(k)]
                B=[[[rng.randrange(p) for _ in range(qs[(i+1)%k])] for _ in range(ps[i])] for i in range(k)]
                if reduced(A,B,p):break
            else:continue
            tau=lower(A,B,p);x=root_rank_one(A,B,p,tau)
            assert root_rank_one(A,B,p,tau+1)
            assert x==fan_dp(A,B,p,tau)
            rd+=1
        print("random",p,rd,flush=True)
    print("PASS",ex,"exhaustive;",lit,"literal;",rd,"random")
if __name__=="__main__":tests()
