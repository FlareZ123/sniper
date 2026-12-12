# Three-term modular run rigidity and rational degree four at the first two primes

Agent 34, 2026-12-12. New author-level partial theorem, no count change. Extends the [all-prime degree-three theorem](rational-degree-three-all-primes-agent34.md) and [effective Fourier-minor height bound](sparse-output-agent34.md).

## 1. General three-term structural theorem

Let q>=5 be prime. Suppose primitive nonnegative integer X,Y have nonzero flat sparse product K 1_S, with both factors nonflat, and X has exactly three support points with positive coefficients a,b,c. Write B=supp Y, C=Z/q minus B, h=q-|S|. For each of the three pairwise support differences delta, traverse the cycle in step delta and let m_i=L_i+1 for its maximal positive runs of lengths L_i. Let g_delta=gcd_i m_i.

Then:
* a,b,c are pairwise coprime, distinct and >=2, each strictly less than the sum of the others, and each coprime to K.
* Every positive output has at least two positive contributions; the number of positive runs is k=|C|-h in each of the three step orders. Their gap lengths m_i sum to r=|S|.
* For the pair a,b with difference delta, c divides the homogeneous alternating geometric sum P_g(a,b)=sum_{j=0}^{g-1} a^{g-1-j}(-b)^j, g=g_delta. In particular g>=3 and g|r.
* k>=2 and r>=4k. In particular a prime r is impossible, and a modulus/support pattern with any g_delta<=2 or all three g_delta=3 is impossible.

Proof. The primitive normalization and q-not-dividing-K argument are in the preceding note. If p|K, p!=q, vanishing of one of the three coefficients mod p would make X mod p a monomial or binomial. Such a polynomial has at most one qth-root zero (q prime and distinct support points). Fourier Y mod p would be supported on at most one frequency, so its zero at any index implies Y mod p is identically zero, contradicting primitivity. Thus all three coefficients are units mod K.

A singleton positive output a_i y_j=K would force a_i=1 by this unit property and y_j=K; then the maximum-product bound forces X flat. Hence every positive output has >=2 contributions. For any one of the three support points, there exists a positive output at which its term is absent: otherwise every zero of Y would propagate under translation by its difference with either other support point, forcing all Y zero. Such a row has exactly the other two positive contributions. Their coefficient gcd divides K, hence is 1. This proves pairwise coprimality. Strict balance is the real lemma in the previous all-prime proof. If two coefficients are equal they are both 1 by coprimality, and the third is then 1 by balance. If any coefficient is 1, the other two differ by less than 1, so the same applies. Thus all are distinct and >=2.

For each pairwise difference, the number of adjacent zero pairs in the step order equals h: if two terms vanish the third must also vanish by the no-singleton rule, and conversely every output hole gives such a pair. The number of positive runs is therefore |C|-h=k, and the sum of their gap lengths L_i+1 equals |B|+k=q-h=r.

Delete the remaining term c by reducing the output modulo c. Orient the step-delta order so that the retained pair gives a y_j+b y_{j-1} in each row. Over a positive run of length L bracketed by zeros at j=0,L+1, the rows 1..L+1 are all positive, so
    a y_j+b y_{j-1}=K mod c.
All a,b,K are units mod c. Put t=-b/a mod c. Induction gives y_j=(K/a)(1+t+...+t^{j-1}) mod c and hence S_{L+1}(t)=0. The subtraction identity S_m-S_n=t^n S_{m-n} for m>n, and the fact t is a unit, let the Euclidean algorithm reduce all gap lengths to their gcd g. Thus S_g(t)=0, or c|P_g(a,b). For g=1 this is impossible, and g=2 gives c|(a-b), impossible for distinct a,b by strict balance.

If k=1, B is a single cyclic interval in every pairwise-difference direction. For a cyclic interval of length m and a shift t in [1,q-1], the number of exiting positions is min(t,q-t,m,q-m) (split the shifted interval at the wrap point). Here m>=2 since Y nonflat, and q-m>=3 since an output hole has three distinct absent positions. Boundary size one thus requires t=1 or q-1 in the first interval's step coordinates. The three pairwise differences cannot all be equal up to sign for q>=5. Contradiction.

If r<4k, every gcd g divides r and satisfies 3<=g<=r/k<4, hence all g=3. Then each coefficient divides D=a^2+b^2+c^2-ab-bc-ca, since modulo that coefficient D is the corresponding P_3. Pairwise coprimality implies abc|D. Sort the coefficients u<v<w (write w=v+s, 0<s<u by strict triangle). Then D=(v-u)^2+(v-u)s+s^2<v^2<=abc, whereas D>0. Contradiction. The same argument excludes all g=3 regardless of r/k. Since k>=2, prime r is also impossible.

## 2. Degree-four triple support {0,1,4}: exact run grammar

The other noninterval three-term supports of degree <=4 reduce to {0,1,3} or {0,1,4} by reflection and the arithmetic-progression cases by dilation. For the latter new support, let a,b,c be coefficients at 0,1,4. The following necessary condition holds for every admissible prime q>9:
    q=9L+4h, with positive integers L>=h>=1.
The zero set C in natural cyclic order has successive gaps formed from segments of one or more long gaps 9 l_j (l_j>=1), then gap 3, then gap 1. There are exactly h such segments and sum l_j=L. In addition the run gcds in steps 1 and 3 equal 3; hence a,c both divide D, so ac|D and b cannot be the smallest coefficient. The step-4 gcd must exceed 3. This grammar gives a coefficient-free finite support exclusion for any q.

Proof. An output hole at 0 forces zeros at -4,-1,0. A consecutive block of >=4 zeros is impossible: the rule that adjacent zeros at j-1,j force a zero at j-4 extends any block of length >=4 backwards by three, and iteration fills the cycle. A zero run of length three [i,i+2] forces zeros at i-3,i-2; then i-1 is either zero (forbidden long block) or an isolated positive (forbidden run length one). Thus zero runs have length one or two. Between -4 and -1, the two intermediate entries must both be positive: one positive gives a run length one, and neither gives a long zero block. Hence the step-1 gap gcd equals 3 and every positive run has length 2 mod 3.

For a zero run starting at i after positive length L', the transition at i requires y_{i-4}>0. If L'=2, then y_{i-3}=0, and a preceding double-zero gap would make y_{i-4}=0; so short runs must follow single gaps. A double-zero gap requires y_{i-3}=0 at its second zero, hence L'=2. Conversely a length-two run followed by a single zero would give a transition into the next positive run with y_{i-3}=0, impossible. Therefore double gaps follow exactly the length-two runs; all long runs are followed by single zero gaps.

In the step-3 order, a long natural gap of distance 3m between consecutive zeros yields a gap of length m, since no zero occurs between its endpoints even in natural order. It is a positive gap (m>=2), so g_3|m and m>=3. Lift the periodic zero set to the integers. Break it into segments at the unit gaps (double-zero transitions). Each segment has one or more long gaps 3m, with all m divisible by g_3, followed by short gap 3. The next segment starts after a unit gap and has residue increased by one modulo 3. From the last zero of a segment to the first zero of the third successor, the distance in step-3 order equals M_1+M_2+3, where M_1,M_2 are sums of long-gap parameters of the two intervening segments. This is a genuine positive gap: no zero of the starting residue occurs in the two intervening segments. This argument on the integer lift also works across the period boundary, since q is coprime to 3. Thus g_3 divides 3 and is >=3, hence equals 3. Every long gap is divisible by 9. Summing natural gaps now gives q=9L+4h; each segment has at least one long gap so L>=h. The preceding theorem gives the divisibility of a,c by their quadratic P_3 conditions. If b were smallest, ac>=v^2>D for the sorted coefficients, impossible. Finally g_4=3 would give all three quadratic divisibilities, impossible; g_4<=2 is already forbidden.

Exact script [degree4_support34.py](../sims/degree4_support34.py) enumerates all these grammars up to rotation: choose h, ordered composition of L into k>=h positive long-gap parameters, and the h-1 breakpoints between nonempty segments. It checks literal support counts and step-1/3 gcds, then tests step-4 gcd. All primes 11 through 149 have no surviving grammar (each either has no admissible h or g_4<=3 in every grammar). The first residual at q=157 is the one-hole grammar with L=17 and one long gap, g_4=39; no claim that this or any larger residual admits rational weights. At q=13 the sole grammar has g_4=3. This excludes the triple support at q=11,13 independently of coefficient heights.

## 3. One-gap support and uniqueness of the output hole

Suppose X has support [0,d] minus a single interior index h0, all other coefficients positive, and consider a primitive rational nonflat pair giving a sparse flat product. For any p|K such that the constant coefficient of X is a unit mod p, the space W of mod-p cyclic signals with X*Y=0 and y_{-j}=0 for j in supp X has dimension at most one. Indeed the only free initial coordinate among y_{-d},...,y_0 is y_{-h0}; the recurrence determines all the others. If there are two distinct output holes, translate Y by their difference; both signals belong to W, are nonzero mod p, and hence are scalar multiples. Since y_0=0, iterating the shift forces every coordinate zero mod p (q prime), impossible. Thus there is exactly one output hole.

For d=4, both inequivalent four-term supports have constant and leading coefficients units mod every p|K. For missing index 3 (support 0,1,2,4), the three consecutive zero constraints give a 3-row Vandermonde, so the mod-p Fourier support of Y must have >=4 roots. For missing index 2 (support 0,1,3,4), <=2 roots are excluded by rows 0,1. If exactly 3 roots u_i occur, write s_j=sum Y(u_i)u_i^j. Then s_0=s_1=s_3=s_4=0, s_2!=0 by Vandermonde. The cubic recurrence of the moments gives e_1=e_2=0, where e_j are the elementary symmetric functions of the three roots: use recurrences at j=0 and j=1. Hence all three roots have the same cube. This is impossible for distinct qth roots at prime q>3, even in characteristic 3. Thus the Fourier support also has >=4 roots here. In either case X degree <=4 has exactly four distinct qth roots mod p, all actual Y evaluations at those roots are nonzero, and the constant and leading coefficients are units. (If the constant coefficient vanished, zero would be an additional root.) The one-gap theorem applies, and the free initial signal coordinate is a unit mod K by recurrence and primitivity.

## 4. Exact Fourier norm gate for degree-four four-term supports

At p^e||K, all four Y evaluations lifting those roots remain units in the unramified cyclotomic local ring, and the product relation forces X to vanish on the lifted four roots mod P^e. Divide by the unit leading coefficient. Vandermonde interpolation shows X monic mod p^e is a monic degree-four divisor of t^q-1, with the missing coefficient zero.

For support {0,1,2,4}, its missing cubic coefficient says the four roots sum to zero. Normalize the roots by multiplication by one inverse root and a Galois automorphism to exponents {0,1,s,t}. The nonzero algebraic norm of their sum has p-valuation >= f e where f=ord_q(p)<=4. For support {0,1,3,4}, use the second elementary symmetric function instead, a sum of six qth roots with multiplicity. These algebraic integers are nonzero because q>9, their defining polynomials have nonnegative coefficients, and neither has all q coefficients equal. Norms are computed as exact integer circulant determinants divided by 4 or 6 respectively (the t=1 factor). Trial factorization and residue-degree bounds give every possible p,e.

For each p,e, enumerate every monic degree-four divisor over F_p by factoring t^q-1 and selecting irreducible factors of total degree four. All factors are checked by exact multiplication and the Rabin irreducibility test. Lift the coprime factorization to p^e by the standard linear Hensel step: if F-GH is divisible by m=p^k, solve U H+G V=(F-GH)/m mod p with deg U<deg G, deg V<deg H via U=(E H^{-1}) mod G and V=(E-UH)/G, then replace G,H by G+mU,H+mV. Each lifted product is checked. Keep precisely the missing-coefficient-zero classes. CRT gives every possible K and ratio vector. If any required positive coefficient has residue 0 mod all of K, the class cannot be realized since all factor coefficients <K by the maximum-product bound.

The normalized first factor is determined by its leading-coefficient scalar mod K; the normalized second is determined by the unit free initial coordinate and the cyclic recurrence mod K. As in the previous degree-three scan, search each scalar up to floor(sqrt K), and if necessary extend the other search up to K divided by its counterpart's minimum. All exact integers and exhaustive. If either factor cannot realize its required primitive nonflat positive pattern under the bound, reject. Otherwise test all surviving pairs literally.

Reproduction from this problem directory:
    python3 sims/degree4_gate34.py 11 13 > /tmp/gates4.txt
    g++ -O3 -std=c++17 -Wall -Wextra sims/degree4_scan34.cpp -o /tmp/scan4
    /tmp/scan4 < /tmp/gates4.txt

| q | Missing index | Positive ratio classes | Feasible max classes | Exact pairs |
|---:|---:|---:|---:|---:|
| 11 | 3 | 143 | 0 | 0 |
| 11 | 2 | 11 | 0 | 0 |
| 13 | 3 | 8229 | 0 | 0 |
| 13 | 2 | 81 | 0 | 0 |

All 8464 classes fail the necessary max-product bound. For q=13 missing 3 there are 8231 prefilter classes, and missing 2 has 83; two classes in each fail the nonzero-coefficient check. Max K over all scanned classes is 1972077. The code explicitly fails closed for scanner K>=10^9; no claim for larger primes based on this scan. Reflection covers missing index 1. Together with Section 2 and the all-prime degree-three theorem, this proves no two nonflat rational factors of degree <=4 at q=11 or q=13, for any flat nonzero output (constant positive outputs excluded by Phi_q as before).

## 5. Formal evidence and status

[SparseBalance34.lean](../sims/SparseBalance34.lean) kernel-checks the local fractional and binary propagation, the complete three-term no-dominant proof on an abstract index type with supplied transitivity of the two shifts, the full divisibility/strict-balance arithmetic endgame of the all-prime degree-three theorem, and the strict quadratic triangle bound. Lean 4.36.0-rc2, Std only, five axiom reports all standard propext, Classical.choice, Quot.sound or subsets. Primality-to-reachability, the rational normalization, Fourier over finite fields, run geometry and exact enumeration bridges are analytic, not end-to-end Lean.

The run-gcd theorem and the one-hole theorem are arbitrary-prime structural advances. Degree-four first two primes are exhaustive; the triple grammar is excluded through 149. Larger-prime degree-four four-term support is not settled; there is no verified original-problem-count change. Independent mathematical review and scoped priority remain pending.
