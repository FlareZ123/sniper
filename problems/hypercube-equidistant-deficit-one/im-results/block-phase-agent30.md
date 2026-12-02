# Correlated block-phase isolation for modular fibres (Agent30)

## Result and scope

Let G be a finite abelian group, v_i in G, and P a complex multilinear polynomial on the binary cube of degree at most k. A weight polynomial F(z)=sum_A w_A product_{i in A} z_i (multiaffine, w_empty nonzero) can be used as a correlated choice of phases on a block of coordinates. Its contribution is the order of its first nonzero partial derivative at a character evaluation, rather than a count of individually zero factors. This gives a stronger phase budget on some structured modular fibres than the independent phases of Agent15 (`modular-fiber-phase-agent15.md`).

Here is a quantitative application to the folded even hypercube. As in that note, use an even mod-8 signature, consisting of |x| modulo 4 and the inner products modulo 2 with a basis of the translated centre space W, of dimension r. Thus the signature is a sum of generators v_i=(1,t_i) in G=Z/4 x F_2^r, where t_i is the i-th column of the basis matrix. Fix a signature in which k of the centre dot products L_b are zero modulo 8, and let P be the product of those k raw dot products (all remaining dot products are nonzero modulo 8 on this signature). Assume the fibre contains a word with all L_b nonzero, and that there exist s disjoint four-coordinate blocks in which the four column labels form a genuine affine plane (a,a+u,a+v,a+u+v with u,v linearly independent) and this word has odd weight on each of the s blocks. Let S consist of the words of this signature with P nonzero and with these specified odd block parities. In particular S is nonempty.

**Block-phase bound.** For every integer t>=0 satisfying

    Delta - t/2 > 0,    |G| exp(-2(Delta-t/2)^2/n) < 1,
    Delta=(n+s-4k)/4,

we have |S|>=2^(t+1), and hence at least 2^t-b residual antipodal classes outside a set of b centres. In particular, when r=o(n), this gives

    c(B) >= 2^((n+s-4k)/2-o(n)) - b

whenever the exponent has positive linear size. The ordinary independent-phase bound n-4k-o(n) remains available on the full signature. Thus on a family with s/n>=.24-o(1), k/n=.205+o(1), the new exponent is at least .21, exceeding both the earlier uniform prime-shell exponent 1-H_2(1/4)=.188721875... and the earlier independent-phase exponent .18 *on this signature*. No assertion is made that these are optimal bounds for that family, or that such a witness/packing exists for every B. The assumption of a nonzero witness is essential to this support result, as it is in the earlier phase-isolation theorem.

## 1. Weighted multiplicity lemma

Translate a proposed isolated witness to 0 by bit flips, changing each generator to g_i=(-1)^{x_i} v_i; the fibre becomes sum_i y_i g_i=0. Group coordinates into disjoint blocks. In a block with weight polynomial F, write nu(chi) for its multiplicity at (chi(g_i))_i: the minimum |T| for which the partial derivative d_T F is nonzero there (each coordinate differentiated at most once). Multiplying by the product of the evaluation coordinates for i in T, this derivative equals sum_{A containing T} w_A chi(sum_{i in A}g_i). Thus for a monomial y^T in a degree-k polynomial, the full weighted character sum is zero whenever sum_blocks nu(chi)>k. Character orthogonality then gives

    sum_{y: sum_i y_i g_i=0} P(y) product_blocks w_{supp(y) intersect block}=0.

The coefficients may be independently shifted in each block by a character psi, i.e. w_A replaced by w_A psi(sum_{i in A}g_i). For any fixed chi, this makes the multiplicities independent random variables with the distributions of nu under a uniform character of G. Suppose their sum has mean mu and their ranges have lengths at most D_j. Hoeffding plus a union bound shows that shifts with sum nu(chi)>k simultaneously for every chi exist if mu>k and

    |G| exp(-2(mu-k)^2 / sum_j D_j^2) < 1.

A block of deterministic multiplicity can be treated with range length 0. If every nonzero weighted term in the fibre except 0 has P=0, we obtain a contradiction to P(0) product F_j(0) nonzero. This argument also applies after grouping physical coordinates whose flip bits have been constrained equal: their generators add, and substituting the same binary variable in linear dot factors preserves the degree bound. It applies after fixing arbitrary coordinates as well.

## 2. Odd affine-plane weights

Use variables z_1,...,z_4 in an odd-parity plane, with signed generators after toggling the witness. At a uniformly random character of G, half the points are real signs and half imaginary signs. For real points the four signs are uniform among the eight even patterns: the augmented labels have rank 3. For imaginary points, the signs after factoring out i are uniform among the eight odd patterns, because the witness parity is odd. The product of the four evaluation coordinates is 1 on the real half and -1 on the imaginary half; all four coordinates have square 1 or -1 respectively.

Use the even-support weight

    F=(1+z_1)(1+z_2)(1+z_3)(1+z_4)
      +(1-z_1)(1-z_2)(1-z_3)(1-z_4).

Its constant is 2. At the two constant real sign patterns its multiplicity is 0; at the six balanced real sign patterns its multiplicity is 2 (the two leading derivatives have different supports). At every imaginary odd sign pattern its value is zero and a first derivative is nonzero: the products of 1+z and 1-z cancel, but their derivatives cannot cancel since (1+z_i) and (1-z_i) are nonzero and distinct. Its mean multiplicity is 5/4, versus 1 for four independent order-four phases. Its range length is 2.

There is a second even-support weight

    F_* = 1+z_1(z_2+z_3+z_4).

It has no degree-four term and therefore excludes a flip of all four bits. The three pair products z_1 z_i (i=2,3,4) are uniform among the four sign patterns with product +1, on each of the two character halves. Hence F_* vanishes at three quarters of the evaluations, always to multiplicity 1 since its derivative in z_2 is z_1. It has mean 3/4. Both weights preserve the odd parity of the plane by their even support.

For an unselected physical coordinate we use 1-z, of mean 1/4. A single order-two grouped variable admits 1-z of mean 1/2. If a pair parity in an odd plane is fixed, the complementary pair parity is fixed too. Relative to the witness, the four bits now flip in two complementary tied pairs. Both new generators have order 2, since their F_2 labels are nonzero and the Z/4 component is even. If a second independent pair parity is fixed, all four flip bits are tied and the new generator is (2,0), also of order 2. The means without further weight restrictions are respectively 1 and 1/2, by using independent factors on the grouped variables. The mean decreases by only 1/4 upon the first such test and by 1/2 upon the second. If a grouped plane's orientation is fixed, the global flip of that plane can be excluded using F_* for an untouched plane, a single 1-z factor on one grouped pair for the once-tested plane, or constant 1 on the fully grouped plane. In each case this costs exactly 1/2 in mean relative to its previous weight. Character shifts change no supports and no constant terms.

## 3. Isolation with a cost budget

Suppose |S|<2^(t+1). Starting from S, first test pair parities on any plane whose orientation (the four-bit word modulo simultaneous complementation) varies among surviving words. Choose a pair parity that is nonconstant and retain the smaller nonempty branch. At most two independent pair-parity tests are needed for any plane, because its parity was odd and the orientation has two binary coordinates. Continue until every selected plane has constant orientation among the survivors. Then isolate a single word by tests of either global sign in any selected plane or a single unselected physical bit, again retaining smaller nonempty branches. All tests are nonconstant, so each reduces the size by at least a factor of two. There are at most floor(log_2 |S|)<=t tests in total. Denote the number of first orientation tests by a, second orientation tests by d, selected-plane sign tests by h, and unselected-coordinate tests by j.

Actually impose the orientation tests and the unselected-coordinate tests on the polynomial/domain (ties or fixed bits), but do NOT impose the selected-plane sign tests there. Instead choose the indicated weights excluding the all-plane flip on each sign-tested plane, relative to the final witness. All other plane weights preserve its plane parity. Every nonzero weighted term with P nonzero must therefore be in S and satisfy all the actual imposed tests. Such words have the same orientation as the final witness in every selected plane by construction, even where we did not impose orientation equations explicitly. The exclusion of the all-plane flip on the sign-tested planes then enforces the sign tests on these words. Thus the final witness is the only nonzero weighted term with P nonzero. This is the reason sign tests can cost less than fixing a physical coordinate in the earlier phase-isolation argument.

The sum of multiplicity means is

    mu = n/4 + s/4 - a/4 - d/2 - h/2 - j/4
       >= n/4 + s/4 - t/2.

For the Hoeffding estimate, the sum of squared range lengths is at most n: an untouched plane contributes 4, every partially tied or sign-tested plane contributes at most 4, and each unselected coordinate contributes at most 1. Since the inequalities in the theorem imply mu>k and the required strict union bound, the weighted multiplicity lemma contradicts isolation. This proves the claimed support bound. The exact test cost a/4+d/2+h/2+j/4 can be used if further information about the shape of the support is available. The improvement is not simply an additional parity equation with an extra character-union penalty: the weights themselves enforce the selected parities, and the same ambient G is used throughout.

## 4. Families for which the signature parameters are nonvacuous

One can realize s=n/4 and k/n=.205+o(1) at a known all-nonzero witness with a centre span of dimension O(log n). Here is an elementary existence construction (no claim of extremality or superiority to every other bound). Let s be even, n=4s, and choose r even with 2^r>=n^8 and r=O(log n). For each j independently choose a base label a_j in F_2^r uniformly and independent plane directions u_j,v_j with u_j,v_j linearly independent. Use the four labels a_j, a_j+u_j, a_j+v_j, a_j+u_j+v_j as columns. A row indexed by b in F_2^r has entries b dot column. Every such row has even total weight. Set x_0 to have exactly one 1 (at the base label) in every plane. It is an even word. The contribution of a plane to L_b(x_0) is always +2 or -2, and for each nonzero b the signs of these contributions are independent fair signs over the independent bases, conditional on the directions. For distinct nonzero b,b', the two sign sequences are independent (b,b' are linearly independent), so counts of rows of each residue type are sums of pairwise independent indicators. As s is even, half the probability lies in L_b=0 mod 8 and half in L_b=4 mod 8; the zero value itself has probability binom(s,s/2)/2^s=O(1/sqrt(s)). Chebyshev implies that, with probability tending to 1, each of the two nonzero residue types has at least 2^(r-2) row labels. With probability tending to 1, no two row labels define the same folded row: for any nonzero difference b, the probability of a constant row on all planes is at most 2^(1-s), and there are at most 2^r-1 differences. Choose b_count=n/2-1 distinct centre labels including zero, with k=round(.205 n) labels of nonzero dot divisible by 8 and the remainder nonzero dot congruent to 4 modulo 8. The zero label itself has L_0=2s, nonzero, so account for its residue when choosing counts. This realizes the hypotheses with all n/4 planes odd at x_0. If the chosen centres span a proper subspace of the row index space, require that restriction of each chosen u_j,v_j to the centre span remain independent. This can be ensured by choosing the remaining centre labels uniformly without replacement within the residue types: alternatively reserve r linearly independent centre labels among the nonzero-dot labels first. Indeed the expected fraction of labels with zero dot tends to zero, so by Markov the nonzero-dot labels exceed half the full label space with high probability and span F_2^r. Reserve these r labels and zero, then fill the specified residue counts, which both exceed r+1. Thus the actual basis column labels still form genuine affine planes. The new exponent is .215-o(1), compared with .18-o(1) from independent phases on this signature.

## 5. Boundary and independent-research note

For pure order-two generators with every generator nonzero, correlated multiaffine weights cannot raise the *average multiplicity per coordinate* above 1/2. To see this, expand F in the interpolation basis P_a(z)=product_i(1+(-1)^a_i z_i), a in F_2^m. At a real sign evaluation labelled by t the multiplicity is min_{a: coefficient nonzero} d_H(t,a): at the minimal distance the derivative on the mismatch coordinates receives the unique contribution from that a. For any one such a, each evaluation sign is uniform by the nonzero-generator assumption, so E d_H(t,a)=m/2, and the minimum can only decrease this. This provides a genuine boundary of this particular improvement. For q=4 the real and imaginary interpolation bases differ, allowing the two odd-plane polynomials above to exploit correlations.

Remaining gap: there is no all-family structural guarantee of sufficiently many disjoint odd planes in a nonzero-witness signature with sufficiently small k. The exponent in the theorem is .125 even for an entire odd-plane tiling at k=n/4, below the uniform prime-shell exponent. Thus this result is a structural support theorem improving the previous modular-phase budget in a concrete regime, not a proof of a larger universal exponent. Search over larger stabilizer-type weights did not yield a stronger average-per-coordinate gain than the plane example in small exploratory cases; that search is not an exhaustive upper bound. Independent mathematical review and external novelty checks remain pending.
