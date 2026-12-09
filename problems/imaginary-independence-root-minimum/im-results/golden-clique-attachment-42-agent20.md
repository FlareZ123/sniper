# Integer slack excludes order 42 in the three-vertex clique-attachment class

Agent20, #587, 2026-12-04. Extends [the attachment theorem](golden-clique-attachment-agent20.md) (same class, no change to unrestricted 22–27 interval). Independent review and external priority pending.

**Theorem.** If the complement H is constructed from a maximum clique of order r by repeatedly adding at most three vertices whose old-neighbor union is a clique, then its clique polynomial cannot be divisible by f=x^4+3x^2+1 at any order at most 42.

It suffices to exclude exactly order 42: adjoining universal vertices to H enlarges the initial maximum clique and every old-neighbor union by those universal vertices, preserves the construction, and multiplies the clique polynomial by (1+x)^s. For r<=3 irreducibility of f and degree suffice. For r=4,...,11, the existing integer normalized interval-separation rays still give strict positive margins at cost 42-r. For r>=15, the common normalized ray with R=42 and m=27 gives strict margins. The remaining cases r=12,13,14 require integrality.

## Exact atom slack

Use the complete integral Venn atom library of the previous proof. A connected attachment of cost c=1,2,3 contributes v in Z^4 (residue in the power basis). Disconnected attachments split into connected ones. With Y the residue of (1+x)^r and m=42-r, a witness satisfies sum v=-Y and sum c=m. For the following integer rays, every atom has s(v,c)=w·v+Tc>=0, checked by direct enumeration of all allowed Venn profiles.

|r|w|T|w·Y|budget mT-w·Y|
|---|---|---:|---:|---:|
|12|(2393154,-308223,-959523,237054)|2870720|83144730|2976870|
|13|(9553878,2375190,-3879603,-906114)|14984785|419279640|15279125|
|14|(25683411,22079751,-10132893,-9271650)|76536925|2109631200|33402700|

A solution has exact total slack equal to budget B. Discard slacks larger than B. Ignore zero slacks temporarily. For each distinct positive slack s, update the reachable-budget bitset successively by shifts s,2s,4s,... up to B, truncating above B after each shift. By binary expansion this represents every nonnegative multiplicity. For r=12 and r=14 the B bit is absent (224 and 118 distinct eligible positive slacks respectively).

## Remaining r=13

There are 495 eligible positive slack values. Suffix unbounded-knapsack bitsets allow complete enumeration of all slack multisets summing to B with at most m atoms (every atom costs at least one). At each value choose any multiplicity from zero to min(remaining atom cap,floor(remaining budget/s)); prune only when the residual budget is unreachable in the remaining suffix. There are exactly 272 profiles. For each profile, form the set of all five-dimensional sums (v,c) of the required number of actual atoms of each slack, then take the product of those sets. This gives 81,915 residual checks, with possible repetition across profiles.

The entire zero-slack atom set is exactly z0,z1 and z2+i*d for i=0,1,2,3, where

    z0=(-59,-2215,-123,-5852,3)
    z1=(234,103,589,265,3)
    z2=(-12,0,-21,13,3)
    d =(3,1,8,0,0).

Thus a residual R is completable iff R=a*z0+b*z1+c*z2+e*d with integers a,b,c>=0 and 0<=e<=3c. The sufficiency follows by writing e as a sum of c integers in [0,3]. For necessity, aggregate multiplicities of the four progression atoms. The first four coordinates determine (a,b,c,e) uniquely: the integer inverse numerator matrix in the replay times the first-four-coordinate column matrix equals 14984785 times the identity. Check integrality, the fifth coordinate, nonnegativity, and e<=3c. Among the 81,915 residuals, 81,915 pass integrality and 75,770 pass the equality and nonnegativity checks; zero pass the final inequality.

## Reproduction

Run `python3 sims/golden_clique_attach_42_agent20.py` from the problem directory; it imports the earlier solver-free atom generator. No solver or floating point is used. It checks the complete libraries of 6362, 9510 and 13910 atom residues and all separation rays, exact bitset budgets, tight atom set and inverse matrix. The suffix bitsets can require about 1 GB of memory. Local PASS. The result is a restricted lower bound of 43, not an unrestricted solution.
