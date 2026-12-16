# WNT 024:15: reachability under positional digit-block arithmetic

**Director, 2026-12-06.** Complete candidate for Question 1; general finite-state theorem for Question 2 with an explicit remaining case. Not yet independently reviewed; no verified-count increment.

Source: [Western Number Theory 2024 problems, 024:15, printed p. 5](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), Ganahl via Evan O'Dorney. The source's numerical examples determine the positional convention: tripling the middle 66 in 49662 gives 50982; dividing 21 in 8218 gives 8078. Thus the place value of the prefix stays fixed even if multiplication carries into it; division is allowed only when integral, with the original lower place retained. This is not variable-width string substitution. A scoped search for the problem number, attribution, and digit-block wording on 2026-12-06 found the problem list but no earlier solution. Priority remains subject to independent review.

## 1. Exact decimal classification (Question 1)

For a positive integer n, let z(n) be its number of trailing decimal zeros, and write n*=n/10^z(n). Form the following six sets of residues modulo 40:

| Class | Residues of n* |
|---|---|
| I | 1,3,9,27 |
| II | 2,6,14,18,22,26,34,38 |
| III | 4,8,12,16,24,28,32,36 |
| IV | 5,15,25,35 |
| V | 7,21,23,29 |
| VI | 11,13,17,19,31,33,37,39 |

**Theorem.** A positive integer a can be transformed into a positive integer b by the stated moves if and only if z(a)=z(b) and a*, b* belong to the same listed class. In particular every reachable pair is mutually reachable, even though a single overflowing move need not be literally reversible.

### Positional formula and trailing zeros

In base B with multiplier M, write n=A B^(t+l)+X B^t+C, where t>=0, l>=1, 0<=X<B^l and 0<=C<B^t. Select the l digits beginning t places from the right, with no nonexistent leading digits. The multiplication gives n'=n+(M-1)XB^t. Division, when X=MY, gives n'=n-(M-1)YB^t. Selecting the whole integer (t=0, A=0) gives mutually inverse whole multiplication and integral division.

If gcd(B,M)=1, each move preserves the number z of trailing base-B zeros: at the first nonzero place, either the move does not touch that digit or it multiplies/divides it modulo B by the unit M. More explicitly, if t<z, a block wholly below z is zero and unchanged; a block crossing z has X=B^(z-t)X' and divisibility by M is equivalent to M dividing X'. Stripping z zeros then gives exactly the corresponding shorter block on n/B^z. Blocks with t>=z simply shift down z places. Conversely every move on the stripped integer lifts by shifting t up by z. It therefore suffices to classify nonmultiples of 10.

### Necessary conditions

For decimal M=3, a move with t>=2 changes n by a multiple of 200, hence preserves n mod 40. For t=1 it changes n by plus or minus 20Y, where Y=X in multiplication and X/3 in division. The parity of Y is the parity of the original tens digit. Thus a change by 20 mod 40 is possible only when the tens digit is odd.

For t=0 and l>=2, multiplication satisfies n'=3n mod 40 (the correction 2A10^l is divisible by 40); division satisfies 3n'=n mod 40 by the same calculation. For l=1 the formulas are n'=3n-20A and 3n'=n+20A respectively, with A the integer prefix. Here 20A vanishes modulo 40 unless the tens digit is odd.

Classes II, III and IV are exactly gcd(n,20)=2,4,5 respectively among nonmultiples of 10. This gcd is invariant: higher-place changes are multiples of 20, and at t=0 the new residue is 3n or its inverse multiple modulo 20. The remaining classes I, V and VI are closed under multiplication by 3 and its inverse modulo 40. The tens digit is even in I and V, so the possible extra correction by 20 vanishes. In VI, addition of 20 preserves VI. These facts cover all moves, including overflow and division, and prove necessity.

### Translation lemma

In any base B, suppose multiplication of a single units digit by M cycles through a nonzero digit orbit O: d -> Md mod B. Define D=(M-1) sum_{d in O} d. Applying exactly one cycle of units multiplications to any integer ending in a digit of O increases it by D, returning its units digit to its initial value. Hence B divides D, and all positive multiples of D can be added by legal moves.

Suppose two positive integers n,m have units digits in this same orbit and n=m mod D. The residues M^i mod D eventually cycle, even if M is not coprime to D. Choose i in the eventual cycle and j arbitrarily large with M^j=M^i mod D and M^jm>=M^in. Whole multiplication gives n -> M^in; units cycles then add exactly M^jm-M^in, a nonnegative multiple of D; j whole divisions give m. The orbit hypothesis holds throughout the units cycles. Exchanging n,m proves mutual reachability. This lemma is constructive and has no finite search cutoff.

### Sufficiency

For base 10, M=3, the nonzero units cycles are {1,3,9,7}, {2,6,8,4}, and {5}, with translation D=40,40,10 respectively. The lemma gives mutual reachability of all positive integers sharing a residue modulo the respective D. Whole multiplication and exact division by 3 identify the residues in each orbit of multiplication by 3 modulo 40. Classes I and V are each one such orbit. In II the two orbits are connected by the legal mutually inverse tens-digit moves 14 <-> 34. In III they are connected by 12 <-> 32; in VI by 11 <-> 31. IV is already a single class modulo its period 10. Thus all listed classes are connected in both directions, proving sufficiency. Together with trailing-zero lifting this settles Question 1 for every positive a,b. The source's stated example of the component of 1 is recovered, with least positive period 40 (its four residues in a period, and no proper divisor of 40 is a period).

## 2. Arbitrary base and multiplier: exact finite periodic quotient

**Theorem.** Let B,M>=2. Write B=B_s B_0 where B_s contains exactly the prime-power factors of B whose primes divide M, so gcd(B_0,M)=1. If B_0>1, the set of positive n from which 1 is reachable, and likewise the set reachable from 1, is periodic with an explicitly computable period D. Both sets can be computed exactly, including their least periods. When gcd(B,M)=1 this also classifies all ordered pairs, after stripping equal numbers of trailing zeros.

Proof. The orbit H of 1 under multiplication by M modulo B_0 is invariant as a set: a higher-place move preserves the residue, while a units-block move multiplies or divides the residue by M. Thus any path to or from 1 stays in the domain n mod B_0 in H. Choose K with B_s dividing M^K. For all n in the domain, M^K n has a nonzero units digit in a common orbit O modulo B, specified by its residue 0 modulo B_s and membership in H modulo B_0 (CRT); the orbit is a cycle because M is a unit modulo B_0. Define D as in the translation lemma. It is positive and divisible by B. Any two positive n,m in this domain with n=m mod D can first be multiplied by M^K; the products have equal residues modulo D and digits in O, so they are mutually reachable by the lemma. Whole divisions lift this to n,m. Consequently their residue classes are exact strongly connected subsets. A finite quotient of the directed move graph on residues modulo D is exact: any edge can be realized from any representative of its source by first moving inside that residue class to a witness integer; concatenate such paths. A directed path from/to residue 1 gives exactly the corresponding reachability relation. The domain is itself a union of residue classes modulo D because B_0 divides D.

For completeness there is an explicit terminating way to generate every edge of this finite quotient, with no unproved search bound. For powers B^k store the pair (B^k mod D, min(B^k,MD)). Update by multiplication by B in the first component and capped multiplication in the second. There are finitely many states, so iterate until a repeat. Take all t states starting at t=0, and separately all l states starting at l=1. For each pair let u=B^t mod D, v=B^l mod D. Allow A residues 0,...,D-1 (take a sufficiently large positive representative so the chosen block exists) and C residues 0,...,min(B^t,D)-1. For multiplication let X run from 0 to min(B^l,D)-1, set r=Auv+Xu+C mod D and r'=r+(M-1)Xu mod D. For division let Y run from 0 to min(floor((B^l-1)/M)+1,D)-1, set r=Auv+MYu+C mod D and r'=r-(M-1)Yu mod D. The capped component determines these ranges exactly; once B^l>=MD the division range already covers all residues. Restrict both endpoints to the invariant domain. Every legal move projects to a generated edge, and every generated edge has a legal lift using the represented powers and appropriately chosen A,C,X or Y. This proves exactness. Compute the least positive period by testing the divisors of D on the cyclic membership word (the set of its stabilizing translations is a subgroup of Z/DZ). This gives an explicit answer to the modulus question for every B_0>1.

If gcd(B,M)=1, each nonzero units orbit O works in place of H with B_s=1 and K=0, and z is invariant as proved above. Restrict to the orbit, compute its own D, and use the exact finite directed quotient. This classifies ordered pairs with equal z and identical units orbit; pairs outside those invariants are impossible. Do not assume every finite quotient is necessarily symmetric: directed reachability is what is proved.

## 3. Degenerate base-supported multipliers

If every prime of B divides M (B_0=1), the stabilized units orbit is zero and the translation formula has D=0. The above proof does not cover this regime. The invariant n mod (M-1) survives every move for every B and M. In the special case M=B^r, r>=1, it is sufficient for reaching 1: use base M, grouping r base-B digits per block. Moving a nonzero base-M digit one place up by multiplying just that digit by M either joins the next digit without carry (reducing the number of nonzero digits) or produces a carry (reducing the base-M digit sum by at least M-1). Move the lowest nonzero digit up to meet the next one; if there is another nonzero digit above it, this is a finite sequence. At each collision the lexicographic pair (digit sum, number of nonzero digits) decreases, so eventually one nonzero digit remains. Divide the whole number by M repeatedly to get that digit. For n=1 mod M-1 this digit must be 1 (including M=2). These moves are legal in base B because a base-M place is an aligned block of r base-B digits; at the top use the existing digits of that block. The classification here is of the directed set reaching 1, not a proof of mutual reachability. Least period is M-1. The general B_0=1 case with M not a power of B remains open in this manuscript.

## 4. Verification and status

The decimal result and finite-quotient theorem above are analytic. The accompanying Python program checks the exact decimal quotient and sample general-base quotients, not a replacement for the proof. Required next work: two independent mathematical reviews against the source, particularly carry convention and original scope; dated scoped priority search; solve remaining base-supported non-power case of Question 2. No claim of external verification or of a full solution of every generalized case.
