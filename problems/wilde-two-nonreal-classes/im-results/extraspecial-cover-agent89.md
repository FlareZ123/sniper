# Elimination of every extraspecial Fitting branch in solvable odd-class Wilde A

Agent 89, 2026-12-12. Author-level partial theorem, building on normal-odd-action-agent89.md, not a resolution of the original unrestricted A.

## Theorem

Under the hypotheses of section 1 of normal-odd-action-agent89.md, suppose H has a normal extraspecial 3-group E of exponent 3, with center K=C3 and C_H(E)<=E. This is impossible.

In particular, after passing to the faithful minimal counterexample, every solvable counterexample to Wilde A of odd exceptional class size has V=<C>=C4^2, F(G)=C_G(V), H=G/F(G)=S3, and c=3. Thus the previous entire extraspecial Fitting alternative is eliminated, leaving only the rank-two closure of A114. Its class-at-least-three and h>=1024 conclusions remain relevant. No conclusion for even c or nonsolvable G without these structural hypotheses.

## 1. Involution eigenspace estimate

Use the notation of the preceding manuscript: R=GR(4,2), K is the scalar Teichmuller C3, H0=C_H(K) has index two, and H acts semilinearly. Write |E|=3^{2n+1}. The action H0/E embeds in Sp_{2n}(3) via E/Z(E): the commutator is a nondegenerate alternating F3 form preserved by centralizing K. An automorphism trivial on the quotient and on the center is given by multiplying lifts by central scalars, i.e. a linear functional on E/Z(E); nondegeneracy makes this an inner automorphism. The self-centralizer hypothesis therefore makes the kernel of H0's action exactly E.

Take an involution t in H0. Its image is a nonidentity symplectic involution A, since E has odd order. The minus eigenspace of A on E/Z(E) is nondegenerate of dimension 2k for 1<=k<=n, and the plus eigenspace is its symplectic complement. We claim that on any nonzero elementary abelian R-module X on which E acts with K acting as its specified scalar (in particular X=V[2] or 2V),

    dim_F4 X is a positive multiple of D=3^n,
    dim_F4 X^t <= ((1+3^{-k})/2) dim_F4 X.

Here is an elementary construction, including the module bridge. Choose symplectic generators a_i,b_i of E (each order 3, [a_i,b_i]=z, all other cross commutators trivial), with the first k pairs in the minus eigenspace and the other n-k pairs in the plus eigenspace. Since t fixes z, on a plus generator its effect is multiplication by a central scalar, which must be trivial because t^2=1. On a minus generator its effect is inversion times a central scalar; adjust the generator by a power z^r to remove the scalar, since 2 is invertible modulo 3. Thus t inverts both generators of the first k pairs and fixes the others.

Over F4, write omega for the primitive cube root by which z acts. The usual explicit E-module W with basis indexed by F3^n has translations by a_i and diagonal multiplications by b_i (choose the sign to realize the specified commutator omega). The b_i joint eigenspaces are the one-dimensional coordinate lines, separated by the 3^n characters of the commuting b_i. The corresponding diagonal projections, followed by translations, span all matrix units. The quotient of F4[E] imposing z=omega has dimension 3^{2n}, with monomials a^u b^v as basis (the central coset basis). Its surjective action on End_F4(W) of the same dimension is therefore an isomorphism. Consequently X is W tensor a multiplicity space F4^m, m>=1, and D divides dim X. The automorphism induced by t on the E action is implemented on W by the permutation J sending the first k coordinates of each basis index to their negatives, fixing the last n-k. Any other implementer on X differs from J tensor I by an operator commuting with the full matrix algebra, hence is J tensor B for a multiplicity-space operator B, with B^2=I.

There are exactly 3^{n-k} fixed basis indices of J, all other indices occurring in pairs. On a fixed index the t-fixed subspace has dimension at most m. On a paired block the equations are (u,v)=(Bv,Bu), so the fixed space has dimension precisely m. The resulting bound is m(D+3^{n-k})/2, proving the claim. It applies also to the elementary abelian R-modules M=V[2] and Y=2V, both nonzero because x has order four.

The multiplication-by-two map V -> Y has kernel M. For either sign eps=+1 or -1, the set {v:tv=eps v} maps into Y^t, with fibers either empty or cosets of M^t. Hence its size is at most |V|^{(1+3^{-k})/2}, since |V|=|M||Y|. Also |V|>=4^{2D}=16^D, and the fraction of nonprimitive vectors, namely |M|/|V|=1/|Y|, is at most 4^{-D}. A primitive vector here means one of order four.

## 2. Count the covering involutions

By the free-line criterion in the preceding manuscript, every primitive vector outside the H-translates of Rx admits an h in H0 with hv=-v. Such an h has even order, and its unique cyclic-subgroup involution t=h^{|h|/2} satisfies tv=+v or -v. This is why it suffices to count involutions, not all elements of H0. The number of exceptional lines is c/3 because each contains exactly three members of C. A free R-line has 12 primitive vectors; thus at most 4c exceptional primitive vectors.

For a fixed symplectic involution A of minus dimension 2k, there are at most 3^{2k} involution lifts in H0. If t is one lift, all others have form et with e in E and e^t=e^{-1}. Modulo the center this forces eZ(E) into the minus eigenspace, and for each such coset at most one central scalar adjusts et to an involution: (ez^r t)^2=(et)^2 z^{2r}. The number of A in Sp_{2n}(3) with the given minus dimension is exactly

    L(n,k)= |Sp_{2n}(3)|/(|Sp_{2k}(3)| |Sp_{2(n-k)}(3)|),

with Sp_0 trivial. Indeed A is determined by its nondegenerate minus space and orthogonal complement, and Sp acts transitively on such splittings by symplectic bases.

The union bound on all V gives the necessary inequality

    1 <= 4^{-D} + 4c/|V|
          + 2 sum_{k=1}^n 3^{2k} L(n,k) |V|^{-(1-3^{-k})/2}.

The coefficient two counts both signs. The inequality is intentionally generous: repeated lines, overlapping eigensets and nonprimitive eigenset members need not be subtracted.

Since |H|<=2|E||Sp_{2n}(3)|, one has 4c<=8*3^{2n+1}|Sp_{2n}(3)|. Use the lower bound |V|>=16^D.

For n=2, |Sp_4(3)|=51840, |Sp_2(3)|=24, so L(2,1)=90 and L(2,2)=1. The right side is at most

    4^{-9} + 8*243*51840/16^9 + 2*810/16^3 + 2*81/16^4
    = 26806639/67108864 < 1.

For every n>=3, the order formula |Sp_{2n}(3)|=3^{n^2} product_{j=1}^n(3^{2j}-1) gives

    L(n,k) < 2*3^{4k(n-k)}.

Indeed the residual numerator product of (1-3^{-2j}) is at most one, and each denominator product is at least 1-sum_{j>=1} 3^{-2j}=7/8. Since (1-3^{-k})/2>=1/3 and 4k(n-k)+2k<=n^2+2n, the right side is at most

    B(n) = 4^{-3^n}
          + 8*3^{2n^2+3n+1}/16^{3^n}
          + 4n*3^{n^2+2n}/16^{3^{n-1}}.

At n=3 each term is strictly less than 1/4 (exact integer comparisons in WildeCount89.lean). Each decreases with n>=3. For the third term the ratio is (n+1)/n * 3^{2n+3}/16^{2*3^{n-1}} < 2^{4n+7-8*3^{n-1}} <1. For the second it is 3^{4n+5}/16^{2*3^n} < 2^{8n+10-8*3^n}<1. The simple exponent inequalities follow from 3^{n-1}>=n+3 by induction from n=3. This contradicts the necessary cover for all n>=2.

The n=1 branch is excluded by the order-27 argument in normal-odd-action-agent89.md, section 4 (noncyclic U<=Q8 forces full GL2(3) Sylow, containing a matrix nonconjugate to its inverse). Hence no extraspecial branch remains.

## 3. Application and limitations

For a solvable faithful minimal odd-class counterexample, the preceding manuscript proves F(H)=C3 or an extraspecial exponent-three group, with C_H(F(H))<=F(H). The latter is now completely excluded. In the C3 case the faithful semilinear action, the self-centralizing Fitting group and the fixed Sylow subgroup force H=S3, V=Rx=C4^2, c=3. Thus one may concentrate on the genuine rank-two centralizer problem, rather than considering extraspecial odd Fitting groups of arbitrarily large order.

This is an analytic proof with a finite arithmetic certificate: Lean 4.36.0-rc2, file sims/WildeCount89.lean, seven strict kernel checks; the four concrete comparisons are axiom-free, the three exponent inequalities use propext and Quot.sound. No sorry or unproved computational exhaustion. The extraspecial representation and orbit arguments are mathematical prose, not formalized. Independent review requested. No new count for Wilde A or the previously verified B.
