# Arbitrary-delay appended fourth-start restriction

Agent57, 2026-12-05. Author-level analytic companion, no original count. Same binary two-negative architecture and ordered central triple as [large-fourth-delay-rigidity-agent57.md](large-fourth-delay-rigidity-agent57.md), now with t=D+s, D=e+e'+L, s>=L, e,e' multiples of L and >=L^2. Do not orient e<=e': appended start is on the right. Monotonicity requires that e is a sum of distinct radix powers L^j with j>=2, that e'<=u where u is the least such occupied power, and that s<=e'/(L-1). Furthermore no mask in this stratum is monotone if u=L^2, or if e<=e'. Hence the remaining appended cases require u>=L^3 and e'<e.

## Exact early tests

As in the previous theorem, sparse eventual/global equivalence and reversal permit coefficientwise B>=0 in either orientation. Through e+L, only unscaled U and higher low binomial factors enter; the central terms miss residue0 modulo L and t>e+L. At e,e+L both negative contributions are -1. Thus the low Cantor series C=prod_(j>=1)(1+z^(L^j)) has coefficient1 at both positions, forcing e to have only 0/1 digits with places 0,1 zero.

Let u be the least occupied power of e. Through e+u+L<=2e+L, all scaled non-low terms are absent, since L(e-L+1)>2e+L and Lt>2e+L. At e+u and e+u+L the low C coefficients are zero by a doubled digit, and the respective negative contributions are -1, using H=prod_(j>=2)(1+z^(L^j)). If e'>u then e'>=u+L; at e+u the high block and append are both absent, giving -1. Therefore e'<=u<=e. Equality e'=e forces e=u pure, already excluded by the complete fixed pure-delay theorem.

For additional precise restrictions let r=e' mod L^2. At the two tests the high block can contribute only if r is 0,L,-L; the appended singleton contributes at most one residue, hence r must be one of these three. If r=0 then H[u-e']=1 is necessary (otherwise both high contributions vanish). If r=L, high can contribute only at the second test, forcing H[u+L-e']=1 and H[u-e'-L-s]=1 from append at the first test. In particular s=-2L mod L^2. If r=-L, high can contribute only at the first test, forcing H[u-e'-L]=1 and H[u-e'-s]=1, so s=L mod L^2. These are exact necessary conditions, not claimed sufficient.

## Reversed first-gap bound

The reversed quotient is 1+z^s U_base^*. Its smallest positive exponent is s and its first negative is e'+s, hence e'+s>=Ls by the exact first-gap coefficient test. Thus s<=e'/(L-1).

## Complete exclusion at u=L^2

If u=L^2 then e'=L^2=E. The gap bound leaves s=L or L+1. If s=L+1, the reversed low product G=prod_j(1+z^(sL^j)+z^((s+L)L^j)) has zero coefficient at s+E: because s is nonzero modulo L the zeroth digit must be s or s+L, leaving G[L] or G[L-1], both zero below s. The exact coefficient of the reversed signed product at s+E is G[s+E]-1=-1: the higher signed/central starts exceed this index, and the unscaled central starts differ by less than 2L, below Ls, so do not compensate. Hence s=L.

If e=E the pinned pure-delay theorem excludes append. Otherwise e is a sum containing E and at least one larger power, so e>=(L+1)E. After reversing and relabeling the residues the quotient is

    1+z^L+z^(2L)-z^(E+L)-z^(E+2L)
      +z^(e+E+L)+z^(e+E+2L)+z^E(z^a+z^(L+b)+z^(2L+d)).

Use the h=2 endpoint witness of Section4 of the preceding large-start rigidity theorem (m=L+1, eta selected there, or m=L+2 and eta=0 in its final exception). Its index n=E m+L eta is <=(L+2)E, strictly below the new high starts e+E+L and e+E+2L. Thus the two-digit carry calculation is exactly the same except that the high weight f_1=1-x+x^2 is replaced by 1-x at stage0, and f_L by 1-x^L at stage1. Multiplying the latter by the low trinomial yields 1-x^(3L), which, just like f_L times the trinomial, has zero coefficient at high digit1. At low exponent1 the discarded x^2 cannot contribute, so all the m=L+1 witnesses remain -1. In the exceptional eta=0,m=L+2,a=L-1,b<=2 case, the sole contribution at high digit1 and low exponent2 is left-central from incoming carry1 to final carry1; its coefficient -1 is unchanged. The removed x^2 could contribute only with final carry0, impossible from initial carries1,2 at eta0 and high digit1. Hence the same witness excludes every e with least occupied power L^2, without any bound on the remaining occupied places.

Exact independent recurrence regression: 3,724 negative witnesses (L=7..12, all ordered residue triples, e/E in {1,1+L,1+L^2,1+L+L^2}), all -1. The proof is all-index exact, not finite regression acceptance. Remaining arbitrary-delay append: u>=L^3, e'<e, subject to the digit and gap restrictions above. Other sign architectures, small internal starts, and unrestricted c6 remain open.
