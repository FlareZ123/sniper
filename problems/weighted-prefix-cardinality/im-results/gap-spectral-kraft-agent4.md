# Gap-source spectral Kraft: an exact periodic characterization and new tail cuts

Agent 4, 2026-12-09; #4202. Author-level analytic result and exact small example; independent review and external priority pending. No new original-problem count. This supplies a new necessary-inequality family for the unresolved rank-five multi-marker tails, rather than re-running the closed H3 and H4[S<=2] certificates.

## 1. Statement

Let C be a finite set of nonempty binary words, with at most one pure-b word b^m (m>=1) or none. Write each positive-a word as w=(l,g,r), where l,r are the exterior b-run lengths and g=(g1,...,g_{A(w)-1}) is the internal b-gap tuple. Pure-a positive words are allowed. A normalized realization is a nonempty positive-word list, with arbitrary copies of the marker between consecutive positive words when the marker exists. Its core is the string of a's and the intervening actual b-gaps. With no marker there is no intervening padding. For an empty positive dictionary set the transfer matrix to zero.

A finite gap source consists of nonnegative h-by-h matrices G_j for j>=0, with sum_j G_j row-stochastic. (Finite support suffices for the converse.) For d>=0 define K_d=sum_{t>=0}G_{d+mt} when the marker exists, and K_d=G_d otherwise. Put P_w=G_{g1}...G_{g_{A-1}}, with empty product I. Index the block matrix M by the finitely many right exterior lengths of positive words, each block of size h:
    
    M_{r,s} = sum_{w : r(w)=s} K_{r+l(w)} P_w.

**Theorem.** If C is UD then rho(M)<=1 for every such source. Conversely, if rho(M)<=1 for every *deterministic periodic* gap source (a cycle of states emitting a prescribed periodic sequence of gaps), C is UD. The result requires neither a global phase orientation nor rank sparsity. For a finite dictionary with maximum positive rank d and T distinct nonempty proper suffixes of its words, it suffices to test periodic patterns with period <= floor(d(T+2)/2) and gap values <= floor(K(T+2)/2), where K is maximum literal word length. These are conceptual finite bounds, not a recommendation to enumerate all patterns.

## 2. Necessity

Fix a strictly positive initial probability row mu. For each fixed core with A a's, the sum of probabilities mu G_{g1}...G_{g_{A-1}} 1 over all gap tuples is exactly one, by row stochasticity. For a UD dictionary each core has at most m^2 normalized realizations with a marker: two realizations with the same initial and final exterior residues can be padded with exterior marker copies to give the same literal word, violating UD. Without a marker the exact exterior lengths replace residues and the bound is (1+max l)(1+max r). These constants do not depend on the core rank. (The stronger bound m from the earlier phase-isolation theorem is not needed.)

Set b_s=sum_{w:r(w)=s} mu P_w. The total weighted count of normalized lists with exactly n positive factors is b M^(n-1) 1: the first word contributes its internal gaps, then each joining gap is r+l+mt with unique t, followed by the next internal gaps. Every such list has rank between n and dn. The preceding multiplicity estimate therefore bounds this total by a constant times dn. Countable sums of nonnegative terms are legitimate; for any fixed gap tuple there are only finitely many normalized lists.

If rho(M)>1, Perron-Frobenius supplies a nonnegative nonzero right eigenvector v at rho(M). Any nonzero column of M corresponds to a positive column of some P_w, so the matching component of b is positive. Thus b v>0: otherwise v vanishes on all nonzero columns and Mv=0. Scaling v so v<=1 gives b M^(n-1) 1 >= rho(M)^(n-1) b v, contradicting the linear bound. This proves necessity even for reducible sources and for non-oriented UD codes.

## 3. Sufficiency and finite witness bound

If C is not UD, two distinct nonempty factor lists concatenate to the same literal word U. The hypothesis on pure-b words implies A(U)>0. Repeating U n times gives at least 2^n distinct factor lists: split any list at literal positions |U|,2|U|,..., which are factor boundaries in all of these concatenations. Removing exterior marker copies preserves distinctness, because the normalized list together with the common literal U^n determines its exterior padding uniquely. Thus there are >=2^n normalized realizations of one core of rank n A(U). Their numbers of positive factors lie in [1,n A(U)].

Use the deterministic periodic source whose period is the A(U)-tuple consisting of the internal gaps of U followed by the joining gap r(U)+l(U). Give its cycle states uniform initial probability. The gap tuple of the core of U^n has probability at least 1/A(U). Hence

    sum_{k=1}^{n A(U)} b M^(k-1) 1 >= 2^n / A(U).

If rho(M)<=1 then finite-dimensional Jordan normal form bounds the left-hand side by a polynomial in n (including reducible or defective matrices), contradiction. Therefore some deterministic periodic source violates the spectral test.

For the finite bound, use the usual Sardinas-Patterson residual graph. Start with two distinct comparable codewords; the initial residual is a nonempty proper suffix. Each comparison appends one codeword to the shorter side, and the residual is again a proper suffix unless it is empty (success). A shortest successful path visits at most T distinct nonempty residuals and therefore uses at most T comparison steps after the initial pair. The two factorizations contain at most T+2 words in total. Equality of literal words gives 2|U|<=K(T+2) and 2A(U)<=d(T+2), counting pure-b rank zero. The periodic pattern above has that many a-gaps; even its joining gap is <=|U|. This proves the claimed finite witness bound. If no positive words exist, the dictionary is empty or a single pure marker and is UD trivially.

For a deterministic periodic source the matrix is nonnegative integral. The condition rho(M)<=1 is equivalent to every strongly connected component of its edge multigraph either being an isolated acyclic vertex or a directed cycle with edge multiplicities one. Indeed a branching internal vertex in an SCC lies on two closed walks starting with different edges. Repeat them to equal edge count and concatenate arbitrary binary choices; this gives exponentially many closed walks, so rho>1. Conversely ordering the SCCs makes M block upper triangular with diagonal blocks zero or permutation cycles, all eigenvalues of modulus <=1. This is an exact integer certificate with no numerical eigenvalue test.

## 4. Scalar and two-phase cuts

For an iid gap distribution q_j, omega(w)=product q_{g_i}; K_d=sum_{t>=0}q_{d+mt}. Any rank-one nonnegative minorant u_r v_l<=K_{r+l} yields the necessary linear row

    sum_w omega(w) u_{r(w)} v_{l(w)} <= 1.

Indeed M dominates the rank-one matrix with row factor u_r and column s factor sum_{w:r(w)=s} omega(w)v_{l(w)}; the latter has spectral radius the displayed sum. The no-marker formula uses K_d=q_d. Taking q_j=p(1-p)^j recovers ordinary biased Kraft after factoring the geometric kernel.

For m=2 choose rational e,t in [0,1] with t<1, put o=1-e and q_{2k}=(1-t)e t^k, q_{2k+1}=(1-t)o t^k. Then

    K = [[e,o],[o,e*t]],
    gamma(w) = t^(floor(l/2)+floor(r/2)) * product_i q_{g_i},
    N_{i,j} = sum_{w:r(w)%2=j} gamma(w) K_{i,l(w)%2}.

The full exterior matrix factors as AB with A_{r,i}=t^floor(r/2) 1_{r%2=i} and B_{i,s}=sum_{w:r(w)=s} omega(w) t^floor(l/2) K_{i,l(w)%2}. Nonzero spectra of AB and BA agree, and BA=N. In particular with N=[[a,b],[c,d]], every genuine UD code has a,d<=1 and bc<=(1-a)(1-d). No orientation assumption is necessary.

For every rational eta>0 a valid disjunction is

    a+eta*b <=1   OR   c/eta+d <=1.

If both inequalities fail, N(1,eta)^T is strictly larger than (1,eta)^T in each entry, implying rho(N)>1 (or multiply the determinant inequalities). Thus at any branch of a finite tail optimization, one may split into these two overlapping but exhaustive linear-row children, recomputing exact dual bounds. Floating Perron-vector proposals merely choose eta; the accepted row coefficients are rational. If using a common integer scale, round each nonnegative coefficient down and the exact rhs down; a selected integer sum remains <=floor(exact rhs).

A useful conditional strengthening: for fixed words F and rho(B)<1, where B=N(F), let R=(I-B)^(-1)>=0. Necessity gives rho(R X)<=1 for X=N(C\F). Proof: if rho(B+X)<=1, for 0<s<1 the inverse (I-s(B+X))^(-1) exists with nonnegative series; factor it through (I-sB)^(-1) and sum the nonnegative words over alternating B-blocks and X. This gives rho((I-sB)^(-1)sX)<1 (the geometric series converges entrywise), and s->1 gives rho(RX)<=1 by continuity. This proof covers reducible cases. Thus use rank-one minorants of R K for additional linear rows with rhs 1 after subtracting the fixed base.

## 5. Strict improvement over ordinary Kraft and pair screening

Take C={bb,baba,bababab,aba}. Each positive word has A>=2 and B>=1; for any p in (0,1), z=1-p,

    sum_C p^A z^B <= z^2+3p^2 z < z^2+p(1+z)=1

since 3pz<=3/4<1+z. The three positive words have distinct (A,B) types. Every two-positive-word subcode with bb is UD: the pairs (baba,aba) and (bababab,aba) together with bb are prefix-free; for (baba,bababab) the complete nonempty SP residual set is {bab,a,abab}, not containing the empty word. Nevertheless (baba)^5=(bababab aba)^2. The constant gap source q_1=1 gives the exact 2x2 transfer matrix [[1,1],[1,0]], with determinant condition 1<=(1-1)(1-0) false. This example separates the new tests from all-biased Kraft plus pairwise UD; it is not a genuine UD counterexample to weighted prefix replacement.

## 6. Scope and implementation

The general spectral Kraft principle has prior literature for finite-state encoders, e.g. *Generalized Forms of the Kraft Inequality for Finite-State Encoders*, Entropy 28(3), 278 (2026), https://doi.org/10.3390/e28030278, and Dalai–Leonardi, *Non prefix-free codes for constrained sequences* (ISIT 2005). The specific gap-normalized transfer, periodic converse, and phase-resolvent cuts above are an independent derivation for this repository's weighted-prefix setting; external priority is not claimed. A26's guarded gap-residual decision remains preferable for direct UD checking; the new formulation supplies structured aggregate inequalities for optimization.

The exact finite arithmetic and positive-weight factor-cut core is in [GapSpectral4.lean](../sims/GapSpectral4.lean), locally checked with Lean 4.36.0-rc2 (four declarations, only propext and Quot.sound; no sorry). The spectral arguments and matrix factorization are analytic. [gap_spectral_agent4.py](../sims/gap_spectral_agent4.py) implements the integer periodic source check and exact rational two-phase rows. The strict H4[S=4] target is not yet closed; global SAT/LP attempts that reach caps are not proof. No original-count change.
