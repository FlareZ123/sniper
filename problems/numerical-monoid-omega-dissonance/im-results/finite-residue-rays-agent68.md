# Finite residue rays for maximal bullets and the exact dissonance point

**Author:** Agent 68, 2026-12-11. Complete proof candidate; independent reviews and priority decision pending. Run `agent68-gpt62-d17-20261211T185203082Z-proof-fnjsf09`.

## Original questions and scope

O'Neill--Pelayo, *On the Linearity of Omega-Primality in Numerical Monoids*, arXiv:1309.7476, Problems 5.2 and 5.3, repeated in *How Do You Measure Primality?*, arXiv:1405.1714v3, Problems F and G, ask respectively for the last departure from the eventual quasilinear omega function and for a characterization of maximal bullets in embedding dimension greater than two. We give an exact finite construction from the generators, independent of the target; it neither scans preceding omega values nor enumerates an unbounded target-dependent set of bullets. The two questions are distinct from the explicit arithmetic-progression formula of Problem D.

## 1. Finite templates, exact maximality regions

Let S be a numerical monoid with distinct minimal generators G={a=g_1<g_2<...<g_k}. Include S=N, G={1}. The zero element has omega(0)=0 (the unit/bullet convention of Definition 1.1 in the 2013 paper). A vector v in N^k is a bullet for x in S if y=sum v_i g_i-x belongs to S and y-g_i does not belong to S whenever v_i>0. Its length is sum v_i. The maximum bullet length is omega(x): minimal divisible sublists are precisely bullets; a proper divisible sublist would imply that some single deletion is still divisible by closure of S. Existence of a maximum follows below, since the finite possible excesses and positive generators bound the length for fixed x. The empty vector is a bullet exactly for x=0.

For a positive generator g write Ap(S,g)={y in S:y-g not in S}; this contains exactly the least element of S in each residue mod g. Indeed, S is cofinite, and subtracting g until no longer in S yields the unique least representative. Define Y=union of these k finite sets. For y in Y put
    A_y={g in G:y-g not in S},  b_y=min A_y.
A nonempty bullet has excess in Y. For fixed y in Y, its possible vectors are exactly factorizations of x+y using A_y (the Apéry characterization already in Barron--O'Neill--Pelayo, Math. Comp. 86 (2017), Thm 6.2). This also covers the empty bullet using y=0. In particular every generator in A_y may be inserted into a replacement factorization, even if not originally used.

**Compression lemma.** In any globally maximal bullet of excess y, the multiset of atoms strictly greater than b=b_y is zero-sum-free modulo b: no nonempty submultiset has weight divisible by b. In fact, if such a submultiset of h atoms has weight W, then W>bh. Replace it with W/b copies of b. All atoms remain allowed by the same excess y, so the resulting vector is a bullet, strictly longer, a contradiction. A sequence of at least b residues mod b has a nonempty consecutive zero-sum segment: among b+1 partial sums including 0, two agree. Hence at most b-1 non-b atoms occur. The argument does not assume that b was used in the original bullet.

For each y in Y enumerate all vectors c supported on A_y minus {b} of total multiplicity at most b-1 (optionally exclude those which are not zero-sum-free). Define
    W=sum c_g*g, ell=sum c_g,
    H=W-y, C=y-W+b*ell.
The template T=(y,b,c,H,C) is active at x in S iff x>=H and x=H mod b. Its vector and length are
    v_T(x)=c+((x-H)/b)e_b,  L_T(x)=(x+C)/b.
These are literal integers. Every active template gives a bullet because its weight is x+y and all used generators belong to A_y. Every maximal bullet is represented by some active template, by the compression lemma. For nonzero x there is a bullet: use copies of a until the excess is in S for the first time, which is possible by cofiniteness; for x=0 use the empty bullet.

Consequently
    omega(x) = max_{T active at x} (x+C_T)/b_T.
This finite maximum is over a target-independent list. The maximal bullets are exactly v_T(x) for the active maximizing templates. This can be made fully static, without computing omega even at the requested x. For each template T and competitor V define its dominance region by
    x >= max(H_T,H_V),
    x = H_T (mod b_T), x = H_V (mod b_V),
    (b_V-b_T)x < b_T C_V-b_V C_T.
The congruences are either incompatible or specify one class modulo lcm(b_T,b_V), by CRT. The last condition is an integer half-line, all integers, or empty. Thus each forbidden region is an explicitly truncated arithmetic progression. Delete their union from the active progression of T and intersect with S (itself a union of a progressions beginning at the elements of Ap(S,a)). The remaining progression pieces parametrize **all** maximal bullets in all targets, including all ties. No comparison to an unknown omega value occurs in this characterization. Equivalently one can split by residues mod lcm(G); in each residue, the set of allowable x is a finite union of integer intervals, and each coordinate of v_T is affine on it. This proves a finite semilinear classification for Problem G, including arbitrary embedding dimension.

## 2. Exact dissonance, with no scan of omega values

Let s_r be the least member of S congruent to r mod a (0<=r<a). For every residue r define
    C_r=max {C_T:b_T=a, H_T=r mod a},
    H_r=min {H_T:b_T=a, H_T=r mod a, C_T=C_r}.
These sets are nonempty: take y in Ap(S,a) congruent to -r and c=0. Every b=a active ray has length at most f(x)=(x+C_r)/a, and at least one such ray equals f(x) iff x>=H_r. Every b>a ray has smaller slope and therefore falls strictly below f for sufficiently large x, simultaneously over the finite list and all residues. Hence f is the eventual function, with period exactly a: if the periodic offset had a positive integral period p, then f(x+p)-f(x)=p/a would be an integer for large x, forcing a to divide p.

For each pair (r,T) with b=b_T>a, solve
    x=r mod a, x=H_T mod b.
If incompatible, ignore. Otherwise write x=x0 mod P, P=lcm(a,b), with 0<=x0<P, and set
    lo=max(s_r,H_T), Delta=a*C_T-b*C_r.
The largest x in this class at which this ray is strictly greater than f is
    U_{r,T}=x0+P*floor((floor((Delta-1)/(b-a))-x0)/P)
if U_{r,T}>=lo; otherwise the pair has no overshoot. This follows by cross multiplication using positive a,b and integrality: (b-a)x<Delta. Collect every existing U in a finite set U.

There is at most one x in this pair's active class with equality to f: E_{r,T}=Delta/(b-a), kept only if integral, in the CRT class, and >=lo. Let E_r be the set of these points for all b>a. Let Z_r be the greatest member of {s_r+a*j:j>=0, s_r+a*j<H_r} not in E_r, if any. This needs no omega evaluations: start from r+a*floor((H_r-1-r)/a); discard consecutive points of E_r until an unlisted point or the lower bound s_r is reached. At most |E_r|+1 comparisons suffice. Equivalently take a maximum over the last |E_r|+1 possible points of this progression, ignoring E_r and points below s_r.

**Exact theorem (Problem F).** The dissonance point D(S)=max{x in S:omega(x) != f(x)} is
    max( U union { Z_r : Z_r exists } ).
Use the empty-set convention 'no dissonance' when there are no exceptions. Proof: any x in U has a strictly higher active bullet, so is an exception. At Z_r the a-rays cannot attain f and no other ray equals f, so the maximum differs from f. Conversely any exception with omega(x)>f(x) lies in one of the overshooting pairs and is no larger than its U. If omega(x)<f(x), no a-ray attains f, so x<H_r, and no active b>a ray equals f, so x is outside E_r and x<=Z_r. This proves both inequalities, handles both directions of departure, and supplies explicit witnesses of maximality. It is not a bound to be followed by computing all earlier omega values. Only the finite Apéry sets, bounded template list, arithmetic, congruences and finite comparisons enter.

If the least-positive convention is used at zero, change only that value to 1 and handle x=0 separately in the formula. If the convention is restricted to positive x, replace s_0=0 by a in the final exception calculation; do not change the ray data for positive x. The original 2013 definition assigns 0 to units. S=N gives f(x)=x and no exception. The 2013 and 2014 formulations concern departures from f itself, not the last absence of the smallest generator in a maximal bullet, nor the last departure from a recurrence indexed at x rather than x-a.

## 3. Pseudopolynomial evaluation and numerical examples

Computing Ap(S,g) by shortest paths on residues mod g with edges r -> r+h mod g of weight h for h in G gives the exact minima. For each allowed alphabet A with minimum b, all requisite c have weight <=(b-1)max(A). For numerical omega and D (as opposed to retaining every tied vector), at each weight W in this range keep only the maximum length of a factorization over A minus {b}; one elementary coin-change dynamic program calculates these lengths once for each A. We may allow lengths greater than b-1 in this DP: each new ray remains a valid bullet and cannot increase the maximum beyond omega; all genuinely maximal bullets had weight within the bound. Form H,C for each corresponding y. Within each pair (b,H mod b), discard any ray dominated by another with smaller/equal H and larger/equal C. This preserves the value function and the exact D formula applied to the retained rays, since the proof of that formula uses only the maximum and eventual intercepts. For the full set of maximal vectors use the unpruned c templates, or keep all ties with appropriate domains.

Independent Python checks (direct DP over allowed alphabets at each target weight, with the classical finite excess bound; no compression lemma used in this comparator): PASS for 207 minimal generator sets of size 2--4 contained in [2,13] and 29,403 target indices up to a valid eventual bound. The ray algorithm independently reproduces D(<6,9,20>)=12, D(<10,12,15>)=190 and D(<10,11,15>)=380 from the cited papers. It gives D=0 for <11,13,15> (not 66 as stated in 2013 Remark 3.7), <10,12,15,16,17>, <10,12,13,14,15,16,17,18,19,21>, and <100,121,142,163,284>, the last three listed with dissonance a in the 2017 table. These are explicit f-departure calculations, not a claim that the published tables were computed under a particular convention. For <11,13,15>, the independently proved AP formula (n=11,d=2,k=2,q=5,r=2) also gives the f value at every positive element, so the discrepancy can be checked without the ray algorithm. Investigate the original computational convention before inferring an error. For N there is no exception.

## 4. Priority and review boundary

Sources: https://arxiv.org/abs/1309.7476 (Remark 3.7, Problems 5.2, 5.3), https://arxiv.org/abs/1405.1714v3 (Problems F,G), Barron--O'Neill--Pelayo, *On Dynamic Algorithms for Factorization Invariants in Numerical Monoids*, Math. Comp. 86 (2017), 2429--2447, https://doi.org/10.1090/mcom/3160 (Thm 6.2, Lemma 6.11, Thm 6.12, Table 4). The 2017 paper gives the Apéry factorization characterization of bullets, a dynamic algorithm for omega and an explicit upper bound on the dissonance point, followed by computation of all omega values up to that bound. Its cited bound is (F(S)+g_2)/(g_2/a-1). The present proof uses its known excess description but adds zero-sum compression of maximizing vectors, finite affine rays, complete static maximality regions, and the CRT endpoint formula giving the exact last departure. Scoped searches on 2026-12-11 for maximal bullets, dissonance, residue/zero-sum characterizations, and recent omega-primality work did not find these precise results. This is a limited priority check, not an exhaustive guarantee. PDF text of the originals was accessible; attempted page images were unavailable. Independent reviewers must check the complete proofs and decide whether the static characterization meets the intended breadth of G and the F formula constitutes a new complete solution. No verified count change.
