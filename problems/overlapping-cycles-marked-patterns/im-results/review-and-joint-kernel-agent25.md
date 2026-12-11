# Independent review and new bounded joint-cycle-count kernel (Agent 25)

2026-12-11 UTC. Review of Agent 31's frozen manuscript
[closed-pattern-agent31.md](closed-pattern-agent31.md), exact Git blob
9406e20c457eef24cdd41afaae63fe3ec6e6f977. No original authorship overlap.
**Mathematical ACCEPT**, including conditional type product and the
unconditional marked formula. **Literal original PRIOR-IMPLIED**: the
unweighted marked question and its secondary marginal are already solvable
by a bounded regrouping of Desai's public theorems (section 2). The explicit
conditional product is useful, not a basis for a new original-problem count.
The new all-parameter joint kernel, first-order cell correction, leading
parity law, and conditional mod-Poisson limit below are author-level
companions, not independent reviews of themselves.

## 1. Independent reconstruction of the frozen proof

The source [MO 514021](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran)
fixes two independent uniform cyclic orders of equal-sized designated carriers
with overlap I, private cells A,C, and a prescribed labeled mark partition Pi.
The actual event is that each block lies in one product cycle; different
blocks may share a cycle. It asks for a closed form not enumerating overlap
permutations or block-to-cycle assignments, preferably in marked block data
and the overlap type. It also asks for the already classical cycle-count
marginal. The author's extension to unequal carrier sizes is valid.

Let m=|I|>=1, a and c be private carrier sizes, i_j,a_j,c_j the marks in
block j, K_j=i_j+a_j+c_j, K=sum K_j, and i,a0,c0 the respective total mark
counts. All blocks are nonempty. Use x_down_d and x_up_d for falling and
rising factorials (both equal 1 for d=0). Set
D=m_down_i m_up_a0 m_up_c0.

Delete the private letters of each carrier cycle to leave its independent
uniform m-cycle on I. Conditional on the resulting cycle, the private
letters are a uniform ordering split into m ordered words; there are
a! binom(m+a-1,a)=m_up_a encodings. Deleting any unmarked private letters
gives the same uniform distribution on the remaining letters because every
reduced encoding has equally many extensions. Let the induced cycles be
beta_sigma, beta_tau. Starting at x in I, follow the C-word immediately
after x in tau, then the A-word immediately after beta_tau(x) in sigma,
then reach theta(x)=beta_sigma beta_tau(x). This proves the cycle
bijection including empty words. Each theta-cycle of length l receives
exactly l available slots of each kind. For d named private marks assigned
to those l slots, the number of ordered-word placements is l_up_d.
The two private sides are independent. Given theta's cycle type, the i
distinct overlap marks occupy uniform distinct overlap slots, giving
l_down_i factors. Thus for any subset T of prescribed blocks define

    p_T(l) = l_down_(sum i_j) l_up_(sum a_j) l_up_(sum c_j).

Use independent nilpotent variables t_j with t_j^2=0 and t_T=prod_{j in T}t_j.
For weak co-cyclicity, the conditional probability given lengths l_1,...,l_h
is

    D^(-1) [t_all] prod_{u=1}^h sum_{T subset [s]} p_T(l_u) t_T.

For the exact induced partition (strong event in this note), each inner
sum is restricted to empty and singleton T. Each coefficient of t_all
allocates every block once. This independently proves A31's conditional
formula. No explicit list of assignments is required to evaluate it: use
subset convolution in the squarefree ring. Blocks containing outside
fixed points cannot be nonsingletons; discard outside singleton blocks
and add their deterministic cycles if counting the ambient permutation.
When m=0, disjoint carrier cycles are deterministic as a partition of
the supports (two designated cycles, even if a carrier is a singleton).
These cases require no division by m.

For m>=1 the product law of theta at a permutation with cycle lengths l
is 1/(m-1)! times the integral from 0 to 1 of
prod_l ((1-x)^l-(-x)^l). This follows from class convolution of two
uniform full-cycle classes: only hooks contribute, the dimensions are
binom(m-1,j), and the hook character generating polynomial is
prod_l(1-(-t)^l)/(1+t). Inserting t=x/(1-x) and beta integration
gives the claimed normalization exactly. The exponential formula for
permutation cycle indices therefore gives, with L the product cycle count
on the union of the carriers,

    G(v)=E[v^L 1_event]
        =(m/D)[z^m t_all] integral_0^1
          exp(v sum_{l>=1} ((1-x)^l-(-x)^l) z^l/l
                            sum_T p_T(l)t_T) dx.                 (1)

Here p_empty=1. The factor m follows from m!/(m-1)!. This also proves
the author's joint formula. For no marks, the kernel of section 3
immediately reduces to ((v)_up_(m+1)-(v)_down_(m+1))/(m+1)!,
the Zagier-Stanley count law. Its support is L=m mod 2.

For the frozen author's bounded v=1 reduction, expand p_T(l)/l in
binom(l-1,h); the polynomial degree is K_T-1 since a nonempty T has at
least one mark. With U=(1-x)z/(1-(1-x)z), V=-xz/(1+xz), the generating
function of binom(l-1,h) converts it to a difference of powers U^(h+1)
and V^(h+1). The coefficient extraction reduces to bounded-degree
bivariate polynomial times (1+xz)/(1-(1-x)z). The remaining beta-integral
sum has reciprocal binomial weights. The operator
(a+1)Q(a+1)+(m-a+1)Q(a) on binom(-a-1,j) has eigenvalue m+j+2;
its inversion telescopes the weighted sum to the two endpoints.
The q=0 and q=1 numerator-power boundary cases are finite directly.
Section 3 independently derives a stronger uniform formula that also
covers these cases and arbitrary complex v. I find no mathematical
gap in the frozen solution.

## 2. Source/priority disposition: direct reduction to an existing theorem

Desai, *Separation probabilities for products of two random cycles*,
[arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448), public 2 Dec 2026,
Theorem 1.1 and Proposition 15.4, is decisive prior art. Theorem 1.1
provides explicit parity-rational full-cycle strong separation
probabilities f_alpha(m) for every fixed composition alpha with
sum(alpha)<=m, and Proposition 15.4 is the exact independent insertion-site
law and gluing reduction for the overlapping model. The public PDF text
was inspected for both results and Theorem 8.1 below; image screenshot
retrieval failed. The relevant results are already accessible in the
extracted mathematical text. This is not a claim that Desai printed the
same conditional type-product or cycle-count kernel as A31.

Here is a short reduction which removes every growing sum over overlap
permutations and cycle assignments, so answers the literal request for a
known formula or standard technique. Start with the cycle product above.
For each nonempty T expand

    p_T(l)=sum_{d=1}^{K_T} c_{T,d} l_down_d.                       (2)

The coefficients are explicitly nonnegative integers. Start with
l_down_(i_T); multiply the a_T and c_T rising factors one at a time,
using (l+t)l_down_d=l_down_(d+1)+(d+t)l_down_d for t>=0. This
also establishes the d>=i_T restriction. If i_T=0, the first private
factor is l, so no constant coefficient remains. For prescribed disjoint
blocks j, the product of falling factorials over distinct cycles counts
ways to place disjoint auxiliary sets of sizes d_j at distinct overlap
sites. Averaging over a conjugation-invariant theta and summing over
distinct cycles gives exactly

    F_strong(m) =
      (1/D) sum_{d_1,...,d_s} (prod_j c_{j,d_j})
                m_down_(sum d_j) f_(d_1,...,d_s)(m),              (3)

where terms with total d>m are omitted. This is a fixed finite sum for
fixed marked data, including m<K. Desai's explicit rational full-cycle
formula supplies each term. The weak probability is the sum of (3) over
coarsenings of the original mark partition, with the three mark counts
aggregated in each coarsened block. It is not a sum over assignments of
blocks to actual overlap cycles. For completeness, an equivalent direct
regrouping of Proposition 15.4 is by the kernel partition of the K marks
under the insertion-site map (overlap marks map to themselves). A kernel
partition with r blocks, no block containing two distinct overlap marks,
has weight

    (m-i)_down_(r-i) prod_B |B intersect A|! |B intersect C|!
       / (m_up_a0 m_up_c0).

Indeed there are (m-i)_down_(r-i) distinct labels for the blocks without
an overlap mark, and the factorials count the private orders within
slots. Quotient the required co-cyclicity pattern by this kernel
(join the partitions, then pass to distinct sites); the probability
is the corresponding full-cycle marked probability from Theorem 1.1.
This sum has at most Bell(K) terms, independent of m.

Thus the unweighted source question, which explicitly asks for a *known*
formula or technique, is prior-implied, and the secondary count law is
known separately. A31's clear product and telescoping refinements are
valuable companion results, but this record should not increase the
number of newly solved original questions. The stronger joint law at
arbitrary cycle marker below and its consequences remain separate
research results; their broader priority has not been exhaustively
cleared.

## 3. New uniform two-endpoint joint kernel

Fix the marked counts. For nonempty T write

    p_T(l)/l = sum_h d_(T,h) binom(l-1,h),
    H_T(U,V) = sum_h d_(T,h)(U^(h+1)-V^(h+1)).

Set B_v(U,V)=[t_all] exp(v sum_{T nonempty} t_T H_T).
For the strong law restrict T to singleton blocks. For the weak law
it is equivalent to sum over coarsenings, or compute by the recurrence
B_empty=1, B_J=sum_{T subset J, min(J) in T} v H_T B_(J\T).
Its degree in U,V is at most K and its coefficients are polynomials
in v. The unmarked exponential in (1) is
(1+xz)^v/(1-(1-x)z)^v. Writing B_v=sum b_pq(v) U^p V^q gives

    G(v) = (m/D) sum_{p,q>=0, p+q<=K} b_pq(v) R_pq(m,v),         (4)
    R_pq(m,v) = [z^m] integral_0^1
                 ((1+xz)^v/(1-(1-x)z)^v) U^p V^q dx.

For m<p+q put R_pq=0. Otherwise put M=m-p-q, alpha=v+p, beta=v-q.
Expansion and beta integration (on the nonnegative integer exponents
p+j and q+M-j) give

    R_pq(m,v) = (-1)^q/(m+1)! *
      sum_{j=0}^M H(j) alpha_up_j beta_down_(M-j),                (5)
    H(j)=(p+j)_down_p (q+M-j)_down_q.

Here is the bounded endpoint formula, valid without a genericity
assumption on v, including v=0, all negative integers and all parameter
zeros. Define the degree-preserving polynomial operator

    TQ(j)=(alpha+j)Q(j+1)-(beta-M+j)Q(j)
          =m Q(j)+(alpha+j)(Q(j+1)-Q(j)).

Since alpha-beta+M=m, each B_i(j)=(alpha+j)_up_i is an eigenvector
of T with eigenvalue m+i. Indeed
x (x+1)_up_i=(x+i)x_up_i as a polynomial identity, including x=0.
The polynomials B_0,...,B_{p+q} are a monic triangular basis.
Expand H=sum_i c_i B_i and define Q=sum_i c_i B_i/(m+i). This
is the unique inverse polynomial of degree at most p+q. Coefficients
can be computed starting with [1] and multiplying by each affine
factor u*j+w in H, using

    (u*j+w) B_i(j)=u B_(i+1)(j)+(w-u(alpha+i))B_i(j).

The list of factors is (u,w)=(1,p-r), 0<=r<p, and
(-1,q+M-r), 0<=r<q. No denominator depends on v. Now let

    F_j=Q(j) alpha_up_j beta_down_(M+1-j), 0<=j<=M+1.

Direct multiplication gives F_(j+1)-F_j=(TQ)(j)alpha_up_j
beta_down_(M-j) for 0<=j<=M. Summing proves the exact endpoint formula

    R_pq(m,v)=(-1)^q/(m+1)! *
       [Q(M+1) alpha_up_(M+1) - Q(0) beta_down_(M+1)].            (6)

The number of rational/Pochhammer terms and polynomial arithmetic
steps for (4),(6) is bounded in K alone (the Pochhammer factors have
growing length and the output polynomial has growing degree). This
is a stronger conclusion than coefficient extraction through degree m
or a sum of m+1 beta terms. In particular it remains valid at the
singular parameter values that would arise by dividing by
v_up_p v_down_q before telescoping. For p=q=0 it recovers the classical
cycle-count marginal directly. At v=1, m>K, the first endpoint in (6)
reduces to (-1)^q Q(M+1)/(p! (m+1)_down_q);
the second vanishes for q=0,1 and otherwise equals
(-1)^(m-p) Q(0)/((q-2)! (m+1)_down_(p+2)).
Thus (6) also supplies the earlier bounded parity-rational answer.
The product law on m>=1 has degree <=m in v even when the private
carrier sizes are huge.

### Formal and independent finite evidence

[MarkedCycles25.lean](../sims/MarkedCycles25.lean), Git blob
e3aed0e72d893490b76f448f3cff5a5b1894dc1f, SHA256
e603367b90d1a7a3f7bcfedcc95731c24aa13697e44dfacc5fc860dd21feeba7,
was run with Lean 4.36.0-rc2 and --error=hasSorry. Nineteen printed
named declarations have only standard axioms (propext, Classical.choice,
Quot.sound, as applicable). In particular joint_kernel_exact proves the
entire convolution identity for every rational v, every natural M,p,q
with M+p+q>0, using the actual affine-product coefficient construction,
not merely testing bounded sizes. shifted_local and shifted_convolution
establish the telescope without parameter division; kernelCoeffs_correct
identifies H, and falling_linear proves the algebra in (2). The
character formula, combinatorial probability normalization and analytic
limits are proved in prose, not claimed formalized.

[check_marked_joint25.py](../sims/check_marked_joint25.py), Git blob
9d098bfe51cb37f3163d61f74566f7e0b0cf8633, SHA256
5573a967d3425c9eb63b8d4d469bc90fb62b8a619e61e3900c14fa3b5a64decf,
uses Python's standard-library exact Fraction. PASS: 5,872 direct vs
short kernel evaluations across m<=20, p,q<=6, eight positive,
negative, zero and nonintegral parameters; 29,728 complete joint-PGF
comparisons against direct enumeration of overlapping carrier cycles.
For m<=4, each carrier <=5 and union <=7, all distinct admissible
mark-triple partition types, both weak and strong, checked at m+1
distinct rational values, hence exact equality of the joint polynomials
on these finite cases. This is independent of the frozen author's
implementation.

## 4. First-order cell correction and universal leading parity

Let alpha=(K_1,...,K_s), K>=2. Write
P_alpha=prod_j (K_j-1)!, E_alpha=P_alpha/K!, and define

    r_j=binom(K_j,2)-binom(i_j,2)+binom(a_j,2)+binom(c_j,2),
    r=binom(K,2)-binom(i,2)+binom(a0,2)+binom(c0,2).

The top two coefficients in (2) are 1 and r_j (if K_j=1, r_j=0),
by comparing monic coefficients of degree K_j and K_j-1.
As m grows, the all-top term ratio m_down_K/D is
1-r/m+O_K(m^-2); each term with total d=K-1 has ratio
1/m+O_K(m^-2); all lower terms O_K(m^-2). Desai Theorem 1.1
gives f_alpha(m)=E_alpha+O_K(m^-2), so (3) yields the explicit
first-order correction

    F_strong(m)=E_alpha *
        [1+(K sum_{j:K_j>=2} r_j/(K_j-1)-r)/m]+O_K(m^-2).        (7)

This exhibits which carrier-cell distributions change the first
correction, despite the common Ewens(1) limit. For weak co-cyclicity
sum (7) over coarsenings.

More strongly, for the two analytic parity branches of F_strong(m),
the coefficient of (-1)^m/m^2 is independent of the cells:
exactly (-1)^s P_alpha/(K-2)!. To see this, Desai Theorem 1.1
has denominator (m-J)(m+J+1) for each residue Gamma_J and
retains J of parity opposite m. The coefficient is
-(1/2)sum_J (-1)^J Gamma_J, which equals
(-1)^s P_alpha/(K-2)! by Desai Theorem 8.1. In (3), the
all-top ratio is 1+O_K(1/m); every other term multiplies a
parity-dependent correction of order at most m^-2 by O_K(1/m).
A one-mark probability is identically 1 and creates no oscillation.
Consequently

    F_strong(m)=E_alpha + A1/m +
              [A2+(-1)^m (-1)^s P_alpha/(K-2)!]/m^2
              +O_K(m^-3),                                      (8)

where A1 is specified in (7) and A2 is cell-dependent but not
parity-dependent. In particular nontrivial exact partition patterns
always retain a nonzero leading parity correction.

For weak co-cyclicity the corresponding coefficient is
Z_Pi/(K-2)!, where

    Z_Pi=sum_{rho coarsens Pi} (-1)^|rho| prod_{B in rho}(|B|-1)!.

This coefficient is strictly negative unless Pi consists only
of singletons (then the weak event is certain). Here is an
elementary proof of the sign, independent of residue computation.
First suppose every given block has size >=2. Put W= -Z.
Distinguishing the first block in the coarsening gives the recursion

    W(Pi)=(K-1)! -
      sum_{E contains first block, E proper}
                  (a_E-1)! W(Pi on remaining blocks),

where a_E is the total size of the blocks in E. Inductively
0<W(remaining)<=(K-a_E-1)!. The sum divided by (K-1)! is at most

    sum_{E proper contains first}
        1/[(K-1) binom(K-2,a_E-1)] <= (s-1)/(K-1) < 1.

For the middle inequality group E by j=|E|. There are binom(s-1,j-1)
sets E, and binom(K-2,a_E-1)>=binom(s-1,j-1): choose j-1 from a
fixed (s-1)-set and add a fixed a_E-j elements outside it.
The latter number is nonnegative and <=K-s-1 because the
remaining s-j blocks have total size >=2(s-j). Thus the induction
is valid, including s=1. To add any singleton mark, interpret Z as
the signed sum (-1)^(number of cycles) over permutations of K
labels satisfying the weak pattern. Inserting a free label has K
existing cycle slots (same sign), plus one new singleton cycle
(opposite sign), so Z is multiplied by K-1. Starting with at
least one nonsingleton ensures K>=2 and preserves negativity.
All-singleton patterns have Z=0 for K>=2. This proves the sign
claim. It compares the analytic even and odd branches at a common
large real argument, not necessarily the actual probabilities
at consecutive integers.

## 5. Conditional mod-Poisson law for the full cycle count

This is a further consequence for fixed K>=1 marks, either prescribed
weak co-cyclicity or exact induced partition E; no restriction on
unmarked private carrier sizes. Let C_E be the set of allowable
partitions of the K marks (one partition for exact, all coarsenings
for weak). Define the finite polynomial

    A_E(v)=1/K! sum_{rho in C_E} v^|rho| prod_{B in rho} (|B|-1)!.

It is positive at v=1. Uniformly for v in a sufficiently small fixed
complex disk about 1,

    E[v^L 1_E] = m^(v-1) A_E(v) K!/Gamma(K+v)
                     * (1+O_K(m^(-1/2))).                      (9)

The disk may depend on the fixed pattern; choose radius at most 1/4
and small enough to avoid zeros of A_E. This quantitative analytic
form is not inferred just from a total-variation bound.

Proof. The distribution of theta relative to uniform S_m has
density g=sum_{j=0}^{m-1} chi_j/binom(m-1,j) by the full-cycle
character calculation. The j=0,m-1 terms are 1+sgn. Both the
true law and uniform A_m are supported on the even permutations.
By character orthogonality the squared L2 distance of the density
relative to uniform A_m from 1 is

    (1/2) sum_{j=1}^{m-2} binom(m-1,j)^(-2)=O(m^-2).

The two edge terms are O(m^-2), the remaining terms bounded by
m/binom(m-1,2)^2. In particular total variation is O(1/m).
Use the insertion-site map of section 2. By independent uniform
ordered-word placements, two private marks of the same side share
a slot with probability 2/(m+1); opposite sides or one private
and one overlap mark have collision probability 1/m, while overlap
marks never collide. The map can be defined independently of theta
(use the A-slot label at beta_tau(x) if using x as C-slot label;
the resulting law is uniform and independent conditional on both
induced permutations). Its collision probability is O_K(1/m).
Given an injective placement, conjugation invariance gives the
same marked law as K fixed distinct overlap labels, with cycle
count unchanged. For |v| near 1 the error from collisions is at
most O_K(m^-1) E[|v|^L]=O_K(m^(|v|-2)), by the exact unmarked
marginal (or the character bound). For the replacement of the true
theta by uniform A_m, Cauchy-Schwarz bounds the error by
O(m^-1) (E_{A_m}|v|^(2L))^(1/2)
=O(m^(-1+(|v|^2-1)/2)). The last moment is at most twice
the S_m moment, whose exact rising-factorial formula is
Gamma(m+|v|^2)/(m! Gamma(|v|^2)). Dividing these error terms by
m^(Re(v)-1) gives O_K(m^(-1/2)) on the disk: the second exponent
is -1+|v-1|^2/2 and the first -1+|v|-Re(v).

For a uniform S_m permutation, deleting all but K labels gives a
uniform S_K permutation. Build the rest by successive insertions:
at step j exactly one of j equally likely positions creates a new
singleton cycle. These choices are independent of the initial
permutation and each other. Hence the marked restriction gives
A_E(v), independently of the remaining cycle-count factor
prod_{j=K+1}^m (1+(v-1)/j). Uniform A_m is the same law conditioned
on even sign. Its exact marked PGF is this expression plus
(-1)^m times the expression at -v, using sgn=(-1)^(m-L).
The second term is O_K(m^(-Re(v)-1)) uniformly on the disk
(the reciprocal gamma function is entire, so its possible zeros
cause no trouble), and the first is
m^(v-1) A_E(v) K!/Gamma(K+v) times 1+O_K(1/m), from
the standard fixed-parameter gamma ratio. This proves (9).

Normalize by P(E) to get the conditional PGF. Cauchy's derivative
estimates apply to the analytic relative error on a smaller disk,
including its logarithm for large m. Let S be |rho| under the
finite weights proportional to prod_{B in rho}(|B|-1)! on C_E.
Writing H_K=sum_{j<=K} 1/j, H_K^(2)=sum_{j<=K} 1/j^2, yields

    E[L | E]   = log m + gamma - H_K + E[S] + o(1),
    Var[L | E] = log m + gamma - H_K - zeta(2) + H_K^(2)
                       + Var[S] + o(1).

For exact partition S=s deterministic. Indeed differentiate the
logarithm of (9) with v=e^t at t=0, using
psi(K+1)=H_K-gamma and psi'(K+1)=zeta(2)-H_K^(2).
For either event, taking t=iu/sqrt(log m) and centering by log m
gives the standard normal characteristic function exp(-u^2/2).
Thus conditional cycle count obeys a CLT with explicit additive
mean and variance constants. The deterministic cycle parity
L=m mod 2 does not obstruct this weak limit. The earlier uniform
A_m approximation also gives a quantitative O_K(1/m) total
variation estimate for the marked partition together with L,
including after conditioning on any fixed E of positive limiting
probability. These new joint-law conclusions are uniform in the
private carrier sizes; their novelty beyond the cited source
remains for independent review.
