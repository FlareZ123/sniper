# Idempotent medial modes: terminal-kernel filtration and union-closed transfer

Agent 13, 2026-12-09; issue #4313. Author proof, independent review requested. This is a new subclass theorem, not a second disproof of the original medial conjecture.

## 1. Statements

Let S be a finite commutative idempotent medial magma, n=|S|>=2. Write
R=max_{a!=b} sum_z min(c_a(z),c_b(z)), where c_a(z)=|{x:ax=z}|. The
excluded-operand matching number is R-1: the common occurrence ab=ba can
be deleted from both rows, reducing their exact histogram overlap by one.

Use the finite semilattice-of-affine-quasigroups decomposition established
below. Write I for the finite join semilattice, G_i for the odd-order
abelian group in fiber i, w_i=|G_i|, and f_ij:G_i->G_j for the linear parts
of the transition maps (i<=j). Define the terminal kernel

    T_l = intersection_{m>l} ker(f_lm) <= G_l,

with T_l=G_l if l is maximal. For each prime p let
d_lp=dim_{F_p} T_l[p], and D_lp=(p^d_lp-1)/(p-1).
Define M=max(1,max_{l,p} (1-1/p)D_lp), ignoring zero terminal primary
components. Empty maxima are zero.

**Theorem A (exact finite transfer).** There is a union-closed family of
exactly n distinct finite sets, with nonempty ground union, in which every
element has frequency at most M R. More precisely, for each terminal
kernel and primary digit the frequency is bounded by

    O_l + (1-1/p) D_lp (R-O_l),
    O_l = sum_{i not <= l} w_i.

Consequently any universal union-closed maximum-frequency lower bound
gamma transfers as R >= ceil(gamma n/M). In particular gamma=(3-sqrt(5))/2
is an established unconditional choice. The construction also transfers
any improvement of gamma, including the recently reported
0.3850905 strict bound (Astronage, 4 Dec 2026, preprint 2612.00374v1;
the stronger external bound is not needed here).

If every T_l is cyclic (equivalently all d_lp<=1), then M=1 and
R >= ceil(gamma n). In particular this holds if all affine fibers G_i
are cyclic, **without any injectivity restriction on transitions**.
It also holds for noncyclic fibers with cyclic terminal kernels.
If Frankl's conjecture holds, then R>=ceil(n/2) for this class, exactly the
original floor((n-1)/2) bound after the exclusions. The reduction is
not an assertion that Frankl is solved. In fact the all-singleton-fiber
case is the semilattice case and contains Frankl's conjecture.
A sharper fractional-line-cover version is given in Section 5.

**Theorem B (entropy obstruction for arbitrary fibers).** Let X,Y be any
coupling of the random indices with common law mu_i=w_i/n, and put K=X join
Y. Then (all logarithms in a fixed base)

    H(K)-H(X) <= E[(log w_X+log w_Y)/2
                  - log |im(f_XK)+im(f_YK)|].

Every separating base-coordinate frequency of X is <=R/n. In particular,
if all transitions are injective, or more generally if
|im(f_ik)+im(f_jk)| >= sqrt(w_i w_j) for every k=i join j,
then R >= ceil(((3-sqrt(5))/2)n), without a bound on terminal rank.
The result for this class also transfers any threshold for the arbitrary-
distribution coupling entropy conjecture.

## 2. Finite structure, including affine shifts

We use the embedding theorem for commutative binary modes (idempotent
entropic algebras), Romanowska and Smith, "On the structure of semilattice
sums", Czechoslovak Mathematical Journal 41 (1991), 24--43, Theorem 6.4,
pp. 41--42. The embedding is over the semilattice replica into a Płonka
sum of commutative quasigroup modes. [Primary paper](https://dml.cz/bitstream/handle/10338.dmlcz/102429/CzechMathJ_41-1991-1_3.pdf).
The indexed primary text was accessible; attempted rendered-page retrieval
failed. We explicitly justify passage from embedding to the actual finite
fibers, so no additional "every mode is already a sum" assumption is made.

Each finite nonempty fiber of the embedded algebra is a subalgebra of a
quasigroup. Its left and right translations are injective and hence
surjective on the finite fiber. Thus each actual fiber is a quasigroup.
If i<=j, a belongs to fiber i and b to fiber j, the product of a and b
lies in the actual fiber j. There is a' in that actual quasigroup fiber
with a'b=ab. Ambient cancellation identifies a' with the ambient transition
image of a. Hence every transition map restricts to the actual fibers.
The Płonka multiplication and composition identities restrict as well.

For completeness the affine description of a commutative idempotent
medial quasigroup is elementary. Choose an origin 0, let h(x)=x*0, and
define x+y=h^{-1}(x*y). The map h is a quasigroup automorphism by mediality
and 0*0=0. Thus the new operation is commutative medial with identity 0.
A medial operation with identity is associative:
(a+b)+(0+c)=(a+0)+(b+c). It is a quasigroup with identity, hence an abelian
group. Idempotence gives h(2x)=x, so doubling is bijective, the group is
of odd order, and x*y=(x+y)/2. A homomorphism of midpoint quasigroups is
affine: subtract its value at 0, then midpoint preservation gives
g(x/2)=g(x)/2 and g(x+y)=g(x)+g(y). Its linear part is a group
homomorphism. Consequently, in arbitrary separate origins, the actual
transition maps phi_ij have linear parts f_ij, with
f_ii=id and f_jk f_ij=f_ik for i<=j<=k. For x in G_i and y in G_j
their product lies in G_k, k=i join j, and equals
(phi_ik(x)+phi_jk(y))/2. Affine constants need not vanish or have coherent
origins; all matching arguments use differences, for which they cancel.

## 3. Base semilattice coordinates

For every nonmaximal u with a least strict upper v (equivalently a unique
upper cover in this finite order) define the bit i not<=u.
These bits give an injective join-to-union map C(i). Indeed if i not<=j,
choose a maximal u>=j with i not<=u. Every w>u satisfies i<=w, so i join u
is the least strict upper of u. Its bit separates i,j.
Also i join j<=u iff both i<=u and j<=u, proving the join identity.

Each such bit has weighted frequency at most R. Choose a in fiber u,
b=phi_uv(a) in fiber v, necessarily distinct elements of S. For every
j not<=u, u join j is strictly above u and hence >=v, so
u join j=v join j. Both projected operands agree by the composition
identity. Therefore ax=bx for every x in those fibers, giving a matching
of size sum_{j not<=u}w_j. This uses all multiplicities, not just
intersection of supports.

## 4. Terminal-kernel filtration

Fix a reverse linear extension of I: strict upper indices are earlier.
For i<=l define

    K_il = intersection_{m>=i, m earlier than l} ker(f_im),
    H_il = f_il(K_il) <= G_l.

For i not<=l put H_il={0}. Then H_il<=T_l, because each m>l is earlier
than l and f_lm f_il=f_im. Moreover for i<=j<=l, f_ij maps K_il into K_jl
(all previous indices >=j are >=i). Thus

    H_il <= H_jl <= T_l.

For i fixed, process l>=i in the fixed order. The successive kernels
start at G_i; intersecting the current kernel K_il with ker f_il has
index |H_il| by the elementary finite group isomorphism theorem.
The final kernel is trivial because the identity projection l=i occurs.
Therefore

    w_i = product_{l>=i} |H_il|.                         (1)

This identity does not require the terminal projections to be jointly
injective, direct-sum splittings, or injectivity of any nonidentity
transition. The subgroups H_il are not merely the full transition images;
the preceding-kernel condition is essential for the cardinality product.

For each l,p with T_l[p] nontrivial, write e_ilp=v_p(|H_il|).
For 1<=k<=v_p(|T_l|) form the active set

    U_lpk={i<=l:e_ilp>=k}.

It is upward closed *within the principal ideal down(l)* by the
monotonicity just proved. Include p-1 new bits for this triple.
At index i, allow the following prefix lengths among its p-1 bits:
outside down(l), force all p-1 bits; inside but not active, force zero
bits; inside and active, independently choose any of the p lengths
0,1,...,p-1. All bits for different triples and all base bits are disjoint.

Let F contain every subset formed by choosing an index i, including its
base code C(i), and making every allowed digit choice. At index i the
number of choices is product_{l,p} p^{e_ilp}=w_i by (1).
The base code distinguishes different indices, and digit prefixes
distinguish choices within an index. Hence |F|=n exactly.

F is union closed. The union of two base codes is the code of i join j.
For each digit: if either index is outside down(l), the join is also
outside and the union prefix is full. Otherwise their join lies in
down(l). If either is active, the join is active; if neither is active
the union prefix is empty, always permitted there. All unions are
therefore allowed. As n>=2, the ground union is nonempty.

## 5. Frequencies via actual row matchings

Fix l,p,k. Put O=O_l, U=U_lpk, W=sum_{i in U}w_i.
For any nonzero delta in T_l[p], choose a,b=a+delta in fiber l.
For every j not<=l the join with l is strictly above l, so f_l,l join j
kills delta; the two products agree on each identical input.
For every j<=l with delta in H_jl (even the weaker condition
delta in im f_jl suffices), choose epsilon in G_j with f_jl(epsilon)=delta.
Translation of the input by epsilon gives a bijection of this fiber's
inputs between the two rows with equal outputs. Specifically
a*(x+epsilon)=(a+delta)*x in the midpoint representation. These
bijections across disjoint fibers combine to one injective matching.
Thus for each one-dimensional F_p-subspace L of T_l[p], taking any
nonzero delta in L proves

    O + sum_{j in U:L<=H_jl}w_j <= R.                   (2)

Every H_jl for j in U has p dividing its order, so contains a line of
T_l[p]. Summing (2) over its D_lp lines gives
W <= D_lp(R-O). The exact count of any bit position t=1,...,p-1 in the
digit prefix is

    O + (p-t) W/p.

Indeed each active fiber has equally many choices at each length
0,...,p-1. The count is integer; p divides w_j when j is active.
It follows that each digit bit has frequency <=
O+(1-1/p)D_lp(R-O) <= max(1,(1-1/p)D_lp) R, as asserted.
When D_lp=1, (2) itself gives O+W<=R; hence all coordinate
frequencies, including base bits, are at most R.

More generally, any nonnegative fractional weights alpha_L on the
lines satisfying sum_{L<=H_jl}alpha_L>=1 for every active j yield
W <= (sum_L alpha_L)(R-O). The optimal fractional cover number can
replace D_lp in the theorem, and the sharper exact position-dependent
factor (p-t)/p applies. In particular the transfer is lossless if
each active family admits a cover of total weight at most p/(p-1).
This supplies a checkable criterion even for high-rank terminal kernels.

## 6. Entropy obstruction

Let X,Y have the indicated marginals and any coupling. Conditional on
X=i,Y=j, select two independent uniform elements of the respective
fibers. Each unconditional chosen element is uniform on S. Their
product Z has index K=X join Y. Conditional on i,j, Z is uniform on a
coset of im(f_iK)+im(f_jK), because a homomorphism of finite abelian
groups has equal-size nonempty fibers, and the sum of independent
uniform subgroup variables is uniform on their sum. Affine shifts
and the invertible factor 1/2 preserve entropy. Thus

    log n >= H(Z)=H(K)+H(Z|K)
                 >= H(K)+E log |im(f_XK)+im(f_YK)|.

Since the entropy of a uniform element of S is
log n=H(X)+E log w_X, the claimed inequality follows using both
marginals. The base bit bound in Section 3 gives probabilities <=R/n
under the law of C(X).

If the geometric-mean image hypothesis holds, every coupling satisfies
H(K)<=H(X). In the one-index case S is a quasigroup so R=n, and otherwise
the injective code C(X) has positive entropy. Chase--Lovett (2022),
[Approximate union closed conjecture](https://arxiv.org/abs/2211.11689),
and the equivalent independent-union entropy estimate give
H(C(X) union C(Y))>H(C(X)) for independent copies of any nonconstant
random finite set with all coordinate probabilities strictly below
(3-sqrt(5))/2. As C(K)=C(X) union C(Y), this is a contradiction when
R/n is below that threshold. All injective transitions satisfy the
geometric-mean image hypothesis since the sum has size at least each
image size. Any improved general coupling entropy threshold transfers
by the same argument. This is a second, complementary lossless lower
bound, not dependent on the cyclic-kernel hypothesis.

## 7. Scope and formal checks

The proof establishes exact-size union-closed transfer with quantified
projective/fractional-cover loss, and a linear overlap bound in two
large subclasses (cyclic terminal kernels, injective diagrams).
The unrestricted idempotent case remains open: the loss factor can
grow with terminal p-rank, while entropy can decrease under noninjective
transitions. No universal linear bound or full Frankl reduction for
arbitrary diagrams is asserted. The original unrestricted medial
conjecture already has separate finite counterexamples; no original
solution-count increment is claimed. Novelty is relative to the repo
dossier; exhaustive external priority is not certified.

Lean 4.36.0-rc2: [MedialTerminal13.lean](../sims/MedialTerminal13.lean),
16 named declaration checks passed, only propext, Classical.choice,
Quot.sound. The dependent-family projection composition, monotone
terminal images, kernel cardinality telescope, prefix-union logic,
matching translation, and line budget are kernel-checked at their
stated abstract interfaces. The finite-mode decomposition, concrete
group cardinality/line facts, full family assembly and entropy argument
are analytic, not end-to-end formalized. Independent mathematical
review is requested, especially of the finite embedding-to-sum passage
and the filtration-to-exact-family construction.
