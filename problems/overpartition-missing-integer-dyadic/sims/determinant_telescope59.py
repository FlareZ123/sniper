"""Full signed determinant layer telescope and common-CF first band.
Exact integer arithmetic; see determinant-telescope-agent59.md.
"""
from collections import defaultdict
from math import gcd,isqrt
from narrow_deficit59 import cap,nominal,convergents,narrow,stable,literal_inactive


def count_interval(H,z,b,c,lo=None,hi=None):
    """All (including even) signed a with b*a=H (mod c), stable and clipped."""
    left=-((H-1)//(2*z-b)); right=(H-1)//(2*z+b)
    if lo is not None:left=max(left,lo)
    if hi is not None:right=min(right,hi)
    if left>right:return 0
    u=H*pow(b,-1,c)%c if c>1 else 0
    return (right-u)//c-(left-1-u)//c


def b_count(H,S,z,b,c):
    """All signed a in stable B-hit interval with S=c*k; may be scaled by 2."""
    B=2*z*z-b*b
    D=isqrt(2*(H*z)**2)
    return count_interval(H,z,b,c,(D-H*b)//B-S+1,S-(D+H*b)//B-1)


def a_count(H,k,z,b,c):
    """All signed a in stable A-hit interval."""
    B=2*z*z-b*b
    D=isqrt(2*(k*H*z)**2)
    return count_interval(H,z,b,c,-((D+k*H*b-c*B)//(k*B)),(D-k*H*b-c*B)//(k*B))


def pair_totals(m,i,c,b):
    """Sum B and A hits over all r, excluding A's depth-zero layer."""
    top=m-i-1
    assert 1<=i<=top and c%2==b%2==1 and gcd(b,c)==1
    z=c<<i;B=2*z*z-b*b
    assert B>0
    # J_B nonempty iff B^2 > 2^(4*r+4*i-2*m+1).
    R=min(top,((B*B).bit_length()-1+2*m-4*i-1)//4)
    Bsum=0
    if R>=i:
        H=1<<R;S=c<<(m-R-i)
        Bsum=count_interval(H//2,z,b,c)-int(c==1)+b_count(H,S,z,b,c)-b_count(H//2,S//2,z,b,c)
    Asum=a_count(1<<top,2,z,b,c)-a_count(1<<i,1<<(m-2*i),z,b,c)
    assert Bsum>=0 and Asum>=0
    return Bsum,Asum


def common_first(n,details=False):
    """Entire first-band inactive count from ONE CF, at sqrt(2)*2**R."""
    R=(n-1)//3
    if R<1:return (0,[]) if details else 0
    d=n-3*R
    T=(R-d-2)//2
    if T<0:return (0,[]) if details else 0
    C=cap(T)
    X2=2<<(2*R)
    total=0;rows=[]
    for p,c in convergents(R):
        if c>C:break
        if p<=0 or c%2==0:continue
        t=(p&-p).bit_length()-1
        if t>T or c>cap(t):continue
        b=p>>t;i=R-t
        # Original narrow condition at r=R, expressed in common coordinates.
        K=c<<d
        if not (p*p<X2*c*c and X2*(c*K)**2 < (p*K+1)**2):continue
        assert nominal(n,R,i,c,b)
        lo,hi=i,R
        while lo<hi:
            mid=(lo+hi)//2
            if nominal(n,mid,i,c,b):hi=mid
            else:lo=mid+1
        z=c<<i
        k=count_interval(1<<R,z,b,c)-count_interval(1<<(lo-1),z,b,c)
        assert k>=0
        total+=k
        rows.append((i,b,c,t,lo-i,k))
    return (total,sorted(rows)) if details else total


def literal_a(m,r,i,row):
    c,b,a,x,y,z=row
    p=(1 if a>0 else -1)*x*b+2*y*z
    A=x*x-2*y*y;Q=1<<(r+i)
    v=(A<<(m-r-i))-abs(p)
    return v>0 and v*v>2*Q*Q


def direct(m):
    # full chamber using smaller divisor root test, independent of signed chart.
    R=1<<m
    cnt=0
    for u in range(1,isqrt(2*R*R)//2+1):
        D=R*R-2*u*u
        if D<=0:break
        D//=D&-D
        # enumerate odd divisors directly by sqrt.
        for a in range(1,isqrt(D)+1,2):
            if D%a:continue
            if (a+2*u)**2<2*R*R:cnt+=1
            b=D//a
            if b!=a and b%2==1 and (b+2*u)**2<2*R*R:cnt+=1
    return cnt


def check():
    comparisons=0;pair_checks=0;point_checks=0
    # For every small m, literal signed allocations, plus all pairs in cap (including empty ones).
    for m in range(3,14):
        expect=defaultdict(lambda:[0,0])
        for r in range(1,m-1):
            for i in range(1,min(r,m-r-1)+1):
                for row in stable(r,i):
                    c,b=row[:2]
                    x=expect[i,c,b]
                    x[0]+=not literal_inactive(m,r,i,row)
                    x[1]+=i<r and literal_a(m,r,i,row)
                    comparisons+=1
        # Test literal per-r interval aggregation on all pairs observed.
        totals=[0,0]
        for (i,c,b),v in expect.items():
            got=pair_totals(m,i,c,b)
            assert list(got)==v,(m,i,c,b,got,v)
            totals[0]+=got[0];totals[1]+=got[1]
            pair_checks+=1
        # Independent actual chamber parity for m<=10.
        if m<=10:
            d=(isqrt(2<<(2*(m-1)))+isqrt(2<<(2*m)))%2
            assert (d+sum(totals)-direct(m))%2==0,(m,d,totals,direct(m))
            point_checks+=1
    first_checks=0
    # common-CF equality with independent per-i CF telescope and every candidate.
    for n in list(range(1,151))+[274,322,501,777,1000,1500,2000]:
        got,rows=common_first(n,True)
        old,ref=narrow(n,(n-1)//3,True)
        assert got==old and rows==sorted(ref),(n,got,old,rows,ref)
        first_checks+=1
    print('PASS:',comparisons,'literal norm activation pairs;',pair_checks,'full determinant pair totals;',point_checks,'literal chamber parities;',first_checks,'common-CF first bands')

# Full broad deficit solver. Uses the smaller of two independent layer algorithms.
def approx_candidates(i,C,L):
    """All reduced positive odd b/c <= sqrt(2)*2**i with c<=C,
    and c*(c*sqrt(2)*2**i-b)<L. O(L log L * log C) CF combinations.
    """
    if C<1:return set()
    seq=convergents(i)
    pp,qp=1,0
    pn,qn=next(seq)
    out=set()
    D=2<<(2*i)
    while qn<=C:
        pnext,qnext=next(seq)
        top=min(C,qnext-1)
        if top>=qn:
            A=(qnext-qp)//qn
            def visit(j,left,right):
                lo=max(left,-((j*qp-qn)//qn)) # ceil((qn-j*qp)/qn)
                hi=min(right,(top-j*qp)//qn)
                for a in range(lo,hi+1):
                    p=a*pn+j*pp;q=a*qn+j*qp
                    if p<=0 or p%2==0 or q%2==0 or gcd(a,j)!=1:continue
                    if p*p<D*q*q and D*q**4<(q*p+L)**2:out.add((q,p))
            visit(0,1,1)
            visit(1,0,min(A-1,2*L))
            visit(1,max(0,A-2*L),A-1)
            for j in range(-L+1,L+1):
                if j==0 or j==1:continue
                v=j-1 if j>=2 else -j
                upper=min(top,(L*qn-1)//v)
                # q>=qn and q<=upper; no scan of the huge partial quotient.
                visit(j,-((j*qp-qn)//qn),(upper-j*qp)//qn)
        pp,qp,pn,qn=pn,qn,pnext,qnext
    return out


def deficit_pair(m,r,i,c,b):
    H=1<<r;S=c<<(m-r-i);z=c<<i
    return (count_interval(H,z,b,c)-count_interval(H//2,z,b,c)
           -b_count(H,S,z,b,c)+b_count(H//2,S//2,z,b,c))


def broad_cf(m,r,i):
    d=2*r+i-m
    assert d>=0 and m-r-i>=1 and r>=i>=1
    K=1<<d;C=cap(r-i)
    pairs=approx_candidates(i,C,2*K)
    # The small-Y exceptional domain can contain any b, but its total size is O(K).
    C0=min(C,isqrt((4*K-1)>>i))
    for c in range(1,C0+1,2):
        z=c<<i
        pairs.update((c,b) for b in range(1,isqrt(2*z*z)+1,2) if gcd(b,c)==1)
    return sum(deficit_pair(m,r,i,c,b) for c,b in pairs)


def odd_ap(lo,hi,v,c):
    if lo>hi:return 0
    if v%2==0:v+=c
    return (hi-v)//(2*c)-(lo-1-v)//(2*c)


def product_layer(m,r,i,mode='deficit'):
    """All stable/B-hit/deficit counts by the product |a|*c, O(2^t*t)."""
    assert r>=i>=1 and m-r-i>=1
    H=1<<r;K=1<<(r-i+1)
    tot=act=comp=0
    for c in range(1,cap(r-i)+1,2):
        z=c<<i;k0=1<<(m-r-i);S=c*k0;X=isqrt(2*z*z)
        for aa in range(1,(K-1)//c+1,2):
            if gcd(aa,c)!=1:continue
            v0=H*pow(aa,-1,c)%c if c>1 else 0
            for a,v in ((aa,v0),(-aa,(-v0)%c)):
                lo,hi=1,X
                k=(H-1)//aa
                if a>0:hi=min(hi,k-2*z)
                else:lo=max(lo,2*z-k)
                cnt=odd_ap(lo,hi,v,c)
                tot+=cnt
                if cnt and mode=='all' and i<r:
                    al,ah=lo,hi
                    Dplus,Dminus=c+k0*a,c-k0*a
                    if Dplus>0:
                        ah=min(ah,(k0*H-isqrt(2*(z*Dplus)**2)-1)//Dplus)
                    if Dminus>0:
                        al=max(al,(isqrt(2*(z*Dminus)**2)-k0*H)//Dminus+1)
                    comp+=odd_ap(al,ah,v,c)
                if not cnt or S-a<=0 or S+a<=0:continue
                U,V=S-a,S+a
                hi=min(hi,(isqrt(2*(z*U)**2)-H)//U)
                lo=max(lo,-((isqrt(2*(z*V)**2)-H)//V))
                act+=odd_ap(lo,hi,v,c)
    if mode=='deficit':return tot-act
    if mode=='hit':return act
    if mode=='stable':return tot
    if mode=='all':return tot,act,comp
    return tot,act


def shared_deficits(m,M):
    """Full exact shared original-deficit aggregate, exponential part 2^(m/4)."""
    assert 0<=M<=(m-1)//2
    total=narrow(m,M)
    for r in range(1,M+1):
        for i in range(max(1,m-2*r),r+1):
            d=2*r+i-m;t=r-i
            total+=broad_cf(m,r,i) if d<=t else product_layer(m,r,i)
    return total


def broad_check():
    cftests=layer_tests=shared_tests=0
    # Compare general CF enumeration against all small coprime rationals, independently.
    for i in range(1,9):
        D=2<<(2*i)
        for C in [1,3,7,15,31,63]:
            for L in [1,2,3,4,8,13]:
                want={(c,b) for c in range(1,C+1,2)
                      for b in range(1,isqrt(D*c*c)+1,2)
                      if gcd(b,c)==1 and D*c**4<(c*b+L)**2}
                got=approx_candidates(i,C,L)
                assert want==got,(i,C,L,want-got,got-want)
                cftests+=1
    # Compare both broad algorithms and direct signed norm activation, plus whole shared sums.
    for m in range(3,19):
        M=(m-1)//2
        partial=0
        for r in range(1,M+1):
            for i in range(1,r+1):
                rows=list(stable(r,i))
                want=sum(literal_inactive(m,r,i,row) for row in rows)
                got=product_layer(m,r,i)
                assert got==want,(m,r,i,got,want)
                if m<=2*r+i:
                    other=broad_cf(m,r,i)
                    assert other==want,(m,r,i,other,want)
                partial+=want;layer_tests+=1
            assert shared_deficits(m,r)==partial,(m,r,partial)
            shared_tests+=1
    # Test layers much too large for literal b enumeration, against the independent product method.
    for m in [30,40,50,64,80]:
        M=(m-1)//2
        for d in [0,1,2,3,4]:
            # r near m/3 gives small t or near cutoff gives larger t; choose manageable t.
            for r in [min(M,(m+d)//3),min(M,(m+d)//3+2),min(M,(m+d)//3+4)]:
                i=m-2*r+d
                if not(1<=i<=r and m-r-i>=1):continue
                assert broad_cf(m,r,i)==product_layer(m,r,i),(m,r,i)
                layer_tests+=1
    print('PASS:',cftests,'general CF rational sets;',layer_tests,'independent full layer counts;',shared_tests,'whole shared-block aggregates')


def nominal_boundary(m,r,i,c,b):
    s=m-2*r-i
    assert s>=0
    z=c<<i;K=c<<s
    return b*b<2*z*z and 2*(z*K)**2<(b*K+1)**2


def narrow_boundary(m,M):
    """All deficits in s>=0, using exact s=0 nominal theorem."""
    ans=0
    for i in range(1,min(M,m//3)+1):
        top=min(M,(m-i)//2)
        for c,b in approx_candidates(i,cap(top-i),1):
            if not nominal_boundary(m,top,i,c,b):continue
            lo,hi=i,top
            while lo<hi:
                mid=(lo+hi)//2
                if nominal_boundary(m,mid,i,c,b):hi=mid
                else:lo=mid+1
            z=c<<i
            ans+=count_interval(1<<top,z,b,c)-count_interval(1<<(lo-1),z,b,c)
    return ans


def pell_parity(m):
    """Independent A27 nonsquare continued-fraction half-period parity."""
    N=2<<(2*m);a0=isqrt(N);p,q,a=0,1,a0
    count=0
    while True:
        p=a*q-p;q=(N-p*p)//q;a=(a0+p)//q
        count+=q%2==0
        if q==1:break
    assert count%2==1
    return ((count-1)//2)%2


def window(m):
    M=(m-1)//2
    ans=isqrt(2<<(2*(m-1)))+isqrt(2<<(2*(m+7)))
    for n in range(m,m+8):
        ans+=shared_deficits(n,M)
        for r in range(M+1,n-1):
            for i in range(1,min(r,n-r-1)+1):
                _,B,A=product_layer(n,r,i,'all')
                ans+=B+A
    return ans%2


def boundary_and_window_check():
    zero_checks=0;aggregates=0;normchecks=0
    for r in range(1,11):
        for i in range(1,r+1):
            m=2*r+i
            for row in stable(r,i):
                c,b=row[:2]
                assert literal_inactive(m,r,i,row)==nominal_boundary(m,r,i,c,b),(m,r,i,row)
                zero_checks+=1
    for m in range(3,25):
        M=(m-1)//2
        want=narrow(m,M)
        for r in range(1,M+1):
            i=m-2*r
            if 1<=i<=r:want+=product_layer(m,r,i)
        assert narrow_boundary(m,M)==want,(m,M,want)
        aggregates+=1
    for m in range(3,14):
        for r in range(1,m-1):
            for i in range(1,min(r,m-r-1)+1):
                rows=list(stable(r,i))
                want=(len(rows),sum(not literal_inactive(m,r,i,row) for row in rows),sum(i<r and literal_a(m,r,i,row) for row in rows))
                assert product_layer(m,r,i,'all')==want,(m,r,i,want)
                normchecks+=1
    for m in range(3,10):
        got=window(m);want=sum(pell_parity(n) for n in range(m,m+8))%2
        assert got==want,(m,got,want)
    print('PASS:',zero_checks,'literal s=0 activations;',aggregates,'inclusive narrow aggregates;',normchecks,'full B/A layer counts; 7 exact full windows versus independent Pell half-periods')

if __name__=='__main__':
    check()
    broad_check()
    boundary_and_window_check()
