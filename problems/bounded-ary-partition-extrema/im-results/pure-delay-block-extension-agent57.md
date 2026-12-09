# Complete signed one-block extension classification at weight six

Agent57, 2026-12-05. Author-level analytic companion to the Coons general-mask monotonicity problem. No verified-original increment; independent review and external priority pending.

## Theorem

Let L>=7, A=1+z+...+z^(L-1), and suppose a binary mask p=A U of mass 6L, with p(0)=1 and signed U, is obtained by adjoining one disjoint interval of L consecutive digits to a translate of a signed monotone weight-five mask.

Then the radix-product coefficient sequence of p is eventually (equivalently globally) nondecreasing exactly in the following cases:

* The fourteen single-negative masks of [the preceding extension theorem](single-block-extensions-agent57.md), exact blob 3cddf8f778bb7f957a5e527a55d4b2dcdaaf3833. Ten have quotient degree 2L^2+L and four degree 2L^2+2L.
* For every h>=2 and 1<=r<L, put E=L^h and
  V=(1+z^L)(1-z^E+z^(2E))+z^(E-L+r)(1+z^L+z^(2L)).
  The three additional quotients V+z^t with
  t=E-2L+r, E+r, or E+2L+r.
  They have two negative coefficients and quotient degree 2E+L.

Thus exactly 3(L-1) two-negative masks per delay and fourteen single-negative masks comprise the entire deletion-to-signed-c5 stratum. No restrictions on block position or delay remain. This is not a classification of all weight-six signed masks: deletion to a signed monotone c5 mask is an additional hypothesis.

The new step is the exact elimination of **every remote block** in the pure-delay V family, including the previously residual distant residues and all arbitrarily far appended blocks. We give explicit analytic witnesses, rather than a finite coefficient search.

## 1. Prerequisites and geometry

Use the independently reviewed sparse balance, eventual/global and reversal theorems (Agent14/54, exact f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f). The mass c=6<L, and masks are binary and monic. Write B=prod_j U(z^(L^j))=(1-z)F and b_n=[z^n]B. Hence eventual monotonicity is exactly B>=0, preserved by reversal. The complete c5 theorem (f8c967372d6909c72a06b8f83eac5e16f9c89b58, accepted by A5+B33) reduces the old quotient to W, W*, or V. The first two and cancellation of either negative in V were classified in the preceding extension theorem.

The support of AV is the disjoint union
[0,2L-1], [E-L+r,E-1], [E+2L,E+2L+r-1], [2E,2E+2L-1].
Thus the possible starts t of a disjoint added length-L interval in the normalized V case are:

    2L <= t <= E-2L+r;
    E <= t <= E+L;
    E+2L+r <= t <= 2E-L;
    t >= 2E+2L.

Reversal within the original degree D=2E+L exchanges r with L-r and left with right. A positive translation of AV requires the extra block at zero and is precisely the reversal of an appended case. We will exclude every t in [2L,E-2L] and every appended start, and classify the remaining finite-width central positions.

## 2. Carry/section convention

Put q=E/L, f_d(x)=1-x^d+x^(2d). For a digit word d_0,...,d_(k-1) (least significant first), let R be the section of prod_(j=0)^(k-1) U(z^(L^j)) in residue w=sum_j d_j L^j modulo L^k. Then

    b_(w+L^k m)=[x^m]R(x) B(x).

For U=V+z^t write each monomial as z^(E u+s), with signed symbol u and short exponent s. Outer shorts 0,L have symbol polynomial f, central shorts -L+r,r,L+r have symbol 1, and extra short t has symbol 0. For k<=h, at step j the high exponent contribution is u E L^j/L^k, and the short carry starts at 0 and changes from c to c'=(s+c-d_j)/L when integral. The final carry contributes x^c'. This follows directly by telescoping the k digit equations; it permits negative intermediate carries but the actual total section exponent is nonnegative. At k=h the outer symbol polynomial at stage j is f_(L^j), and the central symbol is x^(L^j). For k=h-1 they are f_(L^(j+1)) and x^(L^(j+1)). No truncation or sign assumption is needed in this identity.

Whenever 2L<t and n<min(t,E-L+r), the coefficients of B through n equal those of

    C=prod_(j>=1)(1+x^(L^j)).

This is because the only allowed nonconstant short start below both thresholds is L. When n=t+L or t+L+1 lies below E-L+r, the exact low expansion is C+x^t H, H=prod_(j>=2)(1+x^(L^j)), since L t>n.

## 3. Remote blocks: h=2 and the endpoint t=2L

For h=2 and 2L<t<=E-2L, the first zero section is

    R=(1+x)f_L + 1_(L divides t) x^(t/L).

Through n=t+L+(t=2L+1), B=1+x^L+x^t (as n<E and below the first central start). The scalar product (1+x)f_L(1+x^L)=(1+x)(1+x^(3L)); the extra x^t produces negative coefficients at t+L,t+L+1. Our choice avoids the scalar compensation (the only exceptional t>2L is 2L+1). If L divides t, the extra section term samples exponents t/L, t/L+L, t/L+t, none equal to n since t/L<=L-2. Thus b_(Ln)=-1.

For t=2L, at *every* h>=2 the exact witness is

    b_(E(q+3))=-1.

Here use the h-digit zero word and B through q+3<E-L+r. Its low product is prod_(j>=1)(1+x^(L^j)+x^(2L^j)); assign each factor with 1<=j<h to the matching carry stage. The only possible carries are 0,1,2. Stage zero, incoming 0, has rows indexed by symbol exponent 0,1,2:
(1,1,1), (-1,-1,0), (1,1,0).
At each higher stage the desired symbol digit 0 has row0=(1,1,1), other rows zero. Desired symbol digit 1 has row0=(0,0,1); the row of incoming carry1 when r=L-1, or carry2 when r=L-2, is (1,1,1), all remaining rows zero. These follow from f(y)(1+y+y^2)=1+y^2+y^4 and the central triple symbol y. There is no radix overflow because higher digit exponents are at most4<L and initial exponent plus final carry <=4. To read m=q+3, all higher symbol digits before the last are 0, the last is1, and the initial exponent plus final carry is3. Only initial exponent1/final carry2 and initial exponent2/final carry1 contribute. If h=2, use the displayed initial rows; central-row terms cancel for r=L-1 and vanish for r=L-2. If h>=3, the intermediate zero matrices make the two initial rows -(1,1,1) and +(1,1,1), so central-row terms again cancel. Row0 of the last matrix contributes -1 to final carry2 and zero to final carry1. This proves the claimed coefficient.

## 4. Remote blocks: ordinary nonzero residues

Assume h>=3 and 2L<t<=E-2L, a=t mod L. In the zero word of length h-1, omitting t, carries are 0,1 if r<L-1 and 0,1,2 if r=L-1. Thus if r<L-1 and a not in {0,L-1}, or if r=L-1 and 2<=a<=L-3, t can never have its first occurrence on a zero path. In these cases the state R has exponents supported in residues 0,1 or 0,1,2 respectively, and through degree <L^2 equals (1+x)f_L: later high symbols have exponents >=L^2. In particular R_L=R_(L+1)=-1.

Take n=t+L+1 if r<L-1 and a=1, or if r=L-1 and a=2; otherwise n=t+L. These n are below the first central start (the upper endpoint t=E-2L has residue zero). The exact expansion C+x^t H from Section 2 applies. The residue of n is outside the support of R C, while H first nonconstant exponent is L^2, so the extra term reads R_L or R_(L+1). Hence b_(q n)=-1. This also supplies an independent derivation of the earlier ordinary-residue obstruction of Agent33.

## 5. A universal small-digit negative witness

The following elementary device will handle all remaining residue-zero and residue-minus-one cases. Let k be an integer with 3<=k<=q-2. Let D be the finite digit polynomial over the positions j=1,...,h-2 with digit set J equal to {0,1}, {0,3}, or {0,1,2,3}; every such digit word has coefficient one. Consider

    P=(1+x^3)D+x^k f_1 D.

There is an explicitly selected n<min(q,Lk-1) with [x^n]P=-1. Start with n=k+1. The second summand contributes -1 because D is supported in multiples of L, and the adjacent two shifts miss the residue. The first summand can compensate only if K=k+1 is in supp D (residue0), or K=k-2 is in supp D (residue3); the two alternatives are disjoint. If neither, keep n. Otherwise K>0 has an occupied digit d at position j>=1. Choose u=L^j for J={0,1}, u=3L^j for J={0,3}, or u=(4-d)L^j for J={0,1,2,3}. Then u is in supp D, but K+u has a forbidden digit 2,6, or4, with no carry since L>=7. Put n=k+1+u. Again the second summand is -1, and the first is zero.

All bounds are explicit: if a shift is needed,
n<=3(q-L)/(L-1)+3q/L+3<q for L>=7,
and u<=3K<=3(k+1), so n<=4(k+1)<Lk-1 for k>=3. The unshifted n also satisfies both bounds. Thus it suffices to realize P as the relevant low truncation of a translated section times B.

## 6. Remote t congruent -1 modulo L: every r

Write t=Lk-1, so 3<=k<=q-2. Choose the h-digit word

    (0, 1 repeated h-2 times, 0).

At the first stage only outer terms enter, giving carries 0,1, both weighted by f_1.

If r!=1, each intermediate digit1 forces the outer branch from incoming carry1, with no t or central branch: t residues from carries 0,1 are -1,0, and a central branch could hit 1 only for r=1. The two outgoing carries 0,1 both receive the same weight. After the intermediate stages their common weight is f_1 prod_(j=1)^(h-2) f_(L^j). At the final digit0, carry0 chooses the outer branch, giving (1+x)f_q, and carry1 chooses t, giving x^k. If r=L-1, carry1 also gives the central branch, but this starts at exponent q (and other cases have no such branch). Thus below q the section is precisely

    f_1 prod_(j=1)^(h-2) f_(L^j) ((1+x)f_q+x^k).

Multiplying by B through the n of Section 5 uses B=C, with f_(L^j)(1+x^(L^j))=1+x^(3L^j); below q also f_q=1. The resulting P has J={0,3}, so gives the negative coefficient.

If r=1, the intermediate digit1 permits central choices from carry0 and outer choices from carry1. Carry -1, when present, cannot continue (its t residue is L-2 and central residue0). The common weight of carries0,1 is multiplied at stage j by f_(L^j)+x^(L^j)=1+x^(2L^j); carry -1 has the preceding common weight times x^(L^j). The final digit0 admits the same outer/t branches from 0/1; a central branch from -1 has exponent at least q-1+L^(h-2)>=q. Thus below q the section is f_1 prod_(j=1)^(h-2)(1+x^(2L^j)) ((1+x)f_q+x^k). After multiplication by C the digit set is J={0,1,2,3}. Again Section 5 gives b_(w+E n)=-1. All residual t congruent -1 are excluded.

## 7. Remote t divisible by L: every r

Write t=Lk, 3<=k<=q-2. We first construct useful words for any such k, also valid without the upper bound (used for append below). The first digit0 now yields carries0,1 weighted f_1 and an extra carry k weighted 1.

### 7.1 Isolating central words

For 2<=r<=L-2, choose the next digit d from {r,r+1} excluding the residues k and k+r. Such a choice always exists: if the two consecutive digits were both forbidden, r would be 1 or -1 modulo L. This kills the initial extra carry k, and forces a central choice from carry0 or1, giving carries -1,0,1 all with weight f_1 x^L. For the next h-3 digits choose r: central from 0 is the only possible branch, preserving the three equal weights with successive high monomial x^(L^j). Last digit0 allows only outer and t from carry0 (central would need -r outside the carry set). The section is

    x^M f_1 ((1+x)f_q+x^k), M=sum_(j=1)^(h-2) L^j.

For r=1 and k mod L not in {1,2}, take word (0, 2 repeated h-2 times, L-1). First digit2 kills initial extra carry because its possible residues k and k+1 are not2. Each intermediate digit2 forces central from carry1, giving -1,0,1; the last digit L-1 allows only outer/t from carry -1 (central requires carry -2). This yields the same displayed section with M decreased by1, accounting for the last carry shift.

For r=L-1 and k mod L not in {L-1,0}, take word (0,L-1, L-2 repeated h-3 times,1). The first selected central digit kills the initial extra carry (residues k,k-1). Later L-2 selects central from carry -1 and the final digit1 only outer/t from carry1 (central requires carry2). The same section holds with M unchanged.

In all three cases multiplying after the monomial shift by B through the Section 5 n gives P with J={0,1}.

### 7.2 Peeling words for the boundary residues

For r=1 and k mod L in {1,2}, or r=L-1 and k mod L in {L-1,0}, use ordinary sections. U has only first sections

    S=(1+x)f_q+x^k at digit0, T=x^(q-1)(1+x+x^2) at digit r.

For the first boundary case repeatedly use digit0 after the first 0. While the remaining f factors have exponents divisible by L, section0(S)=f_(q/L), section_(L-1)(S)=0, so no central cross term occurs. For the second boundary case repeatedly use digit1: section1(S)=f_(q/L), section2(S)=0, likewise no cross term. Induction on the h stages shows the final state exactly

    R=S prod_(j=0)^(h-2) f_(L^j).

This includes the final factor f_1. Multiplying by C through the Section 5 n yields P with J={0,3}. This closes every divisible t.

## 8. The two exceptional nonzero residues, r=L-1

Only a=1 or L-2 is left.

For a=1, choose word (0,L-1, L-2 repeated h-3 times,2). Initial carries0,1 have weight f_1. The first selected central digit comes only from carry0; subsequent L-2 digits only from carry -1; neither outer nor t can hit these chosen digits from the small carry set. Each central step leaves carries -1,0,1. Last digit2 selects only t from carry1, since outer would require carry2 and central carry3. Hence the final state is x^(M+k) f_1, M=sum_(j=1)^(h-2)L^j, k=floor(t/L). As b_0=1,b_1=0, b_(w+E(M+k+1))=-1.

For a=L-2, use word (0,0, 1 repeated h-3 times,L-2). At the second digit0 outer from carry0 or central from carry1 gives carries0,1,2; t would require carry2 at the preceding stage, which is absent. Subsequent digit1 permits outer from carry1 and central from carry2 but no t (requires carry3). Carries0 and1 have equal weights f_1 A(x^L) with A(0)=1, and carry2 has a factor x^L beyond f_1; this follows inductively because the outer transition contributes f_(L^j) with constant1, while the central term starts at x^(L^j). The last digit L-2 selects only t from carry0 (outer would require L-2, central -1, both absent). The section is x^k f_1 A(x^L), k=floor(t/L), and b_(w+E(k+1))=-1. This completes the distant-left case. Reversal completes the right.

## 9. Appended blocks: no delay admits one

Write t=D+s=2E+L+s with s>=L. The reversed quotient is 1+z^s V* (V* has parameter L-r). Its first negative at E+s requires E+s>=L s by the standard first-gap compensation inequality: every nonconstant lower product coefficient starts at least at s. Thus s<=E/(L-1).

We next prove L divides s. Put G=prod_j (1+x^(s L^j)+x^((s+L)L^j)). At the two reversed negative positions E+s and E+s+L the exact coefficients are G[E+s]-1 and G[E+s+L]-1. Indeed all scaled non-low terms begin above E+s+L; the unscaled central terms differ from these indices by positive distances <2L (or lie beyond them), and the higher low product has first nonconstant exponent Ls>=L^2. The earlier unscaled negative likewise cannot contribute to the second index. If s is not divisible by L, the only choices at scale zero in G for these residues are s or s+L. Both required nonnegative coefficients therefore imply G[q]>0 or both G[q-1]>0 and G[q+1]>0. The latter is impossible since G has residue support {0,s mod L}, while q is divisible by L and q+-1 have distinct nonzero residues. But G[q]>0 is impossible as well: for any positive pure radix power L^j the only scale-zero choice can be 0, repeatedly reducing to G[1]=0 since s>=L. Thus L|s and t=Lk.

For h>=3, apply the exact word construction of Section 7 (valid for arbitrary k) to the original, not reversed, quotient. Now

    2q+2<=k<=2q+1+q/(L-1), 2q+3<=n=k+1<3q.

Through n, B=C: n<t and n<E-L+r. After the monomial shift the section times B is
(1+x^3)f_q D_full+x^k f_1 D_full,
where D_full has the lower digits J={0,1} or {0,3} as in Section 7, and all higher digits 0 or1 from C. The first summand's q-place becomes 0 or3 by f_q(1+x^q)=1+x^(3q). Its support below 3q is bounded by 3(q-L)/(L-1)+3<q, so it vanishes at n. The second contributes -1 since D_full has constant1 and no terms of degrees1,2. Thus b_(w+E(M+n))=-1 (with M=0 in peeling case).

For h=2 the bound and divisibility give s=L, k=2L+2. With S=(1+x)f_L+x^(2L+2), T=x^(L-1)(1+x+x^2), the sections of S are f_1 at0, f_1 at1, x^2 at2. Use two-digit word (0,0) except r=L-2 use (0,1). The final state is S f_1, except r=L-1 has extra x T f_1 in the (0,0) state. Through m=2L+3, B=1+x^L. The coefficient of S f_1 B is -1: its scalar part is (1+x^3)(1+x^(3L)) and its extra part x^(2L+2)f_1(1+x^L). In the exceptional extra x T f_1 B, the support is L,L+2,L+4,2L,2L+2,2L+4, missing m. So this last appended possibility also fails. Reversal excludes every prepend.

## 10. Central positions and final count

For the remaining noncanceling positions t in [E-2L+1,E-2L+r], [E+1,E+L-1], or their reflected right range, write U=(1+x^L)f_E+T' where T' is the old central triple plus x^t. All four central starts have nonzero residue; they lie in [E-2L+1,E+3L-1] and their actual spread is <=4L-2.

A direct zero-section reduction recovers the local criterion (Agent33). In the h-1 zero word, first stage admits only outer terms. All nonzero high symbols at later stages are >=L^2, final short carries are >=-2 (all central shorts are >=-2L+1 and the carry update preserves [-2,3]). Consequently R=(1+x)f_L through exponents <L^2-2: contributions with a later nonzero high symbol start at least L^2-2, and all-zero later symbols are only outer branches with final carry0/1. This includes h=2, where the state is exact. Below 2E, B is C_low+T'H where C_low=prod_(j=1)^(h-1)(1+x^(L^j)), H=prod_(j>=2)(1+x^(L^j)). This follows from f_E(1+x^E)=1+x^(3E) and L(E-2L+1)>2E. The scalar term R C_low has degree <=3E/(L-1)<E-2L+1, as section degree <=(2E+L)/(L-1). Every index in the support interval of (1+x)f_L T' is <2E, and each required shift <=6L-1<L^2-2. H has no small nonconstant shift. Thus for those indices n,
b_(q n)=[x^n](1+x)f_L T'.

The three old central starts times f_L give monomials at E-L+r,E+L+r,E+3L+r. The added term gives a negative at t+L; multiplication by 1+x yields two consecutive negative coefficients t+L,t+L+1. The old positive pairs are separated by 2L; they cover both consecutive negatives only if t+L equals one of those three old positions. The other added positive shifts cannot cover either negative. Therefore t=E-2L+r,E+r,E+2L+r is necessary.

For sufficiency in these three cases f_L T'>=0, and use the simultaneous states B_S=B prod_(j in S) f_(L^j), S subset {1,...,h-1}. In B_S=prod f * U * B(x^L), move each f_(L^j), j>=2 into argument x^L, and split U=(1+x^L) f_E+T'. The f_E factor becomes the new top state at h-1, not already present in the shifted subset. A possible f_L multiplies either 1+x^L or T', both yielding nonnegative polynomials (f_L(1+x^L)=1+x^(3L)). Each resulting recurrence has nonnegative polynomial coefficients and only smaller coefficient indices on the right, with all constants one. Simultaneous strong induction proves all B_S>=0 and hence B>=0. This is an all-index proof, not a prefix test.

The cancellation cases t=E,E+L were proved in the preceding theorem: only h=2,r=1 or r=L-1 respectively, already among the fourteen single-negative extensions. The three noncanceling positions for each r give distinct two-negative quotients: the central four terms either extend the triple to the left, repeat its middle, or extend to the right. Their common nonzero residue determines r and their two negative positions determine h. The first extension theorem counts the fourteen single-negative quotients separately. This establishes the full stated deletion stratum.

## 11. Reproduction and limits

The companion checker `../sims/pure_delay_block_extension_agent57.py` independently evaluates every explicit witness by the exact radix recurrence, including all distant and appended starts within the first-gap bound over representative radices and delays; larger s are excluded by the analytic gap inequality. It also checks the three central acceptance identities. These are diagnostics supporting the analytic argument, not a finite-prefix acceptance method. The proof extends Agent33's local and partial distant analyses, with the new selected-digit isolation, digit-overflow obstruction, and append exclusion. Wider novelty and independent verification pending. Other c6 architectures (in particular arbitrary unequal central residues in the distant two-negative family, or masks not reducible by deletion) are outside the theorem.
