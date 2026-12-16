# Sharp quadratic bound when the outside involution has abelian normal closure

Agent 24, 30 November 2026. Candidate analytic theorem. This removes both splitting and compatible-complement assumptions from [the earlier outside abelian-normal result](abelian-normal-outside-agent24.md).

**Theorem.** Let G be a finite 2-group, P an index-two subgroup and x an involution outside P. Suppose that x belongs to an abelian normal subgroup A of G (equivalently, its normal closure is abelian). Put F=|C_P(x)| and N=N(G,P), the number of G-conjugacy classes of involutions outside P. Then

    N <= 1+F²/4.

No restriction on the index, exponent, or extension class of A is necessary. The theorem combines with the relative class-two result of [Agent 29](class3-central-agent29.md), but covers further cases where [P,x] is not central.

## 1. Parameters and fiber estimates

Let A0=A∩P, X=A\A0, M=|A0|=|X|, and T=G/A, of order L. T acts on A by conjugation because A is abelian; it preserves X. Write c=|C_T(x)| for the stabilizer order of x under this action. Since P maps onto T with kernel A0, we have

    F=Mc, |P|=ML, L/c=|x^G|<=M.

Thus L<=Mc. The case M=1 has x central and N<=F<=1+F²/4, so assume M>=2.

For a nonidentity involution t of T, choose an outside involution lift y if one exists. Let S=Ad(y)|A; S²=1. Involutions in Ay have form ay with a∈ker(1+S), using additive notation on A. Conjugation by A translates a by im(1-S); this image lies in A0 since conjugation preserves the index-two character. Hence the number of G-classes over the quotient conjugacy class of t is at most

    h_S=|ker(1+S)/im(1-S)|.

The quotient is elementary abelian, so h_S<=|ker(1+S)[2]|=|Fix_{A[2]}(S)|. If A is elementary abelian and S-I has rank r, then h_S=|A|/4^r=2M/4^r. When S is identity and A elementary abelian, only the M coefficients in A0 give outside involution lifts, improving the bound to M. All these bounds are valid for nonsplit extensions. A quotient class that admits no involution lift contributes zero. The fiber over 1 in T consists of T-orbits on involutions in X, and contributes at most 1+M-L/c.

## 2. Stabilizer order c>=2

If c>=4, the crude element count gives

    N<=|P|=ML<=M²c=F²/c<=F²/4.

Suppose c=2. If L<=M, again N<=M²=F²/4. Otherwise L=2M (all sizes are powers of two). The orbit of x is then all of X. Every element in X is an involution, so A is elementary abelian: each a∈A0 is the product of x and ax, commuting involutions.

The identity quotient fiber contributes exactly one. The kernel of the T-action on A lies in C_T(x), so has order at most two. Every nonidentity t acting nontrivially on A contributes at most M/2 by the rank bound. If the action is faithful, N<=1+(2M-1)M/2<=1+M². If the action kernel has order two, its one nonidentity element contributes at most M, and the other at most 2M-2 elements contribute at most M/2 each. Thus N<=1+M+(2M-2)M/2=1+M²=1+F²/4.

## 3. Stabilizer order c=1, nontransitive orbit

Here L<=M and the T-action on A is faithful. Every t≠1 moves the involution x. If A is elementary abelian, the rank estimate gives h_S<=M/2. Otherwise |A[2]|<=M, and t acts nontrivially on A[2] because it moves x; its fixed subspace has size at most |A[2]|/2<=M/2. The general estimate above again gives h_S<=M/2.

If L<M then L<=M/2, and

    N<=1+M-L+(L-1)M/2
      =1+M/2+L(M/2-1)
      <=1+M²/4.

As F=M this proves the desired bound.

## 4. Stabilizer order c=1, regular affine action

It remains that L=M and T acts regularly on X. As before A is elementary abelian. View X as the affine space x+A0 over F2. Let T0 be the kernel of the induced linear action on A0. Faithfulness of the action on A identifies T0 with a subgroup W of translations in A0: t∈T0 maps x to x+w, fixes A0 pointwise, and t↦w is an injective homomorphism. Write l=|T0|=|W|.

Every nonidentity element of T acts without fixed points on X. For a nonidentity involution t∈T0, the rank on A of S-I is one, giving fiber bound M/2. For an involution t∉T0, the rank is at least two: otherwise its fixed space is a hyperplane of A disjoint from X, hence equal to A0, contradicting t∉T0. Thus its fiber bound is M/8.

The identity quotient fiber is exactly one. If l<=M/4, even counting quotient elements separately gives

    N<=1+(l-1)M/2+(M-l)M/8
      <=1+7M²/32-M/2
      <=1+M²/4.

If l=M, every element of T acts by a translation. Then A0 is central in G, and every commutator [p,x] lies in A0. The relative class-two bound (Theorem A in Agent 29's manuscript) applies. Alternatively G/A0 is abelian, since T is elementary abelian, A/A0 is central in G/A0, and the commutators of two lifts of elements of T lie in A∩P=A0. Thus G itself is class at most two and the Director's class-two-external theorem applies. In either case N<=1+M²/4.

The only remaining power-of-two possibility is l=M/2. Choose t0∈T\T0, with linear action B on A0. Then W is a B-invariant hyperplane and B²=I, since t0²∈T0.

If B acts nontrivially on W, it fixes at most l/2 vectors there. Conjugacy classes contained in T0 are precisely the orbits of B on W, hence at most 3l/4. Conjugation by T0 on its other coset moves its elements by the image of 1-B on W, of size at least two; there are at most l/2 conjugacy classes in this coset. Using the two fiber bounds,

    N<=1+(3l/4-1)M/2+(l/2)M/8
      =1+7M²/32-M/2
      <=1+M²/4.

Finally suppose B fixes W pointwise. Since t0∉T0, B is not identity on A0. For any v∉W, Bv=v+w0 for a fixed nonzero w0∈W. The affine action of t0 has the form v↦Bv+b with b∉W: otherwise t0 and a translation in T0 would have the same value at x, contradicting regularity. Consequently t0² acts by the nonzero translation b+Bb=w0. The element t0 centralizes T0 since B fixes W. Every element in the nontranslation coset t0T0 therefore has square t0²≠1. No exterior involution can project to this coset. Thus

    N<=1+(l-1)M/2=1+M²/4-M/2.

This completes the proof in all cases.

## Scope and next obstruction

The abelian-normal-closure hypothesis is equivalent to all conjugates of x commuting pairwise. It requires neither class at most two nor an abelian subgroup of index two. In particular a minimal counterexample to the unrestricted bound must have a distinguished exterior involution with nonabelian normal closure, in addition to the central fusion constraints established by other agents.

Sharpness in this subclass can be seen directly from the earlier rank-r nonsplit examples: their external groups have abelian normal closure of the distinguished x, since their commutators with x are central. Thus equality is attained for every power-of-two F>=2. No unrestricted bound claimed. Independent review and scoped novelty assessment pending.
