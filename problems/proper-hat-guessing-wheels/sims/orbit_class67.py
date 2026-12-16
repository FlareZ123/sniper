"""Residue-balanced clustered words, including non-coprime target steps."""
from math import gcd
from itertools import product


def windows(W,L):
    n=len(W);C=sum(W[:L]);out=[]
    for i in range(n):
        out.append(C);C+=W[(i+L)%n]-W[i]
    return out


def clustered_word(n,L,h,M,variant=0):
    """Return binary word, cap, length of possible high-start arc [0,length).

    M divides n and h. With R=h*L mod n, assume R+gcd(L,M)-1<n.
    For R>0 every window has <=floor(mean)+1 ones; all high starts lie
    in the returned arc. With no partial orbits the count is constant.
    variant rotates the order of the available full orbits within each class.
    """
    assert 0<L<n and 0<=h<=n and n%M==h%M==0
    G=gcd(L,n);N=n//G;g=gcd(G,M);C=G//g;F,r=divmod(h//g,N)
    assert N%(M//g)==r%(M//g)==0
    A=(r*L)%n;R=(h*L)%n;span=R+g-1
    assert span<n
    W=[0]*n
    for i in range(g):
        start=i*(A+1);x=(start-1)%n;partial=x%G
        assert partial%g==(i-1)%g
        avail=[c for c in range((i-1)%g,G,g) if c!=partial or r==0]
        if avail:
            v=variant%len(avail);avail=avail[v:]+avail[:v]
        assert len(avail)>=F
        for c in avail[:F]:
            for j in range(c,n,G):W[j]=1
        for j in range(1,r+1):
            pos=(x+j*L)%n;assert not W[pos];W[pos]=1
    cap=(h*L)//n+int(r>0 and span>0)
    return W,cap,(span if r else 0)


def check_word(n,L,h,M,W,cap,span):
    assert len(W)==n and set(W)<={0,1} and sum(W)==h
    assert all(sum(W[i::M])==h//M for i in range(M))
    C=windows(W,L);B=(h*L)//n
    assert max(C)<=cap
    assert all(j<span for j,c in enumerate(C) if c>B)


def block_parameters(s,w,d,D):
    m=2*s;t=2*m-1-d;delta=m*m-t*D
    if w%2 or D%2 or not (m<w<2*m and s<d<D<m) or w*d!=m*m or not (0<=delta<D):return None
    M=m//gcd(w//2,m);g=gcd(D//2,M)
    if delta-g+2<M:return None
    return M,delta


def block_data(s,w,d,D):
    P=block_parameters(s,w,d,D);assert P is not None
    m=2*s;L=D//2;h=m-d;M,delta=P
    U,cap,span=clustered_word(m,L,2*h,M)
    check_word(m,L,2*h,M,U,cap,span)
    assert cap==m-D+1 and span<=D-M+1
    # One diagonal per lane, with the two own blocks L apart.
    start=span-1-L;assert start+M-1<=L-1
    offsets=list(range(start,start+M))
    U0=[0]*m
    for r in range(M):
        idx=[j for j in range(r,m,M) if U[j]]
        assert len(idx)==2*h//M
        for j in idx[:h//M]:U0[j]=1
    U1=[a-b for a,b in zip(U,U0)]
    return M,L,U0,U1,offsets


def block_forward(s,w,d,D,F,O,check=True):
    from sharp_pair_rounding67 import _permutation,_check_forward
    m=2*s;q=2*m
    M,L,U0,U1,offsets=block_data(s,w,d,D)
    C=m//M;pairs=[O[w][2*i:2*i+2] for i in range(m)]
    order=[-1]*q;shifts=[]
    for i,(x,y) in enumerate(pairs):
        a,r=divmod(i,C);shift=M*r;k=offsets[a]
        j=(shift+k)%m;order[2*j]=x;order[2*((j+L)%m)+1]=y
        shifts.append(shift)
    assert sorted(order)==list(range(q));A=[0]*q
    for (x,y),shift in zip(pairs,shifts):
        parity=0
        for j in range(m):
            opts=[]
            for z,omit in ((order[2*j],U0[(j-shift)%m]),(order[2*j+1],U1[(j-shift)%m])):
                if omit:allowed=[(1,1)]
                elif z==x:allowed=[(1,0)]
                elif z==y:allowed=[(0,1)]
                else:allowed=[(1,0),(0,1)]
                opts.append([(a-int(z==x),b-int(z==y)) for a,b in allowed])
            n=sum(sum(v[0]) for v in opts);v=n//2+(parity if n%2 else 0)
            if n%2:parity^=1
            vv0,vv1=next((v0,v1) for v0,v1 in product(*opts) if v0[0]+v1[0]==v)
            for z,vs in ((order[2*j],vv0),(order[2*j+1],vv1)):
                A[x]|=vs[0]<<z;A[y]|=vs[1]<<z
        assert parity==0
    p=_permutation(O[D],order)
    if check:_check_forward(s,w,d,D,F,O,A,p)
    return A,p


def test():
    count=0
    for n in range(2,81):
        for M in range(1,n+1):
            if n%M:continue
            for L in range(1,n):
                for h in range(0,n+1,M):
                    if h*L%n+gcd(L,M)-1>=n:continue
                    W,cap,span=clustered_word(n,L,h,M)
                    check_word(n,L,h,M,W,cap,span);count+=1
    print('clustered residue word checks',count)

if __name__=='__main__':test()
