from itertools import product, combinations
from collections import Counter

def rank(mat,p):
    if not mat:return 0
    a=[list(x) for x in mat]; r=0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]%p),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r]; inv=pow(a[r][j]%p,-1,p)
        a[r]=[(v*inv)%p for v in a[r]]
        for i in range(len(a)):
            if i!=r:
                c=a[i][j]%p; a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a):break
    return r

def rref_space(k,n,p):
    for piv in combinations(range(n),k):
        free=[(i,j) for i in range(k) for j in range(piv[i]+1,n) if j not in piv]
        for vals in product(range(p),repeat=len(free)):
            a=[[0]*n for _ in range(k)]
            for i,j in enumerate(piv):a[i][j]=1
            for (i,j),v in zip(free,vals):a[i][j]=v
            yield tuple(tuple(x) for x in a)

def mat(q):return ((q[0],q[1]),(q[1],q[2]))
def mv(M,x,p):return tuple(sum(a*b for a,b in zip(row,x))%p for row in M)
def dot(x,y,p):return sum(a*b for a,b in zip(x,y))%p

def solve(p):
    # Full Sym_2. Every subspace with joint image dimension=r contributes
    # independently of the choice of symplectic stabilization planes.
    # For p=3, root condition alpha(q)+q_A(v)=0, q_A(v)=beta(v,Dv)/2
    # = - f^T B_q f/2 in convention beta((u,f),(u',f'))=u.f'-u'.f.
    # For p=3, -1/2 = 1, so alpha(q)+f^T B_q f=0.
    alphas=list(product(range(p),repeat=3)) if p==3 else [(0,0,0)]
    coeff={a:1 for a in alphas}; vals={a:Counter() for a in alphas}
    for r in (1,2):
        for B in rref_space(r,3,p):
            Ms=[mat(q) for q in B]; cols=[tuple(M[i][j] for i in range(2)) for M in Ms for j in range(2)]
            if rank(cols,p)!=r:continue
            # f_i represented as actual covectors on U=F_p^2. Count each
            # restriction to R once; free extension count p^(r*(2-r)).
            K=Counter()
            for fs in product(list(product(range(p),repeat=2)),repeat=r):
                if rank([[dot(f,c,p) for c in cols] for f in fs],p)!=r:continue
                if any(mv(Ms[i],fs[j],p)!=mv(Ms[j],fs[i],p) for i in range(r) for j in range(i+1,r)):continue
                root=tuple(dot(f,mv(M,f,p),p) for M,f in zip(Ms,fs))
                K[root]+=1
            ext=p**(r*(2-r))
            assert all(v%ext==0 for v in K.values())
            for a in alphas:
                k=sum(K.values())//ext if p!=3 else K[tuple(-dot(a,q,p)%p for q in B)]//ext
                coeff[a]+=k;vals[a][r]+=k
    print('p',p,'coefficient histogram',Counter(coeff.values()))
    for a,c in coeff.items():
        if p==3:print('alpha',a,'rank1+rank2',dict(vals[a]),'Gamma',c)
    return coeff
if __name__=='__main__':
    c3=solve(3);c5=solve(5);c7=solve(7)
    assert Counter(c3.values())==Counter({9:23,27:4})
    assert c5=={(0,0,0):625}
    assert c7=={(0,0,0):2401}
