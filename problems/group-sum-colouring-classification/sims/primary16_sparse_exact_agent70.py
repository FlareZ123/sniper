"""Exact primary-16 row-circuit certificate, Agent 70.

This is an alternative to the slow systematic row solver, not a change to
the cap model.  Modular circuits only propose supports.  Each accepted
relation is checked over Z[a] against *all* selected columns and the target.
A full independent set of such relations proves the generic target span.

Dependencies: pinned primary16_exact_agent70.py, python-flint, numpy, sympy.
Run: python primary16_sparse_exact_agent70.py 16   (or 8 2).
"""
from primary16_exact_agent70 import *
from flint import fmpz_poly, fmpz
import os, random, math, time

def sparse_circuits(A,inds,coef,deps,rounds=48):
    """Collect fundamental circuits in many dual-matroid bases.

    A has full column rank r.  N is a basis of its left nullspace.
    Inverting a nonsingular d-column minor of N gives fundamental
    circuits: each row is the unique nullspace vector on its support
    normalized at its private pivot.  A greedy basis is selected in the
    original d dependency coordinates; this is only a modular proposal.
    """
    n,r=A.shape;d=len(deps);assert n==r+d
    N=np.zeros((d,n),dtype=np.int64)
    N[:,inds]=(-coef[deps])%P
    N[np.arange(d),deps]=1
    assert np.array_equal(matmul(N,A,P),np.zeros((d,r),dtype=np.int64))
    rng=np.random.default_rng(20261210)
    circuits={}
    def collect(W):
        for v in W:
            S=tuple(map(int,np.flatnonzero(v)))
            if S not in circuits:
                circuits[S]=v.copy()
    collect(N)
    weight=np.count_nonzero(N,axis=0)
    active=np.flatnonzero(weight)
    # Explore sparse/dense pivot priorities, then fixed-seed random bases.
    for z in range(rounds):
        tie=rng.random(len(active))
        if z%4==0:order=active[np.lexsort((tie,weight[active]))]
        elif z%4==1:order=active[np.lexsort((tie,-weight[active]))]
        elif z%4==2:order=active[np.argsort(tie)]
        else:order=active[np.argsort(tie/np.maximum(weight[active],1))]
        rows,_=independent_rows(N[:,order].T,P)
        pivot=order[rows];assert len(pivot)==d
        W=matmul(inverse(N[:,pivot],P),N,P)
        assert np.array_equal(W[:,pivot],np.eye(d,dtype=np.int64))
        collect(W)
        # One-pivot exchange search, maintaining an actual systematic form.
        # This targets the dense unavoidable directions rather than only
        # minimizing mean support.  Every collected vector is a circuit.
        score=lambda X:tuple(sorted(map(int,np.count_nonzero(X,axis=1)),reverse=True))
        sc=score(W);piv=set(map(int,pivot))
        for _ in range(24):
            j=int(rng.choice(active))
            if j in piv:continue
            ix=np.flatnonzero(W[:,j])
            if not len(ix):continue
            # Choose a row with large support, to attack the bottleneck.
            i=int(max(ix,key=lambda k:np.count_nonzero(W[k])))
            v=W[i]*pow(int(W[i,j]),-1,P)%P
            Z=(W-W[:,j,None]*v)%P;Z[i]=v
            ns=score(Z)
            if ns<sc:
                piv.remove(int(pivot[i]));piv.add(j);pivot[i]=j
                W=Z;sc=ns;collect(W)
    # The original systematic basis was included, so full rank is certain.
    B={};ans=[]
    for S,v in sorted(circuits.items(),key=lambda x:(len(x[0]),x[0])):
        w=v[deps].copy()
        for j,b in sorted(B.items()):
            if w[j]:w=(w-w[j]*b)%P
        nz=np.flatnonzero(w)
        if not len(nz):continue
        j=int(nz[0]);B[j]=w*pow(int(w[j]),-1,P)%P
        ans.append((S,v))
        if len(ans)==d:break
    assert len(ans)==d
    print("CIRCUITS",len(circuits),"systematic supports",
          sorted(map(int,np.count_nonzero(N,axis=1))),
          "selected supports",[len(S) for S,v in ans],flush=True)
    return ans,N

def fp(p):
    p=R(p)
    return fmpz_poly([int(p.get((i,),0)) for i in range(p.degree()+1)]) if p else fmpz_poly()
def sp(p):
    return R.from_dict({(i,):int(c) for i,c in enumerate(p.coeffs()) if c})
def exact_div(x,g):
    if not x:return fmpz_poly()
    q,r=divmod(x,g);assert not r
    return q
def primitive_flint(row):
    g=fmpz_poly()
    for x in row:
        if x:g=g.gcd(x) if g else x
        if g==1:return row
    assert g
    return [exact_div(x,g) for x in row]
def solve_flint(A,Y):
    """Sparse primitive fraction-free elimination with complete pivoting.

    The exact final identities, not this solver, certify correctness.
    Input matrix is nonsingular by the modular minor.  Normalize whole
    rows by gcd to avoid unnecessary coefficient growth.
    """
    n=len(A);assert n==len(Y)
    B=[primitive_flint([fp(x) for x in row]+[fp(Y[i])]) for i,row in enumerate(A)]
    order=list(range(n));start=time.time()
    for k in range(n-1):
        rn=[sum(bool(x) for x in row[k:n]) for row in B]
        cn=[sum(bool(B[i][j]) for i in range(k,n)) for j in range(k,n)]
        _,_,i,j=min(((rn[i]-1)*(cn[j-k]-1),int(B[i][j].degree()),i,j)
                    for i in range(k,n) for j in range(k,n) if B[i][j])
        B[i],B[k]=B[k],B[i]
        if j!=k:
            for row in B:row[k],row[j]=row[j],row[k]
            order[k],order[j]=order[j],order[k]
        piv=B[k][k]
        for i in range(k+1,n):
            c=B[i][k]
            if not c:continue
            g=piv.gcd(c);p=exact_div(piv,g);q=exact_div(c,g)
            row=[B[i][j]*p-q*B[k][j] for j in range(k+1,n+1)]
            B[i][k]=fmpz_poly();B[i][k+1:]=primitive_flint(row)
        if n>=60 and (k+1)%10==0:
            print("  elimination",k+1,"/",n,"pivot degree",piv.degree(),
                  "seconds",round(time.time()-start,1),flush=True)
    d=fmpz_poly([1]);N=[fmpz_poly() for _ in range(n)]
    for i in range(n-1,-1,-1):
        x=d*B[i][-1]-sum((B[i][j]*N[j] for j in range(i+1,n)),fmpz_poly())
        piv=B[i][i];assert piv
        g=piv.gcd(x);p=exact_div(piv,g);N[i]=exact_div(x,g)
        if p!=1:
            for j in range(i+1,n):N[j]*=p
            d*=p
        g=d
        for x in N[i:]:
            if x:g=g.gcd(x)
            if g==1:break
        if g!=1:d=exact_div(d,g);N=[exact_div(x,g) for x in N]
    result=[fmpz_poly() for _ in range(n)]
    for j,k in enumerate(order):result[k]=N[j]
    # Convert back to the existing exact Z[a] representation.
    d=sp(d);result=[sp(x) for x in result]
    for row,y in zip(A,Y):assert sum((x*v for x,v in zip(row,result)),zero)==d*y
    return d,result

def choose_equations(A,support):
    # Sparse equation order reduces polynomial fill, with a deterministic
    # low-leaf index tie break.  Rank is explicitly checked modulo P.
    M=A[support].T
    perm=sorted(range(len(M)),key=lambda i:(np.count_nonzero(M[i]),i))
    rows,_=independent_rows(M[perm],P)
    ans=[perm[i] for i in rows];assert len(ans)==len(support)
    return ans

def exact_circuits(classes,inds,A,coef,deps,tar,cs,rounds=48):
    circuits,N=sparse_circuits(A,inds,coef,deps,rounds)
    # Decode once as needed, using the existing proved packing bound.
    from functools import lru_cache
    @lru_cache(maxsize=200000)
    def pol(j,i):return decode(cs[j][i])
    exact=[]
    for count,(S,v) in enumerate(circuits,1):
        st=time.time()
        # Prefer a high-density row as RHS; remaining rows are independent
        # because S is a fundamental circuit of the sample matrix.
        i=max(S,key=lambda j:(np.count_nonzero(A[j]),j))
        support=[j for j in S if j!=i]
        cols=choose_equations(A,support)
        B=[[pol(c,j) for j in support] for c in cols];Y=[pol(c,i) for c in cols]
        print("BEGIN RELATION",count,"/",len(circuits),"support",len(S),flush=True)
        d,ns=solve_flint(B,Y)
        dd=evaluate(d,SAMPLE,P);assert dd
        vv=np.zeros(len(classes),dtype=np.int64);vv[i]=dd
        for j,p in zip(support,ns):vv[j]=(-evaluate(p,SAMPLE,P))%P
        assert np.array_equal(vv,v*(dd*pow(int(v[i]),-1,P)%P)%P)
        assert d*tar.get(classes[i],0)==sum((p*tar.get(classes[j],0)
                         for j,p in zip(support,ns)),zero)
        # Exact identity on all selected columns.  Each coefficient of a
        # difference is bounded by 2^BOUND * L, so packed zero implies
        # the polynomial is zero, not just a finite field identity.
        L=l1(d)+sum(map(l1,ns));bits=BOUND+L.bit_length()+2
        D=fmpz(encode(d,bits));NN=[fmpz(encode(p,bits)) for p in ns]
        for c in range(len(cs)):
            lhs=D*fmpz(encode(pol(c,i),bits))
            rhs=sum((p*fmpz(encode(pol(c,j),bits)) for j,p in zip(support,NN)),fmpz(0))
            assert lhs==rhs,(count,c)
        exact.append(vv[deps].copy())
        print("EXACT RELATION",count,"/",len(circuits),"support",len(S),
              "degree",max([d.degree()]+[p.degree() for p in ns if p]),
              "L1bits",L.bit_length(),"seconds",round(time.time()-st,2),flush=True)
    E=np.array(exact,dtype=np.int64)
    assert len(independent_rows(E,P)[0])==len(deps)
    print("PASS independent exact row circuits, full support, target, nested safety and sample rank",flush=True)
    return len(exact)

def verify_sparse(mods,rounds=48):
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap');src=Path(__file__).with_name('primary16_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        m=General(mods,subprocess.check_output([exe,*map(str,mods)],text=True).splitlines())
    reps,keys,rowmap,classes,inds,A,coef,deps,tar=setup(m)
    print("ORBIT COUNT",len(m.T),"AUTOMORPHISMS",len(m.auto),"MAX SIZE",max(map(size,reps)),flush=True)
    if os.environ.get("CIRCUIT_DIAGNOSTIC_ONLY")=="1":
        sparse_circuits(A,inds,coef,deps,rounds);return
    cs=packed(m,reps,keys,rowmap,classes,A)
    exact_circuits(classes,inds,A,coef,deps,tar,cs,rounds)

if __name__=="__main__":
    # A nontrivial exact self-test of the replacement solver.
    B=[[a+1,2*a-1],[a*a,3*a+4]];Y=[a*a+2,1-a]
    d,n=solve_flint(B,Y)
    assert d and all(sum((u*v for u,v in zip(row,n)),zero)==d*y for row,y in zip(B,Y))
    print("FLINT SELFTEST PASS",flush=True)
    verify_sparse(tuple(map(int,sys.argv[1:])),int(os.environ.get("CIRCUIT_ROUNDS","48")))
