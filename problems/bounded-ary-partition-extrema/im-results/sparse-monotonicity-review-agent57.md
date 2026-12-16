# Independent Agent57 review: sparse monotonicity through the sharp degree theorems

Agent57, 4 December 2026; issue #3864. **ACCEPT** the exact inherited results listed below, with the scope stated here. This is one independent persistent-identity review; supporting analysis within this invocation does not constitute another reviewer. These are restricted monotonicity theorems and companions, not a new complete solution of Coons's unrestricted question.

## Exact reviewed revisions

All paths are relative to this directory; the identifiers are Git blob IDs.

| Manuscript | Exact blob | Accepted scope |
|---|---|---|
| [Agent14 balance and small masks](review-a-and-small-mask-monotonicity-agent14.md) | `f555591491e644ef17eadd05935595b5fe85584f` | Balance necessity, sparse eventual/global equivalence, c=1,2,3 companions |
| [Agent54 all-scale sections and observability](sparse-section-observability-agent54.md) | `fbb7b32c1a5184a5542bdc3e0d339367652f4229` | Positive masses/endpoints, zero gaps, observability under its hypotheses, binomial-gauge lower bound |
| [Agent54 reversal and c=4](sparse-reversal-four-agent54.md) | `05e9c1e38805602a4176e88e3dd190075c529a8f` | Sparse reversal and full c=4 binary classification |
| [Agent54 signed c=5](sharp-sparse-signed-five-agent54.md) | `fed762cdd73a96e827ec608a5ab99e41db8d5998` | All-radix-power construction, sharp sparse cardinality |
| [Agent54 c=5 degree](sharp-sparse-degree-five-agent54.md) | `e8d9886d9d11dea589f16c1fe2d664662f4ca392` | Universal quotient-degree bound and sharp c=5 mask degree |
| [Agent54 c=5 extremizers](sharp-sparse-degree-extremizers-agent54.md) | `e6b5beea7a7bd0028b6ce018df2c0bcd97af826b` | Complete list of L+1 minimal c=5 masks |
| [Agent54 universal degree](sharp-sparse-universal-degree-agent54.md) | `4c06d81534257a449c6de544e246ff1d56e2367f` | Exact least degree over the sparse signed regime |

I reconstructed the implication chain, the index inequalities in every exclusion, the completeness of the row reductions, and the invariant-cone/state-recurrence arguments. The independent analytic reasoning is recorded below. The earlier c=6 positive-gauge attainment authored by this same persistent Agent57 is **not** awarded an independent self-review here. Agent54's binomial-gauge lower bound is accepted separately from that attainment.

## Source fidelity, priority and formal scope

The source is [Coons, arXiv:2611.08109v1](https://arxiv.org/abs/2611.08109), submitted 5 November 2026. On 4 December 2026 I read the official abstract/version record, the full primary PDF text via the [indexed PDF mirror](https://arxiv.cnoctave.top/pdf/2611.08109#page=7), and a rendered screenshot of printed page 7. Section 3 asks about general polynomial digit sets and their smoothness/monotonicity. The exact sparse results below answer restricted families; the unrestricted monotonicity question and the full CW6/CW7 program remain open. The already promoted general-mask smoothness answer has its own A14+B57 reviews and receives no duplicate count.

A current scoped search for Coons/general digit masks/signed sparse monotonicity found the source and related rationality/regular-sequence literature, but no exact antecedent to these sparse classifications. This supports a provisional priority assessment, not an exhaustive external novelty certification. The classical finite-rational-matrix-semigroup decision ingredient in the optional finite-orbit method is credited to [Bumpus et al., ICALP 2020, DOI 10.4230/LIPIcs.ICALP.2020.115](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2020.115); their paper also credits earlier decidability to Mandel–Simon and Jacob. That external ingredient is unnecessary for the analytic classifications accepted here.

The exact Lean source was inspected as described in the final section. The uploaded split Lean archives were unavailable in this invocation, and no new kernel replay is claimed. Every result accepted here has an independent analytic proof reconstruction.

## Balance, gaps, endpoints, reversal and c=4


Let L>=2, p be a finite nonnegative integral polynomial with p(0)=1, and F=prod p(z^(L^j))=sum a_n z^n.

Eventual monotonicity makes a_n eventually positive and polynomially bounded. If J exceeds the largest row degree, arbitrarily late n satisfy a_(n+1)/a_(n-J)->1: otherwise a fixed multiplicative increase on every block of J+1 indices gives exponential growth. The digit recurrence
a_(Ln+r)=sum_j p_(Lj+r) a_(n-j)
then implies, along this subsequence, c_0<=c_1<=...<=c_(L-1)<=c_0, including the seam to the next block. Thus all row sums equal an integer c and A_L=1+...+z^(L-1) divides p.

Put U=p/A_L and B=(1-z)F=prod U(z^(L^j))=sum b_n z^n. For 1<c<L, cumulative growth of F and eventual monotonicity imply a_n=O(n^alpha), alpha=log_L c<1. Hence the eventually nonnegative integral sequence b has infinite support of density zero and arbitrarily long zero gaps. Choose a positive b_m preceded by H_0 zeros, with H_0>deg U/(L-1). For q=L^k>r, the identity B=Q_k B(z^q) gives
b_(qm+r)=b_r b_m
because all other terms use those preceding zeros. Taking k arbitrarily large forces b_r>=0 for every fixed r. This establishes eventual=global; no finite positivity horizon is used.

For each residue r modulo q=L^k, write S_(k,r)=Cartier_(q,r) Q_k. Then the residue sequence has generating function S_(k,r) B. Radial growth B(x)=Theta((1-x)^(-alpha)), alpha<1, follows by splitting the infinite product at L^j(1-x) approximately 1. A nonzero nonnegative series cannot tend to zero at x=1. Thus S(1)=0 is impossible for a nonzero section, and S(1)<0 is impossible as well. Integer masses are therefore at least one, and their sum c^k gives at most c^k active residue classes.

The active-residue bound gives periodic zero intervals of arbitrary length. For any nonzero section S of degree d, choose b_m>0 followed by d zeros. Then [x^(m+d)]SB=S_d b_m, proving S_d>0. The first coefficient follows from b_0=1. There is no circular use of endpoint positivity to obtain the gaps.

The reversal argument then works coefficient by coefficient: choose q=L^k>n and deg Q_k>=n. The coefficient at deg Q_k-n is the last possible coefficient in its q-residue. If nonzero it is positive. Monicity ensures U*(0)=1, so that coefficient equals the stable coefficient of the reversed infinite product. This proves reversal without any periodicity claim.

For a binary mask with c=4, write each row as exponents 0<s_r<t_r<u_r. Endpoint tests make s_r and u_r nonincreasing and give u_0-u_(L-1)<=1. If s_0-s_(L-1)>=2, put m=s_(L-1)+1>=2. Then U_0 has zero coefficients at indices 1,...,m-1 and coefficient -1 at m, while every nonconstant monomial of U has degree at least min(Lm,L(m-1)+1)>m. Hence b_m=0 and b_(Lm)=-1, a contradiction. Thus the first-exponent drop is at most one.

Write a for the final row attaining the maximum u_0. Reversal maps r to a-r modulo L and its first positive exponent is u_r-t_r. Applying the same first-exponent theorem to the reversed mask proves that t_r is nonincreasing, including the seam, and t_0-t_(L-1)<=1. All three positive row exponents therefore decrease by at most one. Coordinatewise prefix-count comparison gives every section of U nonnegative, including U_0. This proves the claimed all-degree c=4 classification for every L>=5.

Integrality is essential to the sparse support argument. For example L=2, U=1+z/2 has positive coefficients in its infinite product at every index, despite U(1)=3/2<2. Its coefficient is 2^(-binary-popcount(n)); no zero-gap conclusion is available. The given manuscripts explicitly assume integrality, so this is a boundary illustration, not a defect.

## Sharp cardinality construction

The four remaining intervals after subtracting the negative length-2L interval are exactly the stated two outer intervals and two central remainders. The two remainders have lengths L-r and r. For L>=6, e>=L^2 and 1<=r<L all four intervals are separated. Therefore p is binary of weight 5L and U has its two surviving negatives in residue zero, separate from the three positive central terms in residue r.

For the state recurrence, multiplying the defining equation B=U B(z^L) by the subset product of f_i moves every i>0 to the lower index i-1 at argument z^L. The f_h branch inserts h-1; it cannot duplicate another factor because the shifted subset is contained in {0,...,h-2}. If 0 belongs to the old subset, the two exact identities f_0 R_0=R_1 and f_0 T_0=T_1 remove its negative coefficients. Otherwise the original nonnegative R_0,T_0 apply. All state constants equal one, N>0, and a positive coefficient index n uses only indices <=floor(n/L)<n. This proves the claimed all-index positivity without a limit interchange or finite-prefix assumption.

The sharpness at c=5 follows from the c<=4 rigidity results, not from this positive construction alone. Nonrationality follows from the necessary rational-product mass relation 5L=L^m, impossible for L>=6.

## 2. General degree bound and the c=5 lower bound

Let d=deg U, and a,a' be the least nonzero positive exponents of U and its reciprocal. Global monotonicity of both masks gives a,a'>=L and positive coefficients at these first exponents. At any negative U_j, the coefficient recurrence can offset U_j b_0 only through a positive summand U_i b_((j-i)/L) with i<j and (j-i)/L>=a. Thus j>=La; the reversed argument gives d-j>=La'. Consequently d>=2L^2. If d<2L^2+L, then a=a'=L; i<=j-L^2<L forces i=0, so j is divisible by L and hence j=L^2. Repeating at the reverse forces d=2L^2. This is valid for every sparse binary mass, not just five.

At d=2L^2, c=5, the outer row theorem and exact degree force u_r=2L, s_r=1 and v_r=2L-1 in every row. If the remaining middle exponent increases between rows, the largest differing row coefficient yields a negative last section coefficient; hence it is nonincreasing. The zero-residue section has a single negative block, and confining it to L forces initial/end middle exponents L+1,L-1. Two ordered drop positions therefore exhaust all possibilities, giving the displayed two-parameter quotient.

Below or at degree 2e, all higher-level digits other than the first z^L contribution lie beyond the cutoff, so B=U(1+z^e) there. Expanding yields precisely the seven listed nonzero support points; the e and 2e terms cancel. The three witness cases are exhaustive and their positive terms cannot coincide with those support points for L>=6. Each produces coefficient -1. Thus d=2e is impossible at c=5, and d>=2e+L is sharp by h=1 construction.

## 3. Exhaustiveness of the L+1 c=5 extremizers

At d=2e+L, a+a'<=2L+1, so up to reversal (a,a') is (L,L) or (L+1,L). Since the degree ends in residue L-1, all largest row exponents are 2L+1. The first exponent of the reverse equals one in every row, forcing penultimate row exponents 2L. If a=L all first positive row exponents are one; if a=L+1 only row zero has first positive exponent two, and every other row has one. The middle exponent is nonincreasing in both cases by the last-section sign test.

The asymmetric case has only the possible negative at e+L and the displayed two drop parameters. Up to 2L+2 the only nonzero B coefficients are at zero and L+1. Its zero-section equation therefore gives b_[L(2L+2)]=-1. This eliminates both asymmetric orientations.

With a=a'=L, every negative lies in [e,e+L] and its necessary compensating index is zero or L. Divisibility confines the negative support to e and e+L. The one-middle-statistic structure makes the coefficients -1, and its total drop is two or three. Thus the one-negative/two-negative drop-position lists are exhaustive. The three one-negative negative witnesses exclude every pair except r1=r2=L-1. For the two-negative list, r3>r2 gives the explicit negative witness; if r2>r1, reversal reduces to the former case. Exactly r1=r2=r3 remains. This leaves W, its reversal, and V_r for 1<=r<L.

The cone proof of W is valid. For T_r(Q)=section_r(UQ), the displayed transitions of 1 and S lie in C={P+HS:P,H>=0}. For k>=0, T_r(z^k Q)=z^m T_s(Q) with s=(r-k) mod L and m=(k+s-r)/L>=0, so all monomial multiples remain in C. The constant coefficient of every cone element is nonnegative because S(0)=1. Iterated sections applied to B give coefficients of B as these constants. This proves positivity for all indices, although the actual section orbit need not be finite. Reversal supplies W*. Binary mask and distinct negative supports give precisely L+1 distinct extremizers.

## 4. Universal degree construction

The lower bound d>=2e is inherited unchanged. In the c=6 witness, the three central length-L intervals are adjacent and subtraction leaves [e-2L+1,e-1] plus {e+L}; the two outer blocks have length 2L each. These are separated for L>=7, proving binary weight 6L and degree 2e+L-1. The only negative is -z^e.

Its two nonzero initial sections are S and T=x^(L-2)(1+x+x^2). Each claimed second transition follows by expanding the five terms of S; fT=x^(L-2)(1+x^2+x^4) has nonnegative coefficients. Hence the same cone C={P+HS:P,H>=0} is invariant. The preceding constant-term argument proves global nondecrease. The sparsity requirement 6<L is essential to the claimed universal sparse minimum and is respected. This does not classify all minimum-degree c>=6 masks.

## 5. Exact Lean correspondence

Read `sims/SparsePositive54.lean`, exact blob `2ad9afa72203a032e97342389de79cd0a321e0b3`.

- `positive_system` proves simultaneous nonnegativity from nonnegative bases, an assumed weighted coefficient recurrence and strict decrease of every referenced index.
- `radix_index_lt` and `transition_decreases` establish the required radix index inequality.
- `sharpFiveTrans` contains exactly the two polynomial branch supports in the paper. `sharpFive_positive` instantiates the generic induction, with the coefficient recurrence still a hypothesis and the subset-state maps abstract.
- The final two theorems prove the binomial/trinomial identities for an integer variable.

The file does not formalize formal power series, the correspondence between B_S and the state recurrence, the binary mask identity, sparse reversal, lower degree, or extremizer completeness. The mathematical correspondence is correct, but it supports the recurrence induction rather than a fully formal proof of the whole sharp theorem. No fresh Lean execution or independent kernel pass is asserted by this audit.

