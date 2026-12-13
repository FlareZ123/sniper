"""Exact rational marked-gap determinant tests for both-axis slender UD codes.

Each language is given by finite words and disjoint rays (u,v,w): u v^* w.
The diagnostic uses explicit complete prefix languages, and their substitution
through the finite complete non-prefix/non-suffix UD macro code
{aa,ab,aab,abb,bb}.  A ray's internal gaps grow with its turn number only
when its cycle is a power of a.  No numerical approximations are used.
"""
from fractions import Fraction as Q
from collections import defaultdict
import random


def ends(w):
    return len(w)-len(w.lstrip('a')), len(w)-len(w.rstrip('a'))


def agaps(w):
    return [len(x) for x in w.split('b')[1:-1]]


def weight(w,p,z=Q(1)):
    return p**w.count('a')*((1-p)*z)**w.count('b')


def det(A):
    A=[list(row) for row in A]
    n=len(A)
    ans=Q(1)
    for i in range(n):
        k=next((k for k in range(i,n) if A[k][i]),None)
        if k is None: return Q(0)
        if k!=i: A[i],A[k]=A[k],A[i]; ans=-ans
        c=A[i][i]; ans*=c
        for k in range(i+1,n):
            if A[k][i]:
                d=A[k][i]/c
                for l in range(i+1,n): A[k][l]-=d*A[i][l]
                A[k][i]=0
    return ans


def unroll(rays,M):
    ans=[]
    for u,v,w in rays:
        assert v and M%len(v)==0
        r=M//len(v)
        ans.extend((u+v*k,v*r,w) for k in range(r))
    return ans


def setup(finite,rays,p,z,lam,M):
    """Return endpoint matrix F, normalized band matrices A, A_L, A_R,
    and exact coefficient C. H is a sufficiently large multiple of M.
    A entries include z^B, A_L z^h, A_R z^(B-h), respectively.
    """
    pure=[w for w in finite if set(w)=={'a'}]
    assert len(pure)==1
    m=len(pure[0]); d=1-p**m; q=1-p
    assert M%m==0 and len(lam)==M
    F=defaultdict(Q); F1=defaultdict(Q)
    A=defaultdict(Q); AL=defaultdict(Q); AR=defaultdict(Q)
    # Enough turns to stabilize exterior run lengths for mixed v.
    # Move the first two turns into the finite part to make this literal.
    finite=list(finite)
    rr=[]
    for u,v,w in rays:
        finite += [u+w,u+v+w]
        rr.append((u+v*2,v,w))
    for w in finite:
        if 'b' not in w: continue
        k=ends(w); F[k]+=weight(w,p,z); F1[k]+=weight(w,p)
    # No pure-a rays; pure-a cycles must have a b on each side.
    for u,v,w in rr:
        base=u+w
        k=ends(base)
        assert ends(u+v+w)==k
        F[k]+=weight(base,p,z)/(1-weight(v,p,z))
        F1[k]+=weight(base,p)/(1-weight(v,p))
        if set(v)=={'a'}:
            assert 'b' in u and 'b' in w
            assert len(v)==M
            g=ends(u)[1]+ends(w)[0]
            r=g%M; h=u.count('b'); b=base.count('b')
            coeff=lam[r]*p**(base.count('a')-g+r)*q**b
            A[k]+=coeff*z**b; AL[k]+=coeff*z**h; AR[k]+=coeff*z**(b-h)
    assert sum(F1.values())==d
    I=sorted(set(i for i,j in F)); J=sorted(set(j for i,j in F))
    phase=[sum(lam[r]*p**r for r in range(M) if r%m==k) for k in range(m)]
    C={(j,i):p**(-i-j)*phase[(i+j)%m] for j in J for i in I}
    return m,d,F,F1,A,AL,AR,I,J,C,q*sum(phase)


def matmul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def test(finite,rays,p,z,lam,M,H):
    m,d,F,F1,A,AL,AR,I,J,C,rate=setup(finite,rays,p,z,lam,M)
    pi={j:sum(F1[i,j] for i in I)/d for j in J}
    E=Q(0)
    # E=B count per b-containing word, by a literal derivative of the ray sum.
    for w in finite: E+=weight(w,p)*w.count('b')
    for u,v,w in rays:
        base=u+w; x=weight(v,p)
        E+=weight(base,p)*(Q(base.count('b'),1)/(1-x)+v.count('b')*x/(1-x)**2)
    E/=d
    def matrices(x):
        X={(i,j):F[i,j]-x*A[i,j] for i in I for j in J}
        T=[[sum((1/d-x*C[j,i])*X[i,k] for i in I) for k in J] for j in J]
        # R = last mark in a word; L = first mark in next marked word.
        R=[sum(pi[j]*(x*AR[i,k]/d+x*C[j,i]*(F[i,k]-x*A[i,k]))
               for j in J for i in I) for k in J]
        L=[sum(x*C[j,i]*F1[i,k]+(1/d-x*C[j,i])*x*AL[i,k]
               for i in I for k in J) for j in J]
        P=sum(pi[j]*x*x*C[j,i]*AL[i,k] for j in J for i in I for k in J)
        D=[[Q(j==k)-T[j][k] for k in range(len(J))] for j in range(len(J))]
        return D,R,L,P
    x=p**H; s=x*rate
    D,R,L,P=matrices(x)
    D0=det(D)
    # det([[D,L],[R,0]])=-R adj(D) L.
    E0=det([row+[v] for row,v in zip(D,L)]+[R+[Q(0)]])
    assert (1-z+s*z)*(P*D0-E0)==s*s*E*z*D0
    assert rate
    xs=(1-1/z)/rate
    D,_,_,_=matrices(xs)
    assert det(D)==0
    return len(I),len(J)


def prefix_complement(spines):
    """Finite union of pairwise prefix-incomparable spine roots followed by
    simple cycles; complement branches close immediately. Returns a complete
    slender prefix code over alphabet 'abcde'.
    """
    alpha='abcde'
    # root words first letter distinct. Every infinite spine has period cycle.
    finite=[]; rays=[]
    for c in alpha:
        if c not in spines: finite.append(c); continue
        cycle=spines[c]
        for k,a in enumerate(cycle):
            for b in alpha:
                if b!=a: rays.append((c,cycle,cycle[:k]+b))
    return finite,rays


def subst(finite,rays,mapping):
    def f(w):return ''.join(mapping[c] for c in w)
    return [f(w) for w in finite],[(f(u),f(v),f(w)) for u,v,w in rays]


def fixtures():
    # Two axes are finite singleton codewords over the macro alphabet. The
    # other three branches are refined. The finite macro language is UD
    # and complete for every Bernoulli bias: weights aa,ab,aab,abb,bb sum 1.
    M={'a':'aa','b':'bb','c':'ab','d':'aab','e':'abb'}
    cases=[{'c':'a','d':'b','e':'c'}, {'c':'ad','d':'bc','e':'de'},
           {'c':'aa','d':'bb','e':'ce'}, {'c':'ad','d':'cb','e':'abc'}]
    for spines in cases:
        finite,rays=prefix_complement(spines)
        yield subst(finite,rays,M)
    # Genuine literal binary prefix cases with both pure markers and growing
    # internal a and b runs. Every spine root lies off the two pure paths.
    # Complete first-level marker leaves aa,bb and two branches ab,ba.
    for v,w in [('a','b'),('ab','ba'),('aab','bb')]:
        finite=['aa','bb']; rays=[]
        for root,cycle in [('ab',v),('ba',w)]:
            for k,c in enumerate(cycle):
                rays.append((root,cycle,cycle[:k]+('a' if c=='b' else 'b')))
        yield finite,rays


def general_gap_test(finite,rays,p,delta):
    """Independent exact arbitrary-gap-law test. delta is a finite signed
    reallocation with sum zero; h(g)=q p^g+delta[g] remains positive.
    Ray sums are closed forms, not finite approximations.
    """
    from math import prod
    q=1-p
    assert sum(delta.values())==0
    assert all(q*p**g+x>0 for g,x in delta.items())
    m=len(next(w for w in finite if set(w)=={'a'}))
    def h(g):return q*p**g+delta.get(g,Q(0))
    def tail(g,l):
        return q*p**g/(1-p**l)+sum(x for k,x in delta.items() if k>=g and (k-g)%l==0)
    def d(w):return prod((h(g) for g in agaps(w)),start=Q(1))
    W=defaultdict(Q)
    for w in finite:
        if 'b' in w:W[ends(w)]+=d(w)
    for u,v,w in rays:
        for k in (0,1):W[ends(u+v*k+w)]+=d(u+v*k+w)
        u=u+v*2; base=u+w; ij=ends(base)
        assert ends(u+v+w)==ij
        if set(v)=={'a'}:
            assert 'b' in u and 'b' in w
            g=ends(u)[1]+ends(w)[0]
            W[ij]+=d(base)/h(g)*tail(g,len(v))
        else:
            d0=d(base); d1=d(u+v+w); d2=d(u+v*2+w)
            ratio=d1/d0
            assert d2==d1*ratio and ratio<1
            W[ij]+=d0/(1-ratio)
    I=sorted(set(i for i,j in W)); J=sorted(set(j for i,j in W))
    T=[[sum(tail(j+i,m)*W[i,k] for i in I) for k in J] for j in J]
    assert det([[Q(i==j)-T[i][j] for j in range(len(J))] for i in range(len(J))])==0
    # Pure-a tail coefficient P_g is invariant under shifts of m.
    # Use the original ray periods (or their common unrolling).
    pure=[(u,v,w) for u,v,w in rays if set(v)=={'a'}]
    if pure:
        from math import lcm
        period=lcm(m,*[len(v) for _,v,_ in pure]); G=3*period+max(len(u)+len(w) for u,v,w in pure)
        def coeff(g):
            val=Q(0)
            for u,v,w in pure:
                base=u+w; g0=ends(u)[1]+ends(w)[0]
                if g>=g0 and (g-g0)%len(v)==0:
                    val+=p**(base.count('a')-g0)*q**(base.count('b')-1)
            return val
        for g in range(G,G+period):assert coeff(g)==coeff(g+m)
    return len(I),len(J)


def main():
    from math import lcm
    rng=random.Random(3504203)
    n=0; arbitrary=0
    for fixture,(finite,rays0) in enumerate(fixtures()):
        m=len(next(w for w in finite if set(w)=={'a'}))
        M=lcm(m,*[len(v) for _,v,_ in rays0])
        # M need not be multiple 6 for real tests. Avoid enormous lcm in
        # the diagnostic; the theorem uses 6 times the common period.
        rays=unroll(rays0,M)
        H=3*M+2*max([len(w) for w in finite]+[len(u)+len(v)+len(w) for u,v,w in rays])
        H=(H+M-1)//M*M
        for _ in range(4):
            p=rng.choice([Q(1,3),Q(2,3),Q(2,5),Q(3,5)])
            z=rng.choice([Q(1,2),Q(2,3),Q(3,4)])
            lam=[Q(rng.randrange(1,5),5) for _ in range(M)]
            dims=test(finite,rays,p,z,lam,M,H)
            n+=1
            g1,g2=rng.sample(range(0,12),2)
            eps=min((1-p)*p**g1,(1-p)*p**g2)/3
            general_gap_test(finite,rays0,p,{g1:eps,g2:-eps})
            arbitrary+=1
        print('fixture',fixture,'period',M,'rays',len(rays),'endpoints',dims,'PASS',flush=True)
    print('Exact rational full marked-distance and specialized determinant tests:',n,'PASS')
    print('Independent arbitrary-gap transfers and pure-axis period tests:',arbitrary,'PASS')

if __name__=='__main__':main()
