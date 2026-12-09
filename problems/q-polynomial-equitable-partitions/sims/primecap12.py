#!/usr/bin/env python3
"""Exact prime-field cap graph certificates, Agent 12.
See prime-field-cap-graphs-agent12.md for analytic equivalences.
"""
from itertools import product,combinations
from collections import Counter
from random import Random

def rankp(rows,p,n=None):
    piv={}
    for row in rows:
        x=[v%p for v in row]
        for j in range(len(x)):
            if not x[j]:continue
            if j in piv:
                c=x[j];x=[(u-c*v)%p for u,v in zip(x,piv[j])]
            else:
                c=pow(x[j],-1,p);piv[j]=[(c*v)%p for v in x];break
    return len(piv)

def dot(x,y,p):return sum(u*v for u,v in zip(x,y))%p

def projective(p,a):
    return [x for x in product(range(p),repeat=a) if any(x) and next(t for t in x if t)==1]

def complete_cap(S,p,a):
    D={tuple(h*v%p for v in s)for s in S for h in range(1,p)}
    c=Counter(tuple((u+v)%p for u,v in zip(x,y))for x in D for y in D)
    assert len(D)==len(S)*(p-1)
    assert all(c[x]==p-2 for x in D) # works p>2; p=2 excludes D from c
    assert all(c[x]>0 for x in product(range(p),repeat=a)if x not in D)
    assert rankp(S,p)==a
    return Counter(p*sum(dot(x,s,p)==0 for s in S)-len(S) for x in product(range(p),repeat=a)if any(x))

def arrays(S,T,p,seed):
    R=Random(seed);L=len(S);phi=[];psi=[[None]*L for _ in range(L)]
    for i in range(L):
        x=list(S);R.shuffle(x);phi.append(x)
    for j in range(L):
        x=list(T);R.shuffle(x)
        for i in range(L):psi[i][j]=x[i]
    eps=[[R.randrange(p) for j in range(L)]for i in range(L)]
    return phi,psi,eps

def dep_hypergraph(labels,p):
    return {C for C in combinations(range(len(labels)),4) if rankp([labels[i]for i in C],p)<4}

def weighted_graph(H):
    L=len(H);return [[len(H[i]&H[j]) if i!=j else -1 for j in range(L)]for i in range(L)]

def refine(C):
    L=len(C);r=[0]*L;counts=[]
    for _ in range(L):
        sig=[(r[i],tuple(sorted((C[i][j],r[j])for j in range(L)if i!=j)))for i in range(L)]
        u={z:k for k,z in enumerate(sorted(set(sig)))};rr=[u[z]for z in sig];counts.append(len(u))
        if len(u)==L:return True,counts
        if len(u)==len(set(r)):return False,counts
        r=rr
    return False,counts

def translation_system(phi,psi,eps,p,a):
    L=len(phi);rows=[];b=[]
    for i in range(L):
        for j in range(L):
            v=[0]*(2*L*a);v[i*a:(i+1)*a]=phi[i][j];v[(L+j)*a:(L+j+1)*a]=psi[i][j]
            rows.append(v);b.append(eps[i][j])
    return rankp(rows,p),rankp([x+[y]for x,y in zip(rows,b)],p)

def scalar_only(S,p,a):
    basis=[]
    for v in S:
        if rankp(basis+[v],p)>len(basis):basis.append(v)
    assert len(basis)==a
    coords={tuple(sum(c[i]*basis[i][j]for i in range(a))%p for j in range(a)):c for c in product(range(p),repeat=a)}
    # Fixing all basis projective labels implies a diagonal map; each other
    # label forces equality among the scalars of its nonzero coordinates.
    links=[{i} for i in range(a)]
    for v in S:
        sup={i for i,x in enumerate(coords[v])if x}
        for i in sup:links[i]|=sup
    reach={0}
    for _ in range(a):reach|=set().union(*(links[i]for i in reach))
    return len(reach)==a

def plane(p,a,S,s,t):
    X=list(product(range(p),repeat=a))
    for u in X:
        if dot(s,u,p)!=1 or dot(t,u,p):continue
        for v in X:
            if dot(s,v,p) or dot(t,v,p)!=1:continue
            if all(dot(z,u,p) or dot(z,v,p)for z in S):return u,v
    raise AssertionError('no plane')

def verify_partitions(p,a,S,T,phi,psi,eps):
    L=len(S);N=p**a;X=list(product(range(p),repeat=a))
    for side in range(2):
        for b in range(L):
            if side==0:
                s,t=phi[b][b],phi[b][(b+1)%L];cap=S;shift=(0,0)
            else:
                s,t=psi[b][b],psi[(b-1)%L][b];cap=T;shift=(eps[b][b],eps[(b-1)%L][b])
            u,v=plane(p,a,cap,s,t)
            W={tuple((i*x+j*y)%p for x,y in zip(u,v))for i,j in product(range(p),repeat=2)};assert len(W)==p*p
            assert all(Counter(dot(z,w,p)for w in W)==Counter({h:p for h in range(p)})for z in cap)
            seen=set()
            for x in X:
                if x in seen:continue
                C={tuple((y+z)%p for y,z in zip(x,w))for w in W};assert len(C)==p*p and not seen&C;seen|=C
                if side==0: labels={(dot(s,y,p),dot(t,y,p))for y in C}
                else:labels={((shift[0]-dot(s,y,p))%p,(shift[1]-dot(t,y,p))%p)for y in C}
                assert len(labels)==p*p
            assert len(seen)==N

def certify(p,a,S,T,seed):
    L=len(S);assert len(T)==L and L%p and L>=2;N=p**a
    hs=complete_cap(S,p,a);ht=complete_cap(T,p,a)
    assert scalar_only(S,p,a) and scalar_only(T,p,a)
    phi,psi,eps=arrays(S,T,p,seed)
    HR=[dep_hypergraph(row,p)for row in phi];HC=[dep_hypergraph([psi[i][j]for i in range(L)],p)for j in range(L)]
    R=weighted_graph(HR);C=weighted_graph(HC)
    hr=Counter(R[i][j]for i,j in combinations(range(L),2));hc=Counter(C[i][j]for i,j in combinations(range(L),2))
    swap=hs==ht and hr==hc
    rr,rc=refine(R);cr,cc=refine(C)
    rank,aug=translation_system(phi,psi,eps,p,a)
    # For p=3 any permutation of the three coordinate values is affine.
    assert p==3
    good=not swap and rr and cr and rank==2*L*a and aug==rank+1
    print(dict(seed=seed,n=2*L*N,degree=L*N//p,theta=N//p,r=L*L*(p-1),zero_multiplicity=2*(L*N-L*L*(p-1)-1),WalshS=sorted(hs.items()),WalshT=sorted(ht.items()),row_dep_weights=sorted(hr.items()),col_dep_weights=sorted(hc.items()),row_refinement=rc,col_refinement=cc,translation_rank=rank,augmented_rank=aug,vars=2*L*a,trivial_automorphism=good))
    if good:
        verify_partitions(p,a,S,T,phi,psi,eps)
        print("orthogonal equitable cells",p*p,2*L*N//(p*p))
    return good

if __name__=='__main__':
    p=3;a=4;S=[x for x in projective(p,a) if (x[0]*x[1]+x[2]**2+x[3]**2)%p==0]
    print('cap',S)
    assert len(S)==10
    for seed in range(100):
        if certify(p,a,S,S,seed):break
    else:raise AssertionError('no asymmetric witness')
