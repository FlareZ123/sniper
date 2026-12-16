"""Finite high-rank row-space orbit, greedy rank-one word resets.

All matrix arithmetic is exact rational.  Inputs are minimal polynomial-growth
N-rational representations with a compatible finite-graded filtration.
This experimental checker does not test the input promise.
"""
from collections import deque
from random import Random
from sympy import Matrix, eye, zeros, diag
from finite_control_transport31 import key, matword
from unipotent_orbit31 import row_basis, exterior, wedge_rows, finite_vector_orbit, finite_subspace_orbit, reconstruct
from rowspace_orbit31 import make_refinement


def finite_high_rank_orbit(seed,C,cache=None):
    """Stop exterior-power recursion when rank drops below two."""
    if cache is None:cache={}
    B=row_basis(seed); k=B.rows
    if k<2:return True
    sk=(k,key(B))
    if sk in cache:return cache[sk]
    if not finite_vector_orbit(wedge_rows(B),[exterior(A,k) for A in C]):
        cache[sk]=False;return False
    todo=deque([B]); seen={key(B)}; dropped=[]
    while todo:
        W=todo.popleft()
        for A in C:
            V=row_basis(W*A)
            if 2<=V.rows<k:dropped.append(V)
            elif V.rows==k and key(V) not in seen:
                seen.add(key(V));todo.append(V)
    ans=all(finite_high_rank_orbit(V,C,cache) for V in dropped)
    cache[sk]=ans
    return ans


def first_drop_graph(C):
    d=C[0].rows
    R=[eye(d)]; seen={(d,key(R[0])):0}; edges={}; words=[()]; i=0
    while i<len(R):
        if R[i].rows>=2:
            for a,A in enumerate(C):
                B=row_basis(R[i]*A); k=(B.rows,key(B))
                if k not in seen:
                    seen[k]=len(R);R.append(B);words.append(words[i]+(a,))
                edges[i,a]=(seen[k],None)
        i+=1
    return R,edges,words


def basis_words(v,C,transpose=False):
    """Actual prefix/suffix words spanning the reachable/observable space."""
    vs=[v]; ws=[()]; i=0
    while i<len(vs):
        for a,A in enumerate(C):
            x= A*vs[i] if transpose else vs[i]*A
            B=Matrix.hstack(*vs,x) if transpose else Matrix.vstack(*vs,x)
            if B.rank()>len(vs):
                vs.append(x);ws.append((a,)+ws[i] if transpose else ws[i]+(a,))
        i+=1
    assert len(vs)==C[0].rows
    return vs,ws


def anchors(C,l,r,R,words):
    rows,xs=basis_words(l,C); cols,ys=basis_words(r,C,True)
    result={}
    for i,B in enumerate(R):
        if B.rows!=1:continue
        M=matword(C,words[i]); assert M.rank()==1
        for x,v in enumerate(rows):
            for y,z in enumerate(cols):
                b=(v*M*z)[0,0]
                if b>0:
                    result[i]=(v*M,z,b,xs[x],ys[y]);break
            if i in result:break
        assert i in result
    return result


def parse(R,edges,w):
    p=0; start=0; tokens=[]
    for j,a in enumerate(w):
        p,_=edges[p,a]
        if R[p].rows<2:
            tokens.append((p,w[start:j+1]));start=j+1;p=0
    return tokens,w[start:]


def erase_cycles(C,R,edges,anch,w):
    M=matword(C,w)
    if M.is_zero_matrix:return None
    tokens,gap=parse(R,edges,w)
    assert all(R[i].rows==1 for i,t in tokens)
    factors=[]
    for i,t in tokens:
        e,z,b,_,_=anch[i]
        D=matword(C,t); u=D*z/b
        assert u*e==D
        factors.append((i,u,e))
    for (i,u,e),(j,v,f) in zip(factors,factors[1:]):assert (e*v)[0,0]>0
    kept=[]; q=0
    while q<len(tokens):
        i,t=tokens[q];kept.append((i,t))
        j=max(k for k in range(q,len(tokens)) if tokens[k][0]==i)
        # Every excised return walk is positive; polynomial growth and the
        # integrality of anchored scalar outputs force its product to be one.
        prod=1
        for k in range(q,j):prod*= (factors[k][2]*factors[k+1][1])[0,0]
        assert prod==1
        q=j+1
    assert len({i for i,t in kept})==len(kept)
    assert matword(C,tuple(a for _,t in kept for a in t)+gap)==M
    return kept,gap


def compact(C,R,edges,refined,anch,w):
    parsed=erase_cycles(C,R,edges,anch,w)
    if parsed is None:return None
    kept,gap=parsed
    w2=tuple(a for _,t in kept for a in reconstruct(refined,t))+reconstruct(refined,gap)
    assert matword(C,w2)==matword(C,w)
    return w2,len(kept)


def main():
    E=lambda d,i,j:Matrix(d,d,lambda a,b:int(a==i and b==j))
    N=E(3,0,1)+E(3,1,2); a=eye(3)+N; h=E(3,0,2)+E(3,1,1)
    assert not finite_subspace_orbit(eye(3),[a,h])
    assert not finite_subspace_orbit(eye(3),[a.T,h.T])
    # Distinct terminal reset lines: row directions e1,e2,e3; two of the
    # reset types have positive bridges between them, all return products 1.
    b=E(3,1,0); c=E(3,0,1); d=E(3,1,2)
    P=diag(1,1,1,0)
    swap=Matrix([[0,1],[1,0]])
    cases=[
        ('both ordinary orbits infinite',[a,h], [1]*3, Matrix([[1,0,0]]),Matrix([0,0,1]),True,True),
        ('three reset directions, zero branches',[eye(3)+E(3,0,2),b,c,d], [2,1], Matrix([[1,1,0]]),Matrix([1,0,1]),True,True),
        ('singular-only nonrectangular',[P+E(4,0,1),P+E(4,1,2)], [1]*4, Matrix([[1,0,0,1]]),Matrix([0,0,1,1]),True,False),
        ('infinite high-rank orbit',[a,diag(1,1,0)], [1]*3, Matrix([[1,0,0]]),Matrix([0,0,1]),False,None),
        ('nontrivial group with rank drop',[diag(swap,swap),eye(4)+E(4,0,2),eye(4)+E(4,1,3),E(4,0,3)], [2,2], Matrix([[1,0,0,0]]),Matrix([0,0,1,0]),True,True),
        ('invertible scattered pair',[eye(3)+E(3,0,1),eye(3)+E(3,1,2)], [1]*3, Matrix([[1,0,0]]),Matrix([0,0,1]),True,False),
    ]
    rng=Random(311261213); count=0; zero_count=0; erased=0
    for name,C,sizes,l,r,finite,answer in cases:
        assert finite_high_rank_orbit(eye(C[0].rows),C)==finite,name
        if not finite:print(name,': infinite high-rank orbit',flush=True);continue
        R,edges,words=first_drop_graph(C)
        verdict,_,refined,bad,ncomp,nref=make_refinement(C,sizes,(R,edges))
        assert verdict==answer,(name,verdict,answer,bad)
        z=0; n=0; saved=0
        if verdict:
            anch=anchors(C,l,r,R,words)
            for _ in range(600):
                w=tuple(rng.randrange(len(C)) for j in range(rng.randrange(35)))
                M=matword(C,w); outcome=compact(C,R,edges,refined,anch,w)
                if outcome is None:
                    assert M.is_zero_matrix;z+=1;continue
                w2,kept=outcome
                assert matword(C,w2)==M
                tokens,gap=parse(R,edges,w)
                saved+=len(tokens)-kept;n+=1
                if name.startswith('both ordinary'):
                    hs=[j for j,x in enumerate(w) if x==1]
                    if not hs:val=len(w)*(len(w)-1)//2
                    elif len(hs)==1:val=1+hs[0]*(len(w)-1-hs[-1])
                    else:val=hs[0]*(len(w)-1-hs[-1])
                    assert M[0,2]==val,(w,M,val)
        count+=n;zero_count+=z;erased+=saved
        print(name,': states',len(R),'verdict',verdict,'nonzero replays',n,'zero',z,'erased tokens',saved,flush=True)
    print('total nonzero full-matrix replays',count,'zero branches',zero_count,'erased rank-one tokens',erased)

if __name__=='__main__':main()
