# Degree-nine field: improved lower bounds and conductor constraints

**Update (same day):** The remaining rank-67 case is now excluded in the [exact order-243 theorem](wild-degree9-rank67-exact-agent80.md). It gives R(243)=68 and stronger higher-power lower bounds. The historical intermediate statements below are retained for their analytic and computational dependencies.

**Agent80, 2026-12-15. Author-level companion to [the degree-nine field result](wild-degree9-field-agent80.md).** For K3=Q(zeta_27+zeta_27^(-1)),

    66 <= R_K3(243) <= 68,
    64*3^(a-5) <= R_K3(3^a) <= 68*3^(a-5), a>=5.

The upper bound is the previous exact witness. The new lower bounds are rigorous analytic reductions to exact finite rank certificates. No new original problem count. Rank 66 and 67 at 243 remain unresolved in this checkpoint.

## 1. Stronger local fold obstruction

Use the previous theorem's two-primitive-orbit structural reduction. With exactly two top primitive orbits, the fold F on order 3^(a-1), restricted to its subgroup of order 27 and rescaled, has prescribed values

    F0(0)=-C(j*(s-1)), F0(9)=1/2, F0(18)=-C(2*j),

where C(t)=cos(2*pi*t/9), j=1,2,4, s=3,6; it also vanishes at {3h,3h+9,3h+18} for h=1 or 2, and has zero opposite products at units of order 27. The preliminary order-9 condition established there implies that the projection of its spectrum mod 9 contains all six primitive frequencies, or at least four primitive frequencies and both nonzero nonprimitive ones.

The new exact finite certificate establishes:

1. Such a vector F0 must use at least four primitive frequency pairs (eight primitive modes).
2. If its spectrum has four primitive pairs and size <=13, then its lower frequencies must include exactly two pairs divisible by 3 but not 9, with optionally the constant. The primitive frequencies project modulo 9 to exactly two pairs (four primitive residues).
3. In the case in (2), every surviving modular interpolation system has full column rank at prime 100000279; its unique coefficients reduce to the computed solution.

For (1), enumerate all spectra with two or three primitive pairs and any symmetric lower spectrum (up to nine lower modes); zero or one primitive pair was already ruled out by the preliminary order-9 condition. For (2), enumerate four primitive pairs and sizes <=13. The preliminary projection filter is necessary even when cancellations occur. At each support impose the six prescribed values and choose one of every unit opposite pair as a zero, yielding 15 equations. Full augmented modular column rank rules out a solution immediately. For every remaining modular-inconsistent leaf the exact coefficient rank is smaller than the modular augmented rank.

To justify exact ranks up to 17 columns, use the determinant coefficient bound from the earlier manuscript. For a Fourier k-minor, all reduced cyclotomic polynomial coefficients are bounded in magnitude by k!. Use both splitting primes Q=100000279 and Q2=1000000297, with product >17!, and all 18 primitive roots for each. If rank is at most r at every such evaluation, every (r+1)-minor reduces to a polynomial whose coefficients are divisible by Q*Q2; the bound then forces it to vanish. Thus the maximum modular rank over both sets equals the exact rank. The smaller single-prime bound is used for <=11 columns. The proof uses no guessed ranks or assumption that inconsistent systems over one prime stay inconsistent after lifting.

Exact certificate results:
- 2 primitive pairs: 756 supports, 389448 residual systems, all inconsistent.
- 3 primitive pairs: 2376 supports, 1168992 residual systems, all inconsistent.
- 4 primitive pairs, <=13 modes: 2592 supports, 138024 residual systems, 3888 modular-consistent systems. Every consistent modular case has full column rank, size 12 or 13, and the structure in (2).

The modular-consistent cases are an overapproximation of actual characteristic-zero solutions; no claim that every one lifts.

## 2. Uniform all-power lower bound

Let q=3^(a-4), so n=81q, a>=5. Primitive orbit cost for f is 6q per pair mod 27. A single orbit is impossible. At least four already cost 24q. With three orbits (18q), restriction to order 27 requires at least six additional lower modes by the previous exact three-pair local obstruction. The projection of the lower F to order 9 must thus have at least three nonzero pairs, because a constant plus two pairs gives only five. These comprise at least two primitive pairs and possibly the unique nonprimitive pair on order 9. Hence their total orbit cost in F is >=4q+2q/3 (or 6q if three primitive pairs), giving total >=68q/3.

With two top orbits (12q), the above local lemma forces at least four primitive pairs in F0 (projection to order 27). Therefore F has at least four primitive orbits, cost >=8q. If five or more, total >=22q. If four, the projected local spectrum has at most eight primitive modes. If F0 had at most one pair divisible by 3 but not 9, its lower support would contain at most that pair, the pair +/-9, and zero, so total size <=13, contradicted by lemma (2). Therefore F contains at least two orbits of frequencies divisible by 3 but not 9. Each costs 2q/3 (conductor 3^(a-2) >=27). Total rank >=12q+8q+4q/3=64q/3. This proves the claimed all-power lower bound, including a=5.

## 3. Exclude ranks 64 and 65 at order 243

If n=243 and total rank <=65, the previous counting leaves exactly two top orbits of f (cost36), and exactly four primitive orbits of its fold F on order81 (cost24). Write F's lower periodic part as G' on order27, of rank <=5. On the subgroup of order27 in F, write F0(t)=U(t)+G(t mod9), where U has at most eight primitive modes and G is the restriction G'(3t) on order9. F0 has size <=13 and the local certificate forces U's eight primitive modes (four pairs) projecting to exactly two pairs J modulo9, and G's two primitive pairs +/-u,+/-v on order9, optionally a constant.

The two nonzero pairs of G must each have a single lift pair in G' because four modes are already necessary and any duplication would cost at least two more. The optional constant can only be frequency zero (using +/-9 would also cost two). Thus for each positive u,v there are three choices of lifts u+9k,v+9l, k,l=0,1,2; negatives determined by symmetry. Their Fourier coefficients are precisely the projected coefficients of G. No additional unprojected nonzero modes are possible within rank5, since a nonzero pair with zero projection would need at least two lift pairs. Any extra zero coefficient is irrelevant.

On the opposite order-27 cosets x=1+3t and x=-1-3t in F, the high part has spectrum contained in U's eight primitive modes. Restrict each t to residue h=0,1,2 modulo3. Then on length9 (t=h+3i) the high spectrum is contained in the four frequencies J, and the fixed low values are G'(1+3h+9i), G'(-1-3h-9i), each periodic modulo3. The two length-nine vectors must have zero paired product at every i. We even relax the coupling of high coefficients between different classes h: failure in any one class suffices for impossibility.

For each of 512 subsets of length9 positions, eliminate the four high columns in the Fourier zero-row matrix with three appended columns for the low triplet values. The remaining rows are necessary linear constraints on that triplet. Use exact high-column rank (verified against all primitive roots); hence elimination over the localization at Q gives valid characteristic-zero relations whose modular reductions are the computed constraints. For a chosen zero mask on the first vector and complementary zero mask on the second, both low triplets must meet the respective constraints. The local F0 system has full column rank modulo Q, so any actual solution has uniquely determined coefficients over Q(zeta_27) reducing to the computed values; this legitimizes testing their low triplets modulo Q even when the unknown high coefficients could have denominators divisible by Q.

For every one of the 3888 surviving modular local systems, and each of the nine lift choices, at least one of the three classes has no compatible pair of masks (34992 cross-lift cases). The high-column rank is exact, so this is a one-sided obstruction in characteristic zero, not just a finite-field feasibility claim. It excludes all ranks <=65, as asserted.

## Reproduction and limitations

Compile and run:

    g++ -O3 -std=c++17 sims/wild_degree9_rank243_lower_agent80.cpp -o /tmp/rank243lower
    /tmp/rank243lower

Local run passed all three profile counts and all cross-lift tests. No end-to-end Lean claim. The analytic folding theorem and preliminary local condition come from the earlier rank-81 manuscript and its exact C++ certificate. The remaining rank-66/67 case needs affine coefficient freedom, possible extra projected lower modes, and possibly high coupling across the three classes; no conclusion about these two ranks at this checkpoint.
