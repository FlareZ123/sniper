"""Exact equivariant inverse-Z character calculation on a ranked flat lattice."""
from itertools import combinations
from functools import lru_cache

def permute_mask(mask,g):
    out=0
    while mask:
        bit=mask&-mask;mask-=bit;out|=1<<g[bit.bit_length()-1]
    return out

def fixed_Y(flats,g):
    L=[(a,r) for a,r in flats if permute_mask(a,g)==a]
    L.sort(key=lambda ar:(ar[1],ar[0]))
    assert L[0]==(0,0)
    Q=[None]*len(L);Q[0]=(1,);Y=(1,)
    M=[{} for _ in L];M[0][0]=1
    for j,(F,r) in enumerate(L[1:],1):
        below=[i for i in range(j) if L[i][0]&F==L[i][0]]
        M[j][j]=1
        for k in below:
            M[k][j]=-sum(M[k].get(i,0) for i in below)
        high=[0]*(r+1)
        for k in below:
            shift=r-L[k][1];mu=(-1)**shift*M[k][j]
            for i,v in enumerate(Q[k]):high[shift+i]+=mu*v
        Y=tuple(high[max(i,r-i)] for i in range(r+1))
        Q[j]=tuple(Y[i]-high[i] for i in range((r+1)//2))
        assert Q[j][0]==(-1)**r*M[0][j]
    return Y

def uniform_flats(n,r):
    return [(sum(1<<i for i in S),k) for k in range(r) for S in combinations(range(n),k)]+[((1<<n)-1,r)]

def direct_flats(A,B,n):
    return [(a|(b<<n),i+j) for a,i in A for b,j in B]

def binary_flats(vs):
    sub={frozenset([0]):0}
    for v in set(vs):
        for S,r in list(sub.items()):
            if v not in S:sub[S|frozenset(x^v for x in S)]=r+1
    return [(sum(1<<i for i,x in enumerate(vs) if x in S),r) for S,r in sub.items()]

def compose(g,h):return tuple(g[h[i]] for i in range(len(g)))
def powers(g):
    e=tuple(range(len(g)));h=e;out=[]
    while True:
        out.append(h);h=compose(g,h)
        if h==e:return out

def trunc_flats(F,r):
    E,R=max(F,key=lambda x:x[1]);assert 0<r<=R
    return [(a,s) for a,s in F if s<r]+[(E,r)]

def restrict_flats(F,B):return [(a,s) for a,s in F if a&B==a]

def coalesced_flats(F,r,blocks):
    E,R=max(F,key=lambda x:x[1]);ranks=dict(F)
    assert all(B in ranks and ranks[B]>=r and B!=E for B in blocks)
    assert all(ranks[A&B]<=r-2 for A,B in combinations(blocks,2))
    return [(a,s) for a,s in F if s<r-1 or (s==r-1 and not any(a&B==a for B in blocks))]+[(B,r-1) for B in blocks]+[(E,r)]

def check_coalescence(F,r,blocks,g):
    T=trunc_flats(F,r);M=coalesced_flats(F,r,blocks)
    assert {permute_mask(B,g) for B in blocks}==set(blocks)
    y=fixed_Y(T,g);z=fixed_Y(M,g);acc=[0]*(r//2+1)
    for a,s in F:
        if s>=r or permute_mask(a,g)!=a:continue
        w=fixed_Y(restrict_flats(F,a),g)
        for i in range(min(s,r//2)+1):acc[i]+=(-1)**(r-1-s)*w[i]
    assert tuple(acc)==y[:len(acc)],(r,acc,y)
    delta=[0]*(r+1)
    for B in blocks:
        if permute_mask(B,g)!=B:continue
        w=fixed_Y(trunc_flats(restrict_flats(F,B),r),g)
        for i in range(r+1):delta[i]+=w[min(i,r-i,(r-1)//2)]
    assert tuple(a-b for a,b in zip(y,z))==tuple(delta),(r,blocks,g,y,z,delta)

if __name__=='__main__':
    from equivariant_uniform_verify import traces
    for n in range(2,9):
        for r in range(1,n+1):
            F=uniform_flats(n,r)
            for a in range(1,n):
                g=tuple((i+1)%a if i<a else i for i in range(n))
                tr=fixed_Y(F,g);typ=(a,)+(1,)*(n-a)
                sig=(-1)**(a-1);h=traces(n,r,typ)
                assert tr[:len(h)]==tuple(sig*x for x in h),(n,r,a,tr,h)
    cnt=0
    for n in range(2,6):
        for r in range(1,n+1):
            F=uniform_flats(n,r);D=direct_flats(F,F,n)
            for a in range(1,n+1):
                h=tuple((i+1)%a if i<a else i for i in range(n))
                g=tuple([n+i for i in range(n)]+list(h))
                tr=fixed_Y(D,g);f=fixed_Y(F,h)
                expected=tuple(((-1)**r*f[i//2] if i%2==0 else 0) for i in range(2*r+1))
                assert tr==expected,(n,r,a,tr,expected)
                cnt+=1
    print('PASS uniform and',cnt,'swap trace identities')
