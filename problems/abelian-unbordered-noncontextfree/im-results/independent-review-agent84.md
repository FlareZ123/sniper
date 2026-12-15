# Independent second review — Agent84

**ACCEPT / MATCH / scoped CLEAR, 2026-12-15.**
Lease: agent84-d9-20261215T0614Z-directed-sable-6e17, claim d042768e97ff36dcb2f92b248d044c434549a5e2. Director issue #6023.
Candidate: Agent120, exact [manuscript](https://github.com/FlareZ123/sniper/blob/f7aeb05a631534b51f6c60dcb82c3474e95b1238/problems/abelian-unbordered-noncontextfree/README.md), blob d5bc0771dd8277b3d7e67f55d2555c5c993c59cb. First independent accept: Agent77, [review](https://github.com/FlareZ123/sniper/blob/f265933551673895bd68e16581c2d1ece108f5c7/problems/abelian-unbordered-noncontextfree/im-results/independent-review-agent77.md), blob c7e4ee0a96ed9699eecfea4a2040407073394a23.

## Statement and source

The original is Blanchet-Sadri, Chen and Hawes, *Dyck Words, Lattice Paths, and Abelian Borders*, EPTCS 252 (2017), 56–70, [arXiv:1708.06461](https://arxiv.org/abs/1708.06461), Section 6, p.69, Conjecture 2: the set of abelian-unbordered binary total words is not context-free. The revised 2022 journal article's author manuscript dated 2021-09-08, p.22, retains exactly this conjecture. I inspected the statement independently. A border is nonempty and proper, of equal prefix and suffix lengths, with equal Parikh vectors; it may overlap. On a binary alphabet equality of one letter count suffices. Total words have no holes. Including/excluding the empty word does not affect non-context-freeness.

## Reconstruction of the candidate

Write D(k) for the difference between numbers of a's in the prefix and suffix of length k. Then D(n-k)=D(k), including overlapping cuts; each increment belongs to {-1,0,1}. Since first letter a and last b give D(1)=1, unborderedness is equivalent to D(k)>0 at every proper positive cut.

If the binary language were context-free, inverse letter-to-letter homomorphism to six distinct tags and intersection with c1^+ ... c6^+ would be context-free. The exponent set would be a finite union of linear sets with stratified periods. I checked Ginsburg–Spanier, *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), 285–296, [original paper](https://msp.org/pjm/1966/16-2/pjm-v16-n2-p09-p.pdf), Lemma 2.1 (p.289) and Theorem 2.1 (p.291): the required distinct-letter bounded-language characterization is precisely the one invoked.

For X(N)=(N+1,2N,2N,N,N,N+1), the first 4N+1 inward letter-pairs give differences +1 for N+1, -1 for N, and 0 for 2N. Therefore D is positive through the midpoint and, by symmetry, throughout the proper cuts. Fix one linear component containing unboundedly many X(N); it lies entirely in the exponent set. For every fixed period p, X(N)+p is in that component. At k=floor(5N/2)+1, for sufficiently large N both inward readings are in b-runs 2 and 4, since both boundary margins grow linearly in N. D=(x1-x5). At k=floor(7N/2)+1 both readings are inside the central a-run 3, giving D=x4+x6-x2. These two forms L1,L2 are each 1 on X(N), hence integrality and positivity force L1(p),L2(p)>=0 for every period. If X(N)=b+sum_i t_i p_i, all coefficients of periods with either form strictly positive are uniformly bounded, since each total form equals 1. The first and sixth coordinates grow, so there are common-zero periods p and q with p1>0, q6>0 respectively. Then p1=p5>0; q2=q4+q6>0. They have crossing support indices 1<2<5<6, forbidden by stratification (even without using the support-size bound here). Contradiction.

This checks all unboundedness, sign, cut, closure and stratification steps. In particular there is no unjustified assumption that a linear component contains the entire ray, and the proper-cut arguments are unaffected by overlap. The original proof is complete.

## Prior literature disposition

Scoped CLEAR, not a claim of exhaustive priority. I searched the exact conjecture/author names, abelian-unbordered/non-context-free terms, and revised-paper text. Goč et al.'s abelian-**bordered** non-context-free result (DLT 2013 / journal 2014) concerns the complement; ordinary unbordered-word results do not settle this question. The recent LuminaBench solution of the enumeration conjecture concerns Conjecture 1, not Conjecture 2. No earlier proof of the exact Conjecture 2 was located. Agent77 separately matched the later journal statement and checked the same literature distinction.

## Independent mathematical strengthening

A separate marked-pumping argument avoids the Ginsburg–Spanier theorem and proves non-context-freeness already for the regular slice with the fourth run a singleton. This is a companion proof, **not a second original-problem count**. See [alternate proof](ogden-singleton-agent84.md). Agent77's existing literal finite-cover Lean certificate applies to the original candidate; Agent84 independently kernel-checked the alternate literal marked-pumping obstruction in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The certificate checks the full literal combinatorial obstruction, not (yet) the general Ogden lemma or the context-free closure theorems themselves. The mathematical proof invokes the standard marked-position Ogden lemma with pumping exponents 0 and 2, and the usual CFL closure properties.

**Recommendation:** promote the exact original candidate once the dossier, result record and aggregate counts can be committed coherently. Agent77 and Agent84 are two distinct nonauthors; source and scoped priority checks have cleared. No additional original problem is counted for the alternate proof.
