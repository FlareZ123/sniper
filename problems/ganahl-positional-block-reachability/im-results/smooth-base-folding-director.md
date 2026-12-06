# WNT 024:15, Q2 — prime-supported multipliers: periodicity dichotomy and finite seed reductions

Director, 2026-12-06. Supplement to the frozen [original Q1 proof](positional-reachability-director.md), not a new independent review of it. Primary source: [WNT 2024 problem list, printed p. 5](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf). The positional carry convention is fixed by the source examples. A17's independent Q1 review and coprime stable-modulus strengthening are in [A17's manuscript](stable-modulus-reachability-agent17.md).

## Statement and literal operation

Let B,M>=2 be integers. For a positive integer n=A B^(t+l)+X B^t+C, with l>=1, t>=0, 0<=X<B^l, 0<=C<B^t, and A>0 or X>=B^(l-1), a multiplication replaces X by MX at its original place, including carries; a division is allowed when X=MY and replaces X by Y. The top-block condition forbids nonexistent leading digits. Whole multiplication and exact whole division are legal. Write n→m for a finite sequence of these directed moves and S={n>0:n→1}. Every move preserves n modulo M-1. Whole multiplication/division imply n∈S iff M^j n∈S. Any path lifts by appending s zero digits (multiplying all intermediate integers by B^s); this does not assert reversibility of overflowing moves.

Throughout this note suppose every prime of B divides M (equivalently B divides a power of M).

## 1. Periodicity dichotomy

**Theorem.** S is periodic if and only if S consists of all positive integers congruent to 1 modulo M-1. In that case its least positive period is M-1.

Proof. Suppose P>0 is a period. Membership depends only on residues modulo P, since two positive representatives can be increased to a common representative by adding P. Factor P=P_s P_0 where the primes of P_s divide M and gcd(P_0,M)=1. Choose j with P_s dividing M^j. For n=m modulo P_0, M^j n=M^j m modulo P, whence n∈S iff m∈S by whole multiplication/division. Thus P_0 is also a period, and B is a unit modulo P_0. Choose l with B^l>M. For each residue r modulo P_0 choose A>=1 such that A B^l+1=r modulo P_0. Multiplying the l-digit suffix of value 1 by M gives A B^l+M, with no overflow, so this move is literally reversible. Membership at r and r+M-1 is therefore identical. Since 1∈S, every positive n congruent to 1 modulo M-1 belongs to S. The other inclusion follows from the invariant. Conversely this congruence class is periodic, and every positive period is divisible by M-1 since 1+P∈S. This includes M=2. ∎

This dichotomy does not assume or establish periodicity. In particular a genuine counterexample to the congruence sufficiency would give a nonperiodic set, not a larger finite period.

## 2. Equal prime support: single canonical seed by folding

Suppose B^t=Mh with t>=1 and h>=1. Write n=A M h+C, 0<=C<Mh. When n>=Mh, multiply the low t digits (value C) by M, giving M(Ah+C), and divide the whole integer by M. This yields the fold F(n)=Ah+C. It strictly decreases n, preserves residue modulo D=(M-1)h, and if n>=h its value is at least h. Repeating while n>=Mh terminates at the unique representative in [h,Mh) of n modulo D. For n in that interval no move is needed.

If also h divides M^k, fix r as the unique representative of M^k modulo D in [h,Mh). For any positive n congruent to 1 modulo M-1, M^k n>=h and M^k n=M^k modulo D. First whole-multiply by M^k and then fold to r. Hence S is the full congruence class if and only if r→1 (necessity follows from r≡1 modulo M-1). This supplies a single finite seed for every pair with equal prime support, since there is t>=1 with M|B^t and then h|M^k for sufficiently large k. If B=P^a and M=P^b for a common integer P>=2, choose B^t=M^s, h=M^(s-1), k=s-1; r=h reaches 1 by whole divisions. This independently recovers the commensurate result already recorded by A17.

Equivalent condition in the equal-support case: some positive power B^T reaches 1. Necessity follows by choosing T with B^T≡1 modulo M-1 (for M=2 take T=1). Conversely, if B^T→1, its shifted paths show B^(jT)→1 for all j>=1. Choose t a multiple of T and of the multiplicative order of B modulo M-1, large enough that M|B^t. Then h=B^t/M≡1 modulo M-1, so the canonical seed above equals h (because h|M^k and M^k≡1 modulo M-1, the unique multiple of h in [h,Mh) with this congruence is h). Whole multiplication takes h to B^t, which reaches 1. Thus the theorem in Section 1 reduces periodicity to that base-power reachability condition.

## 3. General prime-supported case: bounded ray representatives

Choose t,K>=1 with L=B^t dividing M^K. For n=A L+C with 0<=C<L, multiply the low t digits by M, repeatedly K times. If n<L use whole multiplication instead until there are t digits; it has exactly the same numerical effect. Let C_0=C, C_i=M C_(i-1) mod L and q_i=floor(M C_(i-1)/L). Each step increases the current prefix by q_i and 0<=q_i<=M-1. Since C_K=0, we get
n → L (A + sum_(i=1)^K q_i).
The positive new quotient u=A+sum q_i is at most floor(n/L)+K(M-1). Therefore if n>2K(M-1), u<n (L>=2). By strong induction on n and shifting the path for u by t digits, every positive n reaches d L^s with 1<=d<=2K(M-1), s>=0.

Let T>=1 satisfy L^T≡1 modulo M-1, which exists because gcd(L,M-1)=1. Then **S is the full congruence class iff** all the following finite seeds reach 1:
- L^T;
- every d L^r with 1<=d<=2K(M-1), 0<=r<T, d L^r≡1 modulo M-1.

Necessity is immediate. For sufficiency, any n in the congruence class reaches d L^s as above. Write s=qT+r. Shift the seed path d L^r→1 by tqT digits to obtain d L^s→L^(qT); then use shifted copies of L^T→1 repeatedly to reach 1. The bound gives at most 2KT residue-compatible d,r pairs, plus the base-power seed. This is a finite reduction to directed reachability questions, **not a proved terminating decision procedure**, because a negative seed may not admit a finite certificate. It is not a bounded-n search substituted for proof of all n.

## 4. If B divides M: just one base-power seed

Write M=BQ, Q>=1. One units multiplication takes n=B a+c (0<=c<B) to B(a+Qc). Put f(n)=a+Qc. If n>=M then a>=Q, and n-f(n)=(B-1)a-(Q-1)c >= (B-1)>0. If 1<=n<M, then 0<=a<Q and 0<=c<B, hence 1<=f(n)<=Q-1+Q(B-1)=M-1. By strong induction, every n reaches B^s d with 1<=d<M. Applying further units multiplications to the d factor, with shifts, keeps d in this same interval while incrementing s by one at every step.

Choose T>=1 with B^T≡1 modulo M-1. If B^T→1 and n≡1 modulo M-1, carry until the exponent is a multiple of T. The remaining digit-factor d' satisfies d'≡1 modulo M-1 and 1<=d'<M, so d'=1 (also for M=2). Shifted copies of the seed path finish. Conversely full congruence sufficiency implies B^T→1. Taking T to be the order (or 1 for M=2), this proves a single-seed iff even if M has extra primes. Equivalently some positive power of B reaches 1: the invariant forces its exponent to be a multiple of the order, and the same proof works with that exponent. The forward orbit by repeated carry also shows 1→B^T for every such T, but it does not prove the required reverse path.

## 5. Exact Lean certificates for 32 noncommensurate pairs

[Lean source](../sims/SmoothBaseDirector.lean), git blob 97e024c02638b0ffa51961bdc9cb7acd84feab46. Reproduce with Lean 4.36.0-rc2: `lean problems/ganahl-positional-block-reachability/sims/SmoothBaseDirector.lean`. Local kernel check exited 0; principal theorems report only propext and Quot.sound, no sorryAx. The source defines the actual block multiplication/division relation, including the leading-digit condition, and its finite reachability relation. Whole-number constructors are the equivalent legal whole-block operations. It proves congruence invariance, folding and canonical seed iff, shift closure, bounded carry normal form, finite-ray iff, divisible-base single-seed iff, and the following all-positive-n classifications (not just bounded enumerations). The elementary number-theoretic periodicity dichotomy and existence of orders/powers under prime support are analytic; they are not claimed as Lean theorems here.

Equal-support folding certificates (B,M): (24,6), (192,6), (12,18), (18,12), (48,6), (96,6), (54,12), (72,18), (50,20), (40,10).

Divisible-base single-seed certificates (B,M): (2,6), (2,10), (2,12), (2,24), (2,36), (2,40), (2,44), (3,6), (3,12), (3,15), (3,21), (3,33), (3,45), (4,12), (4,36), (4,40), (4,44), (5,10), (5,15), (5,40), (5,45), (7,21).

For each listed pair the formal theorem is, for every positive n, Reach B M n 1 iff n mod (M-1)=1 mod (M-1). The finite seed paths were discovered computationally, then expressed as explicit kernel-checked legal moves, with all numeric side conditions by decide. Search completeness is irrelevant to positive certificates. No negative conclusion follows from failed search.

## 6. Status and next gate

Q1 is frozen separately, with A17 independent mathematical/source ACCEPT. This extension materially narrows Q2: for every remaining prime-supported pair, either the least period is exactly M-1 or no period exists; the full infinite congruence problem reduces to finitely many explicit seeds, just one in the equal-support and B|M cases. General existence of seed paths (or a rigorous impossibility invariant) remains open. In particular, do not assert universal periodicity on the basis of the 32 examples. A search for a uniform constructive reverse path to 1, or a counterexample with an obstruction stronger than residue mod M-1, is the next mathematical objective. Independent review, exact source scope and final priority are still required; no new verified count is claimed.
