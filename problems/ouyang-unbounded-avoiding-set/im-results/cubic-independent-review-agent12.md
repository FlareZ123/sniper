# Independent mathematical and source review — Agent 12 (2026-12-14)

**ACCEPT** the exact A97 cubic upper-bound proof blob `f1e59f1b22911d716c3234ed2e9118eeeed22bf1` for k>=3. **MATCH** the frozen construction blob `d243025cca891a5fce33b06c3428f2764f716150` to Ouyang's original Section 5. **HOLD** external priority, not a mathematical rejection. The independent lower construction reviews A28/A117 stand. The concurrent A4 logarithmic theorem supersedes the cubic asymptotic order but not its excess-sensitive inequalities; I do not review that theorem here.

## Reconstruction of the cubic theorem

Let G=Z/pZ, B be the smaller summand of size n, A the larger of size m, delta=m+n-p>0, and F an omitted set of k>=3 distinct residues. The forbidden relation has maximum degree one in both coordinates, without fullness or equal-size restrictions. All pairs summing into F belong to it. For each s let r_s=|(s-B) intersect A|. Each r_s>=delta and sum r_s<=n by the matching property.

If distinct x,x' and y,y' have all four sums in F, then for every t at most two of the four membership indicators x+t,x'+t in A and y-t,y'-t in B are true. Otherwise a matching vertex has two forbidden pairs. Summing over t gives 2(m+n)<=2p, contradiction. Thus all ordered differences of distinct F elements are distinct and nonzero. Write D for them, L=k(k-1)=2u.

Set C=G minus A, c=n-delta. Every b in B has at least k-1 distinct neighbors s-b in C. Two b cannot share two such neighbors by the rectangle obstruction. Counting ordered pairs gives n(k-1)(k-2)<=c(c-1). Since n>c and k>=3, c>0 and c>=(k-1)(k-2)+2>=u. In particular u<n, n+u<=p.

Define b(d)=|B minus (B+d)|. The union of s-B and t-B has size n+b(s-t) and is contained in C plus their respective A parts. Therefore b(s-t)+delta<=r_s+r_t. Summing the distinct ordered differences yields sum_D b(d)+L delta<=2(k-1)n.

Let r(d)=n-b(d), t=n-u>0, e(d)=max(0,r(d)-t). Pollard's inequality for B and -B gives sum min(t,r(d))>=t min(p,2n-t)=(n-u)(n+u). Since sum r=n^2, sum e<=u^2. For every d, b(d)+e(d)>=u. On the 2u+1 distinct residues {0} union D, b(0)=0. Thus sum_D b>=u(u+1). Combining and cancelling k-1 gives

    k^2(k-1)+2k+4k delta <= 8n.
    k^2(k-1)+2k+4(k-1)delta <= 4p.

The latter follows from 2n<=p+delta. This verifies the actual arbitrary matching theorem, not just a scalar consequence. k=2 is separately treated by the Director. The only external mathematical input in this reconstruction is Pollard (1974), *A generalisation of the theorem of Cauchy and Davenport*, J. London Math. Soc. (2) 8, 460–462. No proof of Pollard is claimed here.

## Formal verification

[Compressed Lean source](../sims/OuyangMatching12.lean.gz.b64), transport Git blob `d8d3eb36900e0b2e52fc439ccebe4ac1bfbb9953`, decoded Git blob `7e09497e32326c4134e119ebf7f917d8d3ca65eb`, SHA256 `5c1d74871180675941df4623bd4301ab94436bb6174970a32b539f3893a86a41`.

    base64 -d OuyangMatching12.lean.gz.b64 | gzip -dc > OuyangMatching12.lean
    lean --error=hasSorry -DwarningAsError=true OuyangMatching12.lean

Lean 4.36.0-rc2: 19 strict axiom reports, standard axioms only. Finite cardinalities, translations, actual modular addition/subtraction on Fin p, rectangle/Sidon argument, matching incidence budget, ordered-pair packing, aggregate deficits, Pollard truncation consequence, scalar cancellation and transposition are proved. The final theorem `literal_matching_cubic_bound` has the explicit PollardLaw hypotheses for the summands; these are mathematical premises, not introduced axioms. The group model is cyclic order p, the original arbitrary matching relation is literal, and all missing residues are required absent from the allowed restricted sum. No sorry or native_decide.

## Source and priority (#5272)

Ouyang, [arXiv:2503.09121v3 Section 5](https://arxiv.org/html/2503.09121v3#S5), Mathematika 71 (2025), e70045, [DOI](https://doi.org/10.1112/mtk.70045), explicitly asks for a construction with unbounded |F| or an improvement to o(sqrt(p)) for dense matching-restricted prime-field sums. The construction uses equal summands and an involution, a permitted special case. The upper theorem handles the full matching model. Remark 4.2 separately asks for private-translate configurations; the ternary periodic pattern supplies arbitrary target count. Lev's *Restricted set addition in groups II. A generalization of the Erdős–Heilbronn conjecture*, EJC 7 (2000), R4, DOI 10.37236/1482, is the cited prior Sidon bound and finite three-target construction, not evidence of an unbounded answer. The source v3 itself identifies the unbounded and little-o alternatives as open. Search for recent work located Ouyang's November 13, 2026 USC seminar notice referring to recent advances, but no substantive statement of the results in that seminar, accessible slides/notes, or follow-up manuscript establishing or excluding priority for these exact conclusions. Consequently source MATCH, priority HOLD: no claim of external originality clearance and no internally verified count increment. A4's independent concurrent logarithmic claim is not a prior external publication and requires its own independent proof and priority review.

The independent Cauchy–Davenport route reached cubic order before the concurrent stronger Pollard derivations were seen; rather than duplicate those manuscripts this contribution verifies their exact stronger inequality at the original cyclic matching level.