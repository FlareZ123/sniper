"""Exact diagnostic for the field-independent finite-core projection theorem.
No package dependencies. 1575 specified packed projections, 720 complete
decision reductions and a two-basis socle counterexample."""
import random,collections
def rref_mod(A,p,n=None):
    if n is None:n=len(A[0]) if A else 0
    M=[[v%p for v in row] for row in A]; piv=[];k=0
    for j in range(n):
        i=next((i for i in range(k,len(M)) if M[i][j]),None)
        if i is None:continue
        M[k],M[i]=M[i],M[k]
        inv=pow(M[k][j],-1,p)
        M[k]=[v*inv%p for v in M[k]]
        for i in range(len(M)):
            if i!=k and M[i][j]:
                a=M[i][j];M[i]=[(x-a*y)%p for x,y in zip(M[i],M[k])]
        piv.append(j);k+=1
        if k==len(M):break
    return M[:k],piv
def rank_cols(C,p):
    if not C:return 0
    return len(rref_mod(list(map(list,zip(*C))),p,len(C))[0])
def nullspace_mod(A,p,n=None):
    if n is None:n=len(A[0]) if A else 0
    R,I=rref_mod(A,p,n)
    O=[j for j in range(n) if j not in I]
    ret=[]
    for j in O:
        v=[0]*n;v[j]=1
        for i,k in enumerate(I):v[k]=-R[i][j]%p
        ret.append(v)
    return ret
def trunc_product(rows,p,caps):
    d=len(caps);D={(0,)*d:1}
    for row in rows:
        E=collections.defaultdict(int)
        for a,z in D.items():
            for j,v in enumerate(row):
                if v and a[j]<caps[j]:
                    b=list(a);b[j]+=1;b=tuple(b)
                    E[b]=(E[b]+z*v)%p
        D={a:v for a,v in E.items() if v}
        if not D:break
    return D
def pernull(H,p,n=None):
    if n is None:n=len(H[0]) if H else 0
    R,I=rref_mod(H,p,n)
    if not R:return False
    J=[i for i in range(n) if i not in I]
    B=[[row[j] for j in J] for row in R]
    return not trunc_product(B,p,[p-2]*len(J))
def project_H(H,J,p):
    c=len(H);n=len(H[0]) if H else 0
    J=set(J)
    Ann=nullspace_mod([[H[i][j] for i in range(c)] for j in J],p,c)
    K=[j for j in range(n) if j not in J]
    return [[sum(a*H[i][j] for i,a in enumerate(l))%p for j in K] for l in Ann],len(K)
def sample_cols(c,r,count,p,rng):
    U=[]
    while len(U)<r:
        v=tuple(rng.randrange(p) for _ in range(c))
        if rank_cols(U+[v],p)>len(U):U.append(v)
    C=[]
    while len(C)<count:
        a=[rng.randrange(p) for _ in range(r)]
        v=tuple(sum(a[i]*U[i][j] for i in range(r))%p for j in range(c))
        if any(v):C.append(v)
    return U,C
def random_basis_in(U,p,rng):
    r=len(U);c=len(U[0]);C=[]
    while len(C)<r:
        a=[rng.randrange(p) for _ in range(r)]
        v=tuple(sum(a[i]*U[i][j] for i in range(r))%p for j in range(c))
        if rank_cols(C+[v],p)>len(C):C.append(v)
    return C
def bounded_test(H,p,n=None):
    if n is None:n=len(H[0]) if H else 0
    steps=0
    while True:
        H,I=rref_mod(H,p,n)
        c=len(H)
        if c==0:return False,steps
        cols=list(zip(*H))
        J=[j for j in range(n) if j not in I and any(cols[j])]
        b=1+c//(p-1)
        if len(J)<b*c:
            B=[[row[j] for j in J] for row in H]
            return not trunc_product(B,p,[p-2]*len(J)),steps
        # Maximize the packing excess on a bounded sample.  Edmonds' theorem
        # gives the witness bases; test the complete projection equivalence.
        J=J[:b*c]
        best=None
        for mask in range(1,1<<len(J)):
            C=[J[i] for i in range(len(J)) if (mask>>i)&1]
            score=(len(C)-b*rank_cols([cols[j] for j in C],p),len(C))
            if best is None or score>best[0]:best=(score,C)
        assert best[0][0]>=0
        H,n=project_H(H,best[1],p)
        steps+=1
def main():
    rng=random.Random(1703)
    checks=collections.Counter()
    for p in (3,5,7):
        for c in range(1,7):
            for r in range(1,min(c,3)+1):
                b=1+min(r,c//(p-1))
                for k in range(35):
                    U,C=sample_cols(c,r,0,p,rng)
                    Jcols=sum([random_basis_in(U,p,rng) for _ in range(b)],[])
                    E=[tuple(rng.randrange(p) for j in range(c)) for j in range(rng.randrange(0,4))]
                    if k%3==0:
                        mask=set(rng.sample(range(c),rng.randrange(1,c+1)))
                        Jcols=[tuple(v[j] if j in mask else 0 for j in range(c)) for v in Jcols]
                    H=[[int(i==j) for j in range(c)]+[v[i] for v in E+Jcols] for i in range(c)]
                    J=list(range(c+len(E),len(H[0])))
                    HP,n2=project_H(H,J,p)
                    a=pernull(H,p);bb=pernull(HP,p,n2)
                    assert a==bb,(p,c,r,H,J,HP,a,bb)
                    checks[(p,a)]+=1
    assert sum(checks.values())==1575
    print("packed projections",checks,sum(checks.values()))
    rng=random.Random(1717);checks2=collections.Counter()
    for p in (3,5,7):
        for c in (1,2,3):
            for k in range(80):
                d=rng.randrange(0,11)
                B=[[rng.randrange(p) for j in range(d)] for i in range(c)]
                if k%4==0:B[0]=[0]*d
                if k%4==1:
                    for i in range(1,c):B[i]=B[0][:]
                H=[[int(i==j) for j in range(c)]+B[i] for i in range(c)]
                a=pernull(H,p)
                b,s=bounded_test(H,p)
                assert a==b,(p,c,H,a,b,s)
                checks2[(p,a,s>0)]+=1
    assert sum(checks2.values())==720
    print("complete decision reductions",checks2,sum(checks2.values()))
    assert not trunc_product([[1,0,1,1]]*2+[[0,1,1,2]]*2,3,[1]*4)
    print("socle counterexample PASS")
if __name__=="__main__":main()
