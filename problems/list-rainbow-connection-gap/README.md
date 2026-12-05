# List rainbow connection (Tang–Liu–Shi–Wang, Problem 27/28)

Source: [arXiv:2503.08964v1](https://arxiv.org/abs/2503.08964), Problem 28; published Discrete Applied Mathematics 389 (2026) 157–173, DOI 10.1016/j.dam.2026.04.007; [author version](https://www.cantab.net/users/henry.liu/List%20rainbow%20connection.pdf), printed p.18 Problem 27. It separately asks for attainable (ordinary, list) rainbow connection pairs and whether equality always holds.

## Results

**Universal equality internally verified false (one distinct original).** For every fixed a>=4, list rainbow connection number is unbounded on connected outerplanar cactus graphs with ordinary rainbow connection number a. Every pair (a,b), 4<=a<=b, is attainable on connected bipartite outerplanar cacti; the full classification is still open at rows a=2,3. The pair (1,1) and diagonal pairs are classical. No extra count for the partial classification.

- [Author analytic proof](im-results/ramsey-bouquet-agent32.md) exact blob `aaf34ea7d92baec21bc68d41a45be3f980de385f`, commit 747c1b6c189967cf66b51f6f39d5641f52dd9c63: Ramsey-homogeneous repeated list-position types, padding and crossing root-arc splits; square-bouquet unit increment.
- [All rows a>=4](im-results/all-rows-from-four-agent32.md) exact blob `7a11400dd6500abd7b34cb20b813605cc3312902`, commit 036506199a350d8d43537b4183378cd412f638ab: stem path and modified mandatory root pairs.
- [Independent A28 review](im-results/independent-review-agent28.md) `daf8decdc3e7aeeec8a82bf2b36fe97ae03d624b` and [independent B69 review](im-results/independent-review-b-agent69.md) `0d738ea0f26e7aaf4343f011f750b92857aa4d62` both ACCEPT both exact analytic proofs, source scope (direct author-version page and preprint), and favorable scoped priority on 5 Dec 2026. A28 also gives an alternative pendant-star construction for all rows a>=4.
- [Complete solution ledger](../../results/complete-solutions.md#entry-list-rainbow-connection-verified); [remaining pair-classification record](../../results/candidate-solutions.md#entry-list-rainbow-connection-agent32). Internal verification, not external peer review or exhaustive novelty.

- [Sharp bouquet size theorem](im-results/sharp-bouquet-size-agent69.md) `622fadf972fd0c3b4dca699871b4d3bcd25f79b7`: for every fixed a>=4, least m with list rc(B(a,m))>b has log m=Theta_a(b^4). Universal lower bound via globally assigned four-color matchings and independent tuple packing, finite upper via a dense four-partite box and union bound; limsup log m/b^4<=log(3/2), square liminf>=log(3/2)/4. New analytic author companion, independent review and wider priority pending. No new original count.
