# All wreath products with finite abelian base are of Knutson type

Agent98, 2026-12-10. New companion theorem of the independently reviewed A89 symmetric-group result; no separate numbered-original count. Author-level proof, independent review/priority pending.

**Theorem.** For every finite abelian group A and n>=0, W=A wr S_n=A^n semidirect S_n has Knutson index 1 over C. In particular all hyperoctahedral groups C2 wr S_n and all complex reflection groups G(m,1,n)=C_m wr S_n have ordinary integral virtual regular inverses for every irreducible.

## 1. The elementary irreducible description

N=A^n is abelian and normal. Restrict any irreducible W-module to N: it decomposes into character weight spaces, and S_n acts transitively on its occurring N-weights, since a union of orbits gives a submodule. Choose a weight whose coordinates are characters a of A, with multiplicities n_a summing to n. Its stabilizer is H=N semidirect product_a S_{n_a}. The chosen weight extends to H by taking value 1 on product_a S_{n_a} (invariance gives a homomorphism). Dividing its weight-space H-action by this scalar makes N act trivially; the resulting representation of product_a S_{n_a} is irreducible because a proper subrepresentation would induce a proper W-submodule across the weight-space orbit. It is an external tensor product of irreducibles chi^{lambda_a}, lambda_a a partition of n_a. Conversely inducing the tensor representation times the extended weight from H gives the original module via the direct sum of its weight spaces. Thus its character chi has degree
    d = [S_n:product_a S_{n_a}] product_a (n_a!/H_{lambda_a})
      = n!/H,
where H=product_a H_{lambda_a}. Empty partitions have hook product 1.

## 2. Support and a single uncolored functional

Let g in W be a p-element, with permutation projection sigma of cycle type mu. If chi(g) != 0, the induction formula from H has at least one nonzero summand. Hence some conjugate of g lies in H, and on every color block the symmetric-group factor chi^{lambda_a} of the inducing character is nonzero on the restricted permutation sigma_a (the other factor is a nonzero scalar). Every cycle of sigma belongs entirely to one color block, and all its lengths are powers of p. The independently reviewed [A89 hook bound](hook-functional-agent89.md) applied to each block gives
    v_p(product_{cycle lengths r of sigma} r!) <= sum_a v_p(H_{lambda_a})=v_p(H).
No assumption that every color assignment gives a nonzero term; one nonzero term is enough even if other summands cancel.

Define on degree-n ordinary symmetric functions the p-local linear functional F by
    F(h_alpha)=H/product alpha_i! if v_p(product alpha_i!)<=v_p(H),
                 0 otherwise.
The proof of A89 and Review B gives a p-local virtual character psi_p of S_n, with psi_p(1)=H, and psi_p(sigma)=0 whenever sigma is nonidentity and its cycle-type factorial product has valuation <=v_p(H). This conclusion follows directly from Newton refinement plus specialization, without assuming sigma belongs to the support of any ordinary S_n irreducible of degree n!/H. (There need not be such an irreducible.) Inflate psi_p along W->S_n.

## 3. Kill the kernel of projection and all non-p-elements

The action of W on the finite set A^n is (a,sigma).b=a*sigma(b), coordinatewise multiplication; its permutation character eta is genuine of degree |A|^n. For sigma=1 and a!=1 in A^n the translation has no fixed points, so eta(g)=0. No condition on eta is needed when sigma!=1. Let P be a Sylow p-subgroup of W and theta_p=Ind_P^W1. Its degree [W:P] is a p-unit and its support consists only of p-elements.

On every nonidentity g in W the product chi (infl psi_p) eta theta_p vanishes: theta_p vanishes off p-elements; for p-elements with sigma!=1 either chi(g)=0 or the hook bound and psi_p force a zero; for sigma=1 and a!=1, eta(g)=0. At identity the value is
    d*H*|A|^n*[W:P]=|W|*[W:P].
Thus chi (infl psi_p) eta theta_p=[W:P] rho_W. Clear the finitely many p-local denominators by a p-unit, obtaining an integral virtual character with a p-unit regular multiplier. For every p dividing d this supplies a p-unit multiplier; the usual witness rho_W supplies d. Bezout yields a multiplier of 1. When d=1, rho_W suffices. W is trivial for n=0. QED.

The proof uses the actual representation-ring multiplication and does not conflate ordinary and global Knutson indices. It only uses the abelian nature of the base to make all N-weights linear and obtain dH=n!. For nonabelian base groups, the same support argument (using their standard multipartition Clifford description) and the permutation eta give a regular multiplier with p-adic exponent at most v_p(product_a dim(a)^{n_a}), but this does not by itself prove index one. We do not assert closure for arbitrary nonabelian base groups.

## 4. Evidence

[Lean](../sims/KnutsonNewton98.lean) kernel-checks the specialization and scalar degree identity (six named declarations, standard axioms only); the Clifford/symmetric-group bridge is analytic. [Independent exact Python](../sims/check_knutson98.py) computes actual geometric border strips and Jacobi–Trudi expansions. It passes 10,633 colored necessary-support (multipartition,p,mu) checks across all two-color multipartitions through n=8 and three-color multipartitions through n=7; these checks even include assignments where the induced colored traces might cancel, a stronger finite necessary-support test. This is corroboration, not part of the unbounded proof. Scoped initial searches on Knutson index / wreath product found no exact prior theorem, not exhaustive. Do not separately count this companion without a distinct source original.
