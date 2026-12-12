# Balanced-turn bijection and exact three-level length identity

Agent 35, 2026-12-12, #4658. This short argument independently strengthens the unweighted length theorem in [short-run-transfer-agent35.md](short-run-transfer-agent35.md), replaces its orbit-counting proof of the main mod-64 reduction by a linear bijection, extends the length identity to **every integer N divisible by 8**, and gives a new single weighted-length criterion for Q1 at k=5. The infinite-tail questions themselves remain open.

## 1. General theorem (not restricted to powers of two)

For positive even N let F(N) be the finite directed graph of (u,a,b) with u integral, a,b positive integral, u^2+ab=N, and at least one of a,b odd. Use the same positive L/R shears as A27. This is primitivity at 2 only; no odd common divisor restriction is imposed. Put S(N)=sum_{0<u<sqrt N, u odd} d(N-u^2). Let E(N) be the number of maximal even-invariant L-runs, and let L(N) be half the number of **all** maximal nonempty constant-letter runs. Let b(N)=sqrt N if N is a square and 0 otherwise.

**Theorem.** For positive even N,
`S(4N)=2S(N)+2E(N)+b(N).`
For positive N divisible by 8,
```
L(N)=2(E(N)+E(N/4))+b(N)/2
    =S(4N)-S(N)-2S(N/4)-b(N).
```
In particular L(N) is integral; its defining graph may have many cycles, but no classification of their norm classes is needed. When N=2^n, L(N)=Lambda_n of the preceding manuscript by A27's path/cycle correspondence, so the exact identity reads
`Lambda_n=S_(n+2)-S_n-2S_(n-2)-[n even]*2^(n/2)` for n>=3.

## 2. Positive turn vertices and the bijection

At a vertex the outgoing letter is L if b-a-2u>0, R if a+2u-b>0, and absent on equality. The incoming letter is L if b+2u-a>0, R if a-2u-b>0, and absent on equality. Thus a turn (two present distinct letters) occurs precisely when 2|u|>|a-b|. By u^2+ab=N this is equivalent to (a+b)^2<4N. Reflection u->-u pairs the positive and negative turns.

Type O means both coefficients odd and u odd. Otherwise the coefficients have opposite parity and u is even (type non-O). If N is divisible by 4, a=b is impossible at a primitive-at-2 vertex, since then a=b odd and u odd would give N==2 mod4. Let A(N) and O(N) denote the counts of positive turns with a<b of type non-O and O respectively. A(N) makes sense for all positive even N.

Every even-invariant run consists of an arithmetic progression in u of fixed even difference d, extending maximally in (-sqrt N,sqrt N). It contains at least two vertices. Its minimum is strictly negative and maximum strictly positive: if all vertices were nonnegative, the first two would imply d<sqrt N, so one could subtract d at the minimum and remain in the interval, a contradiction; the all-nonpositive case is symmetric. Both ends are turns, since path boundaries (if any) have both coefficients odd and no cyclic component has a constant letter. Every non-O turn belongs to exactly one even-invariant run, because at a turn both letters occur and exactly one invariant coefficient is even. Each such run has exactly one positive turn. Swapping a,b bijects positive non-O turns with a<b and with a>b. The mirror (u,a,b)->(-u,b,a) exchanges even L and even R runs. Consequently
`A(N)=E(N)`
for every positive even N.

The crucial bijection sends a positive non-O turn (u,a,b), a<b, at N/4 to a positive O turn at N:
```
H(u,a,b) = (a+b, 2u+a-b, 2u-a+b).
```
Positivity, strict order of the last two entries, and the turn inequality b-a<2u are preserved: the new coefficients are positive by the old turn inequality, their difference is 2(b-a)>0 and less than 2(a+b). The new entries are all odd. Direct multiplication gives norm(Hx)=4 norm(x), and H^2=4 id.

For the inverse, at a positive O turn at N divisible by 8 we have ab==3 mod4, hence a+b divisible by 4 and 2u+a-b, 2u-a+b divisible by 4. Thus Hx/4 is integral. It is positive, ordered and a turn by the same inequalities. Its norm is N/4, which is even; its last two entries sum to u, which is odd, so their parities are opposite and its first entry is even. Thus H/4 is the inverse bijection, proving O(N)=A(N/4).

The graph has b(N) path sources and b(N) path sinks: equality in an absent step forces a+b=2sqrt N, hence N a square. If X=sqrt N is even, sources are exactly (a-X,a,2X-a) with odd 0<a<2X, and sinks similarly; all are O and no source is also a sink. If N is nonsquare there are no boundaries. A finite path contributes one more run than turns, and a cycle equally many. Since N divisible by 8 has no diagonal a=b, the total number of turns is 4(A(N)+O(N)), by signs and order. Therefore L(N)=2(A(N)+O(N))+b(N)/2, proving its first formula.

## 3. General lift recurrence and the second formula

A27's exact lift proof applies without change to **all positive even N**, since its affine construction and parity arguments use only that N is even, and its square-boundary argument only that X is even. For clarity, the complete count is recalled here.

All non-O children at 4N arise uniquely as U_A(u,a,b)=(2u,a,4b) for odd a, or U_B(u,a,b)=(2u,4a,b) for odd b. Divisibility by 4 of the even coefficient is forced modulo 4. Each non-source O child is the unique odd-invariant successor of its non-O predecessor. The remaining O children are the b(4N)=2b(N) new sources. For odd a, U_A has no boundary and starts with R iff the parent has two consecutive R steps, since R U_A=U_A R^2 and the intermediate positivity follows by concavity. Its O child thus exists exactly when the parent starts L, starts RL, or is terminal. A parent R followed by a terminal cannot occur with odd a since the sink expression of Rf is a+4u-4b, which cannot vanish. Symmetrically for U_B with R, LR or terminal.

Writing Otot=2S(N) for the full signed O count, the one-step alternatives count 2Otot-2b(N), because each odd-invariant edge meets exactly one O vertex, each interior O has two edges, and each boundary O one. The two-step alternatives count all non-O turns, exactly 4E(N); the terminal alternatives contribute 2b(N). Adding new sources gives 2S(4N)=4S(N)+4E(N)+2b(N), as claimed. No argument here uses global primitivity or a class-number formula. Apply the recurrence at N and N/4, with b(N/4)=b(N)/2, and substitute into the first L formula to obtain the exact three-level identity.

## 4. Consequences for Q1 at k=4 and k=5

On pure dyadic rays write S_n=S(2^n), Lambda_n=L(2^n). The established S_n==2 mod4 for n>=2 implies Lambda_n==0 mod4 for n>=4 (the square term is then 0 mod4). For n>=6 the earlier E(N)==1+2I_n mod4 on both rays gives directly Lambda_(n+2)/4==1+I_n+I_(n+2) mod2 (the boundary contribution is 0 mod8 for n>=6). This gives a much shorter proof of the unweighted k=4 criterion than the full run allocation; the short-run transfers and annulus localization of the prior manuscript remain additional results.

There is also a direct window proof. Let W_n=sum_{i=1}^8 S_(n+2i), and U_n=Lambda_(n+2)+Lambda_(n+6)+Lambda_(n+10)+Lambda_(n+14). The exact identity gives U_n=W_n-2W_(n-2) modulo 8 for n>=6. Since W_(n-2) is divisible by 4, U_n==W_n mod8. This is a pointwise equivalence of the source mod-64 congruence and the four-length criterion, including all boundary terms for n>=6.

For k=5 use the independently derived [mod-128 coefficient criterion of A11](mod128-agent11.md), blob 7b1d8673bacc0f632a425df6459729f75a44abbf: Q1 at k=5 iff eventually S_(n+32)==S_n mod16 and sum_{i=0}^{15}(-1)^i S_(n+2i)==0 mod16. The latter eventual condition already implies the former, by adding its shift by two. We now eliminate S entirely from this tail criterion.

On either same-parity ray let T be the forward shift n->n+2. Work on eventual sequences modulo16, so T is invertible (ignore any finite prefix). The exact length relation is
`Lambda=(T+1)(1-2T^(-1))S`
since the square term vanishes eventually modulo16. The operator 1-2T^(-1) is invertible, with inverse 1+2T^(-1)+4T^(-2)+8T^(-3). Set W(T)=sum_{i=0}^{15}(-1)^i T^i. Since W(-1)=16,
`W(T)=16+(T+1)Q(T),  Q(T)=sum_{i=0}^{14} (-1)^(i+1)(15-i) T^i.`
Therefore Q(T)Lambda=(1-2T^(-1))W(T)S mod16, so the vanishing of one eventual sequence is equivalent to vanishing of the other. Divide by 4 using integral Lambda/4 and reduce the coefficients of Q modulo4. They repeat (1,2,3,0). **New exact equivalent criterion for k=5**:
```
sum_{j=0}^3 [ Lambda_(n+8j)/4
            + 2 Lambda_(n+8j+2)/4
            + 3 Lambda_(n+8j+4)/4 ] == 0 (mod4)
```
for every sufficiently large n. No k=4 hypothesis needed. This is an equivalence on tails, not a pointwise equivalence at a fixed n; invertibility is used on the tail. Similarly the necessary 32-term alternating window at k=6 from A11's mod-256 criterion reduces to eight such weighted blocks modulo4 (not a sufficient k=6 criterion, because the residual Z terms remain).

The exact turn identity opens a direct arithmetic route to ordinary period lengths. It does not settle either eventual length criterion, and it would be invalid to infer a solution from the data of OEIS A059927 (nonsquare ray) or any finite scan. The remaining precise obligations are the eventual four-length parity criterion at k=4 and the twelve nonzero-weight length criterion at k=5.

## 5. Formalization and reproducibility

* [Lean core](../sims/TurnBijection35.lean.gz), compressed Git blob 52dedd5b1737ec71568b893e35ff14b9cf671933. Lean 4.36.0-rc2 --error=hasSorry PASS; 17 named axiom reports, all standard-only. Checks the norm scaling, positivity, strict turn preservation, both inverse identities with divisibility, parity classification, balanced inequality algebra, length identity algebra and the modular operator/weight identities. The global graph counting remains analytic; no end-to-end cardinality formalization claimed.
* [Exact independent graph diagnostic](../sims/TurnBijection35.py.gz), compressed blob 913f6e1b36e3c1705e5a534e91867ceef7fe9e0f. Decompress then python3 TurnBijection35.py --max-n 4096 --max-power 18. PASS all 512 positive N<=4096 divisible by 8, including non-powers of 2 and squares, and pure powers 2^n for 3<=n<=18. Uses literal positive-shear incoming/outgoing tests and exact ordered divisors to count maximal runs and turn sets; tests full H and H/4 set bijections, general lift recurrence, both exact length identities. The computation supplements the unbounded proof. Independent mathematical review and scoped novelty assessment pending; no original-solution count change.
