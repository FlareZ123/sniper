"""Independent exact checks for caterpillar spine length from 3-adic content.

The theorem is proved in the associated note for all positive endpoint counts,
not by these finite diagnostics.  Standard Python only, no interpolation.
"""
from functools import lru_cache
from itertools import product
from math import comb

@lru_cache(None)
def power(i,l):
    p=(1,)
    for _ in range(l):
        q=[0]*(len(p)+1)
        for j,x in enumerate(p):
            q[j]=(q[j]+x)%3
            q[j+1]=(q[j+1]-i*x)%3
        p=tuple(q)
    return p

def conv(p,q,mod=3):
    r=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            r[i+j]+=x*y
    return tuple(x%mod for x in r) if mod else tuple(r)

def reduced_direct(L):
    v=[power(i%3,L[0]) for i in range(4)]
    for l in L[1:]:
        z=[sum(xs)%3 for xs in zip(*v)]
        v=[conv(tuple((a-b)%3 for a,b in zip(z,x)),power(i%3,l))
           for i,x in enumerate(v)]
    return tuple(sum(xs)%3 for xs in zip(*v))

def reduced_two_state(L):
    if len(L)==1:
        return tuple((a+b+2*(i==0))%3 for i,(a,b) in
                     enumerate(zip(power(1,L[0]),power(2,L[0]))))
    # U_i=(1-x)^l_i-1, V_i=(1+x)^l_i-1.
    def uv(l):
        return tuple((x-(i==0))%3 for i,x in enumerate(power(1,l))), \
               tuple((x-(i==0))%3 for i,x in enumerate(power(2,l)))
    def add(a,b):
        n=max(len(a),len(b))
        return tuple(((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))%3
                     for i in range(n))
    neg=lambda a:tuple(-x%3 for x in a)
    u,v=uv(L[0]);y,z=v,u
    for l in L[1:-1]:
        u,v=uv(l);y,z=add(neg(y),conv(v,z)),add(conv(u,y),neg(z))
    u,v=uv(L[-1]);return add(conv(u,y),conv(v,z))

def trim(p):
    p=list(p)
    while p and p[-1]==0:p.pop()
    return tuple(p)

def v3(n):
    assert n>0
    k=0
    while n%3==0:n//=3;k+=1
    return k

def expected_lead(L):
    if len(L)==1:return 0,1
    a,b=L[0],L[-1];r,s=3**v3(a),3**v3(b)
    return r+s,((-1)**(len(L)-2)*(a//r)*(b//s))%3

def full_polynomial(L):
    # P_T(q) from the untransformed proper-colouring recurrence.
    v=[(0,)*i+(1,) for i in range(4)]
    def add(p,q):
        n=max(len(p),len(q))
        return tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
                     for i in range(n))
    def leaf(i,l):
        p=(1,);a=tuple(int(j!=i) for j in range(4))
        for _ in range(l):p=conv(p,a,0)
        return p
    v=[conv(p,leaf(i,L[0]),0) for i,p in enumerate(v)]
    for l in L[1:]:
        v=[(0,)*i+conv(sum_poly([x for j,x in enumerate(v) if j!=i],add),leaf(i,l),0)
           for i in range(4)]
    return sum_poly(v,add)

def sum_poly(ps,add):
    a=(0,)
    for p in ps:a=add(a,p)
    return a

def substituted(P):
    return tuple(3**k*sum(P[j]*comb(j,k) for j in range(k,len(P)))
                 for k in range(len(P)))

# First check every vector in a modest finite box against the exact reduced
# transfer and its predicted first nonzero coefficient.
n=0
for m in range(1,8):
    for L in product(range(5),repeat=m):
        if L[0]==0 or L[-1]==0:continue
        q=trim(reduced_direct(L));assert q==trim(reduced_two_state(L)),L
        k,c=expected_lead(L)
        assert len(q)>k and not any(q[:k]) and q[k]==c,L
        n+=1
print('PASS reduced path transfer and endpoint leading term:',n,'vectors')
# Independently compute the complete integer P_T and substitute q=1+3x.
# Limit the box to keep this a short ordinary CI diagnostic.
n=0
for m in range(1,6):
    for L in product(range(4),repeat=m):
        if L[0]==0 or L[-1]==0:continue
        P=full_polynomial(L);Q=substituted(P);v=min(v3(abs(x)) for x in Q if x)
        assert v==sum(L),(L,v)
        assert trim(tuple(x//3**v%3 for x in Q))==trim(reduced_direct(L)),L
        n+=1
print('PASS full integer substitution and exact leaf content:',n,'vectors')
