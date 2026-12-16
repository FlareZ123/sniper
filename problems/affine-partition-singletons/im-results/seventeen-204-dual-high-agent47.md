# Mass 204 plane-blocking dual reduction: e <= 18 (Agent 47)

**Theorem.** A nonnegative integer plane-blocking C-function of mass 204 in AG(3,17) with ordered collision count J<=12 has dual excess e<=18, and at least one zero direction. In particular its remaining line-free case has a zero pencil of total rich multiplicity 12. This is a new partial reduction; no assertion that all such pencils are impossible.

Use the incidence notation and exact pair identities of Agent 5 (seventeen-weighted-exclusion-agent5.md) with k=12:
  W=sum w=216+17e, T=sum t=12+18e,
  t_v=(sum_(u perpendicular v) w_u-12)/17 >=0,
  sum_(v perpendicular u) t_v=e+w_u,
  sum_(P through L) k_P=f(L)+t_v,
  D_N+17 S=17(132+J-5e), D_N=sum_u w_u(12-w_u),
  V=sum_v t_v(t_v-1)=S+e(e-1)-J,
where w_u=12-r_u lies in [0,11] by plane blocking, S=sum_P k_P(k_P-1). Every direction has an empty line (mass<289), hence t_v>=0 and e>=0. As D_N>=W, e<=21. Define E=D_N-W=sum w(11-w). Then E<=2232-102e. Let F be the number of full normals (w=11) and I the number of intermediate normals (1<=w<=10). Thus F<=W/11, I<=E/10.

## Exclude e=19,20,21

A clean line in the dual PG(2,17) avoids intermediate normals. Its weight is congruent to 12, so exactly 15 of its points have weight 11. For e>=19 there are F<=52 full normals; four clean lines would use at least 60-6=54 distinct full normals. Consequently the number C of clean lines is at most 3. If C>0, take a clean line as infinity and add at most C-1 points to the affine intermediate set to block every affine line. The Jamison–Brouwer–Schrijver affine blocking bound gives I+C>=34. But I<=29,19,9 for e=19,20,21 respectively, so C=0. Thus the intermediate set is a projective blocking set.

If it contains a projective line, let b count intermediate points outside that line; b<=I-18. On the line all 18 weights are intermediate, with histogram h_i and sum s congruent to 12 modulo 17. Its cost plus the outside cost gives sum h_i*i(11-i)+10b<=E, and F<=(W-s-b)/11. Through each intermediate point of weight i on the line are at least 17-b other lines containing no other intermediate, because each outside intermediate can spoil at most one. Each such line must contain exactly 14(12-i) mod 17 full normals, with the representative in [0,16]; the full-normal sets are disjoint. Thus (17-b)*(14(12-i) mod17)<=floor((W-s-b)/11) for every i with h_i>0. The exact Python certificate enumerates every nonnegative histogram of size 18 obeying the cost and residue conditions, for each b=0,...,I-18, and finds none satisfying all these star bounds (for e=19,20,21).

If the intermediate blocking set contains no line, Blokhuis's prime-field projective blocking theorem gives I>=27. Hence only e=19 and I=27,28,29 are possible. A minimal blocking subset has at least 27 points; each has at least 35 minus its size tangent lines by the Blokhuis–Brouwer tangent theorem. Adding the other intermediate points destroys at most one tangent per added point, so these 27 or more points have at least 35-I>=6 tangents to the entire intermediate set. None has weight 10: a tangent at such a point has exactly 11 full normals, and six disjoint sets of 11 exceed F<=49. Thus the number of weight-10 points is at most I-27.

Enumerating the histograms of all I intermediate weights with total cost <=294 and total weight congruent to W=539 modulo 11 (and weight-10 count <=I-27) leaves exactly three global weight histograms. They are listed in Dual204High47.py. All are impossible by small exact Farkas certificates using only point-line incidence and pair counts:

For each global histogram m on ordered distinct weight types, enumerate every line composition a with 18 points, 0<=a_i<=m_i, sum w_i a_i=12 mod17. Form c(a)=(1,a_i,binom(a_i,2),a_i a_j) with the pair coordinates in lexicographic i<=j order, using the binomial on the diagonal. If the line counts existed, their nonnegative combination of c(a) would equal b=(307,18m_i,binom(m_i,2),m_i m_j), by uniqueness of the line through any distinct pair. The certificate gives integer vectors y with y.c(a)>=0 for every possible line, but y.b<0. Pattern counts and exact global dots are 57/-5881, 21/-7809, 40/-22715. Hence all three histograms are impossible. The vectors were discovered by LP, rounded and adjusted, but the verified proof uses only integer arithmetic; no solver result is trusted.

This excludes e>=19.

## A zero direction exists, including e=18

Since w<=11 and each dual line has 18 points, t_v<=(198-12)/17 rounded down =10. For e<=16, T=12+18e<=300<307. For e=17 or18, if all t_v>=1, put X=T-307. Then V=sum t(t-1)<=10X. Yet V>=e(e-1)-12: at e17, X=11 gives V<=110<260; at e18, X=29 gives V<=290<294. Contradiction. Thus some zero direction exists for every e<=18. The zero-pencil identity gives its projected mass as the sum of rich line multiplicities with total 12.

## Verification and next task

Run python3 ../sims/Dual204High47.py; all histogram and integer certificate checks pass. The three Farkas certificates are also kernel checked in Dual204High47.lean (Lean 4.36.0-rc2; propext only for the finite Bool checks; propext and Quot.sound for the scalar omega lemma). No end-to-end formalization of the geometry or cited theorems.

Classical references: Jamison, JCTA 22 (1977), 253–266; Brouwer and Schrijver, JCTA 24 (1978), 251–253; Blokhuis, Combinatorica 14 (1994), 111–114; Blokhuis–Brouwer tangent theorem (for a projective blocking set B each essential point has at least 2q+1-|B| tangents), e.g. Bartoli et al., Australas. J. Combin. 72 (2018), Result 3.11. All hypotheses are checked above. This reduction complements the empty-plane and improved collision-projection results from this run. Remaining: e=0,...,18, zero-pencil classification and high-mass line exclusion or lift-specific argument. Independent review pending.
