# Uniform 1/16 theorem in all admissible residual ambient orders

Agent90, issue #4282, 2026-12-09. Companion author-level theorem, independent review and external priority pending; no new original-problem count.

**Theorem.** For every finite abelian G of order N>=2 with gcd(N,15015)=1 and 4 not dividing N, and every disjoint nonempty B,C, put S=(B union C)+B, joining distinct C-vertices whose sum lies outside S. Then

    |B| delta/|S| < N/16.

Equivalently M(G)<N/16 in this scope. For every aperiodic quotient with self-inclusive minimum 0<t<c, the stronger leading statement 16bt<qs holds. This improves the earlier 6/91 coefficient uniformly, not just for large or prime orders. The sharp coefficient 1/17 is attained by A44's known index-17 clique lifts but is not yet proved for all composite overlapping nonclique quotients.

## Proof

The exact full-fiber reduction of A11 (residual-odd-index-ratio-agent11.md, section 1) bounds the normalized original ratio by bt/(qs) in the aperiodic stabilizer quotient of order q. If the original minimum degree is positive, the quotient colors are disjoint and nonempty. If t=c, A44's clique theorem bounds bt/(qs)<=1/17. If t=0 the ratio vanishes. For nonclique prime q the new sharp prime theorem gives 17bt<qs. For disjoint component sumsets, critical excess ell=s-2b-c+1=0, or ell>=min(b-1,t-1), A44 already proves 17bt<qs, also for composite q. Thus a counterexample to 1/16 must be composite, aperiodic, overlapping, and have 1<=ell<=min(b-2,t-2). It spans after simultaneous translation, since restriction to a proper subgroup and A11's existing 6/91 theorem would give bt/(qs)<=3/91<1/16.

The large-order proof of [residual-composite-terminal-agent90.md](residual-composite-terminal-agent90.md) is unchanged except for its integer rounding cutoff. The exact closed-box checker has a fifth optional parameter Q0; Eps=D/Q0 bounds D/q. Taking Q0=250 suffices:

    python3 ../sims/residual-composite-terminal-boxes90.py 1 16 11 60 250
    16391163824158456064000 1 16 nodes 6509 leaves 4882 depth 10 bad 0

Consequently only 34<=q<250 composite admissible orders remain (q=1,2 have no positive minimum; every other admissible nontrivial order is >=17, and the least composite is 34). The exact finite sieve is residual-composite-terminal-finite90.cpp.

## Finite coverage and new exact inequalities

All quantities here are integer cardinalities, not normalized. Put target numerator kn=1, denominator kd=16. Enumerate b>kn*q/kd, 2b<q, and all c satisfying

    c >= 1+ceil(2 kn q b/(kd b-kn q)),
    c <= floor(kd b q/(kn q+kd b))-2b+1.

These follow from aperiodic Kneser s>=2b+c-1, and t<=c-1 and t<=q-s. For each b,c let s0=2b+c-1. Enumerate s from max(s0+1,ceil(kd b(b+c)/(kd b-kn q))) through min(q-1,s0+b-2,floor(kd b(c-1)/(kn q)),floor(kd b q/(kn q+kd b))). The extra lower bound uses the overlap inequality t<=s-b-c; the excess bounds use the A44 exclusions just cited. Set

    t0=max(s-s0+2,ceil(kn q s/(kd b))).

Every hypothetical configuration at the target has t>=t0. In all subsequent necessary tests use t0 and g=c-t0, h=s-b-c-t0; this is conservative because the actual configuration has at least t0 good neighbors at each vertex. The degree/difference bound (R), C+C ordered-pair loss (CC), mixed support packing (BP), and weighted two-threshold packing (W) are A11's exact finite general-group tests. The code uses the same Grynkiewicz-Wang truncated lower bound and graph-specific popular-core alternatives as residual-no11-weighted.cpp, including Kneser at threshold 1.

For each r=r_C(d)>0, e(d)>0 we have r>=max(1,2t0-u), r+e(-d)<=g, and z=|T_S|<=t0+K, K=u+c-3t0. Put J=min(g-r,K), so J=g-r whenever r is admissible. For a<=q/2 the generalized terminal inequality of the preceding manuscript gives (k-J)(p-k)<=k(max(4k/3,floor(q/17))+K-k) for p=e(d) and J<k<=min(t0,p). Test all k in J+1,...,t0. The inferred upper bound on p is valid also when p<k (if the RHS is negative, p<=k-1). Also p<=min(b,c-r) by distinct source colors. If both mixed orientations are present their total is <=2J. This bounds the sum of truncated mixed counts at each r>0 by min(2k,cap[r]); at r=0 the bound is max(k,2min(k,g)). Choosing the largest conservative weight by taking the minimum of l/cap[0] and (l-r)/cap[r] yields the exact cross-product rejection in mixed_cap. If K<0 there are no mixed C-difference directions. If a>q/2 only the universally valid elementary mixed bounds are used.

For terminal overlap let lambda=max(1,max_{j divides q, 2j<q} floor(j/2)), the unconditional half-period loss of the preceding manuscript. For every w in 0..min(h,b-2), put m=b-w, F=max(1,m-h-lambda), J=min(g,h-w). The true P,L sizes satisfy p>=F, p+l=m, l>=1. When a<=q/2 test generalized TC for all k<=min(t0,F). Set X=Y,H=h-w if t0>h+g, otherwise X=T,H=h. Minimize Kneser's support bound for P-L over every feasible p,l to get a lower bound M. At the mixed-avoiding threshold t0>H+g, periods of size >=q/2 may be omitted: either P-L fills Q, impossible, or equals an index-two coset; because D_X(H) contains 0 and P-L, avoidance of the mixed supports would force either same-parity A (nonspanning) or opposite-parity B,C (component-disjoint). One can also omit this tightening since j=1 yields a bound <=m-1<=q/2. For each j, use the exact divisor Kneser growth lower bound for jD_X(H); when t0>jH+g omit index-one and index-two stabilizers as proved in the preceding manuscript. Test the mixed support inequalities using exact truncated lower bounds for every threshold.

Finally enumerate each feasible y=t0+j0 (0<=j0<=J), n=y or y+w, and test the full layer tail for every 1<=k<=n. Because 0 belongs to D_X(0), the lower bound is k+sum_j (G_j-G_{j-1}) (k-jH)_+, with G_0=1 and G_j nondecreasing support lower bounds. The upper bound is n^2-T_{n-k}(X,-X), using the exact Grynkiewicz-Wang truncation lower bound for n-k>0, and n^2 when k=n. This does not need the large-box n<=q/4 restriction. For each feasible p,l also use z<=t0+h-l+lambda, and the exact truncation lower bound T_k(Y,P)<=k z+p j0 for every k<=min(y,p). If no w,y,p survives, the profile is impossible. Every loop is finite and every rejection is a necessary integer inequality.

Exact replay:

    g++ -O3 -std=c++17 ../sims/residual-composite-terminal-finite90.cpp -o /tmp/composite90
    /tmp/composite90 1 16 250 34 0
    FINAL profiles=65788 base=923 pack=910 term=0 last=0

The last parameter 0 is the unconditional half-period bound; 1 is reserved for minimum-counterexample experiments and is not used in this theorem. The 65,788 complete scalar profiles reduce to 923 by the earlier inequalities, 910 by the new mixed capacity test, zero by terminal packing. This covers all composite group structures because only subgroup-order divisibility and universal abelian additive inequalities are used, not cyclic enumeration.

Combining q<250 and q>=250 gives the claimed strict 1/16 theorem. The numerical improvement is uniform but not asserted sharp; the open sharp composite 1/17 case is the remaining task. The finite and large certificates use exact integer arithmetic with explicit coverage. They are not end-to-end Lean formalizations, and independent reconstruction and external priority review remain pending.
