"""Exact remaining rank-two and PG(2,3) geometry, no optimization solver."""
from ExponentSix53Scalar import F,Q,power,rank_caps,weight_bound,mean_upper,residuals
from functools import lru_cache
import itertools,ast,sys


def plane_rank_pass(m,r,d,A,B):
    assert d==2 and r<=4
    M=2**r*9
    # The four ternary projective hyperplanes are the four projective lines.
    # Each S term belongs to exactly one. Enumerate sizes and actual binary ranks.
    for a in itertools.combinations_with_replacement(range(A+1),4):
        if sum(a)!=m:continue
        ranks=[rank_caps(m,r,d,aj,B) for aj in a]
        for RC in itertools.product(*ranks):
            good=True
            for t in (1,2):
                Z=Q(0)
                for i,(aj,(R,D,C)) in enumerate(zip(a,RC)):
                    k=m-aj
                    if R:
                        # Restrict any active binary functional to the binary span of
                        # each other line. Aperiodic line subsets of rank s<=4 contain
                        # at most 2s primitive terms under any nonzero restriction.
                        C=min(C,sum(min(a[j],2*(r-RC[j][0])) for j in range(4) if j!=i))
                        if C<D or 2**(R-1)*k<(2**R-1)*D:
                            good=False;break
                    Z+=2*weight_bound(R,D,C,k,t)/2**(t*k)
                if not good:break
                if (t==1 and Z<1) or (t==2 and (F(m)-1)*(1+Z)<M):
                    good=False;break
            if good:return True
    return False


@lru_cache(None)
def incidence(d):
    assert d in (2,3)
    V=[v for v in itertools.product(range(3),repeat=d) if any(v) and next(x for x in v if x)==1]
    n=len(V);assert n==(3**d-1)//2
    Z=[[sum(a*b for a,b in zip(u,v))%3==0 for u in V] for v in V]
    out=set()
    for mask in range(1,1<<n):
        js=[j for j in range(n) if mask>>j&1]
        c=tuple(sorted((sum(Z[j][i] for j in js) for i in range(n)),reverse=True))
        out.add((len(js),c.count(0),c))
    return tuple(sorted(out))


@lru_cache(None)
def avoidance_bound(m,r,d,A,B,w,t):
    assert r in (2,3,4) and d in (2,3)
    n=m-w;C0=2*(r-1)+1;C1=2*r
    # In any active ternary hyperplane all its S-terms lie in the binary kernel.
    C=max((a for a in range(min(A,n)+1) if min(6,2*(m-a)-w+1)*F(a)<F(m) and F(a)<2**(r-1)*3**(d-1)),default=-1)
    if C<0:return Q(0)
    Icap=0 if d==2 else C0
    v=2**t;best=0
    for h,L,cs in incidence(d):
        # w primitive terms avoid all active hyperplanes; at most 2r per line.
        if w>C1*L:continue
        # All other n terms have at most C0 per line. Fill incidence capacities.
        S=sum(c*min(C0,max(0,n-i*C0)) for i,c in enumerate(cs))
        # Choose the largest kernel size x. Pairwise intersection at most Icap.
        for x in range(C+1):
            if x>S:continue
            y=min(x,n+Icap-x,C)
            if y<0:continue
            total=min((h-1)*y,S-x)
            if y:
                q,rem=divmod(total,y)
                z=v**x+q*v**y+(v**rem if rem else 0)+(h-1-q-(1 if rem else 0))
            else:z=v**x+h-1
            best=max(best,z)
    return Q(2*best,2**(t*m))*power(t,w)


def projective_excluded(m,r,d,A,B):
    assert (r,d)==(3,3)
    N2=2**r-1;N3=3**d-1;M=2**r*3**d
    for n0 in range(min(B,(3**d-1)//2)+1):
        if F(n0)>=3**d or 2**r*F(n0)>=F(m):continue
        n=m-n0;meanW=Q(n*2**(r-1),N2);meanA=Q(m*(3**(d-1)-1),N3)
        killed=False
        for t in (1,2):
            v0=N3*mean_upper([(a,Q(1,2**(t*(m-a)))) for a in range(A+1)],meanA)
            v=mean_upper([(w,avoidance_bound(m,r,d,A,B,w,t)) for w in range(m-B,n+1)],meanW)
            if v is None:
                killed=True;break
            U=v0+N2*v
            if (t==1 and U<1) or (t==2 and (F(m)-1)*(1+U)<M):
                killed=True;break
        assert killed,(m,r,d,n0)
    return True


def check(rows):
    line=[];plane=[];joint=[];rank_elim=[];proj=[]
    for m,r,d,A,B in rows:
        if d==1:
            assert r<=4;line.append((m,r))
        elif d==2:
            assert r<=4
            if plane_rank_pass(m,r,d,A,B):plane.append((m,r))
            else:rank_elim.append((m,r))
        elif r<=2:joint.append((m,r,d))
        else:
            assert (r,d)==(3,3) and projective_excluded(m,r,d,A,B);proj.append((m,r,d))
    # These are the exact plane cases handled by the accompanying C++ census.
    assert plane==[(7,1),(8,2),(9,2),(10,2),(11,2),(13,3),(14,3),(15,3),(16,3)],plane
    print('PASS geometry: line',line,'plane',plane,'rank-refinement excluded',rank_elim,'projective excluded',proj,'joint rows',len(joint))
    print('Total scalar residuals:',len(rows))

if __name__=='__main__':
    if len(sys.argv)>1:rows=[ast.literal_eval(x) for x in open(sys.argv[1]) if x.startswith('(')]
    else:rows=residuals()
    check(rows)
