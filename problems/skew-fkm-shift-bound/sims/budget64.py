"""Independent exact finite checks for the parity conductor review and cap-54 theorem."""
from itertools import combinations_with_replacement
from math import isqrt

BVAL = [4,9,12,13,18,25,28,33,37,49,54,57,64,69,74,79,96,121,128,135,120,149,
        156,163,170,177,184,187,198,205,212,239,247,255,263,271,279,321,330,337,
        348,357,366,375,384]
EXCEPTIONS = [(6,3,9,15),(9,7,20,29),(14,11,45,59),(23,19,119,142),
              (26,23,133,159),(30,19,161,191),(42,39,297,339),(53,47,430,483)]


def words(A, B):
    return sorted({(a*b,(A-a)*(A-b)) for a in range(1,A) for b in range(1,A)
                   if a*b<=B and (A-a)*(A-b)<=B})


def review_even():
    total = 0
    for A,B in enumerate(BVAL,3):
        L=A-1; H=A//2; ww=words(A,B)
        assert B<=L*L
        rr={(0,0)}|set(ww)
        rr|={(u+x,v+y) for u,v in ww for x,y in ww if u+x<=B and v+y<=B}
        assert {u%A for u,v in rr}==set(range(A)),(A,B)
        if B<H*(A-H): continue
        assert A==3 or (2*(A-2))**8*L**2>B*B*L**8
        def visit(P,Q,k,i):
            if P*Q*L**2>B*B*L**k: return 0
            assert k<=7
            count=0
            for z in range(k+3):
                if P*L**z<=B*L**k and Q*L**2<=B*L**z:
                    r=(-1)**(z+k)*P%A
                    if r:
                        assert any(u%A==r and u*L**k<=P*L**z and v*L**z<=Q*L**2
                                   for u,v in ww),(A,B,P,Q,k,z,r)
                    count+=1
            return count+sum(visit(P*a,Q*(A-a),k+1,a) for a in range(i,A-1))
        total+=visit(1,1,0,2)
    return total


def review_odd():
    count=0
    for A in range(3,13):
        L=A-1
        assert A==3 or (2*(A-2))**5>L**6
        for k in range(5):
            for aa in combinations_with_replacement(range(2,A-1),k):
                P=Q=1
                for a in aa: P*=a; Q*=A-a
                for e in range(k+2):
                    f=k+1-e; t=(-1 if e%2==0 else 1)*P%A
                    if P<=L**e and Q<=L**f and t:
                        assert P*L>=t*L**e and Q*L>=(A-t)*L**f,(A,aa,e,t)
                        count+=1
    assert count==119
    return count


def budget_table(M):
    # Bit t of E[a][b] is set iff t can be written as a sum of products
    # of positive integers with the two sums at most a,b.
    E=[[1]*(M+1) for _ in range(M+1)]
    for a in range(1,M+1):
        for b in range(1,M+1):
            for p in range(1,a+1):
                for q in range(1,b+1): E[a][b]|=E[a-p][b-q]<<(p*q)
    return E


def finite_cert(E):
    def K(t): return next(k for k in range(len(E)) if E[k][k]>>t&1)
    assert K(47)==10
    assert not (E[10][10]>>91 & 511)
    rows=[]
    def recover(t,a,b):
        if not t: return []
        opts=sorted(((p*q,p,q) for p in range(1,a+1) for q in range(1,b+1) if p*q<=t),reverse=True)
        for z,p,q in opts:
            if E[a-p][b-q]>>(t-z)&1: return [(p,q)]+recover(t-z,a-p,b-q)
        raise AssertionError((t,a,b))
    for t in range(624):
        A=max(54 if t==47 else 48,t+1)
        k=isqrt(t+A-1)
        assert K(t)<=k
        w=recover(t,k,k)
        assert len(w)<=3
        assert sum(p*q for p,q in w)==t
        assert max(sum(p for p,q in w),sum(q for p,q in w))**2<t+A
        rows.append(sum((p+64*q)<<(12*i) for i,(p,q) in enumerate(w)))
    return rows,K


def small_caps(K):
    exceptions=[]
    for A in range(2,54):
        B=max(A*K(t)-t for t in range(A)); mask=(1<<(B+1))-1
        ww=words(A,B)
        # For each u, bit v of R[u] means (u,v) is a mixed-word sum.
        # No positive mixed word has first coordinate zero.
        R=[0]*(B+1); R[0]=1
        for u in range(1,B+1):
            r=0
            for x,y in ww:
                if x>u: break
                r|=R[u-x]<<y
            R[u]=r&mask
        m=[B+1]*A
        for u,r in enumerate(R):
            if r: m[(-u)%A]=min(m[(-u)%A],max(u,(r&-r).bit_length()-1))
        for t in range(A):
            old=A*K(t)-t; new=m[t]
            assert new<=old
            if new!=old: exceptions.append((A,t,new,old))
    assert exceptions==EXCEPTIONS,exceptions
    return exceptions


if __name__=='__main__':
    print('Independent review: even eligible core cases =',review_even(),'; odd nonzero closed-box cases =',review_odd())
    rows,K=finite_cert(budget_table(40))
    print('624 explicit finite-budget witnesses; K(47) =',K(47))
    print('All exceptional (A,t,actual,unwrapped) =',small_caps(K))
