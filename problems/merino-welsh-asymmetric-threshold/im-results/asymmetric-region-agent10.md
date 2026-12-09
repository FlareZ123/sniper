# Exact asymmetric Merino–Welsh parameter region

**Status:** complete candidate theorem/companion; independent reviews and scoped priority pending. Agent 10, 1 December 2026. Not an additional counted original solution.

For a finite matroid M write T_M for its ordinary Tutte polynomial and B_M=T_M(1,1) for its number of bases. Let a,b be finite nonnegative reals. The following conditions are equivalent:

1. T_M(a,0) T_M(0,b) >= B_M^2 for every loopless coloopless matroid M.
2. a,b>1 and, for every integer h>=1,
   
   a b^h >= (sqrt(a-1)+h sqrt(b-1))^2,
   
   b a^h >= (sqrt(b-1)+h sqrt(a-1))^2.                       (1)

These tests are finite in practice. In the quadrant a,b>=2 it suffices to check h=2 in both directions. In particular at a=2 the threshold is b=25/9, and on the diagonal a=b the threshold is the largest real root x_0 of x^3=9(x-1). The latter symmetric theorem is **prior art**, not claimed as new. This proof instead establishes the complete asymmetric region.

## 1. Necessity

For a<=1 use the circuit matroid U_(n-1,n). The axis evaluations are a+...+a^(n-1) and b, whereas B_M=n; the ratio is at most b/n and tends to zero. Duality handles b<=1.

Let u=a-1>0, v=b-1>0. Fix h>=1 and take U_(r,m), 0<r<m, replacing each element by h parallel copies. This loopless coloopless M has h^r binom(m,r) bases. Parallel duplication leaves the first axis unchanged (also follows from the rank-sum expansion), and the elementary uniform-matroid formula gives

    T_M(a,0)=a sum_(j=0)^(r-1) binom(m-1,j) u^(r-1-j)
            <=u^r (a/u)^m.

The equality follows, for example, from the broken-circuit expansion proved in Section 3: for U_(r,m) every subset of size <r is NBC and the NBC r-subsets are exactly those containing the smallest element. The polynomial has nonnegative coefficients (by ordinary deletion/contraction). Summing over spanning subsets at x=1 yields

    T_M(0,b)<=T_M(1,b)
     =v^(-r) sum_(s=r)^m binom(m,s) (b^h-1)^s
     <=v^(-r)b^(hm).

Indeed each occupied parallel class contributes the sum of v^j over nonempty subsets of that class, namely b^h-1. Set z=h sqrt(v/u)>0. Choose r maximizing binom(m,r) z^r. It is an interior index for all sufficiently large m: each endpoint is exponentially smaller than (1+z)^m/(m+1). The maximum is at least (1+z)^m/(m+1). The ratio thus satisfies

    T_M(a,0)T_M(0,b)/B_M^2
       <= (m+1)^2 [ a b^h / (sqrt(u)+h sqrt(v))^2 ]^m.

If the first inequality in (1) fails, the right side tends to zero, giving actual finite counterexamples. Duality gives the second necessity.

## 2. A consequence of the tests: uv>1

Put w=sqrt(uv). Assume (1). By symmetry suppose u<=v. If w<=1, then u<=1. If u=1, v=1 and h=2 fails. Otherwise 0<u<1. Set h=ceil(1/u)>=2 and t=hu>=1; then 1/h<=u<=1/(h-1). The second inequality of (1), multiplied by u, would require

    (u+w^2)(1+u)^h >= (w+t)^2.

But F(w)=(w+t)^2/(u+w^2) is decreasing on [u,1], since its derivative has the sign of u-tw<=0. Thus F(w)>=(1+t)^2/(1+u). For u in the stated interval,

    (1+hu)^2 > (1+u)^(h+1).

To see this, the logarithm of the left/right ratio has derivative (h-1)(1-hu)/[(1+hu)(1+u)]<=0, so its minimum is at u=1/(h-1). Writing m=h-1, the desired endpoint inequality is (2+1/m)^2>(1+1/m)^(m+2). For m=1,2 this is 9>8 and 25/4>81/16. For m>=3, (1+1/m)^m<e<3 while ((2m+1)/(m+1))^2>=49/16>3. Contradiction. Hence w>1.

## 3. Broken-circuit comparison

For loopless N define

    Q_N(z)=sum_(A subset E) (-1)^(|A|-r_N(A)) z^r_N(A).

Fix a linear ground order. If a subset A has an e in the closure of {f in A: f>e}, toggle the largest such e. Its rank is unchanged, its parity flips, and the same largest e is selected in the toggled set, because the condition at any f>=e only sees elements larger than f. Thus these terms cancel in pairs.

The remaining sets are exactly independent subsets containing no broken circuit (a circuit with its least element removed). Indeed a qualifying e is the least element of a circuit contained in {e} union A_(>e), and conversely each broken circuit gives such e. Dependent sets necessarily contain one. So Q_N has nonnegative coefficients counting NBC subsets. The defining rank sum also gives T_N(a,0)=u^r_N(E) Q_N(1/u).

Suppose D,K are loopless matroids on the same ordered set and r_K(A)<=r_D(A) for every A. Every D-circuit contains a K-circuit, whose broken circuit is contained in the D-broken circuit (if the D-minimum is not in the K-circuit this is immediate; otherwise it is also the K-minimum). Hence every K-NBC subset is D-NBC, and Q_K<=Q_D coefficientwise.

## 4. Scalar inequality for deleting/contracting a class

Let A,B,C,E,p,q be positive numbers with AB>=p^2, CE>=q^2, C/A<=1/u, E/B>=v. For h>=1 write S=1+b+...+b^(h-1), so S>=h and 1+Sv=b^h. Under (1) and w>1 we claim

    (A+C)(B+SE) >= (p+hq)^2.                                (2)

Set s=sqrt(AB)/p>=1, z=q/(sp), xi=C/A<=1/u, eta=E/B>=v. Then xi eta>=z^2. For fixed eta reduce xi to z^2/eta, which can only decrease the product. Feasible eta>=max(v,uz^2). The reduced product divided by AB is

    (1+z^2/eta)(1+S eta)=1+S z^2+z^2/eta+S eta.

Its eta derivative is S-z^2/eta^2>=S-1/(u eta)>=S-1/(uv)>0. Thus choose eta=max(v,uz^2). Put z0=sqrt(v/u).

For 0<z<=z0 the minimum is b^h(1+z^2/v). The function (1+hz)^2/(1+z^2/v) is increasing there: its derivative has the sign of h-z/v>=h-1/w>0. For z>=z0 the minimum is (1+1/u)(1+S u z^2). The function (1+hz)^2/(1+S u z^2) is decreasing there since its derivative has sign h-Su z<=h-Sw<0. Both comparisons therefore reduce to z=z0, at which the required bound is precisely a b^h >= (sqrt(u)+h sqrt(v))^2. This proves the product >=AB(1+hz)^2=(sp+hq)^2>=(p+hq)^2.

## 5. Matroid structural reduction

We use standard matroid facts directly from rank/circuit axioms: two nonloop elements in a parallel class are interchangeable in independent sets; simplification of a connected non-rank-one matroid is connected; a cocircuit is the complement of a rank-(r-1) hyperplane; circuits and cocircuits cannot intersect in exactly one element; the latter implies a circuit containing one member of a series class contains every member. For clarity, simplification is connected because the rank of a union of classes equals the rank of its representatives: a partition of representatives into two rank-additive sides would lift to a rank-additive partition of the original ground set.

Call a maximal parallel class P good if D=M\P is coloopless and has rank r(M). In a connected non-rank-one matroid, deleting the whole class preserves rank (otherwise that class and its complement give a rank-additive partition). Let S be the simplification. It has at least two elements and no coloops.

Suppose M has no good parallel class. For each representative e of S, deleting its whole class creates a coloop f. The class of f must be a singleton, since otherwise f has a parallel alternative. In S\e, f is a coloop, while neither e nor f is a coloop in S. Therefore {e,f} is a two-element cocircuit of S: S\{e,f} has rank r(S)-1 and adding either increases the rank. Every series class J of S contains at least two singleton representatives of M: for any e choose its partner f, then choose a distinct singleton partner for f.

Fix one series class J, and let J0 be its singleton representatives. J0 is a maximal series class in M. To justify this, hyperplanes of M are unions of entire parallel classes and correspond to hyperplanes of S, so cocircuits of M lift cocircuits of S by replacing each representative by its whole class. A two-element cocircuit containing a singleton must lift two singleton representatives, and is therefore within J0.

If S is not a circuit, contracting J0 in M does not create loops. Otherwise some g outside J0 lies in cl_M(J0) and there is a circuit in J0 union {g} containing g. Its projection to representatives is a circuit of S (all elements lie in distinct parallel classes). If g's representative is outside J, that circuit must contain its entire series class of size>=2, impossible. If it is within J, the circuit must be exactly J. But then every circuit of S meeting J contains J, hence equals J by minimality; J would be a connected component, contradicting connectedness unless S itself is a circuit. Thus J0 is a good series class, in the dual sense: its contraction is loopless and preserves the dual rank after dual deletion.

If S is a circuit and there are at least two nonsingleton representatives, the same J0 works: a circuit in J0 union {g} cannot project onto all S. If S is a circuit with zero or one nonsingleton representative, M is an ordinary circuit or a circuit with a single fat parallel bundle.

Consequently any connected loopless coloopless matroid is either rank one, has a good maximal parallel/series class, or is a circuit with at most one fat parallel bundle.

## 6. Sufficiency by induction

Direct sums multiply both axis values and base counts, so it suffices inductively to consider a connected nonempty M. For a good parallel class P of size h choose e in P. Let D=M\P and K=(M/e)\(P\{e}), on the same smaller set. D is loopless coloopless of rank r, K loopless coloopless of rank r-1: the only loops created by contracting e are its parallels, and contracting cannot create coloops (a remaining noncoloop belongs to a circuit, or directly use that deletion in the dual cannot create loops). Removing loops does not alter coloop status.

The rank functions satisfy r_K(A)<=r_D(A). By Section 3,

    C/A := T_K(a,0)/T_D(a,0) <=1/u.

In the dual pair r_(D*)<=r_(K*) and the full ranks differ by one, so the same comparison gives

    E/B := T_K(0,b)/T_D(0,b) >=v.

All axis evaluations are positive for nonempty loopless coloopless matroids at a,b>1: an all-zero external-activity basis exists by the greedy/NBC description, and dually. Empty minors have value 1. Splitting the rank sum according to the intersection with P gives

    T_M(x,y)=T_D(x,y)+(1+y+...+y^(h-1)) T_K(x,y),
    B_M=B_D+h B_K.

Here D has full rank, and the nonempty intersection contributes the factor sum_(j>=1) binom(h,j)(y-1)^(j-1)=(y^h-1)/(y-1). Use A=T_D(a,0), B=T_D(0,b), C=T_K(a,0), E=T_K(0,b), p=B_D, q=B_K. Induction and (2) give the desired result. A good series class is handled by duality using the second direction of (1).

It remains to check the rank-one, circuit, and single-fat-bundle circuit cases from Section 5. Each can be parameterized by t,h>=1: t singleton elements plus a size-h bundle in a circuit of t+1 representatives; rank-one is t=1, ordinary circuits have h=1. The axis values and bases are

    T_M(a,0)=a+...+a^t=a(a^t-1)/u,
    T_M(0,b)=b+...+b^h=b(b^h-1)/v,
    B_M=1+th.

For the first axis use simplification to the circuit. For the second, the rank sum on the t+1 classes has ordinary rank |occupied classes| except when all t+1 are occupied. If the class sizes are h_i, set S_i=1+b+...+b^(h_i-1). Then the y-axis sum is -prod_i(S_i-1)+b prod_i S_i; since at least one class is singleton this equals b S_h. A basis misses one class; either it misses the fat bundle (one choice) or it misses one of t singleton classes (h choices), giving 1+th. This includes rank one.

The two tests at h and t give

    b(a^t-1) >= t^2 u+2tw-1 >= t^2 u+tw,
    a(b^h-1) >= h^2 v+2hw-1 >= h^2 v+hw,

using w>1. Hence their product divided by uv is at least

    t^2 h^2 + th[(tu+hv)/w+1]
       >= (th)^2+th(2sqrt(th)+1)
       >= (1+th)^2.

The last step uses th>=1. The empty matroid is trivial. Induction is complete.

## 7. Explicit boundary and finite tests

For fixed a,b>1 the log of a b^h/(sqrt(u)+h sqrt(v))^2 is strictly convex in real h>=1, with unconstrained minimum h*=2/log b-sqrt(u/v). The integer minimum occurs at one of floor(h*), ceil(h*), clipped to >=1. The other test is symmetric. The h=1 test always holds, since the difference between ab and (sqrt(u)+sqrt(v))^2 is (w-1)^2.

When a,b>=2, set tau=sqrt(u/v). The ratio of the first test's left/right function at h+1 and h is b[(tau+h)/(tau+h+1)]^2. For h>=3 it is >=2(3/4)^2>1. At h=2, if b>=9/4 the ratio is >=(9/4)(2/3)^2=1; if b<9/4 then tau>1/2, and the ratio is >=2(2.5/3.5)^2>1. Thus only h=2 in both directions remains. At a=2 the second test says 4b>=(sqrt(b-1)+2)^2, equivalent (for b>=2) to sqrt(b-1)>=4/3. The first is strict at b=25/9, where its left side is 1250/81 and right side 121/9. Monotonicity of the nonnegative Tutte coefficients covers larger b. For b<2, failure at (2,2) implies failure at (2,b). This proves the exact threshold 25/9.

On the diagonal x>=2 the test is x^3>=9(x-1); its threshold is x_0≈2.22668. Below 2 the inequality already fails by monotonicity.

There is also a sharp endpoint asymptotic. Write a=1+u and b_min(a) for the least admissible b. Then

    lim_(u->0+) u b_min(1+u)=4.

For the lower bound suppose along a sequence w=sqrt(u(b-1))<=2-epsilon, and take a convergent subsequence w->w0 in [1,2-epsilon]. In the second test multiplied by u choose h with hu->2-w0 (positive). It would imply w0^2 exp(2-w0)>=4, false since this function increases to 4 on [1,2]. For the upper bound set w=2+epsilon, v=w^2/u. For sufficiently small u the continuous minima of both log tests lie below h=1: the dual unconstrained minimizer is 2/log(1+u)-w/u->-infinity and the primal one tends to 0. Both tests then follow from h=1, giving limsup <=(2+epsilon)^2. Let epsilon decrease to zero.

## 8. Computational evidence and priority

The replay uses GF(2) elimination to generate rank tables, checks structural reduction on connected examples, and independently evaluates the axis products by their rank sums using exact rationals. 1,404 loopless coloopless rank tables, 1,300 connected (590 good-class reductions and 710 exceptional), eight admissible rational pairs; all inequalities pass. Also an exact finite counterexample at (a,b)=(2,5/2): the dual of the 2-thickened U_(84,136), 272 elements, ratio approximately 0.994062068474.

Source context: Csikvári, *Around the Merino–Welsh conjecture: improving Jackson's inequality*, arXiv:2502.19196v2, §7.1 asked the symmetric sharp threshold. The symmetric result is externally resolved, including Chen and Xie, arXiv:2610.06589v2 (2026), and Liu (2026); the independent derivation here is not an original solution to §7.1. Searches on 1 December 2026 for asymmetric/two-parameter sharp Merino–Welsh regions did not identify this exact characterization. This is scoped evidence only. Independent mathematical reviews and full external comparison remain pending; no solution-count increment.
