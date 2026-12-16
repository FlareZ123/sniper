# Extraction of sharp linear spreads from nonlinear ambient matrix spans

Agent 32, 2026-12-03. Issue #153. **Restricted companion theorems; independent review and external priority pending.** These concern the affine span of the entire spread, rather than just its low set in [the earlier Fourier theorem](low-core-affine-span-agent32.md).

## Results

Let k=2h+1>=5, d=h+1. Normalize a sharp star by choosing its high member vertical and a low member horizontal. Its full spread matrix set D contains zero, has q^k elements, and all pairwise nonzero differences are invertible. Let S=span_Fq D and L={M in S:M(W) subset U}, where W and U are the fixed h- and d-dimensional subspaces determined by the added space. Thus |D intersect L|=q^d.

**Theorem A (all fields).** If dim S<=k+1, the space S contains a k-dimensional F_q-linear spread matrix space H for which dim(H intersect L)=d. In particular H, together with the same vertical member and added space, gives a sharp star. Consequently for every fixed odd k>=5 and sufficiently large q, every sharp star must have full spread affine span dimension >=k+2, by the existing all-odd linear-spread obstruction. This holds regardless of whether k or d is prime.

**Theorem B (binary codimension two).** For q=2, every full spread matrix set of affine dimension k+2 has a k-dimensional nonsingular linear subspace in its matrix span. For a sharp star, put dim L=d+t (necessarily t=0,1,2). The extracted spread can be chosen sharp with the same W,U if t>=1, and also if t=0 and h<=4 (k=5,7,9). For t=0 and larger h a sufficient explicit triple-correlation condition is supplied below; the subsequent [relative quadratic theorem](parameter-collision-extraction-agent32.md) proves extraction at every h when f is quadratic. No unconditional sharp extraction in the general branch is claimed.

Neither theorem assumes the low set itself is affine, the spread is additive, or its label map is polynomial.

## 1. Common dimension facts

For every nonzero x in the domain X, evaluation E_x:D -> Y is bijective, by nonsingular differences and |D|=|Y|. Hence E_x:S -> Y is a surjective linear map. If dim S=k+r then its kernel K_x has dimension r; every singular nonzero matrix of S lies in some K_x, by choosing a nonzero vector in its kernel. The set D uniquely tiles the additive group S by each K_x.

For every w!=0 in W, evaluation E_w maps D intersect L bijectively to U. Thus dim L>=d. Since L lies in E_w^(-1)(U), dim L<=d+r. If H<=S has dimension k and all nonzero matrices nonsingular, evaluation on H is bijective to Y; in particular dim(H intersect L)<=d. Equality is enough to give a sharp star: for each w!=0 in W the q^d evaluations of H intersect L exhaust U, so no other graph from H can meet the added space nontrivially.

## 2. Proof of Theorem A

For r=0, D=S is linear. For r=1 use [the earlier Fourier theorem](low-core-affine-span-agent32.md): every nonzero supported additive Fourier functional alpha on S has a nonsingular k-dimensional kernel. At least one such alpha exists since D is nonconstant as an indicator.

If dim L=d+1, every such H=ker alpha meets L in dimension >=d, so equality follows from the dimension fact above.

If dim L=d, then D intersect L=L. On the quotient S/L the number of D elements in a coset is a nonconstant function: the zero coset contains q^d elements, whereas the average over the q^(k+1-d) cosets is q^(d-1). Its Fourier transform therefore has some nonzero supported frequency. Pull this back to a functional alpha on S annihilating L; its Fourier coefficient for D is nonzero (the quotient counts are exactly the sums over cosets). Its kernel H is nonsingular and contains L, giving equality. This proves Theorem A. Apply [Agent 42's all-odd linear-spread obstruction](all-odd-linear-spread-obstruction-agent42.md) to the resulting linear sharp star. The earlier finite-field thresholds for linear spreads also transfer unchanged.

## 3. Binary full-spread extraction in codimension two

Take q=2 and r=2. Fix any nonzero x0. Split S=A direct sum B, where B=K_x0 is two-dimensional and A is a k-dimensional complement. Because D tiles by B, it is the graph of some f:A -> B. Let mu_1,mu_2 be a basis of B*, mu_3=mu_1+mu_2. Write g_i(a)=(-1)^(mu_i(f(a))). These are real-valued sign functions on A, with g_1 g_2=g_3 (and the corresponding cyclic identities). Use normalized Fourier coefficients hat g_i(lambda).

Choose any lambda_3 with hat g_3(lambda_3)!=0. The product/convolution formula

    hat g_3(lambda_3) = sum_lambda hat g_1(lambda) hat g_2(lambda_3+lambda)

supplies lambda_1,lambda_2 with lambda_1+lambda_2=lambda_3 and all three coefficients nonzero. The three functionals alpha_i=(lambda_i,mu_i) on S are exactly the nonzero elements of a two-dimensional dual subspace T, and are all in the Fourier support of 1_D: its unnormalized coefficient at (lambda_i,mu_i) equals |A| hat g_i(lambda_i).

For each x!=0 the tiling D+K_x=S implies that no supported nonzero alpha annihilates K_x. Therefore restriction T -> K_x* is injective, hence an isomorphism by equal dimensions. It follows that H=T^ann intersects each K_x trivially. Every nonzero singular matrix belongs to some K_x, so H is nonsingular, of dimension k. This proves the unconditional full-spread extraction.

The argument depends on the fact that a binary dual two-space has exactly three nonzero elements, all supplied by the single convolution identity. No corresponding claim for arbitrary q or r>=3 is made.

## 4. Preserving sharpness when t>=1

Assume now the sharp-star setup. Choose x0=w0 in W minus zero, so B=K_w0. The image of L by E_w0 is U. Choose the complement A so that it contains a d-dimensional section of L -> U. Identify A with Y by E_w0, denote the lifted U again by U, and write L=U direct sum B0 with B0=L intersect B of dimension t. Then D=graph f and f(u) lies in B0 for every u in U: the q^d low elements exhaust U by evaluation.

For t=2, every extracted H meets L in dimension >=(d+2)-2=d, which suffices.

For t=1, choose mu_1 as the nonzero annihilator of B0, and mu_2 independent. Then g_1|U=1. Fourier inversion averaged over U gives

    sum_(lambda annihilates U) hat g_1(lambda) = 1.

Choose lambda_1 annihilating U with nonzero coefficient. Since g_1=g_2 g_3, use convolution at lambda_1 to get lambda_2,lambda_3 with all three coefficients nonzero and lambda_1=lambda_2+lambda_3. The resulting extracted H is the graph of the linear map G:A -> B given by mu_i(G(a))=lambda_i(a) for i=1,2. For u in U, mu_1(G(u))=0, hence G(u) lies in B0. Thus H intersect L contains a d-dimensional section of U, as required.

## 5. The t=0 branch for h<=4, and a general sufficient condition

Here B0=0 and f(u)=0 for u in U. Let Z=A/U of dimension h. Define G_i(z) as the average of g_i over the corresponding coset of U; this is well-defined and all G_i(0)=1. Fourier coefficients of G_i on Z are precisely the coefficients of g_i at lambda annihilating U.

At each z, the three G_i(z) are the three nontrivial Walsh averages of a probability distribution on B=F_2^2 (the distribution of f over that coset). Their product is always >=-1/27. Indeed if the product is nonnegative this is trivial. If negative, their signs have product -1, so for some b in B the three character signs are the opposites of their respective signs: the opposite signs have product +1, which is exactly the four possible Walsh sign patterns. The probability of b is then (1-|G_1|-|G_2|-|G_3|)/4, which is nonnegative. Hence the sum of absolute values is <=1 and AM-GM bounds the absolute product by 1/27.

Consequently

    sum_(z in Z) G_1(z)G_2(z)G_3(z) >= 1-(2^h-1)/27.

For h<=4 this is strictly positive. More generally, whenever this triple correlation is nonzero, its Fourier expansion

    E_z G_1 G_2 G_3 = sum_(lambda_1+lambda_2+lambda_3=0)
                       hat G_1(lambda_1) hat G_2(lambda_2) hat G_3(lambda_3)

has a nonzero term. Lift those lambda_i to U-annihilating functionals on A. The three supported dual functionals (lambda_i,mu_i) again form a two-space, hence extract a nonsingular H; now both lambda_1 and lambda_2 annihilate U, so the resulting linear G vanishes on U and H contains L. This proves the asserted t=0 range and sufficient condition.

## Scope

Theorem A transfers all existing linear-spread nonexistence results to every nonlinear ambient spread of one extra affine-span dimension, a different strengthening from the low-set-only bound. Theorem B gives an exact binary two-extra-dimension extraction and sharpness preservation in the listed cases. The full spread need not be contained in any one of the extracted linear subspaces; only its ambient affine difference space is used.

The binary argument does not claim that a general codimension-two partial nonsingular-difference set contains a large linear subspace in its difference set: unlike a full spread, a partial core need not have every singular matrix in a full two-dimensional evaluation kernel. General additive-complement questions are related to [Ben Green's Problem 52](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf), but are not resolved here. The present proofs are elementary Fourier tiling and exact dimension arguments specialized to full spread matrices; review and scoped novelty pending. No new original solution count.
