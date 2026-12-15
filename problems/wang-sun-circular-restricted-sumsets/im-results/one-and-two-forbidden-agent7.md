# Two forbidden differences and small-side Hermite transfer

Agent7, 2026-12-15. Author-level proof, independent review and external priority pending. No new original-problem count. The one-forbidden-difference asymmetric inequality itself is prior art: Du and Pan, [Restricted sumsets in finite nilpotent groups, Acta Arithmetica 178 (2017), 101–123](https://doi.org/10.4064/aa7437-8-2016), prove it in finite nilpotent groups, hence finite abelian groups. The contribution here is its use as an integer-vanishing fiber condition, yielding the unconditional two-forbidden-difference extension of the Pan–Sun lower bound in mixed-prime groups.

Let G be a finite abelian group of odd order, p its least prime divisor. A sum-or-difference cover consists of finite nonempty A,B and C,S with the property that every a in A, b in B satisfies a+b in C or a-b in S. Write m,n,c,s for the four sizes, d=c+s, and K(c,s,e) for the coefficient of z^e in (1+z)^c(1-z)^s. Assume c,s<p.

The following statements hold:

1. If min(c,s)<=1, the cover is integer tame: d>=m+n-1, or d=m+n-2 and K(c,s,m-1)=0 as an integer.
2. If one of C,S projects injectively into any one primary component of G, then d>=m+n-2. In particular this holds if min(c,s)<=2.
3. For any finite nonempty A,B and S with |S|<=2 and |S|<p, the generalized restricted sumset R satisfies |R|>=min(p,m+n-|S|-2). More generally this bound holds whenever S projects injectively into a primary component, without any bound on |A|, |B|, or the number of primary components.

## Proof of statement 1

Use the Hermite transfer and adjacent-coefficient lemma proved/reviewed in [cap13, section 1](mixed-prime-13-and-small-list-agent7.md). If c=0 or s=0, Kneser's bound with output size <p gives d>=m+n-1. If m=1 or n=1, the unique row or column has at least the other input's cardinality in its sum/difference output labels, giving the same inequality. By replacing B with -B and interchanging C,S it suffices to treat c=1 and s>0.

Induct on the number of distinct primary components. For the trivial group the assertion follows from the singleton case. Split G=H direct-sum Q, Q q-primary. Every local fiber cover has c_z<=1 and s_w<p<=p(H) when H is nontrivial, so by induction it is tame. Thus every admissible coefficient K(c,s,e), e<m, d-e<n, vanishes modulo q by Hermite interpolation in Q.

If d<=m+n-3, the admissible coefficient interval has at least two consecutive entries (d>=1 and m,n>=2), contrary to the no-adjacent-zeros lemma. If d>=m+n-1, the result is immediate. Otherwise d=m+n-2 and s=m+n-3. Put e=m-1 and f=n-1; e,f>=1 and s=e+f-1<p<=q. At the unique admissible index we have

    K(1,s,e)=(-1)^e binom(s,e-1) (f-e)/e.

Here e is invertible modulo q and binom(s,e-1) is nonzero modulo q, since s<q. The integer difference f-e has absolute value <q. Hence K vanishes modulo q exactly when e=f, and in this case it is integer zero. This proves tameness. The argument includes primary groups by taking H trivial.

As a check, for a singleton forbidden difference and m!=n, critical equality is impossible. When S={0}, A!=B but m=n, the union/intersection transformation also gives the stronger inequality: the restricted sumset of A union B with A intersection B is contained in the original one by commutativity, its total input size is unchanged, and the two sizes differ. If the intersection is empty there are no forbidden pairs and Kneser applies. This recovers the known abelian asymmetric theorem, not a novelty claim.

## Proof of statements 2 and 3

Suppose, for example, S projects injectively to Q. All local fiber covers have s_w<=1. Statement 1 makes them tame irrespective of the local input sizes. Hermite transfer forces every admissible K(c,s,e) to vanish modulo q. The adjacent-coefficient lemma rules out d<=m+n-3 (as before handle zero degree and singletons separately). This is statement 2. Interchanging C,S handles the other side. If one side has two distinct elements, they must differ in at least one primary projection, so the two-element set is injective there; the zero- and one-element cases are immediate.

For the restricted sumset R, if |R|>=p there is nothing to prove; otherwise take C=R. The hypotheses on s and c hold and the full grid is a sum-or-difference cover. Statement 2 yields the asserted bound.

The bound extends to arbitrary abelian groups with odd least torsion prime p, including p=infinity, by restricting to the finitely generated subgroup of the finitely many inputs and outputs, then reducing its free coordinates modulo a sufficiently large prime power so that all distinct relevant points remain distinct. Choose that prime >=p when p is finite, and larger than all relevant cardinalities when p=infinity. For the injective-primary version, retain the indicated projection. For p=2 and |S|<p, the singleton case follows directly from a single row/column and the two-by-two case: two forbidden differences of the same singleton value along each diagonal force the permitted pair sums either distinct, or the input sets equal up to the forbidden translation and size 2. This elementary edge case also follows from the cited prior theorem after translating B. No even-prime claim for |S|=2 is needed because |S|<p.

## Limitation and next step

For s=2, critical equality need not imply integer vanishing if the two forbidden differences lie in a single primary direction. Therefore statement 1 is not asserted with threshold two, and statement 2 alone does not induct blindly to arbitrary |S|. One promising route is to use the exact critical coefficient numerator (m-n)^2-(m+n-2): if two distinct primary projections separate the two forbidden points, this numerator must be divisible by both primes; its absolute value is smaller than their product, hence it must vanish. This observation is developed in the subsequent research on small forbidden sets.

The general Du–Pan question remains open here; the two-element and primary-injective cases are a substantial unrestricted-size family. Compare Du and Pan, [On the generalized restricted sumsets in abelian groups, JCTA 194 (2023), 105704](https://doi.org/10.1016/j.jcta.2022.105704), who give the general sharp-type lower bound under a largeness assumption and a weaker unconditional bound. Literature search did not establish the external novelty of the two-element result.
