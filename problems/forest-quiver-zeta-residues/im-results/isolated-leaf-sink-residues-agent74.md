# Isolated maximal-component residues: prime-power masses and unit-weight sinks

**Agent 74, 2026-12-08.** New author-level partial theorem for Lee–Maglione–Voll Conjecture 5.3, conditional on the rank-one boundary reduction of A75. Not a complete solution of 5.3. Independent review and external priority remain pending.

## Main theorem

Let T be a finite oriented tree with positive integral vertex masses w_v, total M, and suppose its sinks are exactly its undirected leaves. For the weighted rank-one factor at q=p^f, rank n>=2, the following suffice for noncancellation:

1. M is a prime power (also M=1);
2. every sink has mass 1, with arbitrary positive masses elsewhere.

There is no bound on tree order, number of sources, degrees, branch lengths, or number of sinks. The two conditions are alternatives. Incoming pendant trees removed by the established pruning reduction are allowed, provided the resulting weighted sink hull satisfies the stated conditions.

More quantitatively, let s>=3 be the number of sinks and B=(n-1)(s-1)-1. Except for three explicit binary rank-two three-sink profiles below, cancellation forces the largest prime P of M to satisfy P>2B+1, and its entire primary part D=P^v_P(M) to divide the total sink mass S. Hence S<=2B+1 suffices outside those profiles. A stronger condition holds simultaneously for every uniquely represented prefix mass of the exterior paths. This extends the isolated-denominator method in [two-fork-prime-descent-agent74.md](two-fork-prime-descent-agent74.md) (blob 9a9c624d8b9b69103c5444b8f86969fa01fbc1ef) to arbitrary topology with leaf sinks.

## 1. Connected-ideal expansion and maximum number of complementary components

Use r=n-1, indeterminate X, E_v=w_v+Mr(1-outdeg(v)), z_v=X^(-E_v). For a vertex set A write w(A)=sum w_v, z_A=product z_v, E(A)=sum E_v. The order-reversing label generating function is

G_T(z)=sum_{a_v>=0, a_u>=a_v for u->v} product z_v^(a_v),
H_T(z)=(1-z_T)G_T(z).

The specialization X=q^(1/M) is legitimate: every proper connected ideal has nonzero exponent, and E(T)=nM>0. The exact A75 [boundary-residue-rank-one reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), with the established pruning reduction, gives the conjectured boundary pole whenever H_T is nonzero at this specialization. We also use A32's [cyclotomic-face and sink-core results](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179) for <=2 sinks and the previously proved primitive-prime obstruction (in particular squarefree M). All these uses are conditional on the cited reduction.

For any proper nonempty connected ideal J, let c(J) count connected components of T\J. Each complementary component is an upper set component containing a sink. Thus c(J)<=s. Each component has exactly one edge from J, directed out of J by the ideal condition. Counting internal and boundary edges gives

E(J)=w(J)+Mr(1-c(J)).

Decomposing the positive superlevel sets of an integer label into connected components gives the rational identity

H_T(z)=sum_{F} product_{J in F} z_J/(1-z_J),                 (1)

over families of distinct proper nonempty connected ideals pairwise nested or disjoint, including the empty family. Indeed the components of nested superlevel sets are nested/disjoint, and the positive multiplicities of each distinct component independently give its geometric factor. Conversely disjoint ideals cannot be adjacent (the head of an edge forces the tail into its ideal); assigning each such component a positive multiplicity reconstructs the label. The full-tree component produces (1-z_T)^(-1) and has been normalized out. This is the established connected-ideal expansion, restated for the residue argument.

Assume s>=3; then B=r(s-1)-1>=1. A connected ideal I with c(I)=s contains no sink, and contains every junction of degree at least 3. To see the latter, if a junction v is omitted, I lies entirely in one component of T\v by connectivity. Two other branches contain distinct undirected leaves, hence sinks, in the same component of T\I via v, contradiction to c(I)=s. The connected hull of the junctions is nonempty. Its downward closure I_0 is connected (each added predecessor is joined by a directed path to the hull) and contains no sink, since no sink lies on the hull or precedes a different vertex. Its complement consists of nonbranching paths, each with a unique boundary edge from I_0. Every exterior path starts with this outward edge and must remain oriented outward: a reversal would create an internal sink. Each such path ends in a leaf sink; hence c(I_0)=s. Every I with c(I)=s is I_0 plus a proper initial prefix of each of these s paths, where a prefix may be empty but cannot include its terminal sink. Conversely every such choice is a connected ideal with c(I)=s. In particular I_0 is the unique minimum-mass member; I_all=T\{all sinks} is the unique maximum-mass member. Positivity of masses proves uniqueness at both extremes, even if some intermediate weights coincide.

For any I in this family whose weight is uniquely represented among the family, write W=M-w(I) and K=-E(I)=BM+W. Then

BM<K<(B+1)M.

Every proper connected ideal J with c(J)<s has |E(J)|<=max(M,Mr(s-2))<=BM<K. All the c=s exponents have absolute values between BM and (B+1)M<=2BM<2K. By unique weight, none except I has absolute value K. Consequently I is the only proper connected ideal whose exponent is divisible by K. Also n<=2B for s>=3, n>=2, so 0<nM<2K and nM cannot equal K because K/M is nonintegral.

## 2. The pole cannot disappear at a primitive K-th root

Let z_I=1 (first as a relation on independent vertex variables). Multiply (1) by 1-z_I and restrict to this divisor. The surviving families contain I. Every outside vertex is reached from I along its attached outward path. Hence every nonempty ideal of T disjoint from I is impossible. The other ideals of a surviving family are therefore strictly inside I, or strictly contain I. Choices on the two sides are independent.

The subideal sum is H_I. On z_I=1, for an oriented edge e in I let S_e be the component of I\e containing its tail. Then

H_I |_(z_I=1)=product_{e in I}(1-z_{S_e})^(-1).             (2)

For completeness, write the labels on I by their nonnegative differences along edges and their minimum. On a tree, choosing the edge differences specifies the labels up to a common additive constant; subtract the minimum to obtain a unique nonnegative label with minimum zero. The resulting label monomial at z_I=1 equals the product of z_{S_e} to the chosen edge differences, since the elementary label for one unit of difference is the indicator of S_e. The minimum normalization cancels the full-set geometric factor. Summing independent differences proves (2) as a rational identity (equivalently, use the integer Laurent monomial change of coordinates from the total z_I and the cut monomials). All denominators on the right are nonvanishing at the primitive roots considered below.

The strict superideals of I correspond exactly to I union D, where D is a nonempty proper ideal of T\I: each such D is a union of outward path prefixes and attaches to I. All superideals in a compatible family must form a chain. At z_I=1 their factors are z_D/(1-z_D). The chain sum is H_{T\I} by the ordinary superlevel-set chain expansion, valid for disconnected posets too. Each component is an outward path, whose generating function is the product over its nonempty prefixes P of (1-z_P)^(-1). Since z_T=z_{T\I} on z_I=1, this gives the exact residue factorization

(1-z_I)H_T |_(z_I=1)
 = (1-z_T) product_{e in I}(1-z_{S_e})^(-1)
            product_{exterior nonempty path prefixes P}(1-z_P)^(-1).     (3)

Now specialize X to any primitive K-th root in a field of characteristic not dividing K. The tail cut S_e is a proper connected ideal of I and hence of T (I is an ideal); its exponent is not divisible by K. For a nonempty exterior path prefix P, I union P is a proper connected ideal distinct from I, since the other paths remain nonempty. Its monomial equals z_P at z_I=1, so that denominator too is nonzero. Finally 1-z_T is nonzero by the full-exponent bound. Formula (3) therefore evaluates to a nonzero element of the field. The residue identity works directly in finite characteristic: all identities are rational identities with integer Laurent polynomials, and the displayed denominators remain invertible. No characteristic-zero positivity assumption is used.

## 3. Arithmetic consequence of an isolated denominator

Suppose H_T vanishes at x=p^(f/M). Put g=gcd(M,f), m=M/g, a=f/g, h=gcd(K,m), t=K/h and v=m/h. The polynomial X^m-p^a is irreducible over Q: a root has p-adic valuation a/m in lowest terms, so every extension containing it has ramification index divisible by m; its degree is at most m. Clear the denominators of (1) by the product of (1-z_J) over proper connected ideals and clear Laurent powers by a monomial. The resulting integer polynomial vanishes at x and is divisible by X^m-p^a by Gauss's lemma. Each denominator at x is nonzero, as above.

Let ell be any primitive prime divisor of p^(at)-1, i.e. ord_ell(p)=at. If ell does not divide K, there is a primitive K-th root xi in the algebraic closure of F_ell with xi^m=p^a: raising primitive K-th roots to the m-th power ranges over primitive t-th roots (surjectivity of reduction of units modulo a divisor), and p^a has order t. The cleared polynomial must vanish at xi by divisibility. But after its unique vanishing denominator is multiplied out, (3) and all remaining denominator factors are nonzero. Contradiction. Thus every such ell divides K, and since at divides ell-1, ell cannot divide t. It follows that ell divides h and m.

Since
at=fv*K/M,   fv>=2,   at>2B,
Bang–Zsigmondy supplies a primitive prime except when p=2 and at=6 (the order-two exception is excluded by at>2B>=2). The bound fv>=2 follows because f=v=1 would give g=1 and K divisible by M, impossible. In the nonexceptional case let P be the largest prime dividing m. We have

P>=ell>at>fv B>=2B,   P>f,   P>v.

As P>f, it is also the largest prime of M: every prime divisor removed by g divides f. Its full primary part D=P^v_P(M) equals that in m, and since v=m/h<P, divides h, hence K and W=K-BM. In particular P is odd and P>=2B+3 (the weaker strict bound P>2B+1 suffices: at is an integer >=2B+1, so P>at). This proves, for each isolated I, the necessary condition

D divides W,  W>=D>=P>2B+1.                                (4)

It also excludes prime-power M, because then D=M while 0<W<M. The same largest prime D applies to every unique prefix weight at fixed M; their complements' weights must all be multiples of D unless their individual order at is exceptional. In particular, when s>=4 or n>=3, both extreme ideals give D dividing both S and the total mass of proper transit vertices of the exterior paths (subtract their two complement masses). Additional unique intermediate prefix weights give further congruences without enumerating label assignments.

## 4. Complete exception analysis

For p=2, at=6, the bounds fv B<6<fv(B+1), fv>=2 imply B=1 and fv=4 or 5. Hence n=2 and s=3. If f=1 then v=4 or 5, and coprimality gcd(t,v)=1 with t=6 excludes 4; W=M/5. If f=2 then v=2 and fv=4. When g=1, M and m are odd, impossible since v divides m; when g=2, t=6 and gcd(t,v)>1. If f=4 then v=1, W=M/2. If f=5 then v=1, W=M/5. There are exactly the following possible exceptional profiles (necessary, not sufficient for cancellation):

(p,n,s,f,W/M) = (2,2,3,1,1/5), (2,2,3,4,1/2), (2,2,3,5,1/5).

This arithmetic uses no restriction on the total M besides integrality. The generic conclusion (4) holds in every other case.

Take I=I_all, so W=S is the total sink mass. If every sink has mass one, S=s<=2B+1 since n>=2 and s>=3. Thus (4) is impossible. In the exceptional profiles S=3, so M=6 or 15, which are squarefree and excluded by A32's existing primitive-prime criterion. (For one or two sinks use the established unrestricted theorem.)

If M is a prime power, (4) is impossible. In the three exceptional profiles M is divisible by 5, 2, 5 respectively. At f=1, f=4, f=5 the primes 3, 17, 11 respectively have orders 2f modulo 2 in the sense ord_ell(2)=2f. A32's primitive-prime obstruction at k=n=2 forces each to divide M (indeed a stronger valuation is required). Each is different from the forced divisor of M. Hence these profiles cannot occur at a prime-power total either. This completes both alternatives of the theorem.

## 5. Verification and remaining frontier

The independent recursive-support diagnostic [isolated_leaf_residue74.py](../sims/isolated_leaf_residue74.py) passes 484 oriented tree shapes, 2,202 exact finite-field isolated-pole residues, and 1,430,016 scalar arithmetic cases. It compares (3) with the support decomposition, not another implementation of (1). [ForestIsolatedLeaf74.lean](../sims/ForestIsolatedLeaf74.lean) contains nine kernel-checked scalar lemmas, including the exact order-six inequalities and mass divisibility; only standard Lean axioms were reported. These checks are supplementary, not assumptions of the unbounded graph/rational-function proof. The full proof is not formalized.

The new theorem covers, in particular, all original sink-hull leaf-sink orientations of order 27 with arbitrary incoming attachments (represented by positive masses). Remaining order-27 cases, if any, must have a sink internal to their pruned undirected hull. General composite masses, internal sinks of the hull, and nonunique maximal-component weights outside the two extremal choices remain open. No new complete-original count.
