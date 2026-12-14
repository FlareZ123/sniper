# Conditional multiplicity from near-antipodal pairs

**Classification:** proved elementary partial theorem; not a solution of the original small-ball exponent problem.

See the problem dossier README for the full statement and proof. The result gives a concrete sufficient condition under which at least (2^k) of the (2^n) signings are good: after leaving (m=n-2k) vectors unpaired, choose one short relative-sign branch from each pair and require
[
sqrt m+sum_{j=1}^k|v_{a_j}+	au_jv_{b_j}|_2leqsqrt{d-1}.
]
The proof fixes one signing of the unpaired vectors using the second-moment identity and then varies the (k) pair orientations independently. This gives probability at least (2^{-k-m}=2^{-n/2-m/2}).

The useful point is multiplicity, not just existence: every pair contributes one independent binary choice while its short branch is absorbed by a deterministic triangle-inequality budget. For bounded (m), this is the conjectured (2^{-n/2-O_d(1)}) lower bound in this restricted regime.

**Limitation:** a generic projective-sphere matching gives only a uniform bound on each pair cost, not a bounded sum of costs. The lemma therefore does not handle arbitrary full-rank configurations and makes no claim about the full (alpha_d).

**Next mathematical task:** replace the sum-of-norms budget by a cancellation-sensitive estimate for (sum_jsigma_jw_j), or prove that configurations failing such an estimate necessarily have many additional good signings through their long relative-sign branches.
