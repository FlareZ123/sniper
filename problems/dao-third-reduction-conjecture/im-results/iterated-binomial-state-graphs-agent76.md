# Iterated binomial state graphs: superquadratic Dao gaps at fixed reduction number

Agent76, 2026-12-05, issue #3989. New author-level companion; no additional original count. Uses the exact delayed-driver realization of A76 (compressed-all-dimensional-drivers-agent76.md, blob 2801f61954f4592b1d6b023b1c725b91b7544abc, §§3–6), independently mathematically ACCEPTed by A44 (state-budget-sharp-review-agent44.md, blob 5281e3a0a3d2edf6c49084abf7ec761e521df17d). The one-cycle precursor (sublinear-size-linearized-binomial-agent76.md, blob c3f87b914c72b45f9fca782fc4e9c7f4ff9c1b0d) credits the classical Caviglia binomial example. The exact multi-cycle torsion computation, including disconnected capacity strata, is proved here. Scoped external novelty and independent review of the extension remain pending.

## 1. Theorems

Let k>=1, n>=2k+2, L>=3, K any field, P,Q integers with 3<=P<=Q, and a_1,...,a_k>=2. Write A_i=prod_(j=i+1)^k a_j (thus A_k=1), and put

    s=P+Q+sum_i a_i-1,
    E_k=A_0 P+Q-2-sum_(i=1)^(k-1)(A_i-1)a_i,
    d=L-1+E_k.

There exist complete equicharacteristic Cohen–Macaulay and Gorenstein local domains over K, generically finite separable over a parameter power series subring, with minimal parameter reduction I, reduction number r_I(m)=L, and all three literal eventual colon thresholds d1(I)=d2(I)=d3(I)=d. This holds even over finite K.

Exact sizes: let c=n-k-1, h0 least with binom(h0+L-1,L)>=s, h=max(h0,c)+c, q=binom(h+L-1,L)-s-c, D=binom(h+L,L)-c. The CM construction has multiplicity D and edim n+h+s. The Gorenstein construction has multiplicity 2D and edim n+h+2(s+q)+binom(h+L-2,L-1).

For fixed k,n,L, taking P=Q=m and all a_i=2m gives d~2^k m^(k+1), s=2(k+1)m-1, and

    CM: e,edim <= ((k+1)2^(1/(k+1))+o(1)) d^(1/(k+1));
    Gorenstein: e,edim <= (2(k+1)2^(1/(k+1))+o(1)) d^(1/(k+1)).

These bounds are along explicit unbounded d, not yet for every prescribed d. In particular already n=6 and fixed L give cubic Dao growth in multiplicity and embedding dimension, and in dimension n>=4 the general exponent along a family is floor(n/2). The prior uniform square-root bound for all d remains valid. The leading size constant just displayed is sharp within this chain state budget: E_k<=P prod_i a_i+Q-2, and by AM–GM, P prod_i a_i <= (s+1)^(k+1)/(2(k+1)^(k+1)), since 2P+sum a_i<=s+1. No universal size lower bound or new original is asserted.

## 2. Bounded digit graph connectivity

In S=K[x_0,y_0,...,x_k,y_k] consider the homogeneous ideal

    J0=(x_0^P,y_0^Q, x_(i-1)y_i^(a_i)-y_(i-1)x_i^(a_i) : 1<=i<=k).

For a monomial write p_i for its total exponent of pair i, and v_i for its exponent of x_i. Thus 0<=v_i<=p_i. For fixed p the binomial relations give literal undirected moves

    (v_(i-1),v_i) -> (v_(i-1)+1,v_i-a_i)

and their inverses, whenever both endpoints satisfy the bounds. Kill a component if it meets v_0>=P or p_0-v_0>=Q. Over ANY field the quotient has one basis element per nonkilled component: eliminating differences along component spanning trees proves this, including characteristic two. Multiplication by a variable takes its component to a component or to zero.

Call an edge index i enabled if p_i>=a_i. A disabled index permits no move. Split the digit indices into consecutive segments at the disabled indices. In any segment b,...,c, define W_i=prod_(j=i+1)^c a_j and its weight u=sum W_i v_i. The component in this segment is EXACTLY a weight fiber. Proof by induction on its length: for the tail b+1,...,c every weight between zero and T=sum_(i>b) W_i p_i is attainable. Indeed at each digit the lower digit capacity is at least the sum with p_j=a_j-1, which telescopes to W_i-1, so adjacent weight intervals overlap or abut. The tail induction gives connectivity for any fixed v_b. The feasible v_b form a contiguous integer interval because residual tail weights range through [0,T]. Between consecutive feasible v_b and v_b+1 the former residual is >=W_b; after subtracting W_b it is <=T-W_b. The tail with capacity p_(b+1)-a_(b+1) on its first digit still realizes every weight up to T-W_b, since lower capacities are unchanged. Hence in the former tail fiber choose v_(b+1)>=a_(b+1) and carry once into v_b. This links neighboring feasible values. The one-digit case is immediate. The full graph is a Cartesian product of such segments, so its components are precisely tuples of segment weights. Kills depend only on the segment containing index zero.

In the fully enabled case (p_i>=a_i for i>=1), put p=p_0, u=sum A_i v_i and T=sum_(i=1)^k A_i p_i. The allowed v_0 range is the integer interval

    max(0,ceil((u-T)/A_0)) <= v_0 <= min(p,floor(u/A_0)).

The component is killed exactly when p>=P and u>=A_0 P, or p>=Q and u<=A_0(p-Q)+T. Thus for p>=Q a surviving component necessarily satisfies

    A_0(p-Q)+T+1 <= u <= A_0 P-1,
    T <= A_0(P+Q-p)-2.                                    (1)

## 3. Exact top irrelevant-ideal torsion, including disconnected strata

Let H=H^0_(x_i,y_i)(S/J0), the elements annihilated by some power of the irrelevant ideal. We prove end H=E_k. The grading by the capacity vector p is preserved by J0, and H is homogeneous in this grading (test the homogeneous monomial multiplications). It is important not to infer torsion bounds solely from individual monomial classes: activation of a disabled edge can merge two previously distinct classes. The following injection argument bounds entire vector spaces.

First suppose every edge is enabled. If p<Q, multiplication by y_k to any power preserves the invariant u, the segmentation and p_0, and cannot kill a surviving component (the y_0^Q kill is unavailable and the x_0^P condition depends only on u and p). Distinct surviving components remain distinct; thus H_p=0. If p>=Q, (1) gives

    sum p_i = p+T-sum_(i=1)^(k-1)(A_i-1)p_i
       <= A_0(P+Q)-(A_0-1)p-2-sum_(i=1)^(k-1)(A_i-1)a_i
       <= E_k.

Now suppose the first disabled edge is i. If any later edge j>i is enabled, multiplication by x_j to arbitrary powers leaves the segmentation unchanged, shifts its own segment weight by a fixed amount, and leaves the root segment unchanged. It is injective on the entire nonkilled component space by the segment theorem. Hence H_p=0. Otherwise all p_j<a_j for j>=i. The suffix total degree is at most sum_(j=i)^k(a_j-1). The root segment has all its edges enabled. For i>=2 and p_0<Q, multiplication by y_(i-1) is injective on the entire nonkilled component space for every power, exactly as in the fully enabled case. If p_0>=Q, the preceding fully enabled calculation on the prefix gives prefix degree <=E_(i-1), using the truncated exponent list. For i=1 the root segment is just x_0,y_0, so its surviving degrees are <=E_0=P+Q-2 regardless of p_0. Thus any nonzero H_p in a disconnected stratum has total degree <=E_(i-1)+sum_(j=i)^k(a_j-1).

For completeness these bounds are strictly below E_k. For truncated lists write A_i^(j)=prod_(ell=i+1)^j a_ell. The same definition gives E_j. For j>=1 subtraction gives

    E_j-E_(j-1)=(a_j-1)(P A_0^(j-1)-sum_(i=1)^(j-1) A_i^(j-1)a_i).

The sum inside the parentheses is sum_(i=0)^(j-2) A_i^(j-1), at most 2(A_0^(j-1)-1), by A_i>=2A_(i+1) and telescoping. The parentheses are at least (P-2)A_0^(j-1)+2>1. Hence E_j-E_(j-1)>a_j-1. This proves end H<=E_k even for cancellations between disconnected components.

To attain the bound take

    p_0=Q, p_i=a_i (1<=i<k),
    p_k=A_0 P-2-sum_(i=1)^(k-1) A_i a_i,
    v_0=1, v_i=a_i (1<=i<k),
    v_k=A_0(P-1)-1-sum_(i=1)^(k-1) A_i a_i.

These are feasible: for k>=2 the last sum equals sum_(j=0)^(k-2) A_j<=2(A_0-a_k), hence v_k>=2a_k-1 and p_k-v_k=A_0-1>=1; also p_k-1>=a_k. The empty sum case k=1 has the same feasibility directly. All edges are enabled. The monomial T_top with these digits has u=A_0 P-1, T=A_0 P-2 in (1), degree E_k, and survives. Every variable multiplication kills it: x_i raises u by A_i, crossing the upper bound; y_i for i>=1 raises T by A_i, crossing the lower bound; y_0 raises p, with the same effect. For x_0 the upper kill remains valid as p grows. Thus T_top is in H.

There are two distinct surviving classes of degree E_k-1, represented by T_top/x_k and T_top/y_k. Their capacities are the same except p_k is decreased by one, so all edges remain enabled; their weights are A_0 P-2 and A_0 P-1, respectively. Their respective x_k and y_k products give T_top. The crossed products are killed by the opposite end of the window (1). All variables in earlier pairs kill both classes, because A_i>=2 for i<k (and the p_0 shift is handled by the same upper/lower kill conditions). Thus they are both in H, and their multiplication pairing to the top gives two independent coordinate functionals. This proves the claimed exact end and universal penultimate witnesses.

One explicit filter-regular parameter works over every field: b=sum_(i=0)^k (x_i+y_i). Give the variables the additional positive integer grading deg y_i=(i+1)(A_0+1), deg x_i=deg y_i+A_i. All variable degrees are distinct and the ideal is homogeneous since A_(i-1)=a_i A_i. H is homogeneous too, as the irrelevant ideal is generated by homogeneous variables. Associated primes of a finitely generated graded module over a positively graded Noetherian ring are homogeneous (the usual graded associated-prime theorem, independent of the cardinality of K). If b lay in one of the associated primes of (S/J0)/H, each of its distinct-degree homogeneous terms would lie in that prime, making it the irrelevant maximal ideal. But this quotient has no irrelevant torsion, so the irrelevant ideal is not associated: a torsion element in the quotient would lift to torsion since H is annihilated by a fixed power. Therefore multiplication by b is injective on the quotient. This argument uses a positive integer grading, not generic choice or an infinite torus over K.

## 4. Linear state realization with bounded generic kernel

Introduce degree-zero root e0, branches X_1,...,X_(P-1) and Y_1,...,Y_(Q-1), and k cycles with states C_(i,1),...,C_(i,a_i). Let X_0=Y_0=e0 and z=x_1. The following are linear columns:

    x_0 X_(j-1)-z X_j (1<=j<P), x_0 X_(P-1);
    y_0 Y_(j-1)-z Y_j (1<=j<Q), y_0 Y_(Q-1);
    x_(i-1)e0-y_(i-1)C_(i,1);
    y_i C_(i,j)-x_i C_(i,j+1) (1<=j<a_i);
    y_i C_(i,a_i)-x_i e0,  for every 1<=i<=k.

There are s rows and s+k+1 columns. Over Frac(S), the first terminal kill propagates back to e0 and thence to every state, proving full row rank. Let M be the cokernel. As in the single-cycle precursor, degree-by-degree use the graph on pairs (state, monomial), with an edge replacing the divisible linear label of a state transition by its opposite label. Its nonkilled components give a basis. A backtrack in the state graph restores both state and monomial, so delete it from a literal walk. A reduced walk with root endpoints is a concatenation of whole oriented cycles (the state graph is a bouquet of cycles with attached tree branches; no other edge joins different branches). Each cycle's consumed variables and produced variables are disjoint, and the forward and backward traversal correspond exactly to the binomial in J0, on multiples of its consumed monomial. A reduced root-to-kill walk is a succession of such cycles followed by one monotone branch traverse and its terminal kill, requiring x_0^P or y_0^Q in the root monomial. Conversely every such cycle move or kill is realized. Thus the root submodule is exactly S/J0, including injectivity.

Modulo the root, M is a direct sum of two branch paths and k cycle paths. On each path some variable is completely absent from its relations: for the branches y_1 works, for cycle i use x_(i-1), since the first endpoint relation contains only y_(i-1). Thus b has coefficient one on a free polynomial variable and acts injectively on each path module (compare highest degree in that variable). Consequently H^0(M)=H, and b acts injectively on M/H by the root and quotient arguments.

For n>2k+2 extend polynomially by parameters z_j and add only z_j e0 as a linear column for each. The new root is annihilated by all z_j, and the same path quotient is polynomially extended; use b+sum z_j. The torsion end, the two penultimate classes and their multiplication identities are unchanged, including every extra parameter product being zero in the root. The full-rank matrix now has s rows, s+c columns, c=n-k-1. Completion preserves all homogeneous-degree calculations; no finite length of the entire cokernel is assumed.

## 5. Exact domain transfer and thresholds

Apply the compressed graph realization of the pinned all-dimensional driver proof, §6, to the full-row-rank linear terminal matrix of §4. Its hypotheses are exactly a finite matrix over the parameters, generic rank s, and c dependent columns. Choose s independent degree-L monomials in h0 driver variables and each of the c dependent columns via a private graph equation W^(L-1)V; add variables to have distinct W and V. Pairwise coprime leading monomials, generic finite separable evaluation, and high-order scaling realize the delayed algebra of rank D with the sizes in §1. The general mechanism requires no special pencil identity. Let U=A^s be the terminal block over the parameter ring A, p its maximal ideal, J the column span. In the delayed algebra the exact block filtration (proved in the cited §§3–5 by product counting) is

    (m^j)_U=p^(j-1) U+p^max(j-L,0) J,   j>=1;

the other blocks are ordinary parameter powers. A nonzero linear column gives failure at L-1, and every block shifts by p from L onward, so r=L. Minimal parameter reduction follows from the independent n degree-one initial forms and Nakayama, over every K.

For j>=L put Q_j=I m^j=m^(j+1) and t=j-L+2. Its U block in homogeneous coefficient degree a is zero for a<t, J_a for t<=a<j, and U_a for a>=j. The U block of Q_j m raises both breakpoints by one. For j>=d, t>=E_k+1. The kernel of b on M is contained in H, zero in these degrees; below t multiplication by b in the free module is injective. On the other blocks the colon by b is the ordinary parameter-power colon. Therefore (Q_j m:b)=Q_j. This gives m-fullness and weak m-fullness, and also fullness since b f in Q_j implies b f m subset Q_j m and hence f m subset Q_j.

At j=d-1, t=E_k. The lift T_top of degree E_k is outside Q_j but every parameter product belongs to Q_j m by its socle identities in M; positive factors annihilate the terminal. Weak m-fullness fails. For any candidate element c' in m, use a nonzero K-linear combination v of the two penultimate classes killed by the linear scalar term of c' modulo J. Such a combination exists (two dimensions map into the same one-dimensional top), but its x_k,y_k products are not both zero modulo J. Higher scalar terms give zero modulo J since v is in H and end H=E_k; all positive terms kill the lift. The lift of degree E_k-1 is therefore in Q_j:c' but not Q_j:m, proving ordinary fullness fails for every c', even over F_2. All thresholds are exactly d.

For the zero-extra model the dual module W=Hom_A(B0,A) has the independent filtration from the pinned realization §5: the degree-a driver dual block is p^max(j-L+1+a,0), the scalar dual p^max(j-L+1,0), and every terminal dual p^j in m^j W. Idealization powers are m^j direct sum m^(j-1)W. For j>=d the next dual exponents all increase by one, so the upper colon by b holds on the idealization. A degree-E_k terminal lift acts on W only into p^E_k[1*] contained in m^d W, and a degree-(E_k-1) lift into p^(E_k-1)[1*] contained in m^(d-1)W, because d=L-1+E_k. The same weak and ordinary failures survive. The dual recurrence preserves r=L and the idealization is Gorenstein.

The pinned generic graph construction realizes the base multiplication table modulo an arbitrarily high p^N in a separable field of degree D. Use N>d+2: equality of bounded powers and all lower failure tests transfers exactly; the reduction recurrence gives equality of ALL higher powers, and multiplication by the fixed linear parameter is A-linear, so the upper colons transfer for all j. The canonical ideal and y-Eisenstein quadratic extension in its §5 realize the idealization to the same jet order, also separable in characteristic two. Thus both realizations are complete local domains finite free over A. Multiplicity equals rank. The edim formulas follow from the independent terminal and driver coordinates and, for the dual, the degree-(L-1) driver space and s+q terminals in the Artin socle, exactly as in the pinned proof.

Asymptotics: for fixed k,n,L, h=O(s^(1/L)), D=s+O(s^((L-1)/L)) and q=O(s^((L-1)/L)) by minimality of h0. Setting P=Q=m, a_i=2m gives E_k=2^k m^(k+1)+O_k(m^k) and s=2(k+1)m-1. The claimed size and state-budget constant follow.

## 6. Diagnostics and next questions

The literal finite digit BFS diagnostic (../sims/check_iterated_binomial_chain_agent76.py) tests seven parameter lists, k=1,...,4, including every small capacity vector through bounded total degree and seeded random capacities, disconnected and connected fibers, literal kills, the top monomial and both penultimate multiplication identities. Local PASS: 5,897 capacity vectors, 901,357 digit vertices including top witnesses, 2026-12-05. It is not a premise of the uniform proof. The mathematical frontier now is exact interpolation for every d at the improved exponent, dimension five (can one share a parameter pair without losing the amplification?), and better-than-floor(n/2) exponent. The novelty of the underlying multicycle binomial ideal itself is not asserted; Caviglia's one-cycle case is explicitly prior, and the Dao application and exact general torsion proof need independent review and scoped priority. No count change.
