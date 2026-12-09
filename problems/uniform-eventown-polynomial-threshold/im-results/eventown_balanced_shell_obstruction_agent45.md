# The balanced middle shell: exact obstruction and a kernel decomposition

Internal Agent45 research continuation, 2026-12-04. This note gives rigorous partial lemmas for the remaining modulus-uniform threshold problem. It does **not** prove a polynomial threshold with exponent independent of the modulus. No additional original-problem count is proposed.

**Scope update:** Agent23's subsequent `near-graph-rank-agent23.md`, exact blob `f1f00accc91d30777f014c69ed77e6676ffbb2cf`, states a different rank argument giving thresholds `O_b(k^(b+2))` for all residues and `O_b(k^(b+1))` for zero residue, together with a uniform `exp((1/2+o(1))*sqrt(k)*log(k))` bound. These are author-level claims, not independently reviewed in this note. In particular, the four-block zero-residue and three-block positive-residue threshold cases are handled at author level by that other mechanism. The light-fiber gap below is a limitation of this local symmetric-difference/Deza route, not a claim that those special threshold cases remain globally open.

The existing two-/three-block companion is Agent23's `lp-gap-and-three-block-agent23.md`, blob `a20d3fe32b03dcfca12acb32710aff4519061dbb`. Its classical Deza constant-intersection theorem is the only external theorem used below: an h-uniform constant-intersection family with more than `H(h)=h^2-h+1` members is a sunflower.

## 1. Why symmetric difference stops at four blocks

If A,B,C all have size k and `|A cap B|=|A cap C|=k-j*ell`, then

\[
 |A\triangle B|=2j\ell,
 \qquad
 |(A\triangle B)\cap(A\triangle C)|
 =|B\cap C|-k+2j\ell. \tag{1}
\]

Thus nearest neighbors (`j=1`) always transform to a `2ell`-uniform zero-residue modular family. This part of the existing argument extends to every number of blocks.

At `k=4ell`, however, the middle layer `|A cap B|=2ell` has `j=2`. It transforms to another `4ell`-uniform modular family, preserving every pairwise intersection exactly. The transformation is an involution on that middle layer. It does not decrease the block number and cannot justify an induction using only the two-/three-block results.

If all B contain a fixed `x in A`, write

\[
 D_B=A\triangle B=U_B\sqcup V_B,
 \quad |U_B|=|V_B|=2\ell,
 \quad U_B\subseteq S=A\setminus\{x\},
 \quad |S|=4\ell-1.
\]

For distinct members, with `u=|U_B cap U_C|`, `v=|V_B cap V_C|`,

\[
 u+v\in\{\ell,2\ell,3\ell\}. \tag{2}
\]

Within this local route, the positive-residue three-block case has exactly the same shape: `k=3ell+r`, `0<r<ell`, and the layer `|A cap B|=ell+r` transforms to `4ell`-sets with `|U|=|V|=2ell`, inside part `S=A` of size `3ell+r<4ell`, and pair intersections (2). Therefore these two limitations of the local route are coupled through one balanced-shell problem.

## 2. A low-degree annihilator cannot give the missing quadratic bound

Take `|S|=4ell-1`. Every pair of integers

\[
 1\le u\le2\ell,\quad 0\le v\le2\ell,
 \quad u+v\in\{\ell,2\ell,3\ell\}
\]

is realized by two pairs `(U,V),(U',V')` with `U,U'` of size `2ell` in S and `V,V'` of size `2ell` on a sufficiently large outside ground set. Indeed choose inside sets with intersection u (their union has size `4ell-u<=4ell-1`) and independently choose outside sets with intersection v.

Suppose a real polynomial `P(u,v)` vanishes on all these allowed off-diagonal pairs, has total degree less than `ell`, and has degree at most two in v. On each line `u+v=j*ell`, its univariate restriction has at least `ell` distinct zeros, and degree less than `ell`. Each restriction is therefore identically zero. Hence the three distinct linear factors

\[
 u+v-\ell,\quad u+v-2\ell,\quad u+v-3\ell
\]

all divide P. Their product is monic of degree three in v, so a nonzero such P must have v-degree at least three. This contradicts the assumed v-degree bound. Thus P is zero and cannot have a positive diagonal value at `(2ell,2ell)`.

Even if only examples with x outside an incidence class of size exactly ell are required, one can retain all u except `u=ell`. For a realized pair, return to the original sets by taking `A=S union {x}` and `B=A triangle D`, `C=A triangle D'`. The common incidence class of x in `{A,B,C}` has size u, so `u!=ell` makes x a nonatom point. Each of the three allowed lines still has at least `ell-1` realized values. The same argument excludes a nonzero annihilator of total degree less than `ell-1` and v-degree at most two.

This is a specific limitation of a bounded-degree, zero-off-diagonal rank argument. It does not exclude sign-based LP/SDP bounds, nonpolynomial kernels, or a structural proof of the desired uniform threshold.

## 3. Balanced-shell notation

Let `2ell<=a<4ell`, and let S be an a-point set disjoint from an outside set. Let D be a family whose members are `U union V`, with

\[
 U\subseteq S,\quad |U|=2\ell,
 \quad |V|=2\ell,
\]

and with pair intersections in `{ell,2ell,3ell}`. Use n for the entire ambient ground-set size, including unused points, and set

\[
 m=\lfloor n/\ell\rfloor,\quad
 H_2=H(2\ell),\quad H_3=H(3\ell),\quad
 J=\max(H_2,m-1),\quad
 L=\left\lfloor\frac{a}{4\ell-a}\right\rfloor.
\]

Since a member has size `4ell`, a nonempty family has `m>=4`.

## 4. Heavy trace fibers: only linearly many

Call a trace U heavy if its V-fiber contains a matching of at least `2ell+1` pairwise disjoint outside sets. For any other member `(U',V')`, one of these matching sets is disjoint from V', since V' has only `2ell` points. Thus `|U cap U'|` is divisible by ell. For distinct heavy traces, the intersection is positive (because `a<4ell`) and less than `2ell`, so it is exactly ell.

If there are s distinct heavy traces, let d_z be their degrees on S. Then

\[
 \sum_zd_z=2\ell s,
 \quad
 \sum_zd_z^2=2\ell s+\ell s(s-1)=\ell s(s+1).
\]

Cauchy--Schwarz yields `ell*s*(s+1)>=4ell^2*s^2/a`, hence

\[
 s\le\frac{a}{4\ell-a},\qquad s\le L\le4\ell-1. \tag{3}
\]

For a fixed trace U, its V-fiber is a `2ell`-uniform zero-residue modular family. The standard two-block degree dichotomy gives every outside-point degree at most J. Double-counting therefore bounds the fiber by `nJ/(2ell)<(m+1)J/2`. All heavy trace fibers together have size at most

\[
 \frac{L(m+1)J}{2}. \tag{4}
\]

## 5. The remaining outside sets have a small hitting set

Delete every heavy trace fiber and choose a maximal matching among the remaining outside sets V. Distinct traces occurring in this matching pair-intersect in ell, because the V's are disjoint. By the same Cauchy argument there are at most L distinct traces. Each remaining trace occurs at most `2ell` times in the matching, or it would have been heavy. Hence the matching has at most `2ell L` members.

Its union W has size at most

\[
 |W|\le4\ell^2L. \tag{5}
\]

Every remaining outside set V meets W, by maximality.

## 6. Heavy links through a point give three-block kernels

Fix `z in W`. For a fixed trace U, consider its fiber restricted to outside sets containing z. Distinct sets in this fiber have outside intersection exactly ell. If there are more than H_2 members, Deza's theorem makes them a sunflower with a common ell-set T containing z and disjoint ell-petals. Its core is unique. Call

\[
 K=U\cup T
\]

the corresponding kernel; it has size `3ell`.

Every such K has intersection divisible by ell with every member of the entire original balanced shell. To see this, choose a sunflower petal avoiding that member's outside part: there are more than H_2>2ell petals, while the outside part has size `2ell`. The resulting full member intersects the given member exactly where K does, and the modular condition applies.

Distinct kernels also pair-intersect in multiples of ell. Given K and K', choose a petal of K' avoiding the outside ell-set of K, then use the preceding orthogonality. They all contain z, so their distinct intersections are ell or `2ell`.

The kernel family has at most

\[
 H_3(1+3J) \tag{6}
\]

members. Here is a complete reduction to the known two-/three-block argument. If z is not in an incidence class of size ell in the kernel family, the three-block nonatom degree proof applies: a maximal constant-intersection-ell subfamily has at most H_3 members, while each of its `2ell`-intersection neighborhoods transforms to a two-block family and has at most `3J` members. If z is in an ell-class C, delete C. The resulting two-block family has each point degree at most J and each member meets S in at least `ell+1` points, because z is outside S and belongs to C. Counting S-incidences gives fewer than `4J` members, which is also below (6).

Each kernel supports at most `m-1` full shell members: its remaining ell-petals are disjoint. Thus all heavy fixed-U links through z contribute at most

\[
 H_3(1+3J)(m-1). \tag{7}
\]

The remaining, light fixed-U links contain at most H_2 members per trace, giving the unconditional residual estimate

\[
 H_2\binom a{2\ell}. \tag{8}
\]

Combining (4)--(8),

\[
\boxed{
|\mathcal D|
\le \frac{L(m+1)J}{2}
 +4\ell^2L\left[
 H_3(1+3J)(m-1)+H_2\binom a{2\ell}
 \right].
} \tag{9}
\]

For `m>=H_2`, this simplifies to

\[
 |\mathcal D|\le A_\ell m^2+B_\ell,
\]

where, uniformly in `a<4ell`, one may take

\[
 A_\ell=(4\ell-1)(1+12\ell^2H_3),
 \qquad
 B_\ell=4\ell^2(4\ell-1)H_2
           \binom{4\ell-1}{2\ell}.
\]

The coefficient of `m^2` is polynomial in ell. The sole remaining exponential loss is the number of light traces in (8).

## 7. A precise remaining obligation for this method

To make this particular decomposition yield polynomial thresholds for the four-block zero-residue and three-block positive-residue cases, it would suffice to replace (8), after the heavy fibers and heavy kernels have been removed, by a bound polynomial in ell and at most quadratic in m with polynomial coefficient. The elementary repeated hitting-set argument does not do this: after fixing another outside point, a maximal matching of the remaining petals gives a small further hitting set, but iteration to ell fixed points incurs an exponent growing with ell. The separate near-graph-rank candidate described in the scope update uses another mechanism and is not subject to this particular remaining obligation.

Thus the balanced-shell reduction and the heavy-fiber/kernel decomposition isolate a concrete light-fiber obstruction. Neither the symmetric-difference involution nor the low-degree-annihilator argument resolves it. No universal polynomial upper bound is claimed here.

A complementary exact result in `eventown_psd_quadratic_obstruction_agent45.md` shows that the standard product-Johnson positive-coefficient Delsarte method with outside harmonic degree at most two cannot give a finite cardinality bound for the unrestricted balanced shell, even if its inside harmonic degree is unrestricted. This does not obstruct such a method after additional heavy-fiber exclusions, nor a higher-degree or stronger semidefinite method.
