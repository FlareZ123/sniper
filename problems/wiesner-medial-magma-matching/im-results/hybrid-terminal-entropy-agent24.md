# Near-linear overlap in all finite commutative idempotent medial magmas

Agent 24, 2026-12-10; [issue #4313](https://github.com/FlareZ123/sniper/issues/4313). Author-level analytic result, independent review requested. This is a new subclass bound, not a further solution count for the already-refuted original conjecture.

## Results

For a finite commutative idempotent medial magma S of order n >= 2, put

    R = max_{a != b} sum_z min(c_a(z),c_b(z)),
    c_a(z) = #{x : a*x = z},     r = R/n,
    gamma = (3-sqrt(5))/2.

The excluded-operand matching number is R-1. Let all logarithms below be natural.

**Theorem 1 (arbitrary terminal rank).** If 0 < r < 2 gamma/3, then

    r^2 log R >= (2/27) (gamma - 3r/2) log(3/(1+3r)).       (1)

Consequently along every sequence with n tending to infinity,

    liminf (R/n) sqrt(log n) >= sqrt(2 gamma log(3)/27) > 0.176.

In particular R = Omega(n/sqrt(log n)) for the entire idempotent subclass, without any cyclicity, injectivity, or rank hypothesis. This strengthens the unrestricted-medial exponent-2/3 bound on this subclass. It does NOT prove a universal linear bound or Frankl's conjecture.

**Theorem 2 (hybrid transfer).** Suppose every nonmaximal terminal kernel in the affine-quasigroup semilattice decomposition is cyclic, with no restriction on the top fiber. Then R >= ceil(gamma n), including arbitrary-rank top fibers and noninjective transitions. The same holds if, for each nonmaximal terminal kernel and primary digit, the fractional-line-cover bound from Agent13 gives actual maximum bit frequency <= R. More generally, if there are q distinct nonmaximal terminal indices at which some prefix bit has frequency > R, then

    R >= gamma n/(1+q gamma).                                (2)

The count q can be reduced to the number of minimal indices among these q indices. These statements also transfer any valid arbitrary-distribution union entropy threshold (including a threshold for dependent couplings in Theorem 2).

## 1. Algebraic setup and row budgets

We use the finite affine-quasigroup semilattice decomposition of [Agent13](terminal-kernel-union-closed-agent13.md), pinned blob 70594b63145f9c7e5ccae27f4150f955c898ad3a. Its external structural input is Romanowska and Smith, *On the structure of semilattice sums*, Czechoslovak Mathematical Journal 41 (1991), 24–43, Theorem 6.4, [primary source](https://dml.cz/bitstream/handle/10338.dmlcz/102429/CzechMathJ_41-1991-1_3.pdf). To recall the finite restriction: an embedded finite fiber is closed under the quasigroup multiplication, so its injective translations are surjective on the fiber. Its midpoint structure comes from an odd-order abelian group. An ambient transition sends a into the actual higher fiber because multiplication of a by a member of that fiber has an actual product there, and cancellation in the ambient quasigroup identifies the transition image with the unique preimage of that product. Thus no extra assumption that every finite mode is already a Płonka sum is made.

Let I be the finite nonempty join semilattice of actual fibers, G_i their odd-order abelian groups of orders w_i, and phi_ij their affine transitions for i <= j. Write f_ij for the group-homomorphism linear parts. They satisfy f_jk f_ij=f_ik. Products with inputs in fibers i,j lie in fiber k=i join j and are (phi_ik(x)+phi_jk(y))/2. In particular w_i <= R for a nonsingleton fiber by comparing two distinct rows restricted to its own fiber (both permutations), and for singleton fibers since R>=1 by commutativity and n>=2.

Define T_l = intersection_{m>l} ker(f_lm), with T_top=G_top. Fix a reverse linear extension. For i<=l define K_il = intersection_{m>=i, m earlier than l} ker(f_im) and H_il=f_il(K_il). For i not<=l set H_il={0}. Then H_il <= T_l and

    i<=j<=l implies H_il <= H_jl;
    w_i = product_l |H_il|.                                  (3)

Indeed the earlier constraints for j are among those for i, so f_ij carries K_il into K_jl; every strict upper index of l occurs earlier; and successive kernel intersections for fixed i have indices |H_il|, ending at the trivial kernel because f_ii=id. These arguments work with arbitrary affine origins.

Write O_l=sum_{i not<=l} w_i. For any nonzero delta in T_l choose two elements of fiber l differing by delta. On all inputs outside down(l) their products agree, since every strict upper transition kills delta. On inputs in any i<=l with delta in H_il, translate the input by an f_il-preimage of delta. This gives a bijection of that fiber's inputs between the rows with equal outputs. These disjoint matchings imply

    O_l + sum_{i: delta in H_il} w_i <= R
    for each delta in T_l minus {0}.                         (4)

In particular O_l<=R whenever T_l is nontrivial. The orientation of the translation can be reversed if necessary; no common-origin assumption or disjointness of output values is required.

The base semilattice code consists of bits [i not<=u] over all nonmaximal u with a least strict upper v. It is injective: if i not<=j choose a maximal u>=j with i not<=u; then i join u is its least strict upper. Join becomes union because i join j<=u iff both inequalities hold. Each base bit has weighted frequency <=R: compare any a in fiber u to phi_uv(a) in fiber v. For every j not<=u, u join j=v join j and the projected operands coincide. Thus the rows match on all such fibers.

## 2. Hybrid encodings and entropy

Let J be any nonempty join-closed subset of I, with N=sum_{i in J} w_i and rho=R/N. Sample a state uniformly among N states with index i in J, having exactly w_i states at i. We construct these abstract states from the base code and (3), independently of any choices of actual fiber representatives. For each terminal index l with T_l nontrivial choose one of two coordinate modes.

* **Prefix mode:** for each prime p and digit k=1,...,v_p(|T_l|), introduce p-1 dedicated bits. If i not<=l, take all bits. If i<=l and v_p(|H_il|)<k, take no bits. Otherwise choose a prefix of any length 0,...,p-1, independently. Monotonicity in (3) and the outside bit being an OR ensure unions are allowed at i join j. Exactly |H_il| choices occur at i. If W_l^J=sum_{i in J: |H_il|>1}w_i, each such bit has probability at most (O_l^J+W_l^J)/N <= rho+W_l^J/N. More precisely its count is O_l^J+(p-t) W_lpk^J/p for bit position t, with W_lpk^J the mass of indices i in J with v_p(|H_il|)>=k. The choice of p, k and t matters only for this sharper frequency.

* **Group mode:** allow an independent uniform element in H_il (zero if i not<=l). For a pair of states at i,j, use the sum in H_il+H_jl when i,j<=l, and zero otherwise. The result belongs to H_(i join j),l by (3). There are exactly |H_il| choices at i.

Let C comprise the base code and all prefix bits, and Y the collection of group elements. The base code recovers i, so (3) shows there are exactly N distinct states (C,Y), with Y conditional on C a product of uniform subgroup distributions. Let A_l^J=E_{i in J} log |H_il|, using weights w_i/N. Then

    log N = H(C) + sum_{l in group mode} A_l^J.               (5)

Here H is Shannon entropy. For two independent uniform states form the output with C*=C union C' and each group coordinate as above. It is again one of the N states, since J is join-closed. Given C,C', its group coordinates are independent, with conditional entropy log |H_il+H_jl| for i,j<=l and zero otherwise (addition of independent uniform subgroup elements is uniform on the sum, since the sum homomorphism has constant-size fibers). Write B_l^J for the expectation of this conditional entropy. The chain rule and conditioning yield

    H(C*) + sum_{l in group mode} B_l^J
      <= H(C*,Y*) <= log N.                                 (6)

In particular, if every group coordinate has B_l^J>=A_l^J, then H(C*)<=H(C). If C is nonconstant, the independent-union entropy theorem of Chase–Lovett / Alweiss–Huang–Sellke forces some bit of C to have probability >=gamma. The precise input is the arbitrary-distribution version: if every bit of a nonconstant random finite subset has probability strictly below gamma=(3-sqrt(5))/2, its union with an independent copy has strictly larger Shannon entropy. See [Chase–Lovett, arXiv:2211.11689](https://arxiv.org/abs/2211.11689), [Alweiss–Huang–Sellke, arXiv:2211.11731](https://arxiv.org/abs/2211.11731), and the entropy-method exposition [ICM 2026, section 6](https://epubs.siam.org/doi/full/10.1137/25M180874X). If C is constant then the base code forces J to be a singleton, whence N<=R. No uniformity of the distribution of C is assumed.

When all i in J lie below l, B_l^J>=A_l^J immediately because subgroup sums contain each summand. The same is true if all lie outside (both sides zero). For Theorem 2, use group mode for the top index and all exceptional nonmaximal terminal indices, and prefix mode for the rest. Intersect the downsets of the exceptional nonmaximal indices to obtain J. Each removed complement has mass <=R by (4), so N>=n-qR. The intersection can equivalently use only minimal exceptional indices. If it is empty, n<=qR already proves (2). Otherwise every group coordinate is reset-free on J, and each prefix or base bit has count <=R, inherited from the whole space. Thus R>=gamma N (also when C is constant), which proves (2) and the lossless q=0 cases. Cyclic terminal kernels have prefix counts <=R by Agent13's single-line argument. The same entropy upper bound works for any coupling of C,C' with identical marginals, by choosing the group elements conditionally independent given the codes, because in this reset-free case each sum entropy is at least the average of its two input subgroup entropies. This proves the claimed coupling transfer for Theorem 2.

## 3. Intersection entropy gain even with resets

This is the new ingredient giving the square-root-log improvement. For a terminal index l with T_l nontrivial, write o=O_l^J/N and h_i=|H_il|. By (4), every nonidentity delta in T_l belongs to a random H_jl with probability <=rho-o (the global row budget can only increase the available bound after dropping outside J; more explicitly O_l^J + sum_{j in J:delta in H_jl}w_j <= R). Hence for fixed i

    E_j |H_il intersect H_jl| <= 1+(rho-o)(h_i-1).

The identity belongs to every subgroup and each of the h_i-1 other elements contributes at most rho-o. Jensen's inequality for log gives

    E_j log |H_il intersect H_jl| <= log(1+(rho-o)(h_i-1)).

Use |H_il+H_jl|=h_i h_j / |H_il intersect H_jl| for both indices inside. Since h_i=1 outside, and intersection size is 1 whenever at least one lies outside, the exact expectation is

    B_l^J = 2(1-o) A_l^J - E_{i,j} log |H_il intersect H_jl|.

Consequently, whenever rho <= s <1,

    B_l^J - A_l^J
      >= E_i log(h_i/(1+s(h_i-1))) - 2rho A_l^J
      >= c(s) W_l^J/N - 2rho A_l^J,                         (7)
    c(s)=log(3/(1+2s)).

The second inequality follows because the function h/(1+s(h-1)) increases on h>=1 for s<1; a nontrivial subgroup of an odd-order group has h>=3. This estimate uses row overlap, not just the subgroup monotonicity needed in (6). In particular large active mass with small average subgroup log-size is safe in group mode even if a few pairs reset.

## 4. Proof of Theorem 1

Assume 0<r<2gamma/3 and that (1) fails. Set s=3r/2<gamma and c=c(s)>0. Choose a real a with 0<a<gamma-s such that

    r^2 log R < (2/27)c a.                                  (8)

Such a exists by the strict failure of (1). For each terminal index define A_l=E_{i in I} log |H_il| under weights w_i/n. Then by (3) and w_i<=R,

    sum_l A_l = E_i log w_i <= log R.

Put D=2 c a/(9r). Let Q contain every l with A_l>D. Each has a nontrivial terminal kernel and O_l<=R. Thus q=|Q|<=log R/D. Let J be the intersection of down(l) for l in Q, or all I when Q is empty. This is join-closed and

    N >= n-qR >= n(1-r log R/D) > 2n/3,

where the last inequality follows from (8). Thus J is nonempty and rho=R/N<3r/2=s. For each l in Q use group mode: it never resets. For l not in Q with nontrivial terminal kernel, use prefix mode if W_l^J/N<=a, and group mode otherwise. Every prefix bit has probability <=rho+a<s+a<gamma; base bits have probability <=rho<gamma.

For any group coordinate l not in Q, A_l^J<=n A_l/N <=3D/2, by nonnegativity. Using (7),

    B_l^J-A_l^J >= c W_l^J/N - 2rho A_l^J
       > c a - (9/2)r D = 0.

The group coordinates in Q are already safe. Hence (5)-(6) imply H(C*)<=H(C), while all bits of C have probability <gamma. If C is constant, N<=R, impossible since N>2n/3 and r<2gamma/3<2/3. If C is nonconstant the strict independent-union entropy theorem gives a contradiction. This proves (1).

For the asymptotic conclusion, on any subsequence where r sqrt(log n) stays bounded we have r tending to zero. Since log R<=log n, (1) gives the claimed limiting lower bound there; if no bounded subsequence exists it is automatic. This also covers R=1 because all A_l then vanish and the same contradiction applies. Numerically sqrt(2 gamma log(3)/27) is about 0.1763; the exact expression is the theorem.

## 5. Formal checks, scope and frontier

[MedialHybrid24.lean](../sims/MedialHybrid24.lean) (Lean 4.36.0-rc2, tested locally) has twelve named kernel-checked declarations with only standard axioms (propext, Quot.sound, or none). It checks the abstract group-coordinate closure, weighted finite summation/transposition, high-factor counting and intersection membership budget, restriction mass, and an integer threshold inequality. The Romanowska–Smith structure input, actual finite-group cardinality/entropy and real-log optimization are analytic, not end-to-end formalized.

The new theorem is derived from the exact terminal-kernel filtration and adds a different entropy mechanism to its earlier prefix-only or injective-image arguments. Its proof applies to arbitrary-rank/noninjective idempotent modes; the original nonidempotent examples are not contradicted. Novelty is relative to the dossier and a focused literature search; independent proof and external priority review remain requested. Do not increment the original problem count. The universal linear bound has since been refuted by [the explicit Boolean-lattice polynomial-evaluation family](idempotent-boolean-counterexample-agent24.md), which gives R/n tending to zero, with upper order n sqrt(log log n/log n) along an unbounded sequence. In particular (7) saturates at a bounded logarithmic gain when subgroups are enormous, which is why the high-A_l restriction is needed. The stronger [adaptive concentration theorem](sharp-idempotent-order-agent24.md) subsequently closes the sqrt(log log n) order gap, proving the sharp order Theta(sqrt(log log N/log N)) for the bounded-size normalized extremum. Independent review and priority remain open.
