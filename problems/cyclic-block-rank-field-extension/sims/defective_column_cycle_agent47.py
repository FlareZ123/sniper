"""Two arbitrary blocks in one reduced column, all other blocks regular.
Constructive exact diagnostics over prime fields; theorem is all-field.
"""
from random import Random
from itertools import product
from unanchored_cycle_agent47 import eye,tr,mm,mv,sub,rank,inv,null,basis,inside,outside_two
from heterogeneous_cycle_agent47 import lift,prod
from rank_one_cycle_agent47 import fan_dp,literal_minrank,all_mats
from frame_geodesic_agent47 import conf

def ext(v,n,p):return basis(v+eye(n),p)
def lin(c,rows,n,p):
    return [sum(x*y for x,y in zip(c,col))%p for col in zip(*rows)] if rows else [0]*n
def interpolate(A,C,s,p):
    t,q=len(A),len(A[0])
    D=sub(C,A,p);h=rank(D,p)
    if h<=s:return eye(t)
    K=null(D,p);L=K[:]; KA=null(A,p);KC=null(C,p)
    assert rank(A+C,p)==q
    while len(L)<q-s:
        L.append(outside_two(KA+L,KC+L,q,p))
    U=[mv(A,x,p) for x in L];V=[mv(C,x,p) for x in L]
    R=basis([mv(D,x,p) for x in L],p)
    assert len(R)==h-s
    # Extend partial map U->V with displacement contained in R.
    # First obtain basis of U intersect R with its prescribed image.
    from rank_one_cycle_agent47 import lin_solve
    mat=tr(U+R)
    ker=null(mat,p)
    dom=[lin(c[:len(U)],U,t,p) for c in ker]
    cod=[lin(c[:len(U)],V,t,p) for c in ker]
    assert rank(dom,p)==len(dom) and rank(cod,p)==len(cod)
    assert all(inside(x,R,p) for x in dom+cod)
    dr=basis(dom+R,p);cr=basis(cod+R,p)
    dom=dr[:];cod=cr[:]
    for u,v in zip(U,V):
        if not inside(u,dom,p):dom.append(u);cod.append(v)
    for x in eye(t):
        if not inside(x,dom,p):dom.append(x);cod.append(x)
    X=mm(tr(cod),inv(tr(dom),p),p)
    assert rank(X,p)==t
    assert rank(sub(X,eye(t),p),p)==h-s
    assert rank(sub(C,mm(X,A,p),p),p)<=s
    return X

def full_pair_factor(A,C,X,r,p):
    # First construct completion of full 2x2 block [[I,A],[X,C]].
    t=len(A);q=len(A[0]);s=r-t
    E=sub(C,mm(X,A,p),p)
    er=rank(E,p); R=basis(tr(E),p)
    # E=Rcol D; pad s coordinates.
    from unanchored_cycle_agent47 import coords
    Ds=[coords(tr(R),v,p) if er else [] for v in tr(E)]
    D=tr([d+[0]*(s-er) for d in Ds]) if s else []
    # U1=[I,0], Uk=[X,Rcol], V2=[I;0], V1=[A;D].
    U1=[row+[0]*s for row in eye(t)]
    Uk=[a+b for a,b in zip(X,tr(R+[[0]*t]*(s-er)))] if s else X
    V2=eye(t)+[[0]*t]*s
    V1=A+D
    assert mm(Uk,V1,p)==C and rank(V1,p)==q
    return U1,Uk,V2,V1

def align(U,V,Up,Vp,p):
    # Isomorphism G: old ambient -> new; Up G=U and G V=Vp.
    r=len(V);t=len(V[0])
    dom=tr(V);cod=tr(Vp)
    for x in null(U,p):
        if not inside(x,dom,p):
            y=next(y for y in null(Up,p) if not inside(y,cod,p))
            dom.append(x);cod.append(y)
    # Same product is invertible here, so already spans ambient.
    assert len(dom)==r
    G=mm(tr(cod),inv(tr(dom),p),p)
    assert mm(G,V,p)==Vp and mm(Up,G,p)==U
    return G

def build(A,C,k,p):
    t=len(A);q=len(A[0]);I=eye(t)
    assert rank(A+C,p)==q
    h=rank(sub(C,A,p),p)
    s=max(q-rank(A,p),q-rank(C,p),(h+k-2)//(k-1))
    r=t+s
    if k==2:
        assert rank([a+b for a,b in zip(A,I)]+[a+b for a,b in zip(C,I)],p)==r
        return r
    X=interpolate(A,C,s,p)
    U1,Uk,V2,V1=full_pair_factor(A,C,X,r,p)
    M=[I]*(k-2)+[X]
    if len(M)==2:
        # heterogeneous lift works on 2 cycles as well
        pass
    L=lift(M,r,p)
    assert prod(L,r,p)==eye(r)
    S=eye(r);U=[];V=[]
    for E in L:
        U.append(inv(S,p)[:t])
        V.append([row[:t] for row in S])
        S=mm(S,E,p)
    assert mm(U[-1],V[0],p)==X
    G=align(U[-1],V[0],Uk,V2,p);Gi=inv(G,p)
    U=[U1]+[mm(u,Gi,p) for u in U];V=[V1]+[mm(G,v,p) for v in V]
    for i in range(k):
        assert mm(U[i],V[i],p)==(A if i==0 else I)
        assert mm(U[i],V[(i+1)%k],p)==(C if i==k-1 else I)
    full=mm([row for a in U for row in a],[sum([v[i] for v in V],[]) for i in range(r)],p)
    assert rank(full,p)==r
    return r

def tests():
    ex=lit=0
    for p,t,q in [(2,1,1),(2,1,2),(2,2,1),(2,2,2),(2,2,3),(3,1,1),(3,1,2)]:
        cnt=0
        for A,C in product(all_mats(p,t,q),repeat=2):
            if rank(A+C,p)!=q:continue
            for k in (3,4,5):
                r=build(A,C,k,p);cnt+=1
                if k==3 and t<=2 and q<=2:
                    AA=[A]+[eye(t)]*(k-1);BB=[eye(t)]*(k-1)+[C]
                    assert fan_dp(AA,BB,p,r)
                    assert not fan_dp(AA,BB,p,r-1)
                    if t==1:
                        assert literal_minrank(AA,BB,p)==r
                        lit+=1
        ex+=cnt;print("exhaustive",p,t,q,cnt,flush=True)
    rng=Random(47191204);rd=0
    for p in (2,3,5,7):
        for _ in range(120):
            t=rng.randrange(1,11);q=rng.randrange(1,2*t+1);k=rng.randrange(2,8)
            while True:
                A=[[rng.randrange(p) for _ in range(q)] for _ in range(t)]
                C=[[rng.randrange(p) for _ in range(q)] for _ in range(t)]
                if rank(A+C,p)==q:break
            build(A,C,k,p);rd+=1
        print("random",p,rd,flush=True)
    print("PASS",ex,"exhaustive constructions;",lit,"literal;",rd,"random")
if __name__=="__main__":tests()
