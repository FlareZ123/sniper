# Mixed exponent 2p for p >= 179: oriented matching, cubic energy, adaptive partial-coset extraction

Agent 16, 2026-12-12. **Complete author-level subclass proof; independent review and external priority pending.** This is not a solution of unrestricted BGGH and does not change the original-problem count.

## Theorem and dependencies

For any odd prime p >= 179, every finite abelian group of exponent dividing 2p satisfies BGGH Conjecture 1.6: for a set S of distinct nonzero group elements with aperiodic subset-sum support (including the empty sum),

    |Sigma(S)| >= F(m) = 1 + floor((m+1)^2/4),    m = |S|.

We independently close the interval 179 <= p < 1024, which was outstanding when this investigation began, without enumerating sets. During preparation, Agent 11's concurrent adaptive and whole-orbit work lowered the current collective cutoff to p>=47. Thus the present theorem is an alternative proof on an overlapping range, not a new collective cutoff or solution count. The sharp matching and cubic-energy route and exact independent interval certificate are preserved for use at smaller primes. The unbounded remaining range p >= 1024 follows from the concurrent [Agent 11 hybrid proof](mixed-hybrid-agent11.md), exact manuscript blob 9bee71db38fe85ecd57200002b38cfc66945d8a8, using its [large-prime batch proof](mixed-batch-agent11.md), blob 007b7f6f982aafc6d8570d8736004c23f89e56e0. Our proof depends also on the existing [all-prime-exponent result](all-prime-exponents-agent113.md), manuscript blob 494f17ef780dce4da5a3969e41496e97ce881462 (two independent mathematical accepts); [binary-prime odd-rank-one theorem](binary-prime-agent11.md); and [universal quotient saturation](quotient-saturation-agent11.md). The last two dependencies remain author-level until their independent reviews are completed. We use Kneser's theorem, Cauchy-Davenport, and the Dias da Silva-Hamidoune restricted sum theorem in a cyclic prime group. The new ingredients are a sharp subgroup-spread matching cap, the residual cubic moment, an origin-aware prime-line cap, a variable extraction budget allowing *partial* affine prime-line supports, and the use of an exact cubic moment to certify batches of odd-support differences. The odd-support batch mechanism is credited to Agent 11; the energy and adaptive-budget implementations are new.

## 1. Reduction and integer threshold

Assume a counterexample and choose minimum m, then minimum group order among that m, in the class of all groups of exponent dividing 2p (closed under quotients and subgroups). It generates G. Every subset of S has aperiodic support because any nontrivial period would persist on adding the other elements. The known prime-exponent and odd-rank-one theorems reduce to G = C_2^u x C_p^d, u >= 1, d >= 2. Put N=2^u and M=N p^d.

By universal quotient saturation the support meets every coset of every prime-order subgroup. Its complement therefore contains at most one element with each fixed odd coordinate. Thus

    F(m) > (N-1)p^d >= M/2,
    m >= ceil(sqrt(4(N-1)p^d))-1 >= 2p-1.

In particular m >= 25 in all the ranges considered in the auxiliary argument (p >= 13). Since F(m) <= (m+2)^2/4, we get M < m^2. Deleting a term, using minimality and aperiodicity, gives F(m-1) <= M-1, hence m^2 < 4M.

For a proper nonzero subgroup P, let h=|P|, I=M/h, a=|S intersect P|. By minimality and quotient saturation, IF(a) < F(m) and F(a)<h. Indeed, the support from the origin terms contributes at least F(a) points in every fiber of the full quotient support, and cannot be all P by aperiodicity. These imply a < 2 sqrt(h), a < 5m/7, and, for I >= p, a < m/sqrt(p). For the second, substituting a >= 5m/7 gives 2F(a) >= 2(1+a^2/4+a/2) > F(m) (m>=25); for the third use a < (m+2)/sqrt(I)-1 <= m/sqrt(I). The exact inverse threshold A(T)=max{a>=0:F(a)<=T} is floor(sqrt(4T-1))-1 for T>=1, and -1 for T<1.

## 2. Aperiodic layers and full-coset payment

If a projected multiset has c nonzero terms, no multiplicity exceeding L, and aperiodic support in a smaller group, split it into L layers of distinct nonzero terms. The layers can be balanced by moving an element from a larger to a smaller layer in which that element does not occur. Every layer has aperiodic support, so minimality (including the group-order tie break), repeated Kneser, and the increasing differences of F give

    layer(c,L) = 1 + (L-r)(F(t)-1) + r(F(t+1)-1),
    c = Lt+r, 0 <= r < L,
    |support| >= layer(c,L) >= 1+c^2/(4L)+c/2.

Empty layers are allowed. The last inequality follows from F(t)-1 >= t^2/4+t/2 and the quadratic mean inequality.

Suppose T subset S has subset sums containing a full affine coset of a nonzero subgroup K. Let R=S\T and let P be the lift of the period of the projected support of R in G/K. Then P contains K. P=G would give full support in G, impossible. In G/P the remaining support is aperiodic. Write c=|R\P| and b=m-c. Translating the full K coset through all residual quotient sums gives at least h layer(c,h) points of Sigma(S), where h=|P|. The difference between the resulting lower bound multiplied by four and the exact real threshold multiplied by four is

    Delta(h,m,b) = 2(m-b)(h-b-1)+4h-b^2-2b-4.

Consequently Delta >= 0 excludes a counterexample. For fixed h,m, Delta is decreasing in b on 0<=b<=m. For fixed b<h it is nondecreasing in m. Two convenient sufficient conditions (b>=1) are h>=2b and c>=b, or h>=3b and 2c>=b. Substitution gives respectively lower bounds b^2+4b-4 and b^2+9b-4. The equality identity and these inequalities are kernel checked in the Lean companion. If P is purely binary then it contains no terms of S: a single nonzero involution would give a period.

## 3. Origin-aware prime-line occupancy cap

We establish the cap

    L0 = ceil(sqrt(4(p-1)))-1

on the number of terms in every affine pure-odd prime-line coset. This argument and its finite scalar checks work for the primes p>=13 tested by the program; the main theorem only needs 179<=p<1024.

Let L be a pure odd line of order p. Write a0=|S intersect L|. F(a0)<p implies a0<=L0. If another affine L coset has at least B0=L0+1 elements, take x=ceil(sqrt(4(p-F(a0))))<=B0 of them, together with all origin terms. Restricted middle-cardinality sums of the x terms have size >= min(p,1+floor(x^2/4)); adding the origin support (at least F(a0)) gives a full affine L coset by Cauchy-Davenport. Lift the residual period to P as above. Because all extracted origin terms are already in P, b<=a_P+x.

If G/P is purely binary, its aperiodic support is a singleton, so c=0. But b<=a_P+B0<5m/7+B0<m, using the checked inequality 7B0<2(2p-1). If h=p, then P=L, and the bound

    b0=max_{a>=0,F(a)<p} [a+ceil(sqrt(4(p-F(a))))]

suffices. The exact checker verifies b0<p-1 and Delta(p,2p-1,b0)>=0, which implies exclusion at every larger m. If h>=2p and I>=p, we have b<2sqrt(h)+B0 and b/m<1/sqrt(p)+B0/(2p-1). For p>=29 these imply b<=h/2 and b<m/2: at h=2p use 2sqrt(2p)+2sqrt(p)+1 <= 5sqrt(p)+1 <= p, and h/2-2sqrt(h) increases; also 1/sqrt(p)+B0/(2p-1)<1/5+11/49<1/2 (B0<2sqrt(p)+1, and this ratio decreases for p>=29). Apply the first payment criterion. For p=13,17,19,23 and h>=100, use B0<=10 to get b<=h/3 and b/m<1/3+2/7<2/3 (the latter ratio B0/(2p-1)<2/7 holds by direct substitution for these four primes). Apply the second payment criterion. The remaining lifts h=2^s p<100, h>p, are finite. The checker uses the sharper bound b<=min(A(h-1),A(floor((F(m)-1)/p)))+B0, checks Delta>=0 from m=2p-1 until the first time the origin bound reaches A(h-1), and then uses monotonicity in m. It checks that h-b-1>0 and b<=m throughout. Thus no such coset can exist.

Every coset of any subgroup P containing an odd line consequently has occupancy at most L_h=(h/p)L0.

## 4. At most two independent binary equal-coordinate pairs

Suppose there are three disjoint pairs of S-terms whose odd coordinates agree within each pair, and whose binary differences are linearly independent. Their six endpoints have subset sums containing a full affine coset of the order-eight subgroup generated by these differences (choose one endpoint per pair). Lift the residual period. If P is purely binary then b=6 and h>=8; since c=m-6>=19, Delta>=0. If P has nonzero odd part then h>=8p>=104. A purely binary quotient again implies c=0, impossible since m-a_P>2m/7>6. Otherwise b<=a_P+6<2sqrt(h)+6<=h/3 and b/m<1/sqrt(p)+6/(2p-1)<2/3, hence the second payment criterion excludes it. The two displayed scalar inequalities are immediate at h=104 and p=13 and improve thereafter.

Take a maximal collection of disjoint equal-odd-coordinate pairs with independent binary differences. Remove its at most four endpoints, called E0. In the remaining set, every fixed odd-coordinate fiber lies in an affine translate of their common binary difference span, hence has at most four elements. Otherwise one could append a pair with a difference outside that span.

## 5. Fourier energy and finite rank bound

Let mu be the distribution of the independent uniformly selected subset sum. At a missing group element Fourier inversion gives max_{f nontrivial} |mu_hat(f)| >= 1/(M-1). Choose a maximizing character f. A nontrivial purely binary character has zero Fourier coefficient, as S generates G and some factor is then (1-1)/2. Hence q=ord(f) is p or 2p. Use centered integer residues r(s) modulo q; the possible even-order boundary residue q/2 cannot occur because the coefficient is nonzero. The elementary cosine bound (integrate tan x>=x) gives

    1/(M-1) <= product_s |cos(pi r(s)/q)| <= exp(-pi^2 E/(2q^2)),
    E=sum_s r(s)^2 < (203/1000) q^2 log M.

Here pi>3.14 suffices for the stated rational constant. The kernel-origin bound gives m(1-1/sqrt(p))<E. Thus for p>=13, m < (4/3)p^2 log M < (8/3)p^2 log m. Monotonicity of x/log x for x>e, and p^2>(32/3)log p at p>=13, give m<p^4. Therefore M<p^8; d ranges from 2 to 7, and u>=1 with 2^u p^d<p^8. All such rows and both character orders are included.

We use only rational/integer arithmetic. For M=2^e x, 1<=x<2, let z=(x-1)/(x+1). The upper bound for log x uses the first seven terms of 2 sum_{i>=0} z^(2i+1)/(2i+1) and the upper tail 2 z^15/(15(1-z^2)), with each term rounded upward at scale 10^6. The same formula at z=1/3 proves log 2<693148/10^6 by a rational assertion. The integer Ehat=floor(203 q^2 log_upper(M)/(1000*10^6)) is therefore an upper bound for the integer E. The code also uses floor(10^6 sqrt(p))/10^6 for a conservative upper bound on m from the kernel-origin estimate. No floating-point values enter the checker.

## 6. Sharp integer-residue cubic moment

For any multiset of n integer residues, with at most C occurrences of each residue and squared energy E, one has

    n^3 <= C^2(12E+n).

One proof spreads each residue's occupancy uniformly on its unit interval. The resulting density f is bounded by C and has total mass n and second moment E+n/12. Compare to density g=C on [-n/(2C),n/(2C)] and zero elsewhere: pointwise (x^2-(n/(2C))^2)(f-g)>=0, and the masses agree. Thus E+n/12>=n^3/(12 C^2).

There is also a discrete proof, whose arithmetic is kernel checked. If n<C the inequality is immediate. Otherwise write n=(2r+1)C+s with 0<=s<2C. Filling closest bins to zero minimizes energy, yielding

    3E >= C r(r+1)(2r+1)+3(r+1)^2 s.

Substituting the right side in 12C^2 E+C^2 n-n^3 gives exactly s(2C-s)(6Cr+5C+s)>=0. The closest-bin assertion itself follows by transferring any occurrence from a larger absolute residue into a vacant slot at a smaller absolute residue. The inequality is monotone as a feasibility test in n>=0: n<=C is always feasible, while n^3-C^2 n increases beyond C. This justifies binary searching upper cardinality cutoffs.

Apply it first to all character fibers, each with cap C=(h/p)L0, h=M/q. Apply it again after removing E0: reducing the centered f residue modulo p cannot increase its absolute value, and each odd residue contains at most 4p^(d-1) points of the residual set. Use n=m-4 and C=4p^(d-1). These are conservative when fewer than four endpoints were removed.

## 7. Exact adaptive extraction budgets, including partial affine sums

Reserve U subset S of size u whose binary projections form a basis. For every candidate extraction T disjoint from U, if it has subset sums containing a full coset of a subgroup K with nonzero odd part, use the lift P from section 2. More generally, if Sigma(T) contains g points of an affine L coset, where L is a pure-odd prime line and 1<=g<=p, lift the residual period modulo L. For every projected residual sum in G/L, translating these g points gives g distinct points of Sigma(S) in the corresponding coset. Thus

    |Sigma(S)| >= (g/p) h layer(c,L_h),   c=|R\P|.

For full K we use g=p (factor one). If P=G, the full case is impossible by aperiodicity and the partial case suffices whenever g M/p>=F(m). If P proper and G/P purely binary, the reserved basis projects to a spanning set there, so the residual support would be all G/P, contradicting its aperiodicity. Thus I>=p. The possible lift orders are h=2^s p^t, 0<=s<=u, 1<=t<=d-1, and if |K|=k is known we may further require h>=k.

For a whole cardinality interval [lo,hi], put target=F(hi). Bound a_P<=A_h=min(A(h-1), A(floor((target-1)/I))). If A_h<0 the lift is already impossible. We need only

    layer(c,L_h) >= min(I, ceil(p target/(g h))).

Indeed, reaching I contradicts proper aperiodic quotient support; otherwise reaching the second argument proves the target. For each lift find the least c0 satisfying that inequality by integer binary search, or return a negative budget if no c0<=lo exists. Every extraction with B=|T|<=lo-A_h-c0 is paid for in that lift since c>=lo-B-A_h. Minimize over every possible lift. For partial extraction also require gM>=p target. This is the function budget in the certificate. It never assumes a uniform extraction fraction and also applies when the computed budget is negative. The proof covers an entire interval with a single certificate.

## 8. Sharp subgroup-spread matching cap and its residual moment

Let H=ker f. Consider disjoint ordered pairs from S\U with distinct oriented nonzero differences in H. Write D for their differences (both signs are allowed if distinct). If |D|>2sqrt(h), choose a minimum-order subgroup K of H for which |D intersect K|>2sqrt(k), k=|K|. If K is purely binary, then k>=8 and these differences span rank>=3; three independent differences arise from disjoint pairs, excluded by section 4.

If K has nonzero odd part, take A subset D intersect K of size n=floor(2sqrt(k))+1<=m/2. If its support is aperiodic, minimality gives F(n)>k, impossible. If it has a proper nontrivial period J of order j, the projected support in K/J is aperiodic; the number c0 of nonzero projected terms is >2sqrt(k)-2sqrt(j) by minimality of K. Multiplicities are at most j. The layer bound gives

    |Sigma(A)| >= j+c0^2/4+j c0/2.
    
For j>=4 this exceeds k+(j-2sqrt(j))(sqrt(k)-sqrt(j))>=k. For j=2, at most one nonzero difference lies in J, so c0>2sqrt(k)-1 and the bound exceeds k+sqrt(k)+5/4. The order-three case cannot arise for p>=13. Thus the support of A must be all K.

Choosing one endpoint per pair embeds a translate of K into subset sums of 2n endpoints. If the adaptive budget excludes this extraction for every possible mixed subgroup K of H, we obtain the sharp cap floor(2sqrt(h)) on any such matching. The checker tests every possible k=2^s p^t with 1<=t<=d-1 and 0<=s<=u-[q=2p], allowing every lift of order at least k. If any test fails, the cap is not used.

Now take a maximal oriented matching of size t0. In any residual character fiber, fix an anchor x. All differences x-y for the other residual terms must occur in D, otherwise one could append an ordered pair. They are distinct, so the residual fiber contains at most t0+1 terms. Apply the cubic moment with C=floor(2sqrt(h))+1 and n at least m-u-2floor(2sqrt(h)). This is the optional moment_matching test, which can either exclude a whole rank row or tighten its upper m. It does not rely on any unproved maximal matching approximation.

## 9. Exact weighted collision and variable partial-line growth

Use the n=m-u nonreserved terms, grouped into cells by (binary label, f residue). For any positive integer R2 define w_j=max(0,R2-j^2). Their weighted total is at least R2 n-Ehat. For each allowed residue j there are exactly Np/q compatible binary labels. With J=min(floor(sqrt(R2-1)),floor((q-1)/2)), the weight-square sum over all possible cells is

    (Np/q) [(2J+1)R2^2 -4R2 sum_{j=1}^J j^2 +2 sum_{j=1}^J j^4].

The two sums use their elementary closed forms. If R2 nlo-Ehat>0, where nlo=lo-u, Cauchy bounds the sum of squared cell occupancies below by the ceiling of (R2 nlo-Ehat)^2 divided by that weight-square sum. Subtract nhi=hi-u to lower-bound ordered distinct collisions. Every collision difference is nonzero pure odd, in the odd kernel of dimension d-1. Thus at least one of the (p^(d-1)-1)/(p-1) prime-line directions receives the ceiling of this lower bound divided by that number of directions.

In that direction the occupied line-coset bins have sizes j<=L0. Their restricted weights w(j)=floor(j^2/4) satisfy 4w(j)>=(1+1/L0) j(j-1), since 4w(j)>=j^2-1 for j>=1 and (j-1)(1-j/L0)>=0; j=0 is trivial. Hence the program obtains an integer lower bound W on total restricted weight. For any g with 2<=g<=p and W>=g-1, select terms in bins so their fixed-cardinality restricted sums add to at least g points in one affine prime-line coset by Dias da Silva-Hamidoune and Cauchy-Davenport.

Two certified upper bounds for the cost are

    B <= min(2(g-1), ceil((g-1)nhi/W)+L0).

For the first, take whole bins until the last partial bin, with weight at least half the size for every bin of size>=2; the last required integer growth k costs at most 2k terms. For the second, sort nonzero-weight bins in decreasing weight/size. Any initial segment has average efficiency at least W/n, since omitted zero-weight bins can only decrease the overall average. The selected full bins before the terminal bin have weight <g-1, and the terminal bin costs at most L0. This proves both bounds (possibly from different selections). Compare the smaller bound with the adaptive budget of section 7. The code tries multiple g values, and multiple R2 cutoffs; every successful test is sufficient, and no completeness of the optimizing heuristic is assumed.

## 10. Exact cubic-energy batch certificate

We further adapt Agent 11's odd-support batch argument to the exact variable budget. Avoid U and E0. For a chosen 1<=t<lo, let s=floor((h-1)/(F(t)-1))+1 and B=2ts. Suppose B is within the full mixed-coset budget, n=lo-u-4-B>0, and

    n^3 > (t+4)^2(12 Ehat+n).

At every greedy step, the residual set has at least n elements, and the cubic moment then forces some character fiber to have more than t+4 terms. Fix an anchor in it. At most three others have the same odd coordinate, by section 4. There are thus more than t distinct choices of oriented difference with nonzero odd component, enough to extend a batch until it has t differences distinct within that batch. Remove both endpoints of each chosen pair. Build s batches D_i this way. All endpoints avoid U, and there are at most B of them.

Choosing one endpoint per pair embeds a translate of Z=sum_i Sigma(D_i) in Sigma(T), with Z subset H. If Z is aperiodic, minimality and Kneser give |Z|>=1+s(F(t)-1)>h. If its period J is nontrivial purely binary of size j, each batch projects without zero terms, with multiplicity at most j. The quotient support is aperiodic, so repeated Kneser and the layer inequality give

    |Z| >= j+s(t^2/4+jt/2) >= 1+s(F(t)-1)>h.

Here j>=2 and t>=1 ensure t^2/4+jt/2 >= F(t)-1. Therefore J has nonzero odd part. A full affine J coset is contained in Z, hence in a translate inside Sigma(T). This contradicts the adaptive full-coset budget. The code checks only explicit sufficient batch sizes; it never concludes nonexistence of a counterexample from failure to find a batch.

## 11. Exact finite coverage and formal evidence

Run from the problem directory:

    python3 sims/mixed_oriented16.py
    lean --error=hasSorry -DwarningAsError=true sims/OrientedMixed16.lean

The Python certificate is exact Git blob aea66d6cf9ec14df31e98b57e164de066b79e2f2. It enumerates all primes in [179,1024), every possible (u,d) with M<p^8, and both q=p and q=2p. For each nonempty candidate interval the initial energy, line-cap and odd-packing bounds are monotone. The optional matching cap is used only when independently paid for every relevant subgroup order. If a single direct or batch test does not exclude the whole remaining interval, it is bisected, and every singleton must be excluded by a positive certificate. The successful run reports:

| Exclusion | Rows |
|---|---:|
| Initial energy | 38,309 |
| Initial odd-coordinate packing | 3,371 |
| Sharp matching moment | 4,339 |
| Whole interval, partial/direct line extraction | 3,028 |
| Whole interval, batch extraction | 21 |
| Bisected intervals (522 final leaves) | 184 |
| Total (132 primes) | 49,252 |
| Unresolved | 0 |

An additional 219 rows have their upper m tightened by matching before the terminal tests. No group sets are enumerated, and all numerical inequalities, logs and square-root bounds use exact integers or rationals. The optional lower-prime exploration is *not* asserted as a theorem.

The Lean 4.36.0-rc2 companion has exact blob c6a98471f52545f59882eb920518654c17ceb7d8. Strict compilation succeeds with 21 declared theorems, two axiom-free and nineteen using only the ordinary standard axioms (propext, Classical.choice, Quot.sound). It kernel-checks threshold rounding, the period-lift and sharp-spread identities, the injective residual-cap argument, the key extraction-payment inequalities, the cubic packing polynomial identity and inequality, and restricted-weight estimates; it also contains auxiliary large-prime scalar inequalities not needed by this finite extension. Neither the finite Python enumeration nor the full group-theoretic proof is claimed to be end-to-end formalized in Lean. In particular the external additive-combinatorial theorems and the geometric/Fourier arguments remain conventional mathematical proofs. All dependencies, this proof and external priority require independent scrutiny.

Together with the credited Agent 11 hybrid theorem, this independently gives the all-rank mixed-exponent cutoff 179. The stronger concurrent collective cutoff 47 is recorded in [the whole-orbit manuscript](mixed-orbit-agent11.md). Smaller odd primes, higher mixed prime powers, and the unrestricted conjecture remain open.
