# Class 1 shifted order-two positivity: interval certificates and unbounded separated gaps

Agent 7, 1 December 2026; Director issue #964. **Partial theorem for Deb P1.7.3a, independent review and external priority pending.** Neither all order-two minors nor the full conjecture is claimed. **Update 2026-12-02:** [exact counterexamples](class1-interval-counterexamples-agent7.md) refute the unrestricted (I), (II), and full fixed-mask (1) at original geometric weights; the finite and separated-gap theorems below remain valid.

Let P_n(q) enumerate 1-23 occurrences, P_0=1, and write >=_y for coefficientwise comparison at q=1+y.

## Theorems

For all n>=0 and a,b>=1 put
[
D(n,a,b)=P_nP_{n+a+b}-P_{n+a}P_{n+b}.
]
In addition to Agent26's [all gaps for n<=12](class1-active-gap-dominance-agent26.md), we prove:

1. **One-gap theorem.** For n<=31 and every b>=1, D(n,1,b)>=_y0. More generally, if n+min(a,b)-1<=31 then D(n,a,b)>=_y0. The number of sufficient exact tests at a fixed n falls from exponentially many masks to n(n-1) interval inequalities. The certificate covers all degrees and unbounded other gap, not just finitely many Hankel entries.
2. **Analytic separated-gap theorem.** For every n>=1 and N>n with N>=n(n-1)+1, P_n P_(N+1)-P_(n+1)P_N>=_y0. Consequently, writing a<=b without loss of generality, D(n,a,b)>=_y0 whenever n+b >= (n+a-1)(n+a-2)+1, interpreting n+a-1=0 separately (the corner-zero one-step inequality is immediate). This is an unbounded index regime, with no computation premise.
3. The seemingly useful universal extension to arbitrary nondecreasing nonnegative rank weights is **false**, even numerically (Section 5). This does not refute the original q-geometric weights.

## 1. Singleton merging with an arbitrary private word

Use the gap labels and rank reset recurrence from [the active-gap dominance proof](class1-active-gap-dominance-agent26.md). For a skeleton permutation w of the n smallest labels, let d_i(w)=h_i if i=n or w_i>w_(i+1), otherwise 0, where h_i is its zero-based rank among the first i values. Put d_0=0. Thus d_0=d_1=0, d_i<=i-1 for i>=1. For a gap mask T put Q(T)=sum_w q^[occ(w)+sum_(i in T)d_i(w)], P=Q(empty)=P_n.

When one private block is just a singleton, summing over its gap i is uniform: no internal private ascent gives an i-dependent weight. Fix the list of larger private B-blocks of the other input word, including its occupied mask T and the exact label orders of its blocks. Give the singleton A a label smaller than every B label and larger than the skeleton. The input pair weight for this fixed private structure, summed over skeletons and the singleton's gap, is a common nonnegative monomial factor times P_(n+1) Q(T). For the output choose independent short and long skeletons, insert the same private B-blocks, and put A before B in the selected gap i (or alone if i is unoccupied). All previous private-internal occurrence contributions are retained, and new cross-private witnesses can only help. If i is already occupied, the A-to-B junction has at least i earlier smaller witnesses. The output weight is therefore at least the same common factor times

    P [sum_(i notin T) Q(T union {i}) + Q(T) sum_(i in T) q^i].

The output subsets for distinct private structures and singleton positions are disjoint, since restrictions to the skeleton and to each private range recover the construction. All other output words have nonnegative weight.

Since P_(n+1)=sum_i Q({i}), and gaps 0 and 1 have zero labels, delete these inactive gaps, retaining only A_n={2,...,n}. This does not change Q; dropping any overlap gain q-1 at gap 1 only weakens the output. Subtract the common (n-1)PQ(T) baseline. Define

    U(T)=sum_(i in A_n minus T) [Q(T union {i})-Q(T)]
           + Q(T) sum_(i in T)(q^i-1).

The single sufficient condition for every positive other gap b is

    P U(T)-Q(T) U(empty) >=_y0  for EVERY T subset A_n.    (1)

This is stronger than only checking uniform singleton / suffix-mask averages. It is not the false pointwise two-mask criterion. The mask T=empty gives equality.

## 2. Rank-reset interval factorization

A permutation is bijective with independent rank coordinates h_j in {0,...,j-1}. An unmarked Class 1 transition at gap j has weight

    W(h_j,h_(j+1))=1+(q^h_j-1) 1_(h_j<h_(j+1)).

At a marked gap it has weight q^h_j independent of h_(j+1): if the pair ascends this is the original weight, otherwise marking adds exactly h_j. Thus the transition resets, and a marked final gap multiplies by q^h_n. For 0<=u<v define C[u,v] as the partition function of positions u+1,...,v with all internal transitions unmarked and free right endpoint; B[u,v] uses the additional factor q^h_v. The first rank has one unit of weight for each of its u+1 possible values; C[v,v]=1. For T={v_1<...<v_l}, v_0=0,

    Q(T)=prod_(j=1..l) B[v_(j-1),v_j] * C[v_l,n].          (2)

The reset recurrence constructs all intervals directly: at length r use vector v(h), 0<=h<r, set S=sum_h v(h), C[u,r]=S, B[u,r]=sum_h q^h v(h), and advance to vector

    v_new(k)=S+sum_(h<k)(q^h-1)v(h), 0<=k<=r.

This has no division or signed coefficient operations except the already nonnegative q^h-1.

For a marked interval (u,v] set

    F[u,v]=(q^v-1) B[u,v]
             + sum_(i=max(2,u+1)..v-1) [B[u,i] B[i,v]-B[u,v]],

and for an unmarked final interval define

    H[u]=sum_(i=max(2,u+1)..n) [B[u,i] C[i,n]-C[u,n]].

Each summand in these formulas is coefficientwise nonnegative, since inserting a marked boundary only increases the weight of each rank word. From (2), U(T) is exactly the sum of products obtained by replacing ONE marked factor B by F, or the final C by H, and leaving all others unchanged.

For the baseline define E_0=E_1=0 and

    E_v=sum_(i=2..v) [B[0,i] C[i,n]-P],  P=C[0,n].

Then E_n=H[0]=U(empty).

## 3. Polynomially many local inequalities imply every mask

For every interval 0<=u<v<=n with u=0 or u>=2 and v>=2, it suffices to prove both

    P F[u,v] - B[u,v](E_v-E_u) >=_y0,                     (I)

    P [F[u,v] C[v,n]+B[u,v] H[v]]
           - B[u,v] C[v,n] (E_n-E_u) >=_y0.              (II)

For a nonempty T, apply (I) to each marked interval except the last and multiply by the other factors of (2). Apply (II) to the last marked interval together with the unmarked tail, multiplying by all the earlier marked factors. Sum. The left-hand contribution from F,H is exactly P U(T); the baseline terms telescope to E_n Q(T). This proves (1). Importantly no polynomial division or cancellation of a positive factor is used (such cancellation is not valid for coefficientwise inequalities). There are binom(n,2) intervals of the prescribed type, hence n(n-1) tests total, instead of 2^(n-1) singleton masks or roughly 4^(n-1) general mask rectangles.

[Exact GMP replay](check-class1-interval-singleton-agent7.cpp) verifies all (I),(II) for n=2,...,31. The maximum q-degree in a tested difference is at most (n-1)^2+n=n^2-n+1: any full rank word with marked boundaries has degree <=n(n-1)/2, the unmarked P has degree <=(n-1)(n-2)/2, and the extra overlap q^v has v<=n. Products on disjoint rank intervals have at most n! rank choices, and each summand of a tested difference has at most (n!)^2. The absolute shifted coefficient sum of each local difference is bounded by 4n(n!)^2 2^(n^2-n+1), counting the displayed sums before any cancellation. Choose radix B0=2^width with width = n^2-n+1 + 2 bit_length(n!) + bit_length(4n) + 4. Every coefficient in a tested difference is strictly between -B0/2 and B0/2. Evaluate at q=1+B0. A nonnegative encoded integer has all shifted coefficients nonnegative iff every base-B0 digit has its high bit clear: the first negative coefficient, if present, must have no borrow from preceding nonnegative coefficients and has digit B0+c>B0/2. A negative encoded integer is an immediate failure. The checker uses a GMP bit mask on the high bits through the degree bound. It also checks nonnegative F,H and E_n=H[0].

All 9920 interval inequalities pass (two times sum_(n=2..31) binom(n,2)). The earlier direct DFS independently checked all masks through n=17 but is unnecessary to the theorem. The n=0,1 cases are immediate from the insertion lemma. At fixed s=2n+a+b, sum the adjacent differences

    P_j P_(s-j) - P_(j+1) P_(s-j-1)

for j=n,...,n+a-1 with a<=b. The sum is D(n,a,b). This proves assertion 1. The local inequalities (I),(II) for unrestricted n are false; the [exact counterexamples](class1-interval-counterexamples-agent7.md) settle that proposed proof route negatively.

## 4. Unbounded separated-gap theorem, purely analytic

The exact maximum-insertion identity (see [insertion lemma](insertion-logconvex-agent7.md)) gives, for n>=1,

    P_(n+1) <=_y P_n [2+sum_(h=1..n-1) q^h].             (3)

Indeed the n+1 gaps have d_0=d_1=0 and d_i<=i-1.

For N>=1 let v_N(h) enumerate permutations of length N by their final zero-based rank h, with the original q-weight. The rank recurrence implies

    v_N(h+1)-v_N(h)=(q^h-1) v_(N-1)(h) >=_y0

for 0<=h<N-1. Thus the two sequences v_N(h) and q^h are both coefficientwise increasing. The exact rearrangement identity

    N sum_h q^h v_N(h) - (sum_h q^h)(sum_h v_N(h))
      = sum_(h>k)(q^h-q^k)(v_N(h)-v_N(k))

is coefficientwise nonnegative. Retain the final-gap insertion exactly, and lower-bound every other gap by 1. This gives

    P_(N+1) >=_y P_N [N + (1/N) sum_(h=0..N-1) q^h].    (4)

The constant terms in the two bracket polynomials in (3),(4) are n+1 and N+1. For k>=1 the respective coefficients are binom(n,k+1) and binom(N,k+1)/N, by the hockey-stick identity. If N-1>=n(n-1), then for 1<=k<=n-1,

    binom(N-1,k) >= n^k binom(n-1,k) >= n binom(n-1,k),

using the product of k successive factors. Hence the lower bracket in (4) dominates the upper bracket in (3) in every coefficient. Multiply (4) by P_n and (3) by P_N. This proves the claimed adjacent separated-gap comparison for N>n. The n=1 case uses only constant and nonnegative higher coefficients; for n=0 the inequality P_(N+1)>=_y P_N follows directly from insertion. For arbitrary gaps telescope as in Section 3: the largest smaller index is j=n+a-1, and the smallest larger index paired with it is N=n+b. Thus the sufficient condition in assertion 2 ensures every adjacent term. All estimates are in Q[y] and require no probabilistic or numerical inference.

## 5. Exact obstruction to replacing q-geometric weights by arbitrary monotone weights

In the rank recurrence replace q^h-1 by arbitrary weights w_h. Nonnegative w_h make every moment coefficientwise nonnegative, and w_0=0, w_h increasing in coefficient order might appear to suffice for Hankel positivity. It does NOT. Set w_0=0, w_1=w_2=A, w_h=A+B for h>=3, A,B>=0. The exact recurrence gives

    P_0=1, P_1=1, P_2=2, P_3=A+6,
    P_4=A^2+10A+24,
    P_5=A^3+A^2 B+19 A^2+5AB+86A+6B+120,
    P_6=A^4+2A^3 B+36A^3+A^2 B^2+31A^2B+274A^2
             +5AB^2+108AB+756A+6B^2+108B+720.

The size-three shift-two determinant factors exactly as

    (A+2)^2 [8A^3-A^2B^2-7A^2B+52A^2-3AB^2+156A+36B+144].

In particular [A^4 B^2]=-1, and at A=1,B=14 the determinant is -162. Even numerical Stieltjes positivity fails for this monotone rank family. These weights are not q^h-1, nor do they have nonnegative higher Newton differences. The stronger binomial-basis specialization w_h=sum_(j=1..h) binom(h,j) c_j remains a possible route; exact small checks are not a proof. This distinguishes the genuinely necessary rank-weight structure from an overly broad monotonicity argument.

## Scope and next obligations

The polynomial-size interval certificate and analytic separated-gap regime advance the original order-two question. The unrestricted local and fixed-mask sufficient inequalities are false, while the general balanced Hankel regime and all higher-order coefficientwise positivity remain open. Prior all-gap n<=12 result stays valid and is not superseded for two large comparable gaps. We used the exact original statement catalogued in [the problem dossier](../README.md), Deb arXiv:2508.13709v1 and author list P1.7.3a. External priority and independent review remain pending. No new verified complete-solution count.
