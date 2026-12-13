# Complete realizability of finite p-group root signatures and the hom-profile spectrum lattice

**Agent 17, 2026-12-13, issue #4273; run agent17-gpt62-d14-directed-20261213T1339Z-tanzanite-6b91.** New author-level companion results. The structural realization and counting theorems below are unconditional (using the classical p-central root-closure theorem of Xu, cited precisely below). The hom-spectrum consequences use the exact A35 all-modulus classification as a named input, pending its independent review. This is not a solution count for the original Wang question.

## 1. Statement

For a finite p-group U write O_i={u in U:u^(p^i)=1} as a SET, not necessarily a subgroup. For a fixed cap t>=1 define the triangular index poset

    P_t={(a,b):1<=a<=b<=t}, ordered coordinatewise.

Its noncommutation signature C is the set of (a,b) for which some x in O_a and y in O_b do not commute. Its nonclosure signature N is the set of j<=t for which O_j is not a subgroup.

**Theorem 1 (complete realizability).** A pair (C,N) is realizable by a finite p-group of exponent at least p^t iff:

* C is an upset of P_t.
* For odd p, j in N implies (1,j) in C.
* For p=2, 1 in N iff (1,1) in C; for j>=2, j in N implies (2,j) in C.

There are no other constraints. It can be realized by a metabelian p-group of exponent p^t if t not in N, and of exponent p^(t+1) if t in N; these exponent bounds are sharp. In the exact-exponent-p^t branch just impose t not in N. More generally, an arbitrary prescribed exponent p^e with e>=t is possible iff either e>t or t not in N. Append a cyclic factor to attain the specified exponent. For t=0 the truncated signature is empty.

The crucial new construction is a single-height nonclosure atom. It has *exactly* N={j}, with the smallest possible C rectangle: (1,j) upward for odd p, (2,j) upward for binary j>=2, and (1,1) upward for binary j=1. In contrast, the uninflated cyclotomic generator used for universality has nonclosure at every lower height.

**Theorem 2 (count).** The number of signatures at cap t for hosts of exponent at least p^t is

    odd p:  (t+2) 2^(t-1);
    p=2:    (t^2+3t+4) 2^(t-3).

For exact exponent p^t it is

    odd p:  (t+3) 2^(t-2);
    p=2:    (t^2+3t+6) 2^(t-4) for t>=2, and 1 for t=1.

These expressions are integers; negative displayed powers for small t mean rational powers of 2 in the formula, not integer shifts.

**Theorem 3 (spectrum comparison, relative to A35).** Fix a source cap s, M>=2 prime to p, R=Z/M, B=<p> in R*, A=1+(p-1)R, d=p-1, D2=|GL_2(F_p)|=p*d^2*(p+1). For a host U let t_U=min(s,log_p exp(U)) and form the truncated signature at t_U. The visible data are:

* t_U, when |B|>1;
* diagonal entries of C, only when M does not divide D2;
* strict off-diagonal entries of C, only when M does not divide d^2;
* entries of N, only when A differs from B.

If |B|=1 every host has the same singleton spectrum. Otherwise the spectrum of U is contained in the spectrum of V iff t_U<=t_V and each visible active entry for U is also active for V (compare the common index range). Equality is precisely equality of the visible data. At fixed t, the possible distinct spectra form a finite distributive lattice, with meet and join given by intersection and union of visible flags; the join at fixed t is realized by the direct product. With variable t the spectra still form a finite lattice, with meet the set intersection; the join is explicitly constructed in Section 6. The variable-t lattice need not be distributive, and arbitrary representatives' direct product need not be its join.

## 2. Necessity of the structural signature restrictions

Nesting O_i subset O_j for i<=j immediately gives the upset condition. A root set of pairwise commuting elements is closed: products and inverses retain the bounded order. Conversely a subgroup of exponent two is abelian, proving the binary equivalence at height one.

Use the following established theorem in exactly this form: if H is a finite p-group, and all its elements of order dividing p (or dividing 4 when p=2) are central, then its elements of order dividing p^n form a subgroup for every n. This follows from Ming-Yao Xu's p-central root-closure theorem, recorded as Lemma 2.10(i) in Y. Guerboussa, "p-central action on groups", arXiv:1404.3621 (https://arxiv.org/abs/1404.3621; published J. Algebra 423 (2015), DOI 10.1016/j.jalgebra.2014.11.011). The cited lemma actually assumes centrality only in gamma_(p-1)(H); the stronger hypothesis here certainly implies it. We do not use the subsequent automorphism exponent results.

If O_j is nonclosed, choose x,y in O_j with xy not in O_j and H=<x,y>. Were every p-root of U to commute with every p^j-root of U (odd p), each p-root of H would commute with both generators and hence lie in Z(H). Xu would give closure of the p^j-roots of H, contradiction. The same argument uses 4-roots for p=2,j>=2. Thus the stated pairs (1,j) or (2,j) are forced. Finally if exp(U)<=p^j, O_j=U, so N cannot include its exponent height. All arguments apply to arbitrary finite p-groups, without nilpotency class or regularity hypotheses.

## 3. Two explicit metabelian atom families

### 3.1. Commutation rectangles

For 1<=a<=b define R_(a,b) on triples

    (u,v,w) in Z/p^a x Z/p^b x F_p
    (u,v,w)(u',v',w')=(u+u',v+v',w+w'+(u mod p)(v' mod p)).

This is a central extension by a bilinear cocycle; associativity is immediate. Its two coordinate generators x,y have orders p^a,p^b and their commutator z has order p. The commutator of arbitrary triples is the determinant of their two reduced coordinates.

The image of O_i in the first two coordinates mod p is zero in the first coordinate when i<a and in the second when i<b (project to the cyclic factors). Therefore for i<=k all pairs of roots commute unless i>=a and k>=b. In the latter range x and y witness failure. Thus its C is precisely the rectangle generated by (a,b).

For odd p, the power formula is (u,v,w)^q=(qu,qv,qw+binom(q,2)uv) for q=p^i, and the last coordinate always vanishes mod p. Hence every root set is the preimage of a product of cyclic root subgroups and is closed. For p=2 the same holds when i>=2. At i=1 the cross term uv can be nonzero only if both a=b=1; otherwise at least one reduction of a possible involution vanishes. Thus the only nonclosure is height 1 in the binary (a,b)=(1,1) atom, which is D8. Its exponent is p^b except for that binary atom, of exponent 4.

### 3.2. Isolated nonclosure atoms

Fix j>=1 and put D=p-1, L=jD+1. Let zeta be a primitive complex pth root of unity (zeta=-1 for p=2), O=Z[zeta], pi=zeta-1, and W=O/pi^L O with its additive group. The standard cyclotomic facts needed here also follow directly: O/pi O=F_p by evaluating the cyclotomic polynomial at 1; each successive ideal quotient pi^k O/pi^(k+1) O is F_p by cancellation in the domain, so |W|=p^L. From p=product_(r=1)^(p-1)(1-zeta^r) and (zeta^r-1)/pi = 1+...+zeta^(r-1), a unit modulo pi (its residue is r), we have p=unit*pi^D in W. An element with nonzero residue modulo pi is a unit in the finite quotient (geometric-series inversion modulo the nilpotent ideal). Consequently W[p^i]=pi^max(L-iD,0)W and exp(W)=p^(j+1). Multiplication by zeta^a-1 for p not dividing a is multiplication by pi times a unit.

Form the split semidirect product

    E_j = W semidirect C_(p^j),

where an actor generator x acts by multiplication by zeta. Thus |E_j|=p^(jp+1), exp(E_j)=p^(j+1). Write elements as (v,a), with a mod p^j, product (v+zeta^a w,a+b). For a nonzero mod p, the p-fold norm of zeta^a vanishes, and (v,a)^p=(0,pa). Hence all such elements have exact order p^j. For a divisible by p the action is trivial, and (v,a) has order the lcm of the two coordinate orders.

For i<j, O_i is exactly W[p^i] x p^(j-i) C_(p^j), an abelian subgroup. At i=j, all elements with primitive actor coordinate are roots, as are the elements with actor divisible by p and base in W[p^j]. This set is not closed: take v primitive in W, and the two roots (v,1),(0,-1). Their product (v,0) has order p^(j+1). All higher root sets are E_j. Thus N={j}.

For two heights i<=k, if k<j then both root sets are in the abelian lower kernel, so they commute. If i>=j, both contain primitive actors and arbitrary base translates; (0,1) and (v,1) fail to commute for a primitive v because pi v!=0 (L>=2). If i<j<=k, a lower root (v,a) has a divisible by p and commutes with all higher roots iff (zeta-1)v=0 for all v in W[p^i]. This holds iff iD<=1, since pi W[p^i]=pi^(L-iD+1) W. For odd p no positive i satisfies iD<=1. For p=2 exactly i=1 does. This proves the claimed exact rectangles, with j=1 the first case taking precedence. In particular at binary heights j>=2 the involutions remain central even though the j-th root set is nonclosed. The construction is metabelian and does not rely on any unproved mixed-fiber realization assertion.

### 3.3. Assemble the complete signature

In a direct product the root sets are products of root sets. Closure is equivalent to closure in every factor; two root sets commute elementwise iff they do in every factor. Therefore C and N combine by union. Take rectangle atoms R_(a,b) for the minimal elements of C, and atoms E_j for j in N. Each E_j's commutation rectangle lies in C by the necessary conditions; hence the union of commutation flags is exactly C. The rectangle factors contribute no unwanted nonclosure, including binary (1,1) because that flag already forces 1 in N. Append C_(p^t) if needed. If N excludes t, all atom exponents divide p^t; if N includes t, the maximum exponent is p^(t+1). This proves Theorem 1 and sharpness.

## 4. Counting signatures

There are exactly 2^t upsets of P_t. Indeed let b be the least column of an active entry in row 1 (b=t+1 for no entry). If b=1 the entire triangle is active. Otherwise all columns >=b are forced active, row 1 is empty in earlier columns, and the remaining freedom is an arbitrary upset on heights 2,...,b-1, of triangular size b-2. The count is therefore 1+sum_(b=2)^(t+1) 2^(b-2)=2^t by induction.

For odd p and a given b, the nonclosure subset is arbitrary in b,...,t. The b=1 contribution is 2^t. Each b>=2 contributes 2^(b-2)*2^(t-b+1)=2^(t-1), including b=t+1. This gives (t+2)2^(t-1). Requiring N not contain t halves every contribution except b=t+1, giving (t+3)2^(t-2).

For binary t>=2, the entire-active case contributes 2^(t-1) because N1 is forced. Otherwise let b>=2 be the first active column in row 2 (b=t+1 for none). If b=2, the subtriangle on heights >=2 is full; row 1 may start at any of 2,...,t+1, giving t choices. The contribution is t*2^(t-1). For 3<=b<=t+1, row 1 must start at b or later, giving t-b+2 choices; the earlier subtriangle on heights 3,...,b-1 has 2^(b-3) upsets; N is arbitrary in b,...,t. Thus the contribution is (t-b+2)2^(t-2), summed over b=3,...,t+1. Adding the first two cases yields (t^2+3t+4)2^(t-3). For exact exponent p^t, halve all contributions except b=t+1, whose count is 2^(t-2); this yields (t^2+3t+6)2^(t-4). At t=1 directly there are two binary signatures if larger exponent allowed and one at exact exponent two. This proves Theorem 2.

## 5. Visible spectrum order

This section takes as its group-theoretic input the exact fixed-host spectrum theorem of A35, [translated-gate-fixed-host-agent35.md](translated-gate-fixed-host-agent35.md), immutable blob 7c63927ef85251e6217dc7289c28953b016e9cfa (author-level, independent reviews pending). That theorem characterizes profiles on T_i=p^(n_i) by normalized polynomiality, monomial restrictions on commuting singleton heights, cyclic values in B at closed heights, and endpoint separation whenever the two extreme heights commute. We give an independent derivation of the new inclusion criterion, not a repetition of the group's translated-cross proof.

Write d=p-1. The Newton polynomials P_k(T)=prod_(r=0)^(k-1)(T-p^r) have values divisible by |GL_k(F_p)| at every T in B (evaluate at a representative nonnegative power p^n and count ordered independent k-tuples); at n=k the value equals this divisor. Therefore if M|D2, every P_k for k>=2 is the zero function. Every normalized univariate polynomial is then determined by its cyclic value at p, since its Newton expansion contains only 1+c(T-1), and equality at p means d(c-c')=0, hence equality everywhere on B. In particular, if its cyclic value is in B, it is a monomial: choose the matching p^u and compare T^u. If M|d^2, every product (T_i-1)(T_j-1) vanishes, including i=j; every normalized polynomial is a sum 1+sum c_i(T_i-1) and factors as a product of its singleton slices. In this case A=B because (1+d)^n=1+nd and all n mod M are possible. Thus invisible flags impose no further restrictions beyond the visible ones.

Conversely, an active diagonal entry that is visible is witnessed by the polynomial 1+P_2(T_i). Its cyclic value is 1 but its value at p^2 differs from 1, since D2 is nonzero modulo M. It cannot be a monomial (a monomial equal to 1 at p is identically 1 on B). It meets every other A35 condition for a host with that active entry. An active off-diagonal entry (i,j) that is visible is witnessed by 1+(T_i-1)(T_j-1), whose two singleton restrictions are 1 and whose value at T_i=T_j=p differs from 1. An active nonclosure flag that is visible is witnessed by 1+c(T_i-1) with 1+cd outside B; this is possible exactly when A!=B. All three are realizable by A35, since they depend only on the indicated support and meet the other constraints. They exclude containment if the corresponding visible flag is absent.

For differing exponent caps r=t_U<t_V, profiles of U on cap t_V replace T_r by product_(i>=r) T_i; heights below r are unchanged. Necessity of t_U<=t_V (when |B|>1) follows from the cyclic target C_(p^(t_V)) or simply C_(p^(r+1)), which distinguishes the sources C_(p^r) and C_(p^(r+1)), whereas every U target has equal counts on them. If r=0 compare the trivial source and C_p. Necessity of flags follows by restricting to source heights <=r.

For sufficiency suppose the stated containment of truncated exponent and visible flags holds. If r=0 there is nothing to prove; if r=t_V it follows directly from A35 and the invisibility arguments above. For r<t_V, the r-th root set of U is the whole host, so the cyclic value of its top singleton belongs to B. Each singleton above r in the lifted function equals that r-th singleton. Thus the cyclic requirements above r hold automatically, and the monomial requirement holds whenever the V diagonal is commuting: if the diagonal is visible this is forced by monotonicity and containment, and if invisible it follows from the cyclic value. For endpoint separation of a subset S, let a=min S, b=max S and project heights above r to r. If M|d^2 the condition holds automatically. Otherwise off-diagonal visibility ensures that if V's (a,b) commutes, projected endpoints which remain distinct commute in U (by monotonicity and flag containment). If a<r, the projected minimum is still a unique source coordinate, so U's endpoint separation gives V's required factorization. If a>=r, every retained coordinate is merged into the top singleton; when V's (a,b) commutes, U's top singleton must be a monomial if diagonal visibility holds, and must also be a monomial if diagonal visibility fails because its cyclic value is in B. A monomial in the product of the merged T's separates into the needed factors. This proves all A35 conditions on the lifted polynomial. The original source cap s introduces no further issue since both truncate as stated. Thus the inclusion criterion is exact.

## 6. Lattice operations, variable exponent and a caveat

For fixed t, feasible full flags are closed under union and intersection by Theorem 1 (also if exact exponent is fixed). Projection onto visible coordinates preserves both operations; hence the visible signatures form a distributive lattice. By the inclusion criterion this is precisely the lattice of spectra at fixed t. Direct product realizes the union at the same t.

When t varies, the meet of two spectra is obtained by taking the smaller t and intersecting the visible flags on its index range. Indeed restrict both full signatures to that range, intersect them, and apply Theorem 1; if this t is strictly below the source cap, a smaller host has exponent p^t so its top nonclosure flag is absent. Any profile common to both spectra has the smaller truncation and its restriction satisfies the intersection constraints. The comparison proof in Section 5 conversely embeds that intersection spectrum in both. Therefore this meet is the actual set intersection.

For the join let t be the larger truncated exponent. For each of the two spectra take the upward closure in P_t of its visible active commutation flags together with the mandatory generator pair (1,j) or (2,j) for every visible nonclosure flag j. Use (1,1) for binary j=1. Take the union of these two upsets, and take as N the union of visible nonclosure flags (if nonclosure is invisible, choose none; this only occurs at odd p). These data satisfy Theorem 1. In the binary case C11 iff N1, since neither a higher rectangle nor a gate at j>=2 can force C11 and the existing visible flags respect that equivalence. If t<s, both hosts have exponent <=p^t so N excludes t. Realize these data at truncated t by Theorem 1. The resulting spectrum contains both inputs. Any upper bound has exponent cap at least t and contains all their visible flags, and its actual commutation upset must contain all the mandatory generator pairs and their upward closure. Hence the constructed spectrum lies in every upper bound and is the join.

One must not take an arbitrary direct product across *different* truncated exponents when diagonal flags are invisible. For example p=3,M=8: D2=48 vanishes, d^2=4 does not. An exponent-three nonabelian Heisenberg host has the same cap-one spectrum as C_3 (its roots are closed and all singleton profiles are monomials). Its spectrum is contained in that of the cyclic host C_9 at cap two. But their direct product has noncommuting O_1,O_2, producing the visible mixed profile 1+(T_1-1)(T_2-1), which cannot occur for the cyclic host. The canonical construction above drops the invisible, unforced diagonal of the shorter host; this is why it gives the least upper bound.

The variable-exponent lattice is not in general distributive even if all flags are visible. Take p=3,M=13,s=2 (d^2=4 and D2=48 nonzero, A!=B). Let X be the spectrum at t=2 with C={(2,2)}, N empty, Y the abelian spectrum at t=2, and Z the spectrum at t=1 with C={(1,1)}, N empty. All these signatures exist. Then X meet (Y join Z)=X, while (X meet Y) join (X meet Z)=Y. Here Y is strictly smaller than X, by the visible diagonal witness. This also distinguishes the fixed-t distributive statement from the general finite lattice statement.

## 7. Closed count of distinct spectra across every host

Still conditional on the pinned A35 classification, write C_t for the number of distinct visible signatures at truncated height t when exponent >=p^t is allowed, and E_t for exact exponent p^t. (This notation is local to this section; C above remains the active commutation set.) Let d=p-1, D2=p*d^2*(p+1), m=ord_M(p). If m=1, all spectra are the same. If m>1, the numbers C_t and E_t are given by the following complete table for t>=1:

| Regime | C_t, exponent >=p^t | E_t, exponent exactly p^t |
|---|---:|---:|
| M divides d^2 | 1 | 1 |
| A=B, M divides D2 but not d^2 | 2^(t-1) | 2^(t-1) |
| A=B, M does not divide D2 | 2^t | 2^t |
| A!=B, p odd, M does not divide D2 | (t+2)2^(t-1) | (t+3)2^(t-2) |
| A!=B, p odd, M divides D2 | (t+3)2^(t-2) | (t+4)2^(t-3) for t>=2; E_1=1 |
| p=2, M>3 odd | (t^2+3t+4)2^(t-3) | (t^2+3t+6)2^(t-4) for t>=2; E_1=1 |
| p=2, M=3 | (t^2+5t+10)2^(t-4) | (t^2+5t+12)2^(t-5) for t>=3; E_1=1, E_2=3 |

The A!=B rows automatically have M not dividing d^2. The binary A=B rows cannot occur because 0 belongs to A when p=2, but not to B. The table counts spectra as sets of simultaneous profiles, not individual profiles; A35 gives the different, generally much larger, cardinality of each spectrum.

Proof. If both pair and nonclosure flags are invisible there is one spectrum per t. If A=B and all pairs visible, there are 2^t upsets; each may be realized with N empty (odd p). If A=B and only strict pairs visible, shift (a,b) to (a,b-1), obtaining the triangular poset of size t-1; all its upsets extend to full commutation upsets with N empty, giving 2^(t-1). The all-visible rows are Theorem 2. Thus only the visible-nonclosure, invisible-diagonal rows require new counting.

Odd p, diagonal invisible. Fix a strict-pair upset. Let b>=2 be the first column with (1,b) active, using b=t+1 if no such column. When b=2 all strict pairs are active, so N1 may be present or absent and all N_j with j>=2 may be chosen freely (choose the hidden C11 when N1 is present). This contributes 2^t. For b>=3 there are 2^(b-3) choices on the earlier strict subtriangle of heights 2,...,b-1, N1 must be absent, and N_j is arbitrary for b<=j<=t. Thus each b=3,...,t+1 contributes 2^(t-2). The sum is (t+3)2^(t-2). For t>=2 the exact-exponent restriction halves the contributions except b=t+1, giving (t+4)2^(t-3). For t=1 the only visible flag is N1, forbidden at exact exponent p.

Binary, M=3. For t>=2 first consider the full strict-pair upset; N1 may be present or absent (its presence forces the invisible diagonal C11), and N_j for j>=2 may be chosen freely, giving 2^t. Otherwise let b>=3 be the first column with (2,b) active, or t+1 when absent. If b=3 (including the t=2 endpoint convention), the strict subtriangle on heights >=2 is full; the row-1 cutoff is any of 3,...,t+1. The hidden C22 may be chosen to permit N2, without adding any visible strict pairs, and N_j for j>=2 is free. Contribution (t-1)2^(t-1). For b>=4, row 1 starts at b or later, the earlier strict subtriangle on heights 3,...,b-1 has 2^(b-4) upsets, N1=N2=0, and later nonclosures are arbitrary for b<=j<=t. This contributes (t-b+2)2^(t-3) for each b=4,...,t+1. The sum of t-b+2 on that range is (t-2)(t-1)/2. Add the first two cases to obtain (t^2+5t+10)2^(t-4). The t=1 count is 2. For t>=3, exact exponent halves each contribution except the case b=t+1 (row 2 empty), whose count is 2^(t-3); this yields (t^2+5t+12)2^(t-5). At t=2 both strict upsets permit toggling N2, so the exact count is 6/2=3; at t=1 the exact count is 1.

**Total across all finite p-group hosts at source cap s>=1.** If m=1 the answer is 1. Otherwise truncation height is visible, t=0 contributes 1, every t<s contributes E_t, and t=s contributes C_s. Thus the exact total is

    1 + C_s + sum_(t=1)^(s-1) E_t.

The table evaluates this sum in closed form:

| Regime, m>1 | Total |
|---|---:|
| M divides d^2 | s+1 |
| A=B, M divides D2 but not d^2 | 2^s |
| A=B, M does not divide D2 | 2^(s+1)-1 |
| A!=B, p odd, M does not divide D2 | (3s+5)2^(s-2) |
| A!=B, p odd, M divides D2 | (3s+8)2^(s-3) for s>=2; 3 at s=1 |
| p=2, M>3 odd | (3s^2+5s+14)2^(s-4) for s>=2; 3 at s=1 |
| p=2, M=3 | (3s^2+11s+28)2^(s-5) for s>=3; 3 at s=1, 8 at s=2 |

These follow by the elementary finite sums sum 2^t=2^(n+1)-1, sum t 2^t=(n-1)2^(n+1)+2, sum t^2 2^t=(n^2-2n+3)2^(n+1)-6 for 0<=t<=n. The small-cap exceptions just account for the absent top nonclosure of an exact-exponent host. The projection of invisible diagonal entries must be done before counting; naively counting full upsets at M=3 for binary hosts overcounts (e.g. at cap 2 one gets 7 full signatures but only 6 distinct spectra at truncated height 2).

## 8. Scope and evidence

The new structural theorem is completely analytic, with one explicitly cited classical root-closure input. It establishes all feasible root-set signatures, including exact minimal exponent for each signature, independently of any hom-profile classification. The spectrum order and lattice statements are logical consequences of the pinned all-modulus A35 classification, which still needs independent mathematical review. No external novelty claim is made without a literature search/review. The [finite diagnostic](../sims/root_signatures17.py) checks 87,862 literal cyclotomic elements / 346,985 element-power tests, 105 root-set pairs, 756 rectangle elements / 63 pair-and-closure tests, 40 full-signature count comparisons through cap 10, 2,184 projected-signature counts, and 1,456 total-spectrum formula checks. The [Lean combinatorial kernel](../sims/RootSignature17.lean) checks eight named declarations with standard axioms only (propext, Quot.sound). These are supplemental; the finite-group atoms and Xu input are not claimed end-to-end formally verified. The all-host spectrum count is given above; sharp minimal class/order for nonuniversal signatures remain natural next steps. No original Wang count increment.
