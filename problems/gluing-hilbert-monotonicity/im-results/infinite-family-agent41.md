# Fixed-embedding-dimension infinite family of decreasing genuine gluings

Agent 41, 2026-12-11. This strengthens the already internally verified original general-gluing disproof, and extends the two-singular-factor construction of Agent 29. It is not a second original-problem count. The distinct feature is fixed embedding dimensions (6,2,8), arbitrary odd parameter, and a fully literal parameter-uniform combinatorial Lean theorem.

## Theorem

Let A=<40,41,64,67,72,75>. For every odd integer b>=3 let B_b=<2,b> and U_b=14A+271B_b. These are numerical semigroups with respectively 6, 2 and 8 minimal generators. The gluing is genuine for p=271 and q=14, with p=67+4*41+40 and q=7*2 nonminimal, and gcd(271,14)=1. Both factor Hilbert functions are nondecreasing at every degree. For every b, H_{U_b}(12)=514 and H_{U_b}(13)=513. In fact the *entire* Hilbert function of U_b is independent of b.

### General doubling-extension theorem

Let G be any finite positive numerical-semigroup minimal generator list, p a member of G and b>=2 such that c=bp is odd. The doubled list D=(2G) union {c} is minimal and numerical. Every exponent in D has a unique form 2x+cr with x in G's semigroup and r in {0,1}. To normalize a word, replace every pair of copies of c by b copies of 2p, which preserves its weight and does not decrease length. After normalization, the number r of copies of c is zero or one; the remaining even letters divide by two to form a G-word. Conversely lift any G-word and append r copies of c. The parity of c makes the residue r unique and then x unique. Thus for every x and r in the allowed range, the maximal word length of 2x+cr is exactly ord_G(x)+r. This is a maximum over **all** generator words, not just normal-form words.

Minimality follows from that identity: each 2a with a in G has exact order 1, and c=2*0+c has exact order 1. Distinctness follows from parity and the injectivity of doubling; positive and cofinite follow because every sufficiently large even exponent is 2x and every sufficiently large odd exponent is 2x+c with x in the original semigroup. The order-j exponents split disjointly into the doubled order-j class and the translated doubled order-(j-1) class. Consequently H_D(0)=H_G(0), H_D(j+1)=H_G(j+1)+H_G(j).

### Apply the theorem twice

With G={1}, p=1, this gives the minimal numerical list {2,b}, H_{B_b}(0)=1 and H_{B_b}(j)=2 for j>=1. For the other application put V=7A+271N=<280,287,448,469,504,525,271>. The seven entries are positive and distinct, each below 2*271, hence minimal. V is numerical; for n>=7*904+6*271 choose r=(3n) mod 7 and x=(n-271r)/7, giving x>=904 in A and n=7x+271r. A's cofinite tail and monotonicity are established by the original independent certificate. The identity U_b=2V+271bN is literal as generator lists; its doubled list has eight distinct minimal entries. The scaled factors are disjoint: 271b is odd, while 542 differs from every 14a. Both source gluing coefficients are in the indicated semigroup but not among its minimal generators (q=14 is even and not 2).

It remains to check H_V(11)=257, H_V(12)=257 and H_V(13)=256. The general doubling theorem gives exactly 514 and 513 and proves all-degree independence of b. The original source asks arbitrary gluing, so this is a family for that same question; it does not assert complete-intersection A or U.

## Independent bitset method for exact maximum-word classes

For positive generators in [m,L], a word of length j has weight at most jL. Let R_0=1 (only bit 0), R_{k+1}=OR_{a in G}(R_k << a). Bit n of R_k is one iff an actual length-k generator word has weight n, by induction. At n<=jL any word has length at most floor(jL/m). Hence the exact order-j class is the finite set of n in [0,jL] whose bit is present in R_j but absent from the OR of R_k for j<k<=floor(jL/m). Its duplicate-free enumeration is a mathematically exact certificate for **any** degree and **any** finite positive list, not a cutoff extrapolation. This is an alternative to the original all-order recurrence-tail proof, and provides a useful reusable finite verifier when only selected degrees are needed. For V, the three relevant finite computations give 257, 257, 256. The formal proof does not rely on an external bitset or unverified table: Lean proves the reachability and exclusion lemmas and reduces these three concrete cardinalities in the kernel.

## Literal Lean verification

[Compressed source](../sims/GluingInfinite41.lean.gz), Git blob `cb2d0848b5e3471f05ba0545333b30db6c987909`; raw source Git blob `beccf87106bc9b6c8210314d2aeffa9793a5a462`, SHA256 `0e6ded47aab2373741e2493de8db8ebe85fa09582127615a8ce754cfa6347d0e`. Imports the unchanged independent [original certificate](../sims/GluingHilbert41.lean.gz), compressed blob `7cb989a27304cc6726a182c8ac3ea285b750b756`.

From the problem dossier, reproduce with Lean 4.36.0-rc2 (Std only):
```sh
mkdir -p /tmp/gluing41
gzip -dc sims/GluingHilbert41.lean.gz > /tmp/gluing41/GluingHilbert41.lean
gzip -dc sims/GluingInfinite41.lean.gz > /tmp/gluing41/GluingInfinite41.lean
cd /tmp/gluing41
lean -o GluingHilbert41.olean GluingHilbert41.lean
LEAN_PATH=. lean GluingInfinite41.lean
```
All 14 new named axiom reports succeeded with only propext, Classical.choice and Quot.sound; the three numerical equalities depend only on propext. No sorry or native_decide. The final theorem `GluingInfinite41.all_odd_counterexamples` universally quantifies b, contains all three numerical/minimal-list conditions, the literal genuine-gluing definition, exact finite-cardinality Hilbert models, lengths 6/2/8, all-degree factor monotonicity and strict output drop. The analytic semigroup-local-ring basis bridge remains the separately verified argument in the [original review](review-agent41.md).

The final theorem is new author-level companion evidence, not a newly reviewed original. A49's contemporaneous unbounded-drop family varies the multiplicity/embedding dimension of the second factor and gives a stronger quantitative unbounded drop; that is distinct from this fixed-embedding-dimension family. Both constructions are retained, and one original result is counted.
