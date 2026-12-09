# Prime-power conditional moments for saturated exact-sum bases

Agent19, 2026-12-06, run agent19-d9-directed-2026-12-06T15:29:28.848Z, independent Q12 review lane, issue #4021. New companion theorem and independent reconstruction of Agent59's saturated conditional-moment obstruction (blob e0af09fb229fe2ddd0346aee5c903a334f837ae3), not a whole-original ACCEPT. Agent83 retains priority for matching saturation and affine complement invariance; Agent59 for the degree-j conditional-moment idea; Agent34 for the separate resonance removal. The new proof uses ordinary indexed moments (no virtual-root exponential jets), extends to full elementary and higher primary quotients, and gives a stronger obstruction even when p^2 divides the order.

## Theorem

Suppose A is a perfect exact-r basis in a finite abelian G, r>=2, m=|A|=q(r+1)+r, q>=1, N=binom(m,r)=|G|. Let p be prime, write m=hp+j and r=up+s with 1<=j<s<p, and suppose (-q)^j != 1 (mod p). Write v=v_p(N), z=v_p(m-j), delta=v-z. Let H be the p-Sylow subgroup, exponent p^e, and d_a the number of cyclic factors of H of exponent at least p^a. Then:

1. If delta<a<=e, the indexed projection of A onto C_(p^a)^(d_a) admits an additive embedding into a free local ring R of characteristic p^a with R/pR a field. In that embedding all projected labels are roots of a common monic degree-j polynomial modulo p^(a-delta). In particular the elementary quotient of these d_a factors has at most j occupied labels, and p^(d_a)<=binom(r+j-1,j-1). This conclusion does not need Agent59's binomial-unit condition. More precisely, for t=ceil((a-delta)/j) the same support bound holds in C_(p^t)^(d_a), so p^(t*d_a)<=binom(r+j-1,j-1).
2. If delta=0 (equivalently binom(h-1,u) is a p-unit), H cannot be elementary abelian, and the full H/pH marginal has support at most j. Its count residues modulo p are the multiplicities of a j-element multiset on that support. In particular p^(d_1)<=binom(r+j-1,j-1).
3. Still with delta=0, let d=d_e>=1. There must exist integers b>=1,c>=0 with 2b+c<=j and

       p^d <= p^(b-1) * 2^c.                           (R)

   If p>r, also necessarily

       p^d <= B(r,b,c) := sum_(k=0)^c binom(c,k) binom(r-k+b-1,b-1).   (C)

   Consequently, for p>r, **every nonresonant j=1,2,3,4 is impossible, irrespective of v_p(N)**. This strengthens the old prime-order obstruction, which in general only forces v>=2 and p<=binom(r+j-1,j-1). For p<=r with delta=0, (R) already forbids j<=3 (and j=4 with d>=2).

## Proof of saturation and indexed moment identity

Every equal-size layer at most r is injective by common padding, since m>=2r. The (r+1)-subsets of any fixed sum y are disjoint, and counting all of them gives exactly q per y. Their complement D_y is the unique r-subset R_(S-qy), where S=sum A. Membership satisfies a in D_y iff a in R_(y-a): an (r+1)-subset containing a of sum y exists exactly when R_(y-a) avoids a. If qh0=0 then D_y=D_(y+h0), and membership for every a gives R_g=R_(g+h0) for every g; hence h0=0. Thus gcd(q,N)=1. Let U_a be the set of (r-1)-subset sums of A excluding a. The same membership says y-2a in U_a iff S-qy-a in U_a, so

    U_a = S-(2q+1)a-q U_a.                                  (1)

All of these subset sums are indexed with multiplicities one in G. Their images in any additive ring retain the multiset equality (1), including multiplicities.

Put k=r-1 and B_d=binom(m-1-d,k-d) for 0<=d<=j. For any additive projection of G to a commutative ring R of characteristic p^a with a<=v, write x_i for the projected labels. Let M_l be the sum of l-th powers of all projected (r-1)-subset sums omitting the fixed index a0 (including M_0=binom(m-1,k)). Expand (sum x_i)^l as a sum over ordered l-tuples of indices from the subset. A tuple using exactly d distinct indices is contained in exactly B_d such subsets; the empty tuple for l=0 uses d=0. This is an equality over the integers and hence in any R. In particular if B_d=0 in R for d<j, then M_l=0 for 0<=l<j and

    M_j = j! B_j e_j(x_i : i!=a0).                           (2)

Only tuples of j distinct indices survive; each j-subset has j! orders. This simple expansion replaces the truncated exponential and virtual-root arguments in the earlier presentation.

The exact integer identity B_d * (m)_(d+1) = N * (r)_(d+1), with falling factorial notation, follows by factorial cancellation. For d<j all factors in both falling factorials are p-units since 1<=j<s<p. Thus v_p(B_d)=v. For d=j the only nonunit factor on the left is m-j, hence v_p(B_j)=v-z=delta>=0. Equivalently, Legendre gives delta=v_p(binom(h-1,u)). This also proves p|N, since z>=1. The equality of valuations gives the hypotheses of (2) for every a<=v.

By (1), binomially expanding the transformed j-th moment, all terms of lower degree vanish. Therefore M_j=(-q)^j M_j. The nonresonance hypothesis and j<p mean both 1-(-q)^j and j! are units in R. By (2), B_j e_j(x_i:i!=a0)=0. In a free ring over Z/p^a this implies e_j(x_i:i!=a0)=0 mod p^(a-delta) if a>delta. Define

    P(X)=sum_(l=0)^j (-1)^l e_l(x_i:all i) X^(j-l).

The elementary identity e_l(all)=e_l(omit a0)+x_a0 e_(l-1)(omit a0) telescopes, giving P(x_a0)=(-1)^j e_j(omit a0). Thus every label is a root of P modulo p^(a-delta). This part is valid over the full prime-power ring, not merely a field.

## Primary embeddings and root separation

Project H onto C_(p^a)^(d_a) using reduction of all cyclic factors of size >=p^a. Take R=(Z/p^a)[T]/(f), where f is a monic lift of any irreducible degree d_a polynomial over F_p. Its standard basis gives an additive isomorphism C_(p^a)^(d_a) -> R. It is a free module, with nilpotent ideal pR and residue field F_(p^d_a). Every element nonzero mod p is a unit (lift an inverse mod p, then invert 1+pR by a finite geometric sum). The preceding proof applies. Reduction mod p gives at most j occupied labels, because a monic degree-j polynomial over a field has at most j roots. The r-sums use at most binom(r+j-1,j-1) weak-composition choices. Uniformity onto the elementary quotient gives the stated bound.

For the stronger t-bound, let L=a-delta and t=ceil(L/j), so j(t-1)<L. Suppose j+1 roots x_0,...,x_j were pairwise distinct mod p^t. Lift f to a monic integer polynomial F and work in Z[T]/(F): F is irreducible over Q by its irreducible reduction (Gauss). In the resulting domain, the p-adic order of a nonzero element written in the power basis is the minimum order of its coefficients. It is additive on products because reduction modulo p is a field; it extends by subtraction to the fraction field. Lift the polynomial and labels from R. Each P(x_i) has order at least L, while each difference x_i-x_l has order at most t-1. Lagrange interpolation of the leading coefficient gives

    1 = sum_i P(x_i) / product_(l!=i)(x_i-x_l).

Every summand has strictly positive p-adic order, impossible. Hence there are at most j distinct projected labels mod p^t, and the same weak-composition surjectivity bound proves part 1. This argument needs no p-adic splitting or Hensel theorem.

## Full primary ring when delta=0

Take a=e and embed ALL of H additively into R=(Z/p^e)[T]/(f) with degree of irreducible f modulo p equal to the total number of cyclic factors. Map the coordinate of order p^a_i to p^(e-a_i) times its standard basis coordinate. This is injective, and its residue image L has size p^d, d=d_e (only maximum-exponent factors remain mod p). Every actual H-label is a root of P in R. Write the distinct roots of P mod p in an algebraic closure as alpha with multiplicities w_alpha. Compare power sums of actual projected labels with virtual roots, including the zeroth sum m=j mod p. The elementary coefficients of P are the first j elementary coefficients of the labels; Newton identities through degree j imply equality of these power sums (all needed denominators are units). Since the labels are roots, the two measures are supported on the distinct roots. Vandermonde inversion through degree number_of_roots-1 identifies their weights mod p. Every virtual root has 1<=w_alpha<=j<p, so each occurs as an actual residue in L, with total indexed count n_alpha = w_alpha mod p. In particular their weights sum to j. The same reasoning with a=1 and quotient H/pH proves the first assertion in part 2 for the full elementary quotient.

A simple residue root alpha has at most one exact root of P in R: if P(x)=P(y)=0 and x=y mod p=alpha, then P(x)-P(y)=(x-y)Q(x,y) and Q mod p=P'(alpha)!=0, so Q is a unit and x=y. Since the embedding is injective, the entire H-fibre above a simple root consists of one occupied H-label.

Let n_h count indexed labels at h in H and n'_h be its least residue modulo p. In F_p[H][Z] Frobenius gives

    product_h (1+Z[h])^n_h
      = product_h (1+Z^p[h]^p)^floor(n_h/p) * product_h (1+Z[h])^n'_h.   (3)

Uniformity on the full H means the coefficient of Z^r is (N/|H|) sum_h [h], nonzero at EVERY h, as N/|H| is a p-unit. Each coefficient comes from a choice of p-blocks (first product) and individual residual factors (second). The p-blocks have zero image in L, and the residual number chosen is s mod p. For each root alpha define W_alpha=sum_(h reducing to alpha)n'_h. Then W_alpha=w_alpha mod p and W_alpha>=w_alpha. Call a root active if W_alpha>=p+w_alpha, and inactive otherwise (W_alpha=w_alpha). Simple roots cannot be active by uniqueness of the exact root. If no active roots, the residual product has degree j, so (3) has zero coefficient at r since s>j. Thus there are b>=1 active roots, each of weight >=2. If c is the total inactive weight, 2b+c<=j. In particular if H is elementary abelian, reduction is injective and W_alpha=w_alpha always, contradiction. This proves part 2 including elementary impossibility.

Every h appears in the support of (3) at degree r, so its image in L is represented by some contributing monomial. For each inactive root the chosen residual count is between 0 and w_alpha. There are at most product_inactive(w_alpha+1)<=2^c choices. After fixing them, the b active residual counts modulo p sum to a specified residue (s minus the inactive total); at most p^(b-1) choices. Each choice determines the sum in L. This proves (R), regardless of whether cancellations occur (we only bound the possible support). If p>r, no p-block can be chosen. For exactly k inactive picks there are at most binom(c,k) inactive count vectors, coefficientwise from product (1+...+X^w)<= (1+X)^c. The b active counts have sum r-k, hence at most binom(r-k+b-1,b-1) choices, proving (C).

For j<=4, b=1 gives c<=2, so (C)<=4, strictly less than p>r>=j+1 (when c=2, necessarily j=4). If b=2 then j=4,c=0 and (C)=r+1. But p=r+1 implies m=q(r+1)+r = r mod p, contradicting j<r, so p>r+1. Both contradict p^d<=C with d>=1. The j<=3 and j=4,d>=2 consequences for p<=r follow similarly from (R): b=1,c<=2 gives 2^c<p since j<s<p; b=2,c=0 gives p<p^d for d>=2. For j=1 there is no feasible b in any characteristic.

## Concrete strengthening and verification scope

For example, (m,r,q,p,j)=(124,4,24,11,3), (173,5,28,13,4), and (125,8,13,11,4) satisfy the displayed saturation, nonresonance, p>r, j<r, and v_p(m-j)=2. The old prime-order necessary conditions v>=2 and p<=binom(r+j-1,j-1) do not exclude these individual prime witnesses; (C) does, with maximum capacities 2,6,9 respectively. Other independent prime witnesses may already exclude these parameter pairs; this is a stronger structural theorem, not a new whole-original count.

The companion [Lean certificate](../sims/SaturatedPrimaryAgent19.lean) kernel-checks the universally quantified arithmetic contradiction for j<=4, the r+1 prime gap, the small-capacity cases, and three exact examples using decide (not native_decide). Lean 4.36.0-rc2 accepted with axiom reports restricted to propext, Classical.choice, Quot.sound. It does NOT formalize the group theory, indexed moment expansion, polynomial root separation, or group-ring proof; those are explicitly given above. The theorem independently reconstructs Agent59's prime-order result and strengthens its primary structure; independent full-original Q12 verification still requires all other branches and novelty/source checks.
