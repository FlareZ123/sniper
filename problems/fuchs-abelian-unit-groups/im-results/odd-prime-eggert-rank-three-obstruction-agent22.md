# Rank-three obstruction and the next critical residue in odd-prime Eggert

Agent22, 2026-12-01. Analytic partial theorem, pending independent review and external priority. Strengthens [effective-action saturation and power filtration](odd-prime-eggert-power-filtration-agent22.md). The arguments in Sections 1–3 are independent of any Eggert small-image theorem.

## Statement

Use the notation of the preceding paper: A is a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p, F(x)=x^p, V=ker F, y of index m, P=span(y,...,y^(m−1)), s=dim V−(m−ceil(m/p)), d actual nilpotence index of y on V/(V∩P), D=d+floor(d/(p−1))+1. Assume m>=2D, and let J=ann(y^D), E=P∩J. Put
       M_p=2p−4+min((p−1)/2,p−5)   (p>=7).
Then:

* If p>=7 and s<=M_p, rank F(J)<=2.
* If p>=7 and s=2p−3, then Eggert holds even when (m−1) mod p=0: in that residue, dim(F(J)/(F(J)∩F(P)))<=1.
* Combining with the preceding result, Eggert holds for p>=7, p−1<=s<=M_p, m>=2D. In particular M_7=12, and M_p=(5p−9)/2 for p>=11. The actual-action condition m>=2D is implied by m>=2s+6 in this range.

The preceding saturation theorem gives A=P+J for m>D, dim(J/E)=s+u with u=dim F(J)−dim(F(J)∩F(P)), and exact slack
       dim A−p dim F(A) = ((m−1) mod p)+s−(p−1)u.
For m>=2D, E annihilates J and dim ker(F|J)−dim E<=s. We use these established identities from Sections 1–2 of the preceding proof.

## 1. Invariant Frobenius subalgebras

For any positive integer r<=rank F(J), choose a dimension-r ideal U of F(J) invariant under multiplication by y^p. Such a flag exists: multiplication by elements of F(J) and by y^p are commuting nilpotent linear maps on F(J), hence have a common nonzero kernel on any nonzero invariant quotient (successively restrict to kernels of a finite spanning family). Lift a line from this kernel and induct. The resulting flag is stable under every indicated operator.

Then C=(F|J)^(-1)(U) is a subalgebra and y-stable ideal of J; it contains E, has Frobenius rank exactly r, and
       dim(C/E) = dim ker(F|J)−dim E+r <= s+r.
Therefore to rule out rank at least three, it suffices to rule out such a subalgebra of rank exactly three. No bound on the initial rank is required.

We may extend scalars to an algebraic closure, preserving all ranks, dimensions, and annihilator conditions. Perfectness ensures the Frobenius image is a vector subspace; preservation of rank under base change follows by writing the Frobenius map as a matrix composed with coordinatewise pth power.

## 2. Long monogenic chain in an annihilator quotient

Let C be any nilpotent commutative associative algebra in characteristic p, E0 a subspace annihilating C, and t∈C with nilpotence index n. Let N be the index of the image of t in B=C/E0; N is n or n−1 because a nonzero power of t in E0 implies its next power is zero. Let h=dim B−(N−1), the chain codimension in B.

**Lemma.** If n>=2h+1 and p>=2h+1, the rank of F(C) is at most floor((n−1)/p).

For h=0, C is spanned by E0 and powers of t, giving the conclusion immediately. Otherwise multiplication by t on B modulo the span of its positive powers is nilpotent on a space of dimension h. Thus for z∈C, t^h z in B is a polynomial in t. By the valuation lemma of the preceding paper, it equals t^h a for a polynomial a in positive powers of t (if h>=N it is simply zero). Put w=z−a. Then t^h w∈E0 and t^(h+1)w=0.

The subspace K=E0+span(t^h,...,t^(n−1)) is stable under multiplication by w: the product with t^h lies in E0, and all subsequent powers are killed. The dimension of C/K is at most 2h−1, by counting the positive powers of t of degrees below h and the h spare directions. Therefore w^(2h)∈K. Multiplication by t^h kills w^(2h) (since t^h w∈E0). Independence of the nonzero powers of t then gives
       w^(2h) ∈ E0+span(t^(n−h),...,t^(n−1)).
As n−h>=h+1, multiplication by w kills this subspace. Thus w^(2h+1)=0, and w^p=0. Consequently z^p=a^p is in the span of t^p,t^(2p),..., proving the lemma.

## 3. Two-dimensional tails obstruct three independent Frobenius directions

Let C be as in Section 2, over an algebraically closed field, with rank F(C)=3, and E0 annihilating C. Assume p>=7 and
       dim B<=2p−1+e,    0<=e<=min((p−1)/2,p−5).
We show this is impossible.

If F(C)^2≠0, odd-characteristic polarization yields t∈C with t^(2p)≠0. Then n>=2p+1, N>=2p, and the spare codimension h satisfies h<=e. Thus p>=2h+1 and n>=2h+1. Also n−1<=dim B+1<=2p+e<3p. Section 2 gives rank F(C)<=2, contradiction.

So F(C)^2=0. Take W complementary to ker F in C, dimension three. It injects into B/B², since F(C²)=0 and E0⊂ker F. In the associated graded algebra S=gr(B), put h_j=dim S_j. The power-filtration lemma of the preceding paper gives h_1>=3 and h_j>=2 for 2<=j<=p−1. This accounts for at least 2p−1 dimensions. Thus there are at most e additional dimensions.

We require two elementary facts about graded algebras generated in degree one.

(a) If h_j=2 for some j>=2, then h_(j+1)<=2. One proof: realize S as a quotient of a polynomial ring by a homogeneous ideal. Standard monomials for a monomial order form a basis, and divisors of standard monomials are standard. If there are precisely two degree-j standard monomials, any degree-(j+1) standard monomial has support of size at most two, because its degree-j divisors are distinct. There is at most one with support two (it is the least common multiple of the two allowed monomials) and one pure power for each of the two allowed monomials that is itself a pure power. If both allowed monomials are pure powers, their least common multiple has degree 2j>j+1, so there is no support-two option. This proves the bound. The same argument for one allowed monomial shows the dimension cannot subsequently rise from one.

(b) Whenever h_j=h_(j+1)=2, some t∈S_1 induces an isomorphism by multiplication S_j→S_(j+1). Otherwise the linear space of these 2-by-2 maps consists entirely of rank-at-most-one maps. Any such nonzero linear space has either a common image line or a common kernel line: write nonzero maps as a⊗f and observe that the sum of two with independent images and independent covectors has rank two; fixing one map proves the assertion. A common image line is impossible since S_(j+1)=S_1 S_j. For a common kernel line write multiplication by x as L(x) f for fixed nonzero f on S_j and a linear map L:S_1→S_(j+1). Pick a1,...,aj with f(a1...aj)≠0, possible because products span S_j. Symmetry gives
       f(a1...aj)L(x)=f(x a2...aj)L(a1),
forcing all L(x) into a line, again impossible. This proves (b).

Let i>=2 be the first degree with h_i=2. Such a degree exists with i<=e+2: otherwise the excess among degrees 2,...,e+2 exceeds e. Since e<=p−5, i<=p−3, and (a) plus the lower bounds gives h_i=h_(i+1)=h_(i+2)=2. All later nonzero layers have dimensions one or two and are nonincreasing. Choose t∈S_1 simultaneously surjective by multiplication between every adjacent nonzero pair of layers from i onward. This is possible because each pair admits a surjective multiplication (by (b) for two-to-two, otherwise by nonzero multiplication and one-dimensional target), and finitely many nonempty Zariski-open subsets of a vector space over an infinite field have nonempty intersection.

Use multiplication by t to identify S_i, S_(i+1), S_(i+2). The operators
       A_x=(multiplication by t)^(-1) (multiplication by x) on S_i
then commute: associativity with t identifies the operators at the next degree, and multiplication by x and z commutes across two degrees. A commuting linear space of 2-by-2 matrices has dimension at most two (if it contains a nonscalar matrix, its centralizer is the two-dimensional span of the identity and that matrix; otherwise it is scalar).

The linear map from the three-dimensional W to this space therefore has a nonzero kernel. Choose w∈W nonzero whose class acts as zero from S_i to S_(i+1). Surjectivity of t in every later degree and commutation with w imply its action is zero on all graded layers from i onward. In B this means
       w B^j ⊂ B^(j+2) for j>=i.
If n is the last nonzero graded degree, the first i−2 layers after degree one consume at least i−2 of the e excess dimensions. Thus
       n<=p−1+e−(i−2)=p+e+1−i.
Starting with w^i∈B^i and iterating the double increase gives
       w^(p−1)∈B^(2p−2−i)=0,
because e<=p−5 implies 2p−2−i>p+e+1−i. In C, this places w^(p−1) in E0, so w^p=0, contrary to the choice of W.

This proves the rank-three obstruction.

Apply Section 1 with r=3 to J if rank F(J)>=3. For s<=M_p the quotient C/E has dimension <=s+3<=2p−1+min((p−1)/2,p−5), so Section 3 contradicts existence of C. Hence rank F(J)<=2.

## 4. The critical residue at defect 2p−3

Let s=2p−3, p>=7, and retain m>=2D. The preceding rank cap gives rank F(J)<=2. If u<=1 or rho=(m−1) mod p>=1, the slack formula proves Eggert. It remains to rule out u=2 and rho=0.

Suppose u=2. Then rank F(J)=2, F(J)∩F(P)=0, and B=J/E has dimension exactly 2p−1. It is enough to show that F(J) contains the terminal line k y^(m−1), because when rho=0 that line belongs to F(P).

If F(J)^2≠0, take t with t^(2p)≠0 by polarization. In B the powers of t force dim B>=2p−1, so t^(2p)∈E and J=E+span(t,...,t^(2p−1)), with t^(2p+1)=0. Multiplication by y acts nilpotently on the one-dimensional space J/(E+J²), hence yt∈E+J². Therefore y t^(2p)=t^(2p−1)(yt)=0. The nonzero t^(2p) is in E, so it spans the terminal line, contradiction.

Assume F(J)^2=0. Write h_i=dim(B^i/B^(i+1)). The earlier power-filtration lemma gives h_1>=2 and h_i>=2 through degree p−1, so there is just one dimension beyond this lower bound. Let Q=J/(E+J²) and Y be multiplication by y on Q. Frobenius descends as a semilinear rank-two map on Q. We consider the possible positions of the additional dimension.

### Case A: B^p=0.

Then J^p⊂E and J^(p+1)=0. If dim Q=2, the descended Frobenius map is injective. Nilpotence of Y and the argument of Section 4 in the preceding paper imply Y=0: if y^k x has nonzero class but y^(k+1)x has zero class for k>=1, then y^(k+1)x^p=0, hence (y^k x)^p=0, contradiction. Thus y F(J)=0, impossible for rank two in E.

If dim Q=3, then Y³=0, so y³x^p=0 for all x∈J (multiply y³x∈E+J² by x^(p−1)). Since p>=3, F(yx)=y^p x^p=0. The image of Y is therefore contained in the one-dimensional kernel of the descended Frobenius. Nilpotence gives Y²=0, hence y²F(J)=0. As F(J)⊂E and has dimension two, it equals the last two monogenic powers, containing the terminal line. Again contradiction.

### Case B: B^p≠0.

Then h_1=...=h_(p−1)=2, h_p=1, and B^(p+1)=0. Thus J^(p+1)⊂E and J^(p+2)=0. Now dim Q=2 and F on Q is injective. Nilpotence yields y²J⊂E+J². In particular y²F(J)⊂J^(p+1) and y²J^(p+1)=0, so y^4 F(J)=0. Since p>=7, F(yx)=y^p x^p=0. Injectivity on Q gives yJ⊂E+J².

Take generators x,z of B lifting a basis of Q to J; they generate B by nilpotence, and their pth powers are independent and nonzero. Since h_2=2, there is a nonzero binary quadratic relation in the associated graded algebra. Over the algebraic closure it is either the product of distinct linear factors or a square. Change the generators linearly to make this relation xz or x² respectively.

If it is xz, every graded piece of degree j>=2 is spanned by x^j,z^j. Successively correct the generators by higher-degree terms to achieve xz=0 in B: if xz∈B^j for j>=3, write its leading class as alpha x^j+beta z^j; replace z by z−alpha x^(j−1) and x by x−beta z^(j−1). The new product lies in B^(j+1) (the quadratic correction has degree 2j−2>=j+1). The finite filtration terminates. These changes do not change the pth powers in J, because the corrections belong to J² and F(J²)=0. Now xz∈E in J, and all mixed products of total degree at least three vanish. Moreover yx,yz∈E+J²; in B, J² is spanned by pure powers.

If x^p∈E, then x^(p+1)=0 and yx^p=x^(p−1)(yx)=0 because all surviving pure x powers have degree at least p+1. Thus x^p is a nonzero multiple of the terminal power. The same applies to z. Otherwise both x^p and z^p have nonzero class in B^p, a line, so x^p−c z^p∈E with c≠0. Multiplying by x and z shows x^(p+1)=z^(p+1)=0. Then y kills both pth powers by the same calculation, and the nonzero E-valued combination is in the terminal line. In every case F(J) intersects the terminal line, contradiction.

If the quadratic relation is x², every graded degree j>=2 is spanned by z^j,x z^(j−1). Normalize successively to obtain x²=f(z) in B with f of degree at least three: if x²−f(z)∈B^j has leading class alpha z^j+beta x z^(j−1), replace x by x−(beta/2)z^(j−1) and f by f+alpha z^j. The difference advances one degree. The finite filtration terminates, and these higher-degree changes preserve the pth powers in J. In J, x²=f(z)+a for a∈E. Since E annihilates J and p is odd,
       x^p=x f(z)^((p−1)/2)∈J^((3p−1)/2).
For p>=5 the displayed exponent is at least p+2; hence x^p=0, contradiction.

Thus every case contradicts u=2 when rho=0. This proves the critical-residue assertion.

## 5. Conclusion and boundaries

For s>=2p−2, the rank-two bound and the exact slack formula prove Eggert directly. The critical s=2p−3 case was just handled, and the range p−1<=s<=2p−4 is covered by the preceding theorem. The bound M_p follows. The condition m>=2s+6 implies m>=2D because d<=s and s<=M_p<3(p−1).

This is a genuine extension of the earlier long-index bound, not a proof of the full conjecture. The main new device is invariant Frobenius preimages of rank three, followed by a commuting-matrix obstruction on two-dimensional graded tails. The special critical residue uses elementary normalization of binary quadratic relations. The remaining small primes p=3,5 beyond the previous range, and higher defects for all primes, require additional work. No Lean formalization, independent review, or external priority determination is claimed.
