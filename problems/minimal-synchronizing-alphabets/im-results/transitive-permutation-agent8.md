# Transitive permutation alphabets: all non-elementary-2 cases

Agent 8, 2 December 2026. **Analytic theorem plus an exact finite certificate; independent review and external priority pending.** This strengthens the [uniform-orbit theorem](uniform-orbit-cyclic-agent8.md) for the numerical clause of de Bondt Conjecture (i), arXiv:1902.05331v1. The original conjecture asks at most n letters in every minimal synchronizing alphabet on n>=3 states.

**New theorem.** If the permutation letters generate a transitive group, the conjectured n-letter bound holds unless that group is the regular elementary abelian group of order 2^k with k>=4. In particular the bound holds for every transitive permutation group at all non-power-of-two orders, and for all transitive permutation groups through order eight. The unrestricted original (including intransitive permutation groups and alphabets without permutations) remains open.

## 1. Minimal transitive generating subset

Let P be the permutation letters of A. Choose an inclusion-minimal subset P0 generating a transitive H, put t=|P0|, and let V be the rational sum-zero permutation module. Write ell=ell_H(V) for its rational composition length. The earlier uniform-orbit theorem shows that A has a synchronizing subalphabet containing P0 with at most t+ell letters, even when some additional letters are permutations. Thus it suffices to bound t+ell by n.

For each g_i in P0, H_i=<P0 minus {g_i}> is intransitive, so V has a nonzero H_i-fixed vector. Decompose V as a direct sum of rational simple H-modules U_j (with multiplicities), of dimensions d_j. Let I_j be the set of i with U_j^{H_i} nonzero. These sets cover all t indices. For i in I_j choose nonzero u_i in U_j^{H_i}. The u_i are linearly independent: apply g_i-1 to a linear relation, which kills every u_l with l!=i but not u_i (otherwise u_i would be H-fixed; V has no H-fixed vector). Therefore |I_j|<=d_j.

### Primitive case

If H is primitive, every simple U_j in V is faithful. Indeed the kernel of its H-action is normal; a nontrivial normal subgroup of a faithful primitive permutation group is transitive (its orbits form a block system), and hence has no nonzero fixed vector in V. This contradicts U_j being fixed by the kernel.

If some |I_j|=d_j, the chosen u_i form a basis, and every generator g_l with l outside I_j fixes the basis, hence acts trivially on the faithful U_j. No identity permutation is in an inclusion-minimal transitive set, so there is no such l. Thus t=d_j and t+ell<=n since the other ell-1 simple summands have dimension at least one. Otherwise every |I_j|<=d_j-1 and

    t <= sum_j (d_j-1) = n-1-ell.

In both cases t+ell<=n. This uses only primitive group normal-orbit structure and elementary rational representation theory, not a classification of primitive groups.

### Imprimitive case with no nontrivial rational linear constituent

Suppose H has a nontrivial block system of b blocks each of size s, n=bs. Select at most b-1 of the generators to be transitive on the blocks, by successive orbit merges on the quotient. Their subgroup has at most s orbits on Q (each orbit meets all blocks equally). Add at most s-1 further generators to achieve transitivity on Q. Inclusion-minimality of P0 gives t<=b+s-2<=n/2, since b,s>=2. If every simple summand of V has dimension >=2 then ell<=(n-1)/2, proving the bound.

### All sign-character cases except the regular elementary-2 group

Fix a point stabilizer K of H. A rational one-dimensional character of H occurs in the permutation module iff it is trivial on K; each such character occurs once. Explicitly its eigenfunction on Q=H/K is given by the character on a coset representative, and its values are determined by its value at K. Such characters have values in {+1,-1}. They form a group X of size q=2^d including the trivial character. Let N be their common kernel. Independent characters give a surjective homomorphism H -> (C2)^d, so [H:N]=q, and K<=N. The N-orbits are q blocks of equal size s=n/q, with regular elementary-2 action of H/N on the blocks.

If 2<=q<n, choose d of P0 whose quotient images form a basis. Their subgroup is transitive on the q blocks and has at most s orbits on Q. At most s-1 more of P0 achieve transitivity. Therefore t<=d+s-1 by inclusion-minimality. There are exactly q-1 rational one-dimensional constituents in V, all other simple dimensions >=2, hence ell<=(n+q-2)/2. Since d=log2(q)<=q/2 and s>=2,

    d+s-2 <= q(s-1)/2,

so t+ell<=n. If q=n, then N=K is normal and fixes every point, hence trivial by faithfulness. H is exactly a regular elementary abelian 2-group.

Together these cases establish the result whenever some inclusion-minimal transitive permutation subset does not generate a regular elementary-2 group. In particular this covers every order not a power of two.

## 2. A larger permutation group containing a regular elementary-2 basis

Suppose n=2^k and P0 is a translation basis for H0=C2^k regular on Q=F2^k. If the full permutation group G is larger, choose g in P outside H0. The enlarged H1=<H0,g> is transitive and not regular elementary-2 (its order exceeds n), so its sign-character count q1 divides n and q1<=n/2. Hence ell_H1(V)<=(n+q1-2)/2<=3n/4-1. Retaining k+1 permutation letters and using the uniform-orbit theorem gives

    |A| <= k + 3n/4 <= n   for n>=16.

The remaining small orders can be handled without a group classification. In a minimal alphabet containing the translation basis, no extra permutation g can be affine over F2. If its linear part L is identity it is already a translation. Otherwise an invertible binary L has some off-diagonal entry L_ij=1. The translations by all basis vectors except e_i, together with g, generate the translation by L e_j via conjugation, and therefore by e_i. The omitted translation letter is redundant, a contradiction.

For n=4 every permutation is affine (AGL(2,2) acts faithfully on four points and has order 4*6=24); thus no extra permutation is possible in a minimal alphabet. For n=8, the bound k+1+ell_H1<=8 holds immediately if q1<=2. If q1=4, the two independent nontrivial sign characters of H1 restrict to two independent Walsh characters of H0 (a character trivial on H0 would yield an H0-fixed nonconstant eigenfunction). Let v span their common annihilator in F2^3. Since g preserves both characters up to sign, its displacement lies in a fixed coset of <v>, so

    g(x) = x+w+epsilon(x)v.

Bijectivity forces epsilon(x)=epsilon(x+v); hence epsilon is a Boolean function on F2^3/<v> of size four. Since g cannot be affine, epsilon is nonaffine. Its sign function has all four Walsh coefficients nonzero: a Boolean function on two bits is affine exactly when its truth table has even parity, and a sign function with an odd number of negative entries has Walsh sums +/-2.

The four Walsh characters chi with chi(v)=-1 span a rational H1-invariant space W. Pullback by g maps each such chi to chi(w) chi(x)(-1)^epsilon(x), whose Fourier support is all four characters in W. Since the regular translations split W into four distinct rational character lines, every nonzero H1-invariant subspace contains one line, and hence all four. Thus W is irreducible. The remaining nonconstant constituents are the three one-dimensional quotient characters, so ell_H1=4, giving |A|<=4+4=8. Row and column representations have the same composition lengths (dual representations). This finishes all cases with G larger than a regular elementary-2 subgroup.

## 3. Regular elementary-2 groups of orders 4 and 8

Here all permutation letters are translations. In a minimal alphabet they must be a basis, since any linearly dependent generator is a word in the others. Let S be the singular letters, m=|S|, and t=n-1 the number of nontrivial Walsh character lines. For T subset S let D(T) be the uniform row-orbit space with all translations retained. It is the direct sum of some Walsh lines. The uniform-orbit extension theorem gives the necessary bound

    dim D(T) <= |T| + (t-m)                  (1)

for every T: otherwise a smaller synchronizing subalphabet would exist.

For n>=4, m=t is impossible. By (1), every singleton D({a}) is exactly one character line (nonzero since singular). Choose one representative for each different line; their union orbit space equals the direct sum of those lines by (1). Replacing a representative by any other letter seeding its line gives the same space, hence it is invariant under every singular map and contains all their uniform deviations. Thus it must be V, and all t letters have distinct singleton lines. Deleting any letter leaves precisely the other t-1 lines, since deletion does not synchronize. Its complementary character line in column space is invariant under all other letters, with mean zero; a pullback of a Walsh sign in a one-dimensional line must be that sign or its negative. For any distinct nonzero characters chi1,chi2, their product chi3 is another nonzero character. The letter associated to chi3 preserves chi1 and chi2 up to signs, hence chi3 up to sign. This contradicts its nonzero singleton uniform deviation in chi3. Therefore m<=n-2. At n=4 this gives 2+2<=4.

For n=8 it remains to exclude m=6, because m=7 was just excluded. We give an exact finite proof using [the replay](../sims/elementary-eight-agent8.cpp). In this case (1) is dim D(T)<=|T|+1. The seven nontrivial Walsh characters are indexed by c=1..7; the constant is c=0. For a transformation f define its dependency support dep_f(c) as the exact set of characters occurring in chi_c composed with f (Walsh sums of eight signs). A nonempty subset W of the seven nontrivial characters is a balanced invariant column space for f iff dep_f(c) is contained in W for each c in W, with the constant excluded. This criterion is exact, since translations make every rational invariant subspace a sum of character lines. Write I_f for the set of all such W. For an alphabet T of singular maps, I_T=intersection_{f in T} I_f. Then T plus translations is nonsynchronizing iff I_T is nonempty: the orthogonal complement of D(T) in the sum-zero column space is exactly the largest such balanced invariant space. In detail the complement is invariant under the pullback of each map because D(T) is row-invariant, and has zero mean after pullback because all uniform deviations are in D(T); conversely a balanced invariant space annihilates every uniform deviation. The largest space is the union of all W in I_T. Thus

    dim D(T) = 7 - popcount(union I_T).

Posttranslation of f only multiplies the pulled-back character by a sign and leaves I_f unchanged, so normalize f(0)=0. Enumerate all 8^7=2,097,152 remaining assignments, excluding permutations. The singleton constraint (1) allows only dim D({f})<=2; this dimension is computed by closing the initially constant-dependent characters under backwards dependency. There are 1,680 eligible normalized maps, yielding 336 distinct I_f profiles (231 of singleton dimension one, 105 of dimension two). No two letters in a minimal family can have identical profiles, as then deleting either would leave the same full intersection.

Search every increasing six-profile subset, with only necessary prunes:
- partial intersection cannot be empty before six or nonempty at six;
- adding a profile must remove at least one current common W (otherwise its deletion never changes the final intersection);
- maintain for each chosen i the witness family (intersection of all other chosen profiles) minus I_i; it must stay nonempty, and on addition of f it is intersected with I_f;
- enforce dim D(T)<=|T|+1 at every prefix using union of the exact common W masks.

The literal no-symmetry replay visits 1, 331, 11804, 29070, 6924, 84, 0 recursive nodes at depths 0..6. There is no six-profile family. The final zero at depth six proves exclusion; no heuristic search or solver timeout. The enumeration uses two 64-bit halves of a 128-bit set of the 127 nonempty W masks, and integer Walsh sums. This establishes m<=5, so with three translation letters |A|<=8.

## 4. Remaining mathematical problem

For transitive permutation groups the only uncovered case is G regular elementary abelian of order 2^k, k>=4. Here the representation length alone is n-1, and the previous singleton argument improves the singular count to n-2 but not the needed n-k. The simultaneous Fourier and pair-difference reachability constraints appear promising; (1) is useful for finite and structural exclusions. The full original conjecture still also includes arbitrary intransitive permutation groups and alphabets without permutations; equality-case reset lengths are untouched. Independent review and novelty gate pending; no verified increment.
