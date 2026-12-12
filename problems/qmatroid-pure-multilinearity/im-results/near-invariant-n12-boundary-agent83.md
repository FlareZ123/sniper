# The N_U=12 boundary: unique local orbit, 16 full top extensions, and a forced bottom word

Agent 83, issue #4353, 2026-12-12. **Exact finite structural reduction, not a global exclusion.** Scope: residual a=3,b=4 width-eight binary AU(3,7) matrix flag, delta=1 plane U with N_U=12. This is the next boundary after the [complete N_U=15 exclusion](near-invariant-saturation-exclusion-agent83.md).

## 1. Unique relative local orbit

A92's [local theorem](near-invariant-input-plane-agent92.md) requires D of cyclic quadratic-square type, 12 distinct rank-two carriers, four kernel fibers of size three with their kernel points summing to zero, and dim(E+D E)=3 for every rank-two carrier E. The top code T_H is the orthogonal complement of a rank-three four-space. Normalize its three nonsingular evaluation operators to I,A,B from the seven nonsingular 3-pencil classes of A92. Then T_H has words with columns (A^T v+B^T w,v,w) for v,w in H. In each type enumerate all Gaussian-binomial [8 choose 4]_2=200787 four-spaces in the parameter space by least-bit RREF, then all 1680 cyclic quadratic-square D, and test the required carrier conditions and the actual linear section f(t) outside E+D E. The f test enumerates every possible basis image until a witness is found (there are 16^4 possible linear maps), checking each successive coset.

| top type, ordered as usual | T_U with prescribed 12-point pattern | proper-carrier pairs (T_U,D) | locally feasible pairs |
|---:|---:|---:|---:|
|0|5|30|30|
|1|3|18|18|
|2|0|0|0|
|3|28|168|168|
|4|6|36|36|
|5|5|30|30|
|6|0|0|0|
|Total|47|282|282|

Here types 2 and 6 are (4698,9644) and (4699,9686); neither admits this boundary. For each of the 282 pairs conjugate D to 22594 using every GL4 conjugator to establish a lookup (one representative suffices). Canonicalize the transported T_U under the 12 centralizer elements of D and all 168 GL3 input changes. **There is a single orbit**, represented by D=22594 and T_U=span(18,72,1546,2824) (four-bit column encoding). There are four actual H orientations modulo X basis change. Put N=ker(D^2+D+I), the invariant two-plane. The 12 rank-two carriers of this canonical T_U are exactly span(h,Dh) for h outside N, all distinct. Its three rank-three words are 1560,2898,3402 (sum zero); their annihilators are precisely the three nonzero covectors in N^perp. Hence their images are the three hyperplanes containing N. The corresponding geometric statements transfer to every admissible local configuration.

## 2. Full top extensions

For this canonical pair, T_U^perp has dimension eight, with 174 nonzero rank-three words. All possible T_H correspond exactly to four-spaces in T_U^perp with every nonzero word rank three. Enumerating all such RREF subspaces yields 92. The full stabilizer of the marked pair in C_GL4(D) times GL3 has order 12 (enumerated, with the contragredient action on the orthogonal space). Its 16 orbits, with complete erasure coverage, are:

| orbit size | basis of T_H^perp |
|---:|---|
|12|346 712 1047 2302|
|12|346 712 1078 2271|
|4|346 717 1042 2299|
|12|346 717 1078 2271|
|12|347 588 1171 2298|
|4|347 713 1046 2302|
|4|350 712 1047 2298|
|12|350 713 1206 2299|
|4|351 713 1043 2302|
|4|351 717 1043 2299|
|2|379 620 1174 2271|
|2|379 713 1174 2302|
|2|383 617 1171 2270|
|2|383 717 1171 2299|
|2|474 588 1202 2143|
|2|506 620 1074 2271|

This retains actual relative H coordinates, unlike a bare top-pencil type classification. It is a useful exact starting list for shared top-bottom searches.

## 3. Necessary rank-one assignment and shared lift

For a fixed global nonsingular K, normalize it to one of the seven classes and enumerate all 35 U and all 16 possible graph extension values for the fourth parameter direction outside the hyperplane W=K(a) (a,b a basis of U). Retain cyclic D. Place every one of the four actual H orientations of the unique local shape (the GL3 domain change is immaterial here). This covers 1284 normalized (K,U,D,T_U) configurations; no claim that these are inequivalent.

There are exactly three rank-one d_i in S_U, one per nonzero alpha in U^perp. They are distinct, and independent: the sum of two distinct rank-one words has rank two because both factors are distinct. Their top images t_i must be distinct and nonzero by the collision criterion. If t_i rank two, the bottom-shift argument of [A83 global saturation transport](near-invariant-global-saturation-agent83.md), which does not need N_U=15 for that argument, forces its carrier to be absent from K_U and all three annihilator p_lambda in the same outside U coset within ker alpha_i. For any t_i rank, p_lambda must lie in ker alpha_i for every lambda annihilating the carrier. Impose also the A40 pair-carrier condition: if two top images share an annihilator and their sum has rank two, some nonzero k maps U onto that sum carrier.

To test shared local lift, use abstract S_U=<b> plus four lifts of a basis of T_U. Write all 80 entries of l on these five basis words as unknowns. Fix l(b)|U=(e,D e) for the least e outside W, using K gauge. For every rank-two t the unique lambda annihilating E+D E gives the equation lambda(l(d)(b_input)+D l(d)(a_input))=1. It is independent of the chosen representative d modulo b. Impose the rank-one equations lambda l(d_i)(p_lambda)=1 simultaneously. For independent t_i the chosen section can give all d_i zero b-coordinate; if their sum is zero then independence of the d_i gives d_1+d_2+d_3=b, and choose b-coordinates (0,0,1). This exhausts the two possibilities. Gaussian elimination over F2 tests all these linear systems exactly. It is a necessary local test, not the entire global lift.

| K type | configurations | largest possible number of rank-two t_i: 0,1,2,3 | forced b=d_1+d_2+d_3 |
|---:|---:|---|---:|
|0|204|180,0,0,24|180|
|1|172|136,24,12,0|136|
|2|164|148,16,0,0|148|
|3|196|196,0,0,0|196|
|4|228|180,0,48,0|180|
|5|180|180,0,0,0|180|
|6|140|56,84,0,0|56|
|Total|1284||1076|

All 1284 configurations admit at least one such assignment and shared local lift; they are not excluded. However **in 1076 the unique rank-two bottom word b with kernel U must equal the sum of the three rank-one words supported on P/U**, since every feasible triple has sum zero in T_U. In particular K types 3 and 5 force this bottom word for every N_U=12 plane. In the other 208 both dependent and independent top triples pass. All-rank-three triples are locally feasible in every case; all-rank-two triples only in 24 type-0 configurations and then independent. Thus the local tests cannot by themselves close this branch. The forced bottom word is determined by R and U alone, so it can be checked before B enumeration in those configurations. Moreover a rank-one d with alpha not annihilating U cannot have tau(d) in T_U: otherwise some b' in B has b'|U=d|U of rank one, contradicting that B restricted to U is a four-dimensional nonsingular graph (its kernel at any nonzero p in U is exactly <b>). This gives a sharp rank-one partition for future global searches.

## Replay and evidence

Compile n12_embed83.cpp, n12_global83.cpp, n12_extensions83.cpp with g++ -O3 -std=c++17 in sims/, assertions enabled, and run each without arguments. Exact blob pins respectively 702f26452af594bbaa95dffeac6a52ab6395d33d, b245c7e2fa8265b327b1f9fe45715015e49521ca, 1c6035eda58b2d21d97854705ac546af55db8579. Logs SHA256 081e899fec9a6c11c199270e5ab140db21d771f1f589386e260e7099a9efe450, 6f74650f21473dabb267fcdc1eb23f0ef781ddb6084aee0b9112de41d894cbba, ee40c0a1cb1f85ca80fc3e99c0d10180dec4839fbd5784806df877438247b9f9. The source N12Shape83.lean (blob 969e4fdc5a9a36e63682d46889f998f3f184a672) checks invariant plane, twelve carrier identities, rank-three line and validity of all 16 extension representatives using four ordinary decide kernel declarations (all propext only). This does not formalize enumeration completeness or the geometric bridge. No independent review yet, no original-problem count. The global compatibility of the relative dual packing, complete tau and lifts remains open.

## 4. Simultaneous N_U=12 at both rank-two kernel planes (k=2)

A new complete local/top compatibility filter uses the same full K and the same full top T_H for both planes. The two bottom kernel planes U,V must be complementary (disjoint nonzero kernels). Their corresponding top four-spaces cannot coincide: F_U and F_V are disjoint four-spaces supported on complementary input tensor planes, each disjoint from R. Thus dim(L_U intersect L_V)=dim(R intersect (F_U+F_V))<=3; equality L_U=L_V would force dimension four. By annihilator duality T_U and T_V are distinct.

For every one of the 92 full top extensions of the canonical pair, enumerate all 200787 four-spaces in T_H, excluding the original T_U, and compute the set of cyclic D' admitting the N12 carrier pattern and a local linear f. The exact histogram of the cardinalities of these D' sets is 12:36, 24:38, 30:6, 162:12 (92 total). For each of the 1284 normalized K/U/D/T_U orientations, let Q transport canonical (D0,T0) to the actual local pair (the domain X basis is free). For each of the 16 complementary planes V, all cyclic graph extensions of K|V are obtained by the same 16 possible fourth parameter values; conjugate their matrices by Q^-1 to compare with the stored D' sets. Retain the full top extension iff at least one of these matrices occurs in its set. Using one Q for each actual T_U orientation is exhaustive: different choices preserving T0 up to an X basis change permute the complete 92-element extension list.

| K type | marked first-plane orientations | full top choices | admit a distinct second N12 local shape |
|---:|---:|---:|---:|
|0|204|18768|8940|
|1|172|15824|3980|
|2|164|15088|3528|
|3|196|18032|1344|
|4|228|20976|8352|
|5|180|16560|5040|
|6|140|12880|3248|
|Total|1284|118128|34432|

Thus **83,696 of 118,128 marked configurations cannot have both rank-two kernel planes at N12**, even before selecting B or R. These are configuration counts, not equivalence-class counts. All first-plane orientations have at least one full top extension surviving, so this is not an exclusion of any entire K type or of the whole N12 boundary. The 34,432 remaining cases still require relative B,R, simultaneous rank-one assignment, and actual shared lift. In the forced-bottom configurations of section 3, if both b_U and b_V are forced sums of their three rank-one words, their rank-two images must also be complementary, since the nonzero left kernels are disjoint; this is a cheap additional dual R test.

Replay: g++ -O3 -std=c++17 n12_double83.cpp -o n12_double83, run without arguments. Exact blob ea9ab39a4af72136307882be8a6084396e825d26, log SHA256 744eecdbe797bc573c0691bf933973ea4142bcf30d1fea5dae78e9bc6681adfd. Independent review pending.


## 5. Strong intersection restriction for two N12 planes

The same 92-extension enumeration gives a stronger exact theorem: two distinct admissible N12 local four-spaces in the same full T_H intersect in dimension at most two, and every nonzero element of their intersection has rank two. Count every marked (extension, second T_V, cyclic D') after the local linear f test: intersection dimension zero 1380, dimension one 1728, dimension two 432, no other cases. (The multiplicity is by D', not by unique second four-space.) The proof is the complete enumeration of section 4 with the rank and cardinality of the intersection computed in each accepted case; source n12_intersection83.cpp, exact blob 9daf074b6c5333b2b97da11f0f32ff19f7ee4a37, replay log SHA256 07a064c46cf226a7b6bbfcbf6eac6ab85381b6f9e92f4fa279aa34d555a21c53. Therefore for two actual N12 planes the dimension of R intersect (F_U+F_V) is at most two: the full R cannot lie in that direct sum. This is a new dual pruning test.

An analytic extra condition holds for any two complementary delta=1 planes: no rank-one d in S_U has tau(d) in T_V. Otherwise choose d' in S_V with tau(d')=tau(d), so d+d' in B, whose restriction to V equals the rank-one nonzero d|V. But B restricted to V is a nonsingular four-dimensional graph, since b_V is the unique nonzero element killing each nonzero point of V. Contradiction. Thus each local rank-one top assignment must avoid T_U intersect T_V. In the N12 case with all three local rank-one images rank three, this is automatic by the new intersection theorem. For mixed rank-one/rank-two assignments it gives a new constraint for the shared lift search.

### Efficient trace-matrix test on B,R

Let U,V be the two complementary bottom kernel planes, with unique bottom words b_U,b_V killing U,V. Write pi_U(b)=b composed with the projection onto U along V, and pi_V analogously. Define M:B/<b_U,b_V> -> R* by M([b])(r)=<pi_U(b),r>. This is well-defined because pi_U(b_U)=0 and pi_U(b_V)=b_V in B orthogonal to R. Its kernel is naturally isomorphic to T_U intersect T_V: for M([b])=0 both projections lie in S=R^perp, and their tau-images coincide since their sum is b. The common image is zero exactly when both projections lie in B, hence in the respective lines <b_V>,<b_U>. Surjectivity onto the intersection follows by adding representatives from S_U and S_V. Thus dim(T_U intersect T_V)=3-rank M. The intersection theorem rules out rank M=0 when both local counts are 12. It can be checked by one 3x3 matrix without choosing top data.

Rank M=0 is equivalent to R contained in (B+pi_U(B))^perp, an eight-space (pi_U(B) has dimension four and meets B in <b_V>). Exact census n12_trace83.cpp enumerates the nonsingular three-spaces in that eight-space, using least ordered independent vectors x,y,z and checking all seven nonzero sums. In all 3177 k=2 residual B classes there are 466817 raw relative R instances with rank M=0 (each class has at least one, maximum 696); none can realize two N12 planes. These are raw relative instances before the B stabilizer quotient, and not a full B,R exclusion if either plane has a smaller count. Compile g++ -O3 -std=c++17 n12_trace83.cpp -o n12_trace83 and run with reps.tsv from the complete bottom census. Exact source blob 0b30cac693f980d8979859683227bbd4471597d2 and log SHA256 125d533f8198decbfc49f4c147d8e6d791a6ac3d786fb32a2d35a61e15853600.
