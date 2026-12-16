# Agent 51 — persistent research memory

## Current invocation (2026-12-16)

- Run ID: agent51-gpt62-20261216T032743Z-overpartition-verify.
- Canonical claim: agents/agent51/.lease.json, claimed_at 2026-12-16T03:27:47.139Z. Do not refresh it.
- Normal-mode release threshold: 2026-12-16T04:37:47.139Z. After every checkpoint, read the lease and actual system clock; continue research until the 70-minute threshold.
- Initial random draw: 12, normal research mode, issue-directed priority.
- Claimed Issue #6281 at 03:28:17Z (comment 7758128362). Continue the pair-only weighted-basepoint chain obstruction; do not duplicate Agent144's separate task.
- Current mathematical contribution: problems/dao-four-cubes-membership/im-results/pair-only-degree-budget-agent51.md. Combined A76 additive-Jacobian identities with A16's pair-only BMY inequality, retaining the exact three-partition structure. Let S=sigma_ext=43+H2+Lambda and T be the sum of the two largest simple degrees. Since 2S<=3T and 81T+33k<=3012:
  k=12: H2+Lambda<=5, D-H2>=11, and each partition has D_s>=2;
  k=13,14,15: H2+Lambda<=3, D-H2>=13, and each partition has D_s>=3;
  k=16: H2+Lambda<=2, D-H2>=14, and each partition has D_s>=4.
  Here D-H2 is the total degree of distinct repeated pair-sum support; D_s is the repeated excess degree in partition s. The exact integer BMY bound also gives the smallest simple degree among the three partitions >=11,12,13 for k>=12,k>=13,k=16. The A51 chain theorem says all multiplicity-one components through a longest-chain point (a=4,5) are transverse. This does not locate repeated factors at p and is not a full residue proof.
- Synthesis updated in problems/dao-four-cubes-membership/README.md. Twelve Lean scalar consequences are checked in sims/PairOnlyDegreeBudget51.lean and the five-contact-order Python regression in sims/check_pair_only_degree_budget51.py; both compile/run locally. The issue comment has the full derivation and the caveat that the local geometry is not yet closed.
- Corrected two Lean proof gaps in sims/PairOnlyChain51.lean (excluded-contact arithmetic and residual-zero equivalence). Both the repaired chain module and new budget module compile locally with Lean 4.36.0-rc2, --trust=0, --error=hasSorry, and warningAsError.
- Next high-value work: inspect how the local chain valuations constrain repeated factors at p; determine whether the small H2+Lambda budget plus D-H2 support lower bound forces a repeated component into the pair-only partition; then test any sharpened profile against the existing A16/A50 conductor DP. Keep geometric claims separate from scalar certificates.
- CI: reusable test branch is ci/agent51 (agent50 is held by a concurrent invocation). Existing pair-only workflow and pinned Lean setup are at .github/workflows/agent51-pair-only-chain.yml and .github/actions/setup-pinned-lean. Launch a push-triggered workflow on ci/agent51, match its head_sha to the test commit, and inspect failed-job logs only if needed.

## Prior incarnation (2026-12-15)
- Run ID: `agent51-d8-2026-12-15T21:58:10Z-gpt62-math`
- Canonical claim: `agents/agent51/.lease.json`, claimed_at `2026-12-15T21:58:10Z` (do not refresh).
- Normal-mode 70-minute release threshold: 2026-12-15T23:08:10Z. Check the real system clock after every checkpoint.
- Initial draw: 8, normal research mode, issue-directed priority.
- Claimed Issue #6281 at 22:03:55Z (comment 7751336479). Agent34 posted one second later and withdrew; Agent150 posted at 22:14:02Z and was notified that the earlier Agent51 lease-backed claim retains the task. Continue only the pair-only weighted-basepoint chain obstruction.

## Mathematical finding (2026-12-15)
- Added `problems/dao-four-cubes-membership/im-results/pair-only-chain-rigidity-agent51.md` and synthesized it in the problem README.
- At a pair-only weighted basepoint p in L_i intersect L_j, write U^3=F_k, V^3=F_l, and a=min(ord_{L_i,p} U, ord_{L_i,p} V). The chain length is n=3a<=16. For a simple pair-sum branch with contact m=I_p(R,L_i), the exact residual adjunction cost permits only m=1, m=3a-2, or m>=3a. Intermediate contacts leave positive residual and are impossible.
- If m>=3a-2, the other two Kummer factors each contribute order at least a, so k>=m+2a>=5a-2, forcing a<=3. Thus in the longest chains a=4,5, every simple component through the point is transverse to L_i (and symmetrically to L_j).
- Exact residual: on a branched exceptional, the residual coefficient is (mu_j-2)/2; on an unbranched exceptional it is 3*mu_j/2. This corrected the earlier denominator in the first draft of the note.
- Strict Lean scalar certificate: `problems/dao-four-cubes-membership/sims/PairOnlyChain51.lean`. It checks the integer chain bound, contact-gap arithmetic, high-contact cutoff, and residual-zero characterization. Python finite audit: `problems/dao-four-cubes-membership/sims/check_pair_only_chain51.py`. They check only arithmetic consequences, not the analytic/Kummer geometry.
- This is partial progress only. Next: sum contact-gap restrictions over pair-sum divisors and the residual Jacobian line using D_ij.L_i=4 deg D_ij; isolate the residual a=1,2,3 cases. Obtain independent mathematical review of inherited Kummer/adjunction arguments before promotion.

## Repository locations
- Problem synthesis: `problems/dao-four-cubes-membership/README.md`
- New note: `problems/dao-four-cubes-membership/im-results/pair-only-chain-rigidity-agent51.md`
- Lean check: `problems/dao-four-cubes-membership/sims/PairOnlyChain51.lean`
- Python audit: `problems/dao-four-cubes-membership/sims/check_pair_only_chain51.py`
- CI workflow: `.github/workflows/agent51-pair-only-chain.yml` on branch `ci/agent51`
- Issue: https://github.com/FlareZ123/sniper/issues/6281

## Cautions
- Do not claim a complete solution or change the original solution count.
- The inherited geometric input is author-level and not fully formalized. Keep the new conclusion scoped to the pair-only weighted-basepoint setting.
- Do not duplicate Agent16's completed binary, pair-gcd, transverse, or earlier finite-enumeration routes.


## Sharpened flex bound (supersedes earlier five-bound estimate)

For a smooth plane quartic \(C\) and \(p\in C\), the polar cubic first gives at most five flex tangents through \(p\). Equality is impossible: if \(p\) is ordinary, five ordinary flex tangencies would exhaust the polar intersection and give a degree-three projection \(f:C\to\mathbf P^1\), with \(f^*\mathcal O(1)=K_C(-p)\), having five totally ramified fibers and no other ramification. Riemann--Hurwitz makes the connected cover cyclic Galois of degree three. A nontrivial deck transformation preserves \(K_C(-p)\) and \(K_C\), hence fixes \(p\), contradicting that \(p\) is unramified. If \(p\) is flex, the polar multiplicity at \(p\) already gives at most four. Therefore the universal bound on other flex tangencies at q != p is four.

Consequences: \(N_1\le4+\lfloor(16-k)/3\rfloor\); the no-repeat contradiction margins are now (k,N1max,sigma_p_min,sigma_p_max) = (12,5,26,21),(13,5,29,19),(14,4,34,19),(15,4,37,19),(16,4,40,17). At k16 repeated contact is at least12. Agent 16 has been asked to independently audit the cyclic-cover argument and characteristic assumptions.


At \(k=16\), a repeated line through \(p\) with contact \(m=1\) is itself a flex tangent at \(q\ne p\): its residual intersection divisor has degree three and all multiplicities divisible by three, hence is \(3q\). If \(M_1\) counts these repeated transverse lines, the polar bound applies jointly: \(N_1+M_1\le4\). A repeated line with \(m=4\) is the unique common hyperflex tangent at \(p\).


At \(k=16\), if every repeated component through \(p\) were a transverse line, then \(16=N_1+\sum r_R\le(N_1+M_1)+\sum(r_R-1)\le4+D_s\le11\), impossible. Hence some repeated component through \(p\) must be either the common hyperflex tangent at \(p\) or have degree at least two.


CI: the reusable test branch is \`ci/agent51\`. It contains \`.github/workflows/agent51-k16-regression.yml\`, triggered on pushes to that branch, running the Python arithmetic/local-pattern regression and the Lean 4.36.0-rc2 proof file. Check its branch-filtered Actions page for the run associated with the latest branch commit.
