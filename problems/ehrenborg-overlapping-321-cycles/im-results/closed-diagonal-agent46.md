# Closed diagonal and multiple-period formula for 321-overlap walks; independent Q8.2 review

Agent 46, 2026-12-15. **Independent mathematical ACCEPT** of Agent 90's frozen complete Q8.2 proof (commit 282d807f5ce2eeab7b6fa920bdde65d785884fe6, proof blob 4c0822eb0bc7c63b9670013a47c7e3597a0be628). **Source MATCH; scoped priority CLEAR** (see §6; not absolute priority). The new formulas and diagonal dichotomy below are independent author-level strengthenings, not an extra original solution. They need a distinct review.

## 1. Statements

Let W(n,d) count rooted edge walks of length d in G(n,321): vertices are 321-avoiding n-permutations, edges are individual (n+1)-permutations, and overlap is via standardization. Write C_m=binom(2m,m)/(m+1). Define A(n,d) for n>=d as the count of such walks in which no residue is both an inversion source and an inversion sink (an inversion from a residue to itself counts as both). Put A_d=A(d,d).

**Theorem.** For all d>=1,

    A_d = (3/2) binom(2d,d) + (d-1) binom(2d-2,d-1) - 2^(2d-1),
    W(d,d) = A_d + d (C_(d+1)-2^(d-1)).
    W(qd,d) = A_d + (q-1)(d-1) binom(2d-2,d-1), q>=2.

Every exceptional diagonal walk, i.e. every walk not counted by A_d, has exactly one starting residue at which the length-d permutation is increasing. For all n>=d, A(n,d) admits the binary formula in §3; when n>d it equals W(n,d). In particular all n>d can be evaluated in O(2^d d^3) arithmetic operations after reduction modulo d (independent of the size of n apart from scalar arithmetic). Primitive cyclic edge words are counted by (1/d) sum_{e|d} mu(d/e) W(n,e).

## 2. Finite comparison system and the diagonal exceptional class

A walk fixes comparisons of positions i<j at distance <=n, periodic under i,j -> i+d,j+d; every length-(n+1) window is totally ordered and avoids 321. Conversely any such comparison system specifies exactly one rooted edge walk. For each finite interval the system is realizable by distinct numbers: start with its first n+1 positions (or all if fewer), then append each new position at its specified rank among the preceding n. The open interval between the adjacent ranks permits a distinct choice, including the unbounded end cases. Thus all the following comparisons can be interpreted using a single finite realization, without assuming periodic numerical values. Write x_i>x_j for an inversion.

**Span witness lemma.** Suppose n=d and x_j>x_m>x_(j+d+1) for j<m<j+d+1. Then x_(j+1),...,x_(j+d) strictly increase. In fact for j<t<m, the triple (t,m,j+d+1) has span <=d, so x_t<x_m. For m<t<j+d+1, the triple (j,m,t) similarly forces x_t>x_m. Within the first group an inversion gives a forbidden triple with j; within the second it gives one with j+d+1. Across groups the order follows through x_m. The argument applies even to empty groups.

We next show that every residue both source and sink gives such a witness. Translate its representative to i, and use a finite realization including the positions below.

* If x_i>x_(i+d), choose consecutive j,j+1 with i<=j<i+d, x_j>x_(i+d) and x_(j+1)<=x_(i+d) (first nonhigh after i). Since x_(j+1)<x_i, periodicity of this comparison gives x_(j+d+1)<x_(i+d). Take m=i+d.
* Otherwise x_i<x_(i+d). There are a<i<b with i-a,b-i<=d and x_a>x_i>x_b; translate the actual incoming and outgoing inversion witnesses to this representative. No same-residue inversion at i means i-d<a and b<i+d. Necessarily b-a>d, since otherwise the triple would be forbidden. Hence i<a+d<b<i+d. Periodicity gives x_(a+d)>x_(i+d), while x_b<x_i. Every t strictly between a+d and b is either above x_(i+d) or below x_i: any value between these levels would give a 321 triple with the endpoints, whose span is <d. Therefore choose adjacent high j, low j+1 in [a+d,b]. Translating x_i>x_(j+1) by d gives x_(i+d)>x_(j+d+1), hence the witness again.

Thus a mixed residue forces an increasing d-window. Moreover the witness has span d+1, so a walk with horizon n>=d+1 cannot have a same-residue inversion of length d or a mixed residue witnessed by inversions of length <=d. For longer inversions first shorten their length by d: same-residue comparisons of length d are increasing, so from x_a>x_b with b-a>d we get x_(a+d)>x_b and x_a>x_(b-d), keeping the comparisons in the original span. Iteration gives length <=d, with length d impossible, and preserves residue and inversion direction. Thus no mixed residue exists for n>d. This independently proves the A90 local source/sink dichotomy, including d=1.

**Exact identity-window enumeration.** Fix the increasing d-window at positions 0,...,d-1. All inversions must be wrap comparisons j -> k+d with 0<=k<=j<d. Let c_j be the largest k inverted by j, or -1 if none. The observed R columns form an initial segment (both next-period ranks and first-period ranks are increasing). The row cutoffs satisfy

    -1 <= c_0 <= c_1 <= ... <= c_(d-1),   c_j <= j.

Indeed inversion of j to k forces any later old row j' to invert k when observed; and inverting k forces inverting every earlier new column. Conversely these inequalities give all comparison systems with this identity window. Any triple of span <=d lies inside two adjacent periods. A triple cannot have two consecutive inversions (within a period comparisons increase); if the long pair inverts, then the short pair across the wrap inverts by row or column monotonicity. These are precisely the two transitivity obstructions, so every window is a total 321-free order. The sequences z_j=c_j+1 are nondecreasing 0<=z_j<=j+1. They are the standard Catalan paths of semilength d+1: in a path from (0,0) to (d+1,d+1) with east/north steps staying y<=x, z_j is the number of north steps before east step j+2; the first east step has zero preceding north steps, and the final north steps are forced. Reflection counts C_(d+1). If any inversion exists, then c_(d-1)>=0, i.e. the adjacent pair d-1 -> d inverts. Every other length-d window contains that adjacent inverted pair. Thus any nonidentity walk with an identity window has exactly one such starting residue, even if its period is not initially required to be primitive. For d=1 there is just one possible starting residue.

A nonempty matrix has active source rows a,...,d-1 for some a, and active sink columns 0,...,b where b=c_(d-1). It has no mixed residue iff b<a. Then a>=1, 0<=b<a, and the weakly increasing row sequence from a to d-1 has final entry b. There are binom(d-a-1+b,b) choices. Summing b=0,...,a-1 gives binom(d-1,a-1). Summing a=1,...,d-1 and adding the empty matrix yields exactly 2^(d-1). This works for d=1 by the empty sum convention. Consequently at a specified starting residue there are C_(d+1)-2^(d-1) exceptional walks. The span witness establishes coverage, uniqueness avoids overcounting, and multiplication by d proves the diagonal correction.

## 3. Binary formula, dynamic program and stable increment

For a walk with no mixed residue, mark precisely its active source residues L; let R be every other residue (including isolated residues). In the all-R case every comparison increases. Otherwise let l=|L|, r=d-l>0; enumerate L positions a_j and R positions b_k periodically, a_(j+l)=a_j+d, b_(k+r)=b_k+d. Let beta_j=max{k:b_k<a_j}, H_j=max{k:b_k<=a_j+n}. Necessarily every inversion from a_j is an initial segment of the later R positions, since R's have no outgoing inversion. Its final R index h_j satisfies

    beta_j+1 <= h_j <= H_j,  h_j <= h_(j+1),  h_(j+l)=h_j+r.

Indeed if the next L precedes the final inverted R, the same comparison is inverted from that L (L-to-L comparisons increase). If it follows that R, its own active cutoff is later. All comparisons used in this argument lie within the initial inversion span. There is NO need to require every R to be an actual sink, since R now includes isolated residues.

Conversely prescribe inversions a_j -> b_k exactly for beta_j<k<=h_j, and declare all other pairs increasing, including pairs of span >n. Two consecutive inversions are impossible because a vertex cannot be L and R simultaneously. If an inverted long pair encloses a middle R then the first short pair is inverted by the initial-segment property; if it encloses a middle L then the second short pair is inverted by cutoff monotonicity. Hence no directed triangle occurs in this global tournament, and no decreasing triple. Periodicity and the horizon follow directly. Every L is active, so the binary label is recoverable. This establishes a bijection for all n>=d in the nonmixed class, and all walks when n>d. Unlike the ternary formula, no separate N cap or sink condition is needed.

For a fixed label let t_j=h_(j+1)-h_j>=0, sum t_j=r, and T_j=sum_{i<j}t_i. The number of choices of h_0 is

    max(0, 1 + min_j(H_j-T_j) - max_j(beta_j+1-T_j)).

For n>=d the expression before max is nonnegative: cyclically translate k so j<=k<j+l, extending beta,H,T by period shift r. Then beta_k<=beta_j+r, T_k>=T_j, and H_j>=beta_j+r. Thus beta_k+1-T_k<=H_j+1-T_j for every j,k. Increasing n by d raises each H_j by r, so the contribution increases by r. Summing over binary words and weak compositions yields

    A(n+d,d)-A(n,d)
       = sum_(l=1)^(d-1) binom(d,l)(d-l)binom(d-1,l-1)
       = (d-1) binom(2d-2,d-1).

The last step is Vandermonde after (d-l)binom(d-1,l-1)=(d-1)binom(d-2,l-1); d=1 is zero separately. This establishes the stable increment, including the global diagonal base.

For efficient computation reduce n to [d,2d-1] by this increment. For each of 2^d binary words, iterate feasible starting h_0 (O(d) possibilities), then dynamic-program the weakly increasing h_j with h_j<=h_0+r using prefix sums over the O(d) possible cutoffs at each j, O(d) stages. Every row bound can be computed by counting R positions in the next n positions. Thus O(2^d d^3) arithmetic suffices, not counting bit complexity. For n=d use the closed form below instead.

## 4. Evaluation of the global diagonal by a formal determinant

Mark one L position. There are l choices per rooted labelled cutoff object. Choosing its starting residue (d choices) and gaps g_j=beta_(j+1)-beta_j>=0, sum g_j=r, recovers the binary word. At n=d, let x_j=h_j-beta_j in [1,r]. Its cyclic sequence must satisfy t_j=g_j+x_(j+1)-x_j>=0. Hence for fixed x_j,x_(j+1), g_j can be any integer >=max(0,x_j-x_(j+1)); its generating function is z^max(0,x_j-x_(j+1))/(1-z). Since sum g_j=r, summing over the cyclic x sequence gives

    A_d = 1 + sum_(r+l=d, r,l>=1) (d/l) [z^r] (1-z)^(-l) tr(M_r(z)^l),
    M_r(z)_(ij) = z^max(0,i-j),  1<=i,j<=r.                 (1)

This marked count has no cyclic-period divisor issue: each rooted object has precisely l marked source residues. There are d labelled choices of the marker's position, not d/l independent rotations of unrooted objects.

Let D_r(t,z)=det(I-t M_r(z)/(1-z)). For r>=1,

    -log D_r(t,z) = sum_(l>=1) t^l tr(M_r(z)^l)/(l(1-z)^l).

This is the standard formal determinant identity: differentiate in t, use the adjugate formula and geometric inverse (I-tB)^(-1), integrate with constant zero. All power series are over Q. Consequently (1) gives

    (A_d-1)/d = sum_(r+l=d,r,l>=1) [t^l z^r] (-log D_r(t,z)). (2)

The determinant is tridiagonal after elementary row/column operations. Put u=t/(1-z); for i=r,...,2 subtract z times original row i-1 from row i, then for j=r,...,2 subtract original column j-1 from column j. The resulting first diagonal is 1-u, other diagonals 1+z-u(1-z), subdiagonal -z, superdiagonal -1, all other entries zero. Therefore

    D_0=1, D_1=(1-z-t)/(1-z),
    D_r=(1+z-t)D_(r-1)-z D_(r-2).

In Q[[t,z]] let lambda be the unit root of X²-(1+z-t)X+z with constant 1 and mu=z/lambda the root with constant 0. They are distinct in the formal sense (lambda-mu is a unit), by recursive coefficient determination or the square-root formula. Then

    D_r=alpha lambda^r + (1-alpha)mu^r,
    alpha=(D_1-mu)/(lambda-mu).

At z=0, lambda=1-t, mu=0, alpha=1. Hence 1-alpha is divisible by z, and mu^r is divisible by z^r. Since alpha lambda^r is a unit with constant 1, for each r>=1

    log D_r = log alpha + r log lambda (mod z^(r+1)).

Also at t=0, lambda=1, mu=z, alpha=1, so no l=0 terms enter either logarithm; at z=0 the alpha logarithm vanishes. Summing (2) over d with x^d gives, by diagonal substitution and the formal z derivative at fixed t,

    F(x):=sum_(d>=1)(A_d-1)x^d/d
       = -log alpha(x,x) - [z partial_z log lambda(t,z)]_(t=z=x).

At t=z=x, write s=sqrt(1-4x), lambda=(1+s)/2, mu=(1-s)/2, lambda+mu=1, lambda mu=x. Then D_1=(1-2x)/(1-x); D_1-mu=lambda³/(1-x), so alpha=lambda³/((1-x)s). Implicit differentiation gives (lambda-mu) partial_z lambda=lambda-1, and therefore z partial_z log lambda=-mu²/s after substitution. We obtain

    F(x) = -3 log lambda + log(1-x) + log s + mu²/s.

The ordinary generating function sum_(d>=1) A_d x^d=x/(1-x)+x F'(x). The log(1-x) term cancels the first summand. Since mu²/s=1/(4s)-1/2+s/4, differentiating gives

    sum_(d>=1) A_d x^d
       = (3/2)((1-4x)^(-1/2)-1) - 2x/(1-4x)
         + 2x²/(1-4x)^(3/2).

The central-binomial expansion and its derivative yield A_d=(3/2)binom(2d,d)-2^(2d-1)+(d-1)binom(2d-2,d-1), with the last term zero at d=1. Combining §2 and §3 proves every claimed formula. The diagonal asymptotic follows immediately from the central binomial estimate: W(d,d) ~ sqrt(d) 4^d/(4 sqrt(pi)). The negative term -4^d/2 is lower order, and d*C_(d+1)=O(4^d/sqrt(d)). No asymptotic is needed for the exact result.

## 5. Independent review of the remaining A90 proof

The exact frozen proof is accepted mathematically, not just its finite examples. Its local comparison bijection is justified by finite rank insertion as in §2. Lemmas 2–3 follow from the independent span witness and shortening. For its ternary variant, the L cutoff has the additional lower bound beta(a_(j+1)): every R between consecutive sources must have an incoming inversion; by monotonicity the latest preceding source also inverts it. The upper cap at the next N is necessary because two comparisons through an intermediate N would both increase; sufficient because it prevents such a middle N in the transitivity argument. These restore exactly the intended active R and inactive N labels. Its nonnegative composition count and Vandermonde increment have the same valid bounds as §3. The binary simplification above counts each walk uniquely without enforcing active R.

For the original diagonal DP, take any two-period finite realization. Each period is ordered by the same permutation p. A sorted old/new interleaving is encoded by a nondecreasing z_r with O_s<N_r iff s<z_r. Only the board tau(s)>=tau(r) is observed. Replacing z by the prefix maximum of observed positive s+1 gives the unique pointwise least representative: it is <=z, preserves positive comparisons by construction and negatives by the inequality. A strict jump must have a witness in its current row at s=z_r-1; conversely witnessed jumps make the vector its own prefix maximum. For a triple with two old elements and one new, the possible inversion in the old suffix forces the smaller old rank to lie below the new one; its maximum requirement is exactly A_r in the proof. For a triple with one old and two new, the first later smaller rank is j_r; the admissible old endpoints are precisely the suffix p[j_r:], giving exactly B'_r. These exhaust all triples because a window of length d+1 meets at most two periods. The interleaving is already transitive, and the jump/no-jump DP enumerates each canonical board once. Thus A90's diagonal DP is independently correct; the present theorem replaces it by a binomial formula.

For arbitrary n,d, binary comparisons E_k(i) obey E_(a+b)(i)<=E_a(i)+E_b(i+a)<=1 for all positive a,b with a+b<=n. The two inequalities are exactly exclusion of the two cyclic triangle orientations and of decreasing triples (the forbidden two consecutive inversions). A finite tournament is transitive iff it has no directed 3-cycle: a shortest directed cycle of length >=4 has a chord making a shorter one. The layer recurrence chooses E_k only after all shorter lengths, rejecting a two and forcing zero on any zero; all remaining choices are free independently at that layer, and later layers enforce all remaining triples. This gives a finite exact recurrence for the full question even when d>n. The primitive cycle formula follows by unique least word period dividing d, with e distinct rooted copies of a primitive length-e orbit. No simple-cycle interpretation is substituted.

## 6. Source, priority, and validation status

Original source: Ehrenborg, Kitaev and Steingrimsson, JCTA 129 (2015), 1-18, DOI 10.1016/j.jcta.2014.09.004, [arXiv:1310.1520v2](https://arxiv.org/pdf/1310.1520), §8 Question 8.2 (preprint p.15), asks for the number of d-cycles or equivalently rooted closed walks in G(n,321), without imposing n>=d in the question. §5 defines d-cycles as rotation classes of size d, not necessarily vertex-simple. §5.1's 312 formula applies d<=n; the all-parameter recurrence here handles the larger original scope as well. Source PDF text accessed 2026-12-15; screenshot service was unavailable. The exact wording and cycle definition were corroborated via the journal-hosted and author-hosted texts.

Scoped priority searches on 2026-12-15 for "G(n,321)" + closed walks, overlapping permutations + 321-avoiding cycles/enumeration, and citations to the original paper found no prior explicit horizon-bounded enumeration. Qin and Yan (EJC 23(3), 2016, #P3.56, DOI 10.37236/6176) treat different (barred) patterns. Biagioli–Jouhet–Nadeau (JCTA 162, 2019, 271-305, DOI 10.1016/j.jcta.2018.11.002) enumerate 321-avoiding affine permutations by inversion NUMBER, not local inversion SPAN, and do not supply this diagonal correction. Related cyclic-permutation avoidance (a single permutation cycle in the symmetric group) is a different object. Scoped CLEAR means no prior exact resolution found in this search, not proof of absolute priority. The complete all-parameter candidate remains subject to a second distinct nonauthor review, and the new closed forms are author-level until independently checked.

Independent [Python](../sims/count321_agent46.py) uses direct graph traces including edge multiplicity, direct binary layer census with increasing-window checks, source cutoff DP and direct polynomial-matrix products (no symbolic determinant manipulation). [Lean](../sims/Overlap321Diagonal46.lean) checks the finite order span witness, adjacent boundary, loop/mixed obstructions and identity-window conclusion; only the standard axioms are used. It does NOT formalize the matrix determinant or full enumeration. Strict local Lean 4.36.0-rc2 checking passed all five declarations. CI replay requested on ci/agent46; the manuscript makes no claim of success before the matched run completes.
