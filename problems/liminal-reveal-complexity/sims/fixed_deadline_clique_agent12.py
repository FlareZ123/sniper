"""Exact weighted twin-quotient regression; no external dependencies."""
from itertools import combinations
from fractions import Fraction

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y

def pad(r, edges, t, u):
    return r+u, list(edges)+[(a,b) for a in range(r+u) for b in range(max(a+1,r),r+u)], t+u

def clique(r, edges, t):
    e=set(edges)
    return any(all((a,b) in e for a,b in combinations(s,2)) for s in combinations(range(r),t))

def build(r, edges, t, D, M, h, k):
    L=r+D
    E=list(edges)+[(a,b) for a in range(r) for b in range(r,L)]
    W=2*len(E)
    sizes=[M]*L+[h]+[2]*len(E)
    ntypes=len(sizes);H=L;full=(1<<ntypes)-1
    adj=[0]*ntypes
    def connect(a,b):
        adj[a]|=1<<b;adj[b]|=1<<a
    for x in range(L):connect(x,H)
    for i,(a,b) in enumerate(E,L+1):
        for x in range(L):
            if x!=a and x!=b:connect(x,i)
    assert all(adj)
    assert (t-1)*M<k<=t*M and D>=t and 2*M+W+h<=k
    assert (r+1)*M+W<2*k
    assert sum(sizes)==L*M+W+h
    two=[]
    for x in range(ntypes):
        m=adj[x]|(1<<x)
        for y in bits(adj[x]):m|=adj[y]
        two.append(m)
    def mass(mask):return sum(sizes[i] for i in bits(mask))
    def legal(x,y):return not (adj[x]>>y&1) and (x!=y or sizes[x]>=2)
    def fast_pair(x,y):
        assert legal(x,y)
        covered=two[x]|adj[y]
        uncovered=mass(full^covered)-(not (covered>>y&1))
        return uncovered<=1
    assert two[H]==full
    for x in range(L+1,ntypes):
        assert sum(sizes)-1-mass(adj[x])<=k and legal(x,H) and fast_pair(x,H)
    bad_count=[];bad_groups=[]
    for x in range(L):
        bad=[y for y in range(ntypes) if legal(x,y) and not fast_pair(x,y)]
        bad_count.append(sum(sizes[y]-(x==y) for y in bad))
        bad_groups.append(sum(1<<y for y in bad if y<L))
    assert all(bad_count[x]<2*k-1 for x in range(r,L))
    assert L*M-k>=k
    eligible=[x for x in range(r) if bad_count[x]>=2*k-1]
    for s in combinations(eligible,t):
        mask=sum(1<<x for x in s)
        if all((bad_groups[x]&mask)==mask for x in s):return True
    return False

def params(r,edges,t,N,k):
    M=(k+t-1)//t
    D=(N-r*M-2*len(edges)-1)//(M+2*r)
    h=N-r*M-2*len(edges)-D*(M+2*r)
    assert 1<=h<=M+2*r
    return D,M,h,k

def main():
    cases=0
    for r0 in range(2,5):
        E=list(combinations(range(r0),2))
        for mask in range(1<<len(E)):
            e=[edge for i,edge in enumerate(E) if mask>>i&1]
            for t0 in range(2,r0+1):
                truth=clique(r0,e,t0)
                r,edges,t=pad(r0,e,t0,max(5-t0,r0-2*t0+4,0))
                D=t;W=2*(len(edges)+r*D);M=2*(W+2*r+1)
                for k in ((t-1)*M+1,t*M):
                    assert build(r,edges,t,D,M,1,k)==truth,(r0,e,t0,k)
                    cases+=1
    print('PASS',cases,'weighted quotient cases at boundary k values')
    cases2=0
    for r0,e,t0 in [(5,list(combinations(range(5),2)),4), (5,[(0,1),(1,2),(2,3),(3,4)],3), (6,list(combinations(range(5),2)),5), (6,[(0,1),(2,3),(4,5)],3)]:
        truth=clique(r0,e,t0)
        for alpha in (Fraction(1,3),Fraction(2,5),Fraction(9,20),None):
            delta=Fraction(1,2)-alpha if alpha else Fraction(1,4)
            u=max(r0+8,(r0*delta.denominator+delta.numerator-1)//delta.numerator+8)
            r,edges,t=pad(r0,e,t0,u)
            d=8*r.bit_length()+10;N=1<<d
            k=(N+d-1)//d if alpha is None else (alpha.numerator*N+alpha.denominator-1)//alpha.denominator
            D,M,h,k=params(r,edges,t,N,k)
            W=2*(len(edges)+r*D)
            assert (r+D)*M+W+h==N
            assert (t-1)*M<k<=t*M and D>=t and 2*M+W+h<=k
            assert (r+1)*M+W<2*k
            assert clique(r0,e,t0)==truth
            cases2+=1
    print('PASS',cases2,'exact prescribed-order/rate cases')
if __name__=='__main__':main()
