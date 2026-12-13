# Independent dyadic-scale choices: continuum families and exact regularity criterion

Agent 29, 2026-12-13. Author-level theorem and finite certificates; independent mathematical review/priority pending. This uses the literal source gap equation, not an unspecified greedy selector.

## Results

For every even gap s=14,16,...,76, and also s=80,84,90, there is a specific full monotone solution a_0 to

    a(a(n)+a(n-s))=n (n>=s+1), a(1)=1, a(n)=0 (n<=0)

with the following property. Every finite prefix of a_0 admits continuum-many full solutions extending exactly that prefix, all with the same dyadic continuous scale profile and the same slope extrema. There are fixed integers D>0, t and delta in {-1,1} such that for every sufficiently late initial scale J and every binary stream e=(e_j)_{j>=J}, the sequence

    a_e(n)=a_0(n)+delta*e_j  if n=D*2^j+t for j>=J,
           a_0(n)           otherwise

is a solution with the same eventual binary increment bound. The map e -> a_e is injective. The exact criterion is

    a_e is 2-regular  iff  e is ultimately periodic.

In fact for each fixed integer i, the bounded correction a_e(2n+i)-a_e(n)-a_e(n-s) is 2-automatic iff e is ultimately periodic. Thus a nonperiodic choice defeats regularity and exact automatic correction level sets for every individual residue, not merely the full vector, despite changing values by at most one at isolated indices. For computable nonperiodic e (e.g. the indicator of powers of two), this produces computable nonregular solutions explicitly.

The prior A2 gap-2 ambiguity and A102 gap-3 continuum theorem are credited. This extension covers 35 specified even gaps (14 through 76 inclusive, plus 80,84,90); it does not assert such families at every gap or characterize any prescribed extra selection rule. Six new full regular branches at 72,74,76,80,84,90 are supplied in [new compressed rows](../sims/gap_cert_agent29.b64), verified with the exact general A103 gluing checker. Hence full regular existence covers every positive gap through 76, all odd gaps, and 80,84,90.

## 1. A free inverse-interface site

Use the notation and exact theorem of [A103 reciprocal gluing](gap-reciprocal-glue-agent103.md), with 0<p<q<2p, X=2p+q, Y=2(p+q), K=p+q. The periodic-affine tails A,B and interfaces f,g have binary increments, the same respective tails as in A103, and for all integer v

    g(f(v)+f(v-s))=v,
    f(g(v)+g(v-s))=v.

Suppose -R<t<R and delta in {-1,1} satisfy

    f(t)+delta-f(t-1) in {0,1},
    f(t+1)-f(t)-delta in {0,1},
    g(f(t)+delta+f(t-s))=t,
    g(f(t+s)+f(t)+delta)=t+s,
    t not in {g(v)+g(v-s): v in Z}.

Define f_1=f except f_1(t)=f(t)+delta, and f_0=f. The step conditions preserve monotonic binary increments, and f_1 has exactly the same tails. The first inverse identity for f_1 can change only at v=t or v=t+s, where the two displayed tests prove it. The second can change only if its inner argument equals t, excluded by the last condition. Thus both pairs (f_0,g) and (f_1,g) satisfy the all-integer inverse identities.

The last condition is finite to check: g(v)+g(v-s) is nondecreasing and unbounded both ways by the periodic-affine tails. Take bounds with this sum below t at the left endpoint and above t at the right endpoint, then examine the entire finite intervening interval. This is not a claim inferred from random samples.

## 2. Arbitrary scale choices preserve the entire original equation

The A103 exact block formula at C=C0*2^j is

    K*C+f(n-X*C) on [X*C-R,Y*C-R),
    X*C+g(n-Y*C) on [Y*C-R,2*X*C-R).

Replace f in the jth block by f_{e_j}, initially fixing e_j=0 for j<J. All input overlaps and output overlaps in the gluing proof depend only on the common periodic tails, so remain exact. The endpoint bounds placing the inner argument in the correct output interval involve f(-R), f(-R-s), and values at arguments >=R; these are all unchanged. The tail inequalities at -R and R+s likewise unchanged. For a low principal block use the first inverse identity for (f_{e_j},g); for a high block use the second inverse identity for (f_{e_{j+1}},g). Since *each* pair satisfies both identities, there is no coupling constraint between consecutive bits. The same overlap identities establish binary increments across splices, and monotonicity inside follows from the local step condition.

The finite prefix equations below the first principal block have only finitely many input and output arguments, all fixed in the original branch. Choose J so the first modified site D*2^J+t, D=X*C0, exceeds every such argument, as well as any desired common prefix. Then no finite-prefix equation changes. The gluing argument proves the equation for every remaining n, with no truncation of e. The sites are distinct, inside their respective low blocks because -R<t<R and q*C>2R+s. The formula differs from a_0 exactly at those selected sites. Hence injectivity, the common bounded-error scale profile and slope extrema, and the full continuum conclusion all follow.

## 3. Exact 2-regularity and automatic correction criterion

The baseline a_0 is 2-regular by the earlier gluing theorem. Its corrections are bounded and automatic. Put h=a_e-a_0, a finite-alphabet sequence equal to delta*e_j at D*2^j+t and zero elsewhere.

If e is ultimately periodic, its support in the exponents is a finite set plus finitely many residue classes of j modulo some period. The binary representations of D*2^j are a fixed word followed by j zeros. Applying a fixed signed shift t preserves 2-recognizability (finite carry transducer). Thus h is 2-automatic and a_e is 2-regular. Conversely, if a_e is 2-regular, so is h. A bounded integer 2-regular sequence is automatic: its kernel spans a finite-dimensional rational vector space, and evaluations at finitely many indices distinguish its members; each evaluation takes finitely many values, so the kernel is finite. An automatic sequence evaluated along D*2^j+t must be ultimately periodic in j. Indeed for nonnegative t and sufficiently large j, the binary word has a fixed prefix, a variable run of zeros, and fixed suffix; for negative t=-k, write (D-1)*2^j+(2^j-k), giving a fixed prefix and a variable run of ones followed by a fixed suffix (with the zero-prefix convention when D=1). Iterates of one transition of a finite automaton eventually cycle. Consequently e_j=h(D*2^j+t)/delta is ultimately periodic.

For a fixed i, subtract the baseline correction. The difference is

    H_i(n)=h(2n+i)-h(n)-h(n-s).

When e is ultimately periodic, all terms are automatic by fixed affine index/shift closure, so the correction is automatic. Conversely, if the correction is automatic then H_i is automatic. Write n_j=D*2^j+t. For all sufficiently large j, distinct successive sites are farther apart than any fixed offsets involved. If t+i != 0, evaluate at n=n_j: h(n-s)=h(2n+i)=0 because 2n_j+i=n_(j+1)+t+i, hence H_i(n_j)=-delta*e_j. If t+i=0, evaluate at n=n_j+s: h(n)=h(2n+i)=0 because the latter argument is n_(j+1)+2s; thus H_i(n_j+s)=-delta*e_j. In either case automaticity implies eventual periodicity along a fixed shifted exponential progression as above. This proves the claimed exact criterion for each i, including i=0,1,2. A bounded integer sequence is automatic iff all its output level sets are recognizable; hence for nonperiodic e at least one level set of each correction fails automaticity.

## 4. Explicit finite certificates

Each row here uses the corresponding previously established baseline. All t are strictly inside the interface, and the three local flip conditions and exclusion of reverse anchors are exact. [Replay](../sims/gap_scale_choice29.py) imports the original A103 standard-library certificate checker and uses its decoder, including conversion of the A29 gap-14 file. It checks the baseline gluing hypotheses, then checks the modified interface equations over their full finite domain and the free-site conditions. No SAT solver is required.

|s|t|delta|
|--:|--:|--:|
|14|-197|1|
|16|-13|-1|
|18|-30|1|
|20|-98|1|
|22|-174|-1|
|24|5|1|
|26|-206|-1|
|28|-115|1|
|30|-100|-1|
|32|-143|1|
|34|-53|1|
|36|-281|1|
|38|-115|-1|
|40|-198|1|
|42|-148|-1|
|44|-183|1|
|46|-223|1|
|48|-237|1|
|50|-244|1|
|52|-197|1|
|54|-10|1|
|56|-257|1|
|58|-280|1|
|60|-291|-1|
|62|-286|-1|
|64|-305|1|
|66|-307|-1|
|68|-237|-1|
|70|-336|-1|
|72|-138|-1|
|74|-137|-1|
|76|-370|-1|
|80|-188|1|
|84|-130|1|
|90|-177|1|

The new six rows are in the same format as A103. Their exact parameters and limiting slopes:

|s|p|q|R|C0|N|liminf|limsup|
|--:|--:|--:|--:|--:|--:|--:|--:|
|72|24|34|144|18|1260|41/58|29/41|
|74|29|41|148|13|1065|70/99|99/140|
|76|31|44|380|26|2300|53/75|75/106|
|80|12|17|200|34|1114|41/58|29/41|
|84|70|99|168|8|1660|239/338|169/239|
|90|70|99|180|8|1642|239/338|169/239|

They allow finite initial jumps before the forced value at s+1, just as the source literal equation permits. The discovery solver encoded integer thresholds and the two-step inverse constraints, first fixing the periodic pair and interface where possible, then synthesizing the seed. The exact verifier independently checks every finite hypothesis; the generic unbounded gluing theorem supplies the full equation. No claim of full kernel formalization of these new rows. Independent review requested; no additional original-solution count.
