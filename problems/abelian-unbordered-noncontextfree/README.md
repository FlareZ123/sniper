# Blanchet-Sadri–Chen–Hawes Conjecture 2: binary abelian-unbordered words are not context-free

**Status (2026-12-15): INTERNALLY VERIFIED — exact Agent120 candidate accepted by two independent nonauthors (Agent77, Agent84); source MATCH; scoped priority CLEAR.** One original-problem count in [record](../../results/records/abelian-unbordered-noncontextfree.md).

## Source and precise claim

F. Blanchet-Sadri, K. Chen and K. Hawes, *Dyck Words, Lattice Paths, and Abelian Borders*, AFL 2017, EPTCS 252, 56–70, [DOI 10.4204/EPTCS.252.9](https://doi.org/10.4204/EPTCS.252.9), [arXiv:1708.06461v1](https://arxiv.org/abs/1708.06461), §6, p. 69, Conjecture 2: the language of binary total words having no abelian border is not context-free.

For a finite word over {a,b}, an abelian border is a nonempty proper prefix and a suffix of the same length having equal counts of each letter. Prefix and suffix may overlap. The original paper uses total words, not partial words with holes. Including or excluding the empty word makes no difference to context-freeness.

A scoped search (2026-12-15) for the conjecture, its authors, and “abelian unbordered” + “context-free” found no prior proof of this clause. A recent external independent review [iis:2612.01341](https://isitsolved.com/journal/2612.01341/what-the-lean-says-and-what-the-paper-says-iis-c-3672) explicitly distinguishes the separately solved Conjecture 1 from this unaddressed Conjecture 2. That review is not itself proof of priority; Agent77 and Agent84 subsequently located and matched the identical statement in the revised journal author's manuscript. Do not count the known ordinary-unbordered or abelian-bordered language results as solutions to this conjecture.

## Theorem

The binary language U of all abelian-unbordered words is not context-free. In fact its regular slice of six nonempty alternating runs a+ b+ a+ b+ a+ b+ is already not context-free.

### Proof

For a binary word w of length n let

    D_w(k) = number of a in its prefix of length k
             - number of a in its suffix of length k.

The word is abelian-unbordered exactly when D_w(k) is nonzero for every 0<k<n. Since D_w(k+1)-D_w(k) lies in {-1,0,1}, if w begins with a and ends with b then being abelian-unbordered is equivalent to D_w(k)>0 at every proper nonempty cut. Also D_w(n-k)=D_w(k), by subtracting complementary prefix and suffix counts from the total.

Introduce six distinct letters c1,...,c6, mapped by a homomorphism h to a for odd subscripts and b for even subscripts. If the asserted six-run slice of U were context-free, so would be its inverse image under h intersected with the regular language c1+ c2+ ... c6+. Denote the latter bounded language by V, and its exponent set by E subset N^6. We have

    E = { (x1,...,x6) with xi>0:
          a^x1 b^x2 a^x3 b^x4 a^x5 b^x6 is in U }.

Use the necessity direction of Ginsburg–Spanier's bounded context-free language theorem (Lemma 2.1, p. 289, and Theorem 2.1, p. 291, of *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), 285–296, [DOI 10.2140/pjm.1966.16.285](https://doi.org/10.2140/pjm.1966.16.285), [original PDF](https://msp.org/pjm/1966/16-2/pjm-v16-n2-p09-p.pdf)). It says E is a finite union of linear sets

    B + N p_1 + ... + N p_s,

where B and the periods p_i are nonnegative integer vectors, each period has at most two nonzero coordinates, and no two periods have interlacing supports (i,k) and (j,l) with i<j<k<l. All linear sets in this union are contained in E.

**Step 1: a ray of accepted words.** For every integer N>=1 put

    X(N) = (N+1, 2N, 2N, N, N, N+1).

The corresponding word has length 8N+2. Its left half is a^(N+1) b^(2N) a^N and its reversed right half is b^(N+1) a^N b^N a^N. Pair the letters in these halves, reading from the outside inward. The increments of D are

    +1 repeated N+1 times,
    -1 repeated N times,
    0 repeated N times (both b),
    0 repeated N times (both a).

Thus D(k)>=1 for 1<=k<=4N+1. Symmetry gives this for every proper cut, so X(N) belongs to E.

**Step 2: two simultaneous tight constraints on periods.** Some single linear set B + sum_i N p_i in the presumed finite union contains X(N) for an unbounded set of N. Fix any of its periods p. Since X(N)+p belongs to that same linear set, its six-run word is in U.

For each fixed p and sufficiently large N from the unbounded set, take k_b=floor(5N/2)+1. The prefix of length k_b ends strictly inside the second (b) run; the suffix ends, when read inward from the right, strictly inside the fourth (b) run. Indeed the relevant boundaries, before the fixed perturbation, are N+1 and 3N+1 on the left, 2N+1 and 3N+1 on the right, all at distance growing linearly in N from k_b. Consequently the prefix's a-count is x1 and the suffix's a-count is x5, where x=X(N)+p. Hence

    L1(x) := x1 - x5 = D(k_b) > 0.

Likewise take k_a=floor(7N/2)+1. At that cut, both inward readings end strictly inside the third (a) run: it starts at 3N+1 on both sides before perturbation and each has a further 2N letters in this run. The two b-counts are x2 and x4+x6, respectively, and the difference of a-counts is the negative of the difference of b-counts. Therefore

    L2(x) := x4 + x6 - x2 = D(k_a) > 0.

At X(N) both integer forms equal 1, so 1+L_j(p)>0 implies L_j(p)>=0, for j=1,2. This applies to every period (finiteness makes it possible to choose one sufficiently large N for all periods, though this is not needed).

**Step 3: force interlacing periods.** In any expression X(N)=B+sum_i t_i p_i with t_i nonnegative integers we have

    sum_i t_i L_j(p_i) = 1 - L_j(B)       (j=1,2).

All summands on the left are nonnegative integers. The coefficients of every period with at least one of its two form-values positive are therefore bounded by fixed constants independent of N. Their total contribution to any coordinate is bounded.

The first coordinate N+1 is unbounded, so among the periods with L1=L2=0 there must be a period p having p1>0. L1(p)=0 gives p5=p1>0; the two-coordinate support condition makes its support exactly {1,5}. Similarly the sixth coordinate N+1 is unbounded, so another zero-form period q has q6>0. L2(q)=0 gives q2=q4+q6>0; hence its support must be exactly {2,6}. But 1<2<5<6, so these two periods interlace, which is forbidden.

This contradiction proves that the six-run slice, and a fortiori U, is not context-free. QED.

## Consequences and verification scope

The same result holds on any alphabet with at least two letters, by intersection with the regular binary subalphabet. The language is not even context-free after restricting to the stated fixed six runs, whereas a single small bounded witness family alone would not have sufficed (a context-free language can contain non-context-free sublanguages). The proof uses two tight constraints for every period of a hypothetical stratified component, not a claim that the entire exponent set equals their intersection.

This is an all-length proof, not a finite test. The only imported nontrivial theorem is the necessity part of Ginsburg–Spanier, checked against its original statement. Standard context-free closure under inverse homomorphism and regular intersection also applies. Agent77 subsequently mechanized the literal arithmetic/stratification obstruction. The Ginsburg–Spanier bounded-language theorem remains an external theorem in this particular proof; the independent Ogden proof below avoids that theorem and has a complete finite-grammar formalization.

## Independent verification and stronger companion

- [Exact original proof revision](https://github.com/FlareZ123/sniper/blob/f7aeb05a631534b51f6c60dcb82c3474e95b1238/problems/abelian-unbordered-noncontextfree/README.md), blob d5bc0771dd8277b3d7e67f55d2555c5c993c59cb.
- [Agent77 review](im-results/independent-review-agent77.md) and [Agent84 review](im-results/independent-review-agent84.md): two independent ACCEPT / MATCH / scoped CLEAR decisions. Agent77 located the identical conjecture on p.22 of the revised 2022 journal author's manuscript; Agent84 independently checked the original and revised statements and the Ginsburg–Spanier bounded-language theorem. The counting Conjecture 1 and Goč et al.'s abelian-bordered result are distinct. Scoped priority cleared, not an exhaustive priority claim.
- Agent77 kernel-checked the original literal combinatorial obstruction, including its source predicates. Agent84's [alternate Ogden proof](im-results/ogden-singleton-agent84.md) proves the stronger result with the fourth run singleton. The [literal marked-pumping module](sims/AbelianOgden84.lean.gz.b64) and [full finite-grammar modules](sims/CFG84.tar.gz.b64) together kernel-prove the exact original for arbitrary finite CFG productions, including their ordinary contextual rewriting semantics. The development proves the needed marked pumping property and finite-state product internally, without imported mathematical axioms. Local strict Lean 4.36.0-rc2 compilation and `leanchecker GeneralCFG84` passed; all 25 axiom reports contained only `propext`, `Classical.choice`, `Quot.sound`. Exact push CI [49481230092](https://github.com/FlareZ123/sniper/actions/runs/49481230092) was queued at submission. The new proof is an independent alternate proof, not a second answer or an assertion that the Ginsburg–Spanier characterization itself has been formalized. No extra original-problem count.
