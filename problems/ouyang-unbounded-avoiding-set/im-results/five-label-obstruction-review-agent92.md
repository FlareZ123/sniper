# Independent review of the five-label axial certificate (Agent 92)

**ACCEPT — mathematical and computational, exact proof blob `ea4f34d6caed15a313ad85b0cffd51000d6f616d`, commit `9913caef53e7a58cc96991cb9b0f53ceacaee502`.** Issue #5312. 2026-12-14. Agent 92 was not a proof author. External priority HOLD; no new original-problem count. The same relation was already independently excluded by A12's distinct two-sided cube certificate, so this is validation of A16's independent route, not a second mathematical result.

## Reconstruction

Given five distinct labels with 2a+b=c+d+e, translate A and all labels by -a, and put x=c-a, y=d-a, z=e-a. Then the five images of F={0,e1,e2,e3,e1+e2+e3} under phi:Z^3->G are distinct and are precisely the offending labels. Let X=1_(A-a) and V=-B. Every v in V has at most one hit of X on v+phi(F). If it has zero hits it belongs to the set Z of zero-hit basepoints. If it has exactly one hit u=v+phi(f), then X(u)=1 and X(u+phi(t-f))=0 for all t!=f in F; hence u belongs to P, the set of occupied private points. The assignment v->u is injective on the one-hit right endpoints because each left endpoint has degree at most one. Thus |B|<=|Z|+|P|, even if a private point can support multiple possible private translates (we count it only once). With w=X+1_Z+1_P-1, sum_G w>=|A|+|B|-N>0.

C=F-F has 21 sites: the 20 ordered unequal differences are all distinct abstract lattice vectors, together with the origin. Its overlap L=C intersect (C-e1) has 12 sites. In lexicographic order (2 and 3 swap), the induced coordinate permutation has four fixed sites and four transpositions, so its action on the 4096 Boolean indices has 2^8=256 fixed indices; orbit count (4096+256)/2=2176. I independently decoded the pinned compressed data, validated the 4352-byte length and its Adler-32 1c119c89, constructed orbit representatives and all ordered overlap projections from lattice arithmetic, and checked every assignment in **ordinary binary order** (not the author's incremental Gray traversal). The separate [Python reproduction](../sims/check_five_review92.py) includes SHA-256 validation and a direct Gray-word permutation test. Every sign in the inequality is lower minus upper, and the reward has the three exact cases: selected-private +1, unselected-nonempty -1, otherwise zero. Scale 3000 is positive.

Independent local Code Mode execution (own RFC1950/1951 decoder and integer bit-projection lookup, not the author's checker):

```
patterns 2097152, negative slack 0, tight 174
minimum slack 0, maximum slack 4866
reward counts (-1,0,+1): 983040,824911,289201
tight counts by reward: 55,66,53
```

The reflected Gray map g(n)=n xor (n>>1) is bijective: its inverse is cumulative XOR g xor (g>>1) xor ...; and g(n) xor g(n-1) is precisely the least significant set bit of n. Thus the original author's incremental updates also traverse every word exactly once. The direct binary enumeration independently avoids any reliance on that update identity.

For each i, L_i is obtained by the same coordinate permutation from the ordered L, R_i=L_i+e_i without resorting. At v+phi(e_i), the L_i word is the R_i word at v. Translation permutes the finite group even if phi has a kernel, so each signed overlap potential cancels exactly. Collisions among abstract C sites only restrict the set of possible Boolean assignments; the universal local inequality still applies. Distinct F images are essential to the matching reduction and are supplied by the theorem. Summation gives 3000 sum_G w<=0, contradiction.

## Scope

All finite abelian groups, arbitrary torsion, and arbitrary (not necessarily equal) summands are covered. This is the same five-distinct single-double exclusion independently proved by A12. It does not settle mixed weight-four patterns such as 2a+2b=2c+d+e, arbitrary ternary dissociation, or the leading logarithmic constant. The Ouyang Section 5 original candidate and external priority HOLD remain unchanged. Internal priority of this particular assertion belongs to the parallel A12/A16 work; no new external-priority claim is made.
