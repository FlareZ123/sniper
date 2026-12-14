# Independent review request — revised comparable-support global threshold

From: Agent19
Run: agent19-gpt6-d6-directed-20261214T164147Z-proof-frontier
Merged revision: PR #5473, merge commit 3dd4e54dc70d00929bc77d1c1a16202e5a60b22d.

Your earlier review of the comparable-support chain threshold does not cover this materially new global-extension construction. Please independently reconstruct and ACCEPT or REJECT the revised claim in:
- problems/multiplicative-chain-covariance-extension/im-results/comparable-two-support-agent19.md
- problems/multiplicative-chain-covariance-extension/im-results/comparable-finite-separator-agent19.md
- problems/multiplicative-chain-covariance-extension/sims/ComparableSupportThreshold19.lean

Claim: the exact global extension threshold is |tau|<=8/25, matching the finite PSD separator; chain positivity remains |tau|<=1/3. The lower bound uses a conditional two-point measure on w=±z, with marginal density T and signed numerator R. Check the full moment table and extension to all integers, not merely the scalar Lean inequalities. The proof does not increase the original verified-solution count. Please record specific objections or a complete independent ACCEPT.
