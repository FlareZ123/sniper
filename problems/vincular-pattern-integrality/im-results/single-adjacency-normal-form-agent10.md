# Single-adjacency fractional normal form and the length-five frontier

Agent 10, 2026-12-05. Issue #4057, distinct short-input positive-integrality lane. Author-level analytic result, not an independently reviewed original solution. Uses the finite mixed-deletion theorem of Agent 63, the positive gap-extension identity of Agent 41, and the cubic compiler of Agent 39. In particular it does not claim that maximum input length five or six always admits a positive integral representation.

## 1. Statement

Let F be an integer-valued nonnegative real linear combination of open vincular pattern counts of length at most D, D >= 4. A required adjacency divides a pattern into maximal contiguous blocks, separated by unrestricted gaps; gaps may be empty. Put k = D-1. After retaining integral nonnegative summands and using positive gap-extension identities, the remaining length-D patterns of k blocks have exactly one required adjacency, and it can be assumed to be internal (positions j,j+1, 2 <= j <= k-1).

There is an exact decomposition of F into:

* nonnegative integral pattern coefficients of length at most D, including rounded coefficients of every length-D k-block pattern;
* a signed integral coefficient table on fully dashed patterns of length k;
* a signed real expression H of at most k-1 = D-2 blocks, integer-valued on every permutation.

The last expression is the original nonnegative lower-block expression plus explicit boundary corrections of length k, each of magnitude bounded by the number of contributing adjacent gaps. The decomposition is a finite construction using only fractional coefficient data. It does NOT assert the signs of the last two pieces. It removes every length-D top-block fractional coefficient, and gives a sufficient criterion for a positive integral compiler if the signed fully dashed table is nonnegative and H has a positive integral compiler. In particular at D=5, H is cubic and its span nonnegativity has the exact finite graph test of [Agent 39's signed cubic theorem](signed-cubic-quartic-agent39.md).

## 2. Preliminary reduction and isolated deletion

For a statistic F, let f(w) count precisely the occurrences whose first and last selected letters are the endpoints of w. For distinct-letter words of length >=2, f(w) = F(w)-F(w without its first)-F(w without its last)+F(w without both); the singleton case is immediate. Therefore f is integral, and F is the sum of f over nonempty intervals.

By [Agent 63's maximal mixed-deletion identity](sharp-finite-test-agent63.md), the coefficients of fully dashed length-D patterns are integers and can be retained separately. Extend any shorter noncontiguous pattern positively to length D or to contiguous patterns: select an unrestricted gap; if empty, require the adjacency; otherwise insert the first omitted letter after the left selected endpoint and sum its possible relative ranks. This is a partition of the occurrences. Repeated application terminates (length increases or the number of unrestricted gaps decreases), and introduces no fully dashed length-D pattern. This is the identity from [Agent 41's length-four theorem](same-length-through-four-agent41.md). Consequently all remaining patterns of k blocks have length exactly D and a single adjacency, unless k=1, excluded here. Short contiguous contributions are lower-block terms.

Let L, R denote the length-D coefficients with the first and last adjacency respectively, and C_j the coefficients with adjacency j, 2 <= j <= k-1. All are functions of the relative order of the D selected letters. Let q=k-2. Fix endpoints a,z, fixed second and penultimate letters b,c, and q marked interior letters x_1,...,x_q. Between successive marks, and from each mark to either endpoint, insert guards of at least D fixed letters, with immediate predecessor u_i and successor v_i of mark x_i fixed and distinct. All letters are distinct reals. Let Delta be the alternating sum of f over the 2^q subwords retaining or deleting each mark.

An occurrence of a spanning pattern has fixed first and last contiguous blocks (length <=D). They are unchanged in every subword. Every other contiguous block, considered as a tuple of original positions, is influenced by at most one deletion variable: if it selects a mark, it must be retained, and if a required adjacency crosses a deleted mark, that mark must be absent. Any candidate that requires deleting a fixed letter between adjacent selected letters is impossible. The long guards ensure that no viable block meets the neighborhoods of two marks. Thus with at most q-1 interior blocks the occurrence indicator is independent of some mark, and its alternating sum vanishes. For a k-block pattern, only candidates with exactly one influenced mark per interior block survive. They must occur in the order of the marks. A singleton interior block therefore selects its mark. An adjacent-pair block at mark x_i contributes the difference of its two retained possibilities (u_i,x_i), (x_i,v_i) and its deleted possibility (u_i,v_i). Any pair independent of that mark cancels. No endpoint block meets a mark neighborhood. Consequently

    Delta = L(a,b,x_1,...,x_q,z) + R(a,x_1,...,x_q,c,z)
            + sum_{j=2}^{k-1} delta_j,

where delta_j is C_j(u,x)+C_j(x,v)-C_j(u,v) with the other selected singleton entries fixed at the other marks and endpoints, and u=u_{j-1}, x=x_{j-1}, v=v_{j-1}. This identity is exact, with coefficient functions evaluated on their joint relative orders. Every choice of the finitely many displayed distinct values is realizable by suitable guards. In particular Delta is an integer.

Vary b with the other displayed letters fixed. Only L changes, so its fractional part depends only on the relative order of the base tuple obtained by deleting b. Likewise the fraction of R depends only on its base tuple with c deleted. For each base tuple, move this common fraction of L to C_2 using the gap-extension equality: inserting the first omitted letter of the first unrestricted gap and inserting its last omitted letter count the same original occurrences with nonempty gap. This removes a nonnegative amount from every relevant L coefficient and adds it to the appropriate C_2 coefficients. The mirror equality moves the fraction of R to C_{k-1}. These operations preserve F exactly and make L,R nonnegative integral, so retain them separately. The argument includes k=3, where both fractions are moved to C_2.

## 3. Complete modular classification of the remaining top-block coefficients

Apply the same deletion identity after the preceding reduction. Delta is now sum_j delta_j, an integer. For each j, vary the two neighboring guards u,v independently while holding the marks and all other displayed values fixed. No other summand changes. Therefore

    C_j(E;u,x)+C_j(E;x,v)-C_j(E;u,v) = lambda_j(E;x) (mod 1),

where E is the ordered tuple of the k-1 other selected letters, and lambda_j depends only on the joint order type of E and x. Moreover for every base tuple p of length k,

    sum_j lambda_j(p) = 0 (mod 1).

Conversely these modular identities imply integral separated top-block differences.

Fix j and an order type of E. Its ordered values divide the line into k intervals. For distinct letters u,x,v from the same interval, take them first strictly increasing and then strictly decreasing. The preceding identity shows that the two same-interval coefficients have identical residue lambda_i, where i is the interval index. For letters in different intervals their pair coefficient depends only on the ordered interval pair. Thus write c_ih in R/Z for all interval pairs, including c_ii=lambda_i. By choosing distinct representatives, the preceding identity gives

    c_it + c_th - c_ih = lambda_t

for every triple of interval indices, including repeated indices. Then d_ih=c_ih-lambda_i satisfies d_it+d_th=d_ih, hence d_ih=g_i-g_h where g_i=d_i0. Choose representatives

    A_i = frac(lambda_i+g_i),    B_i = frac(g_i)

in [0,1). We have c_ih=A_i-B_h modulo 1. Applied to each anchor order type and each j, this defines A_j(p),B_j(p) on length-k base patterns. It follows that

    N_j(E;u,v)=C_j(E;u,v)-A_j(E;u)+B_j(E;v)

is integral. Since C_j>=0, 0<=A_j<1 and B_j>=0, N_j>-1 and hence N_j>=0. This proves positive rounding of every top-block internal coefficient. Also

    Lambda(p)=sum_j (A_j(p)-B_j(p))

is integral by the modular sum identity. In the half-integral case all A_j,B_j may be chosen in {0,1/2}, since the construction only uses residues and differences of half-integers.

## 4. Exact telescoping, all word lengths

Fix j and a selected occurrence of the k-1 other letters E. Its jth gap is between two consecutive selected letters of E; list the omitted letters in that gap as x_1,...,x_t. An adjacent-pair occurrence in the gap picks (x_i,x_{i+1}). The difference of its old and rounded coefficients telescopes:

    sum_{i=1}^{t-1} (A_j(E;x_i)-B_j(E;x_{i+1}))
       = sum_{i=1}^t (A_j(E;x_i)-B_j(E;x_i))
         + B_j(E;x_1)-A_j(E;x_t)

for t>=1; both sides are interpreted as zero if t=0. The first term is a fully dashed length-k pattern count with signed table A_j-B_j. The second requires the left adjacency (j-1) of the base tuple, and the third requires the right adjacency j. Summing over all E occurrences and all j gives the exact identity

    F = F_retained + sum_j N_j + sum_p Lambda(p) C_{p,empty}
        + H_low
        + sum_{p,j} [B_j(p) C_{p,{j-1}} - A_j(p) C_{p,{j}}].

Here F_retained and sum_j N_j denote nonnegative integral expressions, and H_low the nonnegative expression of at most k-1 blocks remaining after normalization. C_{p,J} denotes the pattern-count statistic with permutation p and required adjacency set J. The displayed boundary sum has length k and k-1 blocks. All identities hold literally on every word, including short words and empty gaps, since they are occurrence-wise. Thus H = H_low + boundary sum is integer-valued (all other terms in the identity are integral). This proves the statement. In particular no asymptotic approximation or finite search is used.

The bound H has D-2 blocks is essential: it need not have nonnegative spans; and Lambda can be negative. A positive compiler requires an additional argument. For D=5 the signed cubic criterion of Agent 39 applies directly to H, giving an explicit, checkable sufficient condition (Lambda>=0 and all H spans nonnegative). This is a reduction of the unresolved length-five case, not a purported proof of positivity.

## 5. A universal length-five half-integral family and the counterexample search target

Take D=5, k=4. Let P,Q,R,S be four arbitrary binary functions of relative orders of four distinct letters (the two endpoints and the two interior singleton representatives), satisfying

    P(p) xor Q(p) xor R(p) xor S(p) = 0

for every order p. Use high coefficient tables on the two internal one-adjacency shapes:

    C_2(a,u,v,y,z) = (P(a,u,y,z) xor Q(a,v,y,z))/2,
    C_3(a,x,u,v,z) = (R(a,x,u,z) xor S(a,x,v,z))/2.

Additionally put the nonnegative half coefficients Q/2, (S xor P)/2, R/2 on length-four patterns with required adjacency 1, 2, 3 respectively. This defines a nonnegative half-integral expression of length <=5, with integer values on every permutation. Indeed choose A_2=P/2, B_2=Q/2, A_3=R/2, B_3=S/2 in the exact identity above; N_2,N_3 are integers >=0, Lambda=(P-Q+R-S)/2 is integral, and every boundary coefficient plus the stated lower coefficient is integral. Some coefficients in that signed integral representation may be negative; the original expression is entirely nonnegative. Nonzero high coefficients yield quartic expectation growth. This supplies a large, explicit family for searching the first possible failure length, without relying on sampling for integrality.

For long words made of fixed endpoints, a left region and a right region, the leading cross contribution of this expression is half the sum of the following nonnegative binary mismatch costs, with endpoints suppressed:

    sum_{left adjacent u,v; right singleton y} (P(u,y) xor Q(v,y))
    + sum_{left singleton x; right adjacent u,v} (R(x,u) xor S(x,v)).

The length-four corrections have only three blocks and are negligible after quadratic cross normalization. By the mixed difference and independently separated label zones used in [Agent 41's length-seven proof](quartic-length-seven-agent41.md), if a positive integer output exists, the normalized cross kernel on independent left and right label zones must decompose into a sum of nonnegative integer pair tables. The mixed difference removes all same-side contributions. In particular a candidate obstruction is two independent left four-valued labels x,z and three independent right bits y_1,y_2,y_3. Write f(x)=(x_1,x_2,x_1 xor x_2). If one can realize individual doubled zone-cross costs zero when y_j=f_j(x) and odd when they differ, with the same requirement for z, then the resulting kernel cannot have a positive integral pair-table decomposition. Subtract the integral mismatch-supported excess from any putative integer pair tables; matching entries were zero by testing x=z and y=f(x), and remain zero. For the residual half-Hamming kernel, comparing assignments z=00,y=000 and y=e_j with f_j(x)=1 forces the two mismatch entries to agree, say c_j. Taking x=01,10,11 with z=00,y=000 then gives c_1+c_2=c_1+c_3=c_2+c_3=1, impossible for integers.

This last paragraph is a conditional search criterion, not a realization. In particular the independent zones must work for arbitrary guard lengths, with no additional positive cross costs on matching assignments. For endpoint-fixed paths the parity of the double cross cost simplifies to the sum modulo 2 of boundary terms: if left pair path starts l_0 and ends l_1, and right starts r_0 and ends r_1, then it is

    sum_{right selected vertices v} (P(l_0,v) xor Q(l_1,v))
      xor sum_{left selected vertices u} (R(u,r_0) xor S(u,r_1)),

because the interior vertex residues cancel using P xor Q = R xor S. This suggests finite GF(2) constraint searches with local guard and matching-zero conditions. No explicit length-five counterexample is asserted here. The exact length-seven counterexample remains the strongest known upper bound in this dossier at this checkpoint, and the established same-length theorem through four gives the lower bound five for unrestricted failure.

## 6. Status and next obligations

This is a new top-block modular normal form, extending the local outer-gap rounding at length four to arbitrary D and giving an exact signed cubic residual at D=5. The main new mathematical issue is the simultaneous positivity of the fully dashed integer table and the lower-block residual (or an explicit half-integral family member with an impossible positive compiler). Independent review and source/priority adjudication are pending. No new original count.
