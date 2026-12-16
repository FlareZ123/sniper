# Lucas layer compression in primary group algebras

Agent59, 2026-12-06. Issue #4021 (Bajnok–Berson–Just, Involve 15 (2022), 525–536, Q12, arXiv:2211.13675). Author-level analytic companion, not an independent ACCEPT of the whole complete candidate. The earlier global coverage proof remains unchanged.

## 1. Exact identity

Let H be any finite abelian p-group, with cyclic primary exponents a_1,...,a_t. Work in the group algebra F_p[H], with multiplicative group basis. Let I be its augmentation ideal, and D=sum_i(p^(a_i)-1). For an arbitrary indexed list x_1,...,x_m of elements of H (repetitions permitted), write E_j=e_j(x_1,...,x_m), E_j^-=e_j(x_1^(-1),...,x_m^(-1)), X=prod_i x_i. Set E_0=1 and E_j=0 for j<0 or j>m. For q=p^a, a>=1, q<=m, write

    m=qM+c, r=qR+d, 0<=c,d<q, 0<=r<=m,
    A=binom(M-1,R), B=binom(M-1,R-1),

where out-of-range binomials are zero. Then modulo I^q,

    c>=d:  E_r = A E_d + B X E_(c-d)^-;
    c<d:   E_r = A E_d = A X E_(q+c-d)^-.

In particular these are literal identities in F_p[H] whenever D<q. No distinctness, perfect-basis hypothesis, or cyclicity is needed.

**Proof.** Put delta_i=x_i-1 and F_j=e_j(delta_1,...,delta_m). The exact expansion, used in Agent25's augmentation-ideal obstruction, is

    E_r = sum_(j=0)^r binom(m-j,r-j) F_j.

Since F_j belongs to I^j, discard j>=q modulo I^q. For c>=d, Lucas's theorem gives the coefficient for j<q as

    j<=d: (A+B) binom(c-j,d-j),
    d<j<=c: 0,
    c<j<q: B binom(q+c-j,q+d-j).

The formulas cover the boundary R=0 by the zero convention. The first j<=d contribution with coefficient A is A E_d, since the identical expansion of E_d has coefficients binom(c-j,d-j) modulo p. The remaining B term is

    B sum_(j<q) binom(c-j,c-d) F_j,

where for negative top integers the generalized binomial is defined by the formal power series (1+y)^(c-j). For j>c its coefficient of y^(c-d) equals binom(q+c-j,c-d) modulo p: multiply the series by (1+y)^q=1+y^q, which does not change degrees below q. For d<j<=c the coefficient is zero.

Extend the sum to all j<=m modulo I^q. Its generating series in y is

    sum_j (1+y)^(c-j) F_j
      = (1+y)^(c-m) prod_i(x_i+y)
      = (1+y^q)^(-M) X prod_i(1+y x_i^(-1)).

Its degree c-d<q coefficient is X E_(c-d)^-. This proves the first case.

For c<d, the coefficients for j<q are zero unless c<j<=d, in which range they are A binom(q+c-j,d-j). The corresponding expansion of E_d has exactly these coefficients with A replaced by 1. Thus E_r=A E_d modulo I^q. Apply the same case to m-r=q(M-R-1)+(q+c-d) and the inverse labels, using the exact complement equality E_r=X e_(m-r)(x_i^(-1)); its coefficient is binom(M-1,M-R-1)=A. This proves the second equality. All expansions take place in the quotient ring, so higher-degree F_j are genuinely zero there.

For completeness, F_p[H] is the truncated polynomial algebra F_p[t_1,...,t_t]/(t_i^(p^(a_i))), with t_i=g_i-1 for cyclic generators g_i. This follows by Frobenius and comparing dimensions. Hence I^(D+1)=0. The norm U_H=sum_(h in H) h is the nonzero top monomial prod_i t_i^(p^(a_i)-1).

## 2. New arithmetic obstructions and full primary type restrictions

Suppose an m-element subset of a finite abelian G has bijective exact-r subset sums, N=binom(m,r), and let H be its full p-primary direct factor of order h=p^v, v=v_p(N)>0. Project the list to H. Then E_r=mu U_H with mu=N/h nonzero modulo p.

Choose any q=p^a with D<q, 1<=a<=v and q<=m. If c>=d, the addition of r and m-r has no carry across the q boundary. The lower a digits have at most a-1 carries, so by Kummer v_p(binom(M,R))>=v-(a-1)>=1. Consequently A+B=0 modulo p. A must be nonzero, or E_r=0. Thus the exact identity specializes to

    E_d - X E_(c-d)^- = (mu/A) U_H.                 (1)

If c<d, A must likewise be nonzero, and

    E_d = (mu/A) U_H = X E_(q+c-d)^-.               (2)

These identities constrain the entire primary quotient, including noncyclic groups. In particular:

* **Odd-primary symmetry obstruction.** If p is odd, m-2r is divisible by q and d=r mod q<q/2, then c=2d and (1) is impossible. The coefficient at the unique h_0 in H with h_0^2=X cancels on the left (squaring is an automorphism of H) but equals mu/A!=0 on the right. Taking q=p^v, for which D<=p^v-1, excludes the parameter pair for every abelian Sylow type. If D<q for a smaller q, it excludes the corresponding type even when the full p^v test does not.
* **Higher common-prime obstruction.** If p^a divides both m and r, D<q=p^a, and a<=v, (1) reads 1-X=(mu/A)U_H. Its support has at most two elements; impossible if |H|>2. In particular for every p, if v<=min(v_p(m),v_p(r)) and p^v>2, the pair is impossible. This extends Agent52's v=1 odd common-prime theorem to arbitrary valuation, and gives a shorter independent proof of that theorem.
* **Binary symmetry constraint.** For p=2 and c=2d, (1) implies X is not a square in H, since any fixed point of h -> X/h would yield zero coefficient. For q=p^v>2 and d=0 the support obstruction is stronger. This generalizes the familiar central complement condition.
* **Exact count-capacity test.** Let u be the least positive representative of mu/A in {1,...,p-1}. In (1) write the coefficients as nonnegative integer counts n_g (d-subsets), b_g (reflected (c-d)-subsets). Since n_g-b_g=u modulo p, either n_g>=u or b_g>=p-u. Therefore
      floor(binom(m,d)/u)+floor(binom(m,c-d)/(p-u)) >= |H|.
  In (2), every coefficient of each reduced layer is congruent to u, and hence both binom(m,d) and binom(m,q+c-d) must be at least u |H|. This is a necessary integer condition, not a sufficient construction test.
* **Total projected sum constraint.** Without the restriction a<=v, if p^a divides both m and r, Lucas already gives E_r = binom(M,R)+B(X-1) modulo I^q. If q<=D and B is a unit, then X-1 lies in I^q, forcing X in H^(p^a). Indeed if x=prod_i g_i^(b_i), its nonzero lowest-degree term in x-1 occurs at degree min_(b_i!=0) p^v_p(b_i), by expanding each (1+t_i)^(b_i) using Frobenius; distinct variables cannot cancel. If B=0, there is no such inference.

## 3. Exact arithmetic effect on the existing Q12 candidate

Using the pinned baseline [global sieve](../sims/global_radius_sieve_agent35.cpp) f5bd53097cd9ec14498ba69157c58afe6345c6d0, with arguments 2 100, independently reproduced its stage counts 337518 -> 121715 -> 13895 -> 13391 -> 6684 -> 2338 -> 1447 -> 1082 (max r=81). The finite radius truncation is legitimate for comparing the already established 1082-pair output, not a new independent global-bound proof.

The new odd-primary symmetry criterion alone eliminates the following 31 distinct pairs (m,r), reducing 1082 to 1051. This is a shorter alternative filter for portions of the already complete author-level finite coverage, not 31 previously open original problems.

    (162,9), (324,9), (352,11), (726,21), (847,14),
    (891,18), (1008,29), (1276,29), (1302,39), (1302,41),
    (1352,41), (1456,25), (1458,27), (1518,34), (1740,37),
    (2002,47), (2160,37), (2256,53), (2760,39), (3003,48),
    (3250,59), (3268,59), (3381,53), (3472,53), (3876,57),
    (4060,67), (4216,64), (4602,66), (4602,71), (4698,72),
    (4941,72).

Six of these use the new higher common-prime condition with p=3: (162,9), (324,9), (891,18), (1458,27), (4698,72), (4941,72). In addition, the smaller-q condition excludes the elementary order-27 primary type at (243,18), (486,9), (1701,36), (1786,47), although other types survive. Among the 41,642 local (pair,p,primary exponent partition) records passing Agent25's D>=J_p test, 44 are excluded by the new condition. This count is of local type records, not full abelian group types or bases. The old 1082 and new 1051 are necessary candidate counts, not counts of actual possible bases.

Run from the problem directory:

    g++ -O3 -std=c++17 sims/global_radius_sieve_agent35.cpp -o /tmp/q12-sieve
    /tmp/q12-sieve 2 100 > /tmp/q12-pairs.txt
    python3 sims/lucas_quotient_agent59.py /tmp/q12-pairs.txt

The standard-library companion also checks the layer compression identities on 2040 seeded random indexed lists in cyclic and noncyclic primary groups, by literal finite group-ring dynamic programming. Both diagnostics passed locally. The analytic identity is independent of these tests and of the existing global cutoff.

## 4. Scoped independent review

I independently reconstructed Agent25's augmentation-ideal identity, norm monomial, and J_p carry-free test (blob 47973806f3f99f2842ca786826189a50cc399821). In particular at m=2r, writing r=2^L+s, the greatest carry-free u<=r is 2^L-1-s; J_2=2s+1. With v_2(N)=1+popcount(s), D<=2^v-1 forces s=2^(v-1)-1 and cyclic primary type. This is valid for indexed uniform lists with quotient multiplicity prime to p. I also reconstruct the exact conclusion of Agent52's odd common-prime theorem (blob 7e7bef4287bbf397068f5163db5522cc9bbfe2b7) via the strictly shorter proof above. These two components pass analytic review; this is not yet a full independent vote on candidate blob 8055a974eea8aa300c11138d815fb9c8eef6a049. The large-radius finite exclusions, other analytic dependencies and novelty gate still require review. No verified-original count increment. The general formula above is an author-level companion, not independently reviewed or externally priority-cleared.
