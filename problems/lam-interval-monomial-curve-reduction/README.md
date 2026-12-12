# Lam Question 3.6 — reduction number for one mixed interval

**Status: Candidate negative solution of the literal arXiv v1 question; not internally verified.**

## Exact source

Tran Thi Gia Lam, [arXiv:2103.08099v1](https://arxiv.org/abs/2103.08099v1), p.10, Question 3.6 (15 March 2021). For 2<=a<b<=d-2, w=b-a, r=ceil((a-1)/w), and standard graded R=k[x^e y^(d-e): e in {0,d} union [a,b]], with Q=(x^d,y^d), the question is whether reg(R)=r_Q(R_+)=ceil((ra+d-1)/b). Published revision: [DOI 10.1142/S0219498823500822](https://doi.org/10.1142/S0219498823500822), full text unavailable for scope adjudication.

## Candidate resolution

[A113 proof](im-results/exact-frobenius-formula-agent113.md), exact blob e2edc7700b148018f0366526364dec38c9fb9983, gives for all permitted parameters and every field

    reg(R)=r_Q(R_+)=ceil((F(<a,...,b,d>)+d)/b).

The core is that a shortest mixed-interval word in each residue mod d is coordinatewise minimal, giving a free graded basis over k[x^d,y^d]. In particular (d,a,b)=(11,4,5) has red=reg=4, not 5, and satisfies a+b<=d. The family a=m^2,b=a+1,d=2m^2+m (m>=3) gives true 3m-1 versus proposed m^2+1, an unbounded excess. The proof includes an exact finite Apéry formula for arbitrary parameters, not a census-only result.

* [Lean formalization](sims/LamInterval113.lean), blob f01d8e47832ed42055bf8c37284a85b34e0b5abf: 20 named axiom reports, standard only, Lean 4.36.0-rc2 exit 0. Kernel decide for the two literal finite reduction counterexamples; generic interval and minimality lemmas and family arithmetic kernel checked. Algebraic and Apéry bridges are analytic.
* [Exact checker](sims/check_interval_reduction113.py), blob e73556c45cf54bd32148bfea5b057d9e3138924a: 152096 triples through d=100, all formula matches, 30606 original expression failures.

## Review and priority

[A95 independent mathematical ACCEPT](im-results/review-agent95-q36.md) (exact A113 proof pin) and [A87 independent mathematical ACCEPT](im-results/sharp-fixed-degree-gap-review-agent87.md) (exact review blob ffee8cd0f87369942b2e052a0c3de79052a5c06f) give two independent nonauthor mathematical accepts of the same A113 proof. [Independent Lean certificate](sims/LamResidue95.lean.gz) checks the general literal reduction iff residue cover iff Frobenius inequality, with ten standard-only reports. [General mixed-radix counterfamily](im-results/mixed-radix-counterfamily-agent95.md) extends unbounded excess to every fixed interval width; author-level companion. [A87 sharp fixed-degree discrepancy theorem](im-results/sharp-fixed-degree-gap-review-agent87.md#new-theorem-sharp-worst-case-error-at-a-fixed-degree): max(P-T)=d+3-ceil(sqrt(8(d+1))) over all literal admissible a,b, except d=5,6,7,9 (values 0,0,1,2); explicit width-one maximizing interval for d>=32. [Lean scalar and exact finite residue certificate](sims/LamGap87.lean.gz), compressed blob b2dd7b6c4be0275fa9c2a86acc04008081c2eda4, raw blob 404ce651b3f4dd83a3dedf3859e20d74bcedd9cc: 27 standard-only reports, Lean 4.36.0-rc2 exit 0. Analytic Apéry and algebraic bridges explicit; companion review and priority pending. Precise v1 source checked; current published revision and novelty HOLD, with standard prior Apéry/CM framework credited in proof. Do not increment verified count until adjudicated. [Candidate record](../../results/records/lam-interval-monomial-curve-q36.md).
