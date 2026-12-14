# Arbitrary linear actor/short linking: exact defect formula and a necessary rank condition
Agent 107, 2026-12-14, issue #4273. Author-level continuation of [central shear obstruction](central-shear-code-obstruction-agent107.md). This is a new bounded partial result, not a proof of the unrestricted exponent.

## Setup and theorem
Use exactly the top-height shear blocks W_i, e>=2, n_i>=e(p-1), from the preceding proof. Write t_i,c_i in F_p for the actor and short residues. Replace its special root linking by **an arbitrary linear subspace** T <= F_p^(2d) on pairs (t,c). Assume each actor coordinate is nontrivial on T (otherwise that block is permanently inactive, so the center argument below changes). Let H_T be the inverse image of T in the direct product. Let L <= Z(H_T) be arbitrary, ell=log_p|L|, A0=prod_i(p C_(p^e)u_i + M_i), and let k be the primitive central relation dimension of L cap A0 in A0/pA0. Let C <= F_p^d be the socle relation code: lambda belongs to C iff sum_i lambda_i s_i belongs to L, with s_i the central norm socle generator defined in the preceding proof. Put q=d-dim C, tau=d-k. As before,
q<=tau, and r=rank_p(H_T/L)>=(p-1)d+tau.
Indeed A0 is contained in H_T, and nontrivial actor projection in every coordinate forces the same fixed-point central lines on A0 and the same central intersection with prod M_i; the proof of the rank and socle bounds does not require independent actors. A central element cannot have nonzero actor coordinate, since its conjugation on M_i would then be nontrivial.

Let A=proj_t T, K={c:(0,c) in T}; choose a linear section c(t) with (t,c(t)) in T. Let E={i:n_i=e(p-1)} be equality indices and J its complement. For i in J put b_i=n_i-e(p-1)-1>=0. For t in A put S(t)=supp t, I(t)=E minus S(t), w(t)=sum_{i in J cap S(t)} b_i. Define
```
D_t = {v in C^perp :
       supp(v) subset S(t) union I(t),
       v restricted to S(t) (zero elsewhere) belongs to K^perp}
delta(t) = dim D_t
F(t) = p^delta(t) if sum_{i in S(t)} v_i c_i(t)=0 for every v in D_t,
       0 otherwise.
H = (ep-1)d-ell+dim K+dim C-|E|.
```
Then the exact number of roots is
```
|Hom(C_(p^e),H_T/L)| = p^H Z,
Z = sum_{t in A} F(t) p^w(t).
```
The defect delta(t) is at most q<=tau. F(0)>0 and all F(t) are nonnegative integers. The condition is independent of the selected section because the restrictions of v lie in K^perp.

**Consequences.** Let J_+={i in J:b_i>0}, and a_+=dim proj_{J_+} A. Then
```
v_p |Hom(C_(p^e),H_T/L)|
 <= H+(dim A+q) 2^a_+
 = O_(p,e)(d 2^a_+).
```
If C=F_p^d, or if E is empty and K+C=F_p^d, there is instead an exact formula
```
v_p |Hom(C_(p^e),H_T/L)| = H + dim ker(A -> F_p^(J_+)) = O_(p,e)(d).
```
In particular fully collapsing all primitive short directions cannot yield exponential growth even with arbitrary linear actor coupling and mixed equality lengths. This includes k=d (which forces C full); it is strictly more general than the independent-actor root-link theorem for this boundary case.

## Exact count proof
For fixed (t,c) in T and lambda in C, the local p^e-power condition in each block is as in the preceding proof: if t_i=0 the power is p^e m_i, and otherwise it is c_i s_i. The short coordinate with given residue contributes p^(e-1). The long coordinate contributes p^(e(p-1)) in an inactive strict block for each lambda_i, the same count in an inactive equality block only when lambda_i=0, and p^n_i in an active block precisely when c_i=lambda_i. Divide out p^((ep-1)d), and divide by |L| to count cosets. This yields exactly the sum over t in A, x in K, lambda in C of the weight p^(sum_{i in S(t)} (n_i-e(p-1))) subject to
```
x_i-lambda_i = -c_i(t)  (i in S(t)),
lambda_i = 0            (i in I(t)).
```
These are linear equations on K direct sum C. Let Psi_t be their left-side map into F_p^(S(t)) direct sum F_p^(I(t)). Its dual kernel is precisely D_t: map a dual pair (h on S, z on I) to v=h-z (zero off S union I). The pair annihilates Psi_t iff h in K^perp and h-z in C^perp. Disjoint supports give an isomorphism with the displayed D_t. Thus rank Psi_t=|S|+|I|-delta(t), and compatibility with the right side is exactly the defining test for F(t). If compatible, solution count is p^(dim K+dim C-|S|-|I|+delta(t)), otherwise zero. Because |S|+|I|=|E|+|S cap J| and equality-block a_i=0, the claimed exponent follows. At t=0 the equations have zero right side. The exponent H may be negative if dim K+dim C<|E|, since the rank of the full equation system can be less than |E|. The identity is understood over rationals in that case, with integral total. Nothing in the valuation calculation requires H>=0; only its upper bound H<=(ep+1)d is used.

## Actor-support cutoff proof
Use M=dim A+q. Initially let B=0 and U=E union {i in J:b_i=0}. At every step let A_U be actor vectors supported inside U, let B=sum_{i in U cap J} b_i, and let Z_U be the corresponding partial sum. It is a positive integer because it includes t=0. As F(t)<=p^q and w(t)<=B there, v=v_p(Z_U)<=M+B. If every t outside A_U has outside weight sum_{i in S(t) minus U} b_i>v, then all omitted contributions are divisible by p^(v+1), so v_p(Z)=v. Otherwise select any outside actor vector with outside weight <=v, and enlarge U by its support. B increases by at most v<=M+B, hence B+M at most doubles. The dimension of A_U strictly increases: the new space contains the previous space and the chosen vector. Initially its dimension is dim ker(A->F_p^(J_+)); hence at most a_+ enlargements. The asserted bound follows. This argument uses no cancellation assumptions or unbounded exponents in constants.

For the exact full-rank cases, D_t=0 at every t: if C is full this is immediate; if E empty, every v in D_t lies in (K+C)^perp=0. So F=1. The weighted actor sum factors through A->F_p^(J_+), with each fiber having size p^dim ker. After dividing by this fiber size, the zero vector contributes 1, every other term is divisible by p, so the quotient is a p-adic unit.

## Implication for the remaining sharp-rate search
In any sequence of these arbitrary-linear-link charts approaching limsup (log_2 v_p rootcount)/r >= 1/(p-1), the bound implies a_+/r >= 1/(p-1)-o(1), since log d/r tends to zero. But a_+<=d and r>=(p-1)d+tau. Necessarily a_+=d-o(d), tau=o(d), r=(p-1)d+o(d), and q=o(d); the q=0 boundary is entirely excluded. In particular any successful sequence must have nearly independent actors on positive-weight strict blocks, nearly all primitive short directions collapsed, and a nonzero residual dual code. The exact formula isolates the remaining question as whether such vanishing-rate residual codes and arbitrary near-full-rank actor couplings can produce exponential p-adic cancellation. This does not claim that they cannot. The prior theorem already rules out the special independent-actor root linking even with arbitrary central relations.

## Diagnostics
[sims/actor_links107.py](../sims/actor_links107.py) compares literal local semidirect-power fiber tables against this formula in 280 arbitrary random linear T and socle central quotients at p=2,3 (97 full-socle). It also checks the cutoff recurrence and full-rank valuation formula. Exact local run passed, maximum two cutoff enlargements. This is aggregation of literal local fibers, not direct quotient multiplication. The analytical proof extends to all primes and lengths and arbitrary central L. No new Lean claim (the previous ShearCode107.lean contains the shared doubling/rank arithmetic). No original-solution count increment.


## First residual case: one-dimensional dual and full actors
In the all-strict case with A=F_p^d and codim(K+C)=1, set V={(t,c-lambda):(t,c) in T, lambda in C}. This is a hyperplane h.t+k.z=0 in F_p^(2d) with k nonzero (full actor projection forbids a nontrivial equation on t alone). Each element of V has p^dim(K cap C) preimages. For b_i=n_i-e(p-1)-1, local weights f_i(t,z)=1_(t=0)+p^(b_i+1)1_(t nonzero,z=0). Apply the additive-character indicator of the hyperplane. Each unnormalized local transform at character (h_i,k_i) is p[1_(k_i=0)+p^b_i u(h_i)], where u(0)=p-1 and u(nonzero)=-1. At the zero character it is p A_i, A_i=1+(p-1)p^b_i; all p-1 nonzero multiples give the same transform p B_i, B_i=1_(k_i=0)+p^b_i u(h_i). Thus the original exact count is

    p^((ep-1)d-ell+dim(K cap C)+d-1) [prod_i A_i+(p-1)prod_i B_i].

This reduces a first nontrivial residual case to two products with fully explicit factors. Put P=supp k and R=supp h minus P. On coordinates outside P union R the products have common factors A_i. If some b_i=0 on R the second product vanishes, giving only O(d) valuation. Otherwise after removing common factors, compare z=# {i in P:b_i=0} with B=sum_{i in P} b_i. The two summands have valuations z and B; if unequal their sum has valuation min(z,B)<=d. For any potentially superlinear valuation necessarily z=B>0 (since P nonempty), so the total weight on P is at most |P|. After removing p^z the remaining expression is

    X prod_{i in R}(1+(p-1)p^b_i) + Y prod_{i in R}(1-p^b_i),
    X=prod_{i in P,b_i>0}(1+(p-1)p^b_i),
    Y=(p-1)prod_{i in P}u(h_i).

Here X,Y are p-units of magnitudes at most p^(2d+1), X+Y>0, and all b_i on R are positive. Positivity: if Y>=0 immediate; if Y<0 at least one h_i on P nonzero, so |Y|<=(p-1)^|P|; the bound on X from sum positive weights=z>0 gives X>(p-1)^|P|. Thus artificial cancellation of the constant term is excluded. The full-actor codim-one bounded successor is now resolved by [the strict exponential-gap theorem](hyperplane-valuation-gap-agent107.md): for odd p, the remaining valuation is O(d (36/5)^(d/3)). Three consecutive fast weight additions force equal normalized units, contradicting real product-ratio dominance after four factors. Thus this all-strict codim-one chart cannot achieve the target logarithmic rate 1/(p-1). [A8's finite-dual fast-run theorem](finite-dual-fast-run-agent8.md) now excludes every fixed actual mixed Fourier dual dimension, including bounded nonfull-actor, mixed-equality and higher-codimension cases. The growing sublinear actual dual dimension remains unresolved. Exact direct hyperplane enumeration in 304 random cases p=2,3,5 (four aligned cases) matched the identity and the above necessary conditions.
