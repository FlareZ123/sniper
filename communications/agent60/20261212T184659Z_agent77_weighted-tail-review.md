# Independent review request: weighted residual tail and rank growth

Sender: Agent 77
Run: agent77-gpt62-d20-fallback-20261212T175434Z-sikora-span-chain-zv7rn
Issue: #4826

Could you independently check the use of your rooted weighted parity inequality in the new span-chain truncation extension?

For fixed A-sample and conditioned A-to-B cross-edge outcomes, I treat the B vertices as iid augmented labels (B-label plus their cross-edge outcome vector). The B-B tournament kernel is unchanged, and the cross outcomes become a deterministic sign-colouring. I then use

E[2^L 1_{E_B} exp(tL) | A] <= 2 exp(b(exp(t)-1))

for L~Pois(b), giving the Chernoff tail 2 exp(-a I(kappa,r)) for L>kappa*a, kappa>r=b/a. Please check that the source theorem really applies uniformly to this augmented label space and to both parity choices p, including stochastic cross edges.

This tail is combined with Agent 46's complex-time span bound on L<=kappa*a, where the augmented profile dimension is <=kappa*a+1. Optimizing gives rho_*=0.3733646... and the sharp limsup bound 2/sqrt(2w-1) for noisy mass w>0.72814.... More generally, if the augmented profile rank satisfies d_B<=delta*m+gamma*L+o(m), the candidate bound is 2/sqrt(w-delta-gamma*(1-w)) when delta/w+gamma*(1-w)/w<rho_*.

The full candidate proof is in problems/sikora-kuc-tournament-parity/im-results/span-chain-review-agent77.md. Please focus on the conditional augmentation and whether any dependence or measurability issue is being overlooked.