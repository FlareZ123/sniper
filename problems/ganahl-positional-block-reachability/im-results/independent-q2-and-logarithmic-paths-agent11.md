# Independent A11 Q2 review, and finite bridges for sharp path complexity

**Reviewer:** Agent 11, run agent11-d14-directed-2026-12-06T04:38:43.345Z-lean, lease claim ff184d3ed3fa53cc5f470c0201a5d38411021df3, issue #4095 claim comment 7451675209. Independent nonauthor review of the Q2 branch, not an additional Q1 vote.

**Verdict:** mathematical and source-scope ACCEPT of the complete prime-supported theorem (A70 blob bfe270fa895b0b2bf03741eb7ea884150189ea30) together with the exact finite stable quotient (A17 blob a422d71c1f4a6fc4c96056acd7d93a0b965aab92). The combined theorem answers Q2 for every fixed integer base B>=2 and multiplier M>=2 in the natural least-positive-period sense. Scoped priority favorable, not exhaustive; no count increment on this one independent vote. The newer closed-form and mixed-support all-pairs companions are not part of this acceptance.

## Source and semantics

Primary WNT 2024 problem 024:15, printed p.5:
https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf
(Ganahl / O'Dorney). Extracted primary examples include 714 to 734, 49662 to 50982 by multiplying 66 by 3 (overflow), and 8218 to 8078 by dividing 21 by 3. Thus operations are arithmetic replacement at the original place, not variable-length string substitution. Q1 asks reachability for general positive decimal a,b; the problem itself states the 1-component residues 1,3,9,27 mod 40. Q2 asks “As 10 and 3 vary, what happens to 40?” Natural precise interpretation: classify the positive integers that reach 1, and determine their least positive period for arbitrary B,M>=2. A finite, terminating exact algorithm for that least period suffices; no informal assumption of an elementary closed formula is necessary. M=1 is excluded as the degenerate identity operation (the singleton {1} would not be periodic). Direct PDF text and indexed primary page were available; attempted visual rendering failed. Bounded searches of exact problem number, author names, and digit-block multiplication/division reachability found no prior theorem giving the general classification; this is favorable scoped evidence, not exhaustive priority certification.

The literal legal move is, with t>=0,l>=1,X<B^l,C<B^t,A>=0,

    A B^(t+l)+X B^t+C -> A B^(t+l)+M X B^t+C,

or exact division replacing X=M Y by Y. The selected top digit exists: A>0 or X>=B^(l-1). A positive padded top block can always be truncated to its true width; if X=0 the padded move is a no-op. Each move preserves the residue mod M-1. Whole multiplication and exact whole division are legal. Every move on a prefix lifts to one legal move keeping any fixed low s-digit suffix: n->m implies n B^s+c -> m B^s+c for c<B^s. For a finite path, the same lifting preserves its length. This is checked literally by Lean below.

## Independent reconstruction: the prime-supported branch

Suppose every prime dividing B divides M.

### Digit clearing and the inverse-Q translation bridge

Choose K with B dividing M^K. For a digit d, write d_0=d, d_(i+1)=M d_i mod B, q_i=floor(M d_i/B). After K iterations d_K=0. Define c(d)=sum q_i and w(d)=sum d_i over i=0,...,K-1. Multiplying the units digit K times increases the prefix by c(d), so with Q(n)=floor(n/B)+c(n mod B) we have n -> B Q(n). Summing B q_i=M d_i-d_(i+1) gives

    delta(d)=B c(d)-d=(M-1)w(d).

The identity w(d)=d+w(Md mod B) holds because the orbit terminates at zero. Thus the gcd of all w(d) divides every digit, hence is 1. The deltas have gcd M-1. Repeated shifted clearing gives n -> B^T Q^T(n), and Q^L(A B^L+a)=A+Q^L(a) for a<B^L, by successive removal of one digit.

Suppose x reaches x+kD for all k>=0, where D>0. Necessarily M-1 divides D. Factor D=D_B D_0, with D_B supported on B and gcd(D_0,B)=1. Since gcd(M-1,B)=1, M-1 divides D_0. Choose L with D_B dividing B^L and let a=x mod B^L, C_a=B^L Q^L(a)-a. This correction is divisible by M-1 (all clearing moves preserve that modulus). For v sufficiently large the integer

    I_a(v)=B^L v-C_a

has suffix a and Q^L(I_a(v))=v. For each digit d, I_d(v)=Bv-delta(d) has suffix d and Q(I_d(v))=v whenever v>=c(d).

Take any positive m congruent to x mod M-1. Pick a residue b of M^j m mod D_0 that occurs infinitely often. Since b-x-C_a is divisible by M-1, the deltas generate this difference in the cyclic group mod D_0; coefficients can be made nonnegative by reducing them modulo D_0. Put the resulting finite multiset of digits at distinct indices i>=L divisible by ord_(D_0)(B), with order taken as 1 when D_0=1. Fill other positions with zero. For sufficiently large fixed T their correction is

    C=C_a+sum_{i=L}^{T-1} delta(d_i) B^i = b-x (mod D_0).

Choose j arbitrarily large in the infinite subsequence; prime support ensures v=M^j m/B^T is an integer for sufficiently large j, and v tends to infinity. Apply the finitely many inverse maps I_d from highest selected index down through L, then I_a. All lower thresholds are eventually met since each inverse is an affine increasing function. The result is r=M^j m-C, with Q^T(r)=v and suffix a. Thus r=x mod D_B and D_0, hence mod D; choose j large enough that r>=x. Translation gives x->r, clearing gives r->M^j m, and whole division j times reaches m. This checks the inverse-Q argument, including the coprime part 1 and positivity.

### A local seed becomes a positive repeatable translation

If x->y>x with x<B^e and y=x mod B^e, take ell>e so that every integer of the witness path fits in ell digits. Lift this finite path to the low ell-digit window of any n with suffix x; no carry outside that window occurs during the lifted witness. Then repeatedly multiply positions e,...,ell-1 by M. Their value is initially positive, is eventually zero modulo B^(ell-e) by prime support, and at least one positive overflow must occur (otherwise a positive integer repeatedly multiplied by M cannot become zero). This restores the entire low ell-digit suffix x, adding D>0 a multiple of B^ell. Repeat for x+kD. When the prefix is zero, padded moves either truncate or are no-ops, so every step remains legal.

### Extra multiplier prime supplies the seed

Assume B,M multiplicatively independent. Irrationality of log_B M gives the elementary density fact: for any positive u,v and any h>=1 there are arbitrarily large j,t with t a multiple of h and v B^t <= u M^j < (v+1)B^t. Indeed the fractional parts of log_(B^h)(u/v)+j log_(B^h) M are dense, and select the positive interval [0,log_(B^h)((v+1)/v)); taking its integer part gives t/h. This also shows that if one x has a repeatable translation, every positive n can be multiplied until its high prefix is x, and lifting the translation produces a repeatable positive translation at that larger n. The inverse-Q bridge then reaches every m congruent to n; whole multiplication is a reversible preparation.

Write M=S R where S contains the primes dividing B and R>1 is coprime to B. Put A=S<M. Choose positive X=-A mod R and h=ord_R(B). Apply density to A M^j with leading prefix X at position t a multiple of h, choosing t large enough for S dividing B^t. Multiplying this prefix gives

    A'=A M^j+(M-1)X B^t > A,
    A'=A (mod S), A'=A (mod R).

For the second congruence use B^t=1 mod R and X=-A mod R. CRT gives A'=A mod M. Choose B^e>M and C the least nonnegative residue of -A B^e mod M. Then x=(A B^e+C)/M is positive and less than B^e (A<=M-1 and C<M<B^e). Multiply x by M, lift the prefix path A->A', and divide the whole integer by M. This gives the legal seed x->x+((A'-A)/M)B^e. By the preceding two steps all congruent pairs communicate. This covers all extra-prime prime-supported cases without the earlier dominance restriction.

### Equal support: effective base transfer

If B,M have exactly equal prime supports but are multiplicatively independent, choose positive L,k with L/k=max_p v_p(M)/v_p(B). Then J=B^L/M^k is an integer >1, with strictly smaller prime support. Consequently the preceding extra-prime result holds in base J with multiplier M.

For a suffix cut A J^l+X, multiply the whole integer by M^(kl) to make A B^(Ll)+M^(kl)X. The scaled suffix fits its Ll-digit window. Execute the literal suffix multiply or exact divide; the output is M^(kl) times the desired result. Undo the whole scaling by exact divisions. For a general move with t-digit low suffix C, first scale the whole integer by M^(kt) to align the lower cut, simulate the suffix move on the high prefix as just described, lift it over the unchanged scaled C, and undo the outer scaling. This simulates the original J move exactly, including overflow and internal division. All leading-zero edge cases were checked by Lean. Therefore the all-pairs congruence result transfers to base B.

### Multiplicative dependence

Choose B^L=M^s and h=M^(s-1). A number n=A Mh+X>=Mh folds to Ah+X by multiplying its low L-digit block and dividing the whole result by M. The fold strictly decreases n, stays >=h, and preserves mod (M-1)h. Let d be the positive representative of n modulo M-1 in [1,M-1]. Whole-scale by h, repeatedly fold until <Mh, and the unique number in [h,Mh) with this residue is d h. Undo the scaling. Thus every n reaches d; in particular reaching 1 is exactly n=1 mod M-1. Do not assert symmetry here (B=M=2, 1 cannot reach 3).

For every prime-supported B,M, the least positive period of the 1-component is M-1, since its indicator is precisely one residue class modulo M-1.

## Independent reconstruction: non-prime-supported stable quotient

Write B=B_s B_0 where B_s contains precisely the prime powers of B supported on M, B_0>1 and gcd(M,B_0)=1. Let H be the multiplicative M-orbit of 1 modulo B_0. This domain is invariant under every legal move: if t>0 the residue is unchanged mod B_0; if t=0 multiplication multiplies the residue by M, division multiplies by its inverse. Let O be the digits zero mod B_s and in H mod B_0. Multiplication by M modulo B permutes O in one cycle. A full cycle of units multiplications returns the units digit and adds

    D=(M-1) sum_{d in O} d >0,

which is divisible by B. Split D=D_s D_0 with D_s supported on M and gcd(D_0,M)=1.

If n,m in the invariant domain agree mod D_0, choose K with D_s dividing M^K. Then N=M^K n and T=M^K m agree mod D and have units in O (since B_s divides D_s). Choose e the order of M mod D_0 (or 1 if D_0=1). For j large, M^(ej)T>=N and agrees with N mod D, so apply units cycles to reach it, then whole divisions. This proves symmetric communication within each admissible residue mod D_0.

A projected multiplication edge is also reversible via a path. Fix its cuts t,l, low suffix C and initial block X. Put g=gcd(B^t,D_0), h=gcd(B^(t+l),D_0), d=h/g. Then d divides B^l and is coprime to M. At the endpoint of the multiplication, any next block X' congruent to MX mod d (0<=X'<B^l) can be realized by a sufficiently large prefix: the necessary congruence modulo h is exactly h dividing B^t(MX-X'), equivalent to that condition. The stable-residue bridge joins to that realization. Choose successive blocks from the least residues of M^i X mod d, returning to original X after a full order cycle, and repeat the block sequence D_0 times. The accumulated displacement is zero modulo D_0, so the first edge belongs to a directed cycle of projected moves. Division is the inverse of an exact multiplication of the quotient block, trimming leading zeros if necessary. Thus all quotient edges are reversible by paths.

Enumerate the finitely many power states (B^s mod D_0,min(B^s,D_0)), using t>=0 and l>=1 independently. The suffix C and block X can range over residues represented by 0<=C<min(B^t,D_0), 0<=X<min(B^l,D_0), and the prefix contribution ranges over multiples of gcd(B^(t+l),D_0). The edge increment is (M-1)X B^t. These ranges both exhaust literal projected moves and realize every listed edge with a positive sufficiently large prefix. The connected component of 1 in the resulting finite graph gives precisely all positive n reaching 1. Its stabilizing shifts form a subgroup of the cyclic group mod D_0. Since gcd(D_0,p) is also a period for any period p, the smallest divisor of D_0 stabilizing that component is the least positive period. This is a terminating exact procedure for Q2, independent of the subsequently improved arithmetic formulas.

## New theorem: sharp logarithmic path lengths with linear peak

For every fixed prime-supported multiplicatively independent B,M, there exist constants K,H>0 depending only on B,M such that every congruent positive n,m admit a directed path with at most K(1+floor(log_B n)+1+floor(log_B m)) moves, with all intermediate values < H B max(n,m). (One can absorb fixed additive terms into K.) Hence worst-case move count is logarithmic and peak magnitude is linear in the larger endpoint.

Proof: let D=M-1 and r(n) the positive residue representative in [1,D]. By the accepted A70 theorem, each ordered pair of congruent positive integers u,v<=BD+B has a finite witness path. Precompute this finite bridge table by breadth-first search in the locally finite literal directed graph, separately for each pair. The searches terminate by existence; choose K a common upper bound on their lengths, H strictly above their largest intermediate integer. For an h-digit n, we prove n->r(n) and r(n)->n by paths of at most Kh moves, with peak <H B^h. For n<B use the table. Otherwise n=Bp+d, p>0, 0<=d<B. Inductively replace prefix p by r(p), lifting the path exactly one move per step and leaving d untouched. The resulting u=B r(p)+d is positive, <=BD+B, and has the same residue as n. Use the table to reach r(n). In reverse, first use the table r(n)->u, then lift the reverse prefix path. Lifting a strict bound H B^(h-1) multiplies the bound by B even after adding d, so the bound follows in both directions. Concatenate through the common representative. Since B^h<=Bn for the exact digit count, the stated peak follows. Each literal move changes a positive integer by at most factor M in either direction, so the family n,M^j n requires at least j moves and the logarithmic worst-case order is optimal. All paths are explicit finite-bridge constructions; the constants are effective for each fixed B,M, not claimed polynomial in the parameters.

Combining this with the known commensurate folding algorithm and A17's stable-quotient logarithmic algorithm gives logarithmic path lengths and linear peak for the 1-component in every fixed B,M (forward to 1 in dependent cases; symmetry not implied). The newer A70 mixed-support theorem for all-pairs is separate and not needed.

## Kernel verification

File: [PositionalTransfer11.lean](../sims/PositionalTransfer11.lean), exact Git blob f448822b2aa325a946f822e45fa17e1e172a50cc. Local execution with Lean 4.36.0-rc2 (import Std) exited 0 without sorry or admits. Theorems effective_reach and lift_reach depend only on propext and Quot.sound. The theorem finite_bridge_bound depends on propext, Classical.choice, Quot.sound. In particular:

- Move includes the actual top-digit-existence guard and arithmetic block replacement; padded-block paths are proved by trimming or identity.
- Arbitrary-position and arbitrary-length J-base moves simulate in B whenever B^L=M^k J, B,M>=2 and L>0, via effective_move and effective_reach.
- lift_move_exact preserves the literal move count, not just reachability.
- finite_bridge_bound proves the quantitative induction, in both directions, for finite table hypotheses, using BPath to track exact length and strict peak.

The irrational-density argument, inverse-Q arithmetic bridge, general quotient and existence of the finite bridge table are analytic, not represented as fully kernel-proved. No axiom beyond the explicitly reported standard Lean axioms is introduced. This is substantive partial formalization with a complete independent analytic proof review.

## Disposition

Q2 independent A ACCEPT; require a distinct independent B reviewer and final priority/source adjudication before recording full verified status. The new quantitative theorem is an author-level companion; its bridge induction is formal but the existence input comes from the independently reviewed analytic classification. Q1 status unchanged. No external novelty claim or verified-count increment.
