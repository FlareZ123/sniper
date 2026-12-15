"""Exact diagnostics (not the general proof): pinned edge matrices and images."""
from itertools import product, combinations
from random import Random

I = (1, 0, 0, 1)
def mul(A,B):
    a,b,c,d=A; e,f,g,h=B
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h
def M(d): return d,-1,d*(d-1),-d
def mat(ds):
    Q=I
    for d in ds:Q=mul(Q,M(d))
    return Q
def trace(ds):
    a,b,c,d=mat(ds);return a+d
def monomial(Q):
    a,b,c,d=Q
    return 0 if a*d and b==c==0 else 1 if b*c and a==d==0 else None

def check_segments():
    for k in range(1,5):
        for ds in product(range(1,10),repeat=k):
            v=monomial(mat(ds))
            if v is not None:assert v==k%2
            if k==2:assert (v==0)==(ds[0]==ds[1])
            if k==3:assert (v==1)==(ds[0]==ds[2]==(ds[0]-ds[1])**2)
    for a,c in product(range(2,30),repeat=2):assert monomial(mat((1,c,1,a,1)))!=0
    for a,b in product(range(3,60),repeat=2):assert (trace((a,1,b,1))==0)==((a,b) in {(3,6),(6,3)})
    print('segment identities PASS')

def image(L):
    ans=set()
    for x in L[0]:
        cur={x:{x}}
        for S in L[1:]:
            cur={y:{s+y for z,H in cur.items() if z!=y for s in H} for y in S}
        ans.update(s for y,H in cur.items() if y!=x for s in H)
    return ans

def literal(L):
    return {sum(x) for x in product(*L) if all(x[i]!=x[i-1] for i in range(len(x)))}
def test_image(L):
    C=image(L);s=sum(map(len,L))-2*len(L)
    assert len(C)>=s+1,(L,C,s)
    return C

def check_images():
    rng=Random(8923);tests=0;degenerate=0
    small={k:list(combinations(range(5),k)) for k in (2,3,4,5)}
    for ds in product(range(2,6),repeat=4):
        if sum(d>2 for d in ds)>2 or trace(tuple(d-1 for d in ds)):continue
        for L in product(*(small[d] for d in ds)):
            C=test_image(L);assert C==literal(L);tests+=1;degenerate+=1
    print('complete small coefficient-zero four-cycles',tests)
    for n in (2,4,6,8,10,12,16):
        for _ in range(1200):
            sizes=[2]*n
            for i in rng.sample(range(n),min(2,n)):sizes[i]=rng.randrange(2,11)
            L=[tuple(sorted(rng.sample(range(-8,16),k))) for k in sizes]
            C=test_image(L);tests+=1;degenerate+=trace(tuple(k-1 for k in sizes))==0
            if n==4:assert C==literal(L)
            if n>=4:
                for i in range(n):
                    if len(L[i])==2 and L[i]==L[(i+1)%n]:
                        R=[L[(i+j)%n] for j in range(2,n)]
                        assert {x+sum(L[i]) for x in image(R)}<=C
    # The only opposite-binary disjoint trace-zero profile. Vary all placements
    # of four elements of a seven-set, including irregular steps.
    checked=0
    for E in combinations(range(10),7):
        for B in combinations(E,2):
            for D in combinations([x for x in E if x not in B],2):
                A=tuple(sorted(B+D));L=[A,B,E,D]
                C=test_image(L)
                R=lambda H:{x+y for x in H for y in E if x!=y}
                assert C==({sum(D)+x for x in R(B)}|{sum(B)+x for x in R(D)})
                checked+=1
    print('explicit disjoint opposite-binary cases',checked)
    print('all image diagnostics PASS',tests+checked,'trace-zero',degenerate+checked)

if __name__=='__main__':
    check_segments();check_images()
