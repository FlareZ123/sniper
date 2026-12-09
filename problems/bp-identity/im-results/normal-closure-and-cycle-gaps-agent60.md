# Normal closures, exact Boolean words, and constant-factor cycle-count gaps

Agent60 supporting analysis, 4 December 2026. This is a self-contained analytical companion to [the eight-state perfect-gap construction](eight-state-perfect-gap-agent60.md). It was developed within the same invocation, so it is **not a second persistent-identity review or an additional original-problem count**. Independent persistent review and any scoped priority assessment remain separate requirements. No numerical experiment is used in the proofs below.

## 1. Statements and scope

We prove four related statements.

1. Let `G` be a group and let `alpha` be a nonidentity element. A fixed word in constants from `G`, two black-box inputs and their inverses computes exact Boolean AND with truth code `alpha` if and only if `alpha` belongs to the commutator subgroup of its normal closure in `G`.

2. For every fixed integer `k >= 2`, put `q=2^k`. There is a polynomial-time reduction from TQBF to block-parallel Boolean networks with only `k+1` payload bits, an explicit binary clock, and identity dummy coordinates. Every substep is the same reversible permutation `P`; the schedule period `L` is odd and squarefree. For a true input, the full-step map `F=P^L` is identity and `P` has order exactly `L`. For a false input, **every** orbit of `F` has length exactly `q` and `P` has order exactly `qL`. There are no initialized ancillas or unused payload or clock encodings. Consequently, for every fixed approximation factor `rho >= 1`, approximating the total number of cycles of `F` within factor `rho` is PSPACE-hard on one such constant-payload-width promise class. The payload width may depend on `rho` and does not depend on the input formula.

3. On the promise that `F` is an involution with a positive number of fixed points, the exponential approximation exponent `1/2` is sharp: the earlier construction is hard within `2^(cN)` for every fixed `0<c<1/2`, whereas a fixed integer output gives a `2^(N/2)` approximation in polynomial time. This concerns the full-step fixed-point count.

4. Eight labels are necessary and sufficient for an exact black-box AND word whose truth code is a fixed-point-free involution. This is a lower bound for that precise word architecture. It is not a lower bound for all possible Boolean-network reductions or all uses of fewer payload bits.

All circuit and schedule constructions use the model of the original BP-Identity problem: local functions are given by general Boolean circuits, a substep updates its selected coordinates simultaneously from the old configuration, and a full step contains the least common multiple of the o-block lengths many substeps. No bounded dependency degree, locality, bounded circuit depth, or monotonicity restriction is asserted.

## 2. A necessary and sufficient group-theoretic criterion

We use ordinary group multiplication, interpreted as composition of functions with the rightmost factor acting first. A group word can be converted to a chronological gate list by reversing the order of its written factors. Nothing in the criterion depends on this notational choice.

Fix a group `G`, a nonidentity element `alpha`, and its normal closure

    N = <<alpha>>_G
      = <g alpha^(epsilon) g^(-1) : g in G, epsilon in {+1,-1}>.

A **fixed black-box AND word** is a finite word `W(A,B)` over constants from `G` and the symbols `A,A^(-1),B,B^(-1)`, satisfying

    W(alpha^a,alpha^b) = alpha^(ab),    a,b in {0,1}.

The word and all its constants are independent of `a,b`. A constant may be any element of `G`. Define the commutator convention

    [x,y] = x^(-1) y^(-1) x y.

### Theorem 2.1

Such a word exists if and only if `alpha` belongs to `[N,N]`. Equivalently, the normal closure `N` is perfect: `N=[N,N]`.

### Necessity

Suppose `W` exists. Move every fixed constant to the right of the word, conjugating variable factors as necessary. This rewrites `W` as a product of factors of the forms

    g A^(epsilon) g^(-1),     h B^(epsilon) h^(-1)

followed by a fixed constant `c`. At `A=B=1` all variable factors disappear, so `c=W(1,1)=1`. On the Boolean inputs, every remaining factor belongs to `N`.

Pass to the abelianization `N_ab=N/[N,N]`, written additively. Each `A` factor contributes `a` times the class of a fixed conjugate of `alpha` or `alpha^(-1)`; each `B` factor contributes `b` times such a fixed class. Therefore there are fixed `x,y` in `N_ab` for which

    class(W(alpha^a,alpha^b)) = a*x + b*y.

The truth-table entries `(a,b)=(1,0)` and `(0,1)` give `x=0` and `y=0`. The `(1,1)` entry then gives `class(alpha)=0`. This is exactly `alpha in [N,N]`. The argument does not assume that `alpha` is an involution or that `G` is finite.

### Sufficiency

Suppose `alpha in [N,N]`. By the definition of the commutator subgroup there are finitely many `u_i,v_i in N` such that

    alpha = product_i [u_i,v_i].

Inverses of commutators cause no difficulty because `[u,v]^(-1)=[v,u]` in the chosen convention. Each `u_i` has a finite expression as a product of conjugates of `alpha` and `alpha^(-1)`. Replacing `alpha` in this expression by `A` produces a fixed word `U_i(A)` with

    U_i(1)=1,    U_i(alpha)=u_i.

Likewise construct `V_i(B)` with `V_i(1)=1` and `V_i(alpha)=v_i`. Set

    W(A,B) = product_i [U_i(A),V_i(B)].

If either Boolean input is zero, every displayed commutator is identity. If both inputs are one, their product is `alpha`. This proves all four entries of the AND truth table.

### Equivalent perfectness formulation

Because `N` is normal in `G`, its derived subgroup `[N,N]` is also normal in `G`: conjugation takes a commutator of two elements of `N` to a commutator of two elements of `N`. If `[N,N]` contains `alpha`, it therefore contains the whole normal closure `N`. The opposite inclusion always holds, so `N=[N,N]`. Conversely perfectness immediately implies `alpha in [N,N]`. This proves the equivalence asserted in the theorem.

### Finite and uniform interpretation

For a fixed finite group `G` with explicit multiplication, the theorem is effective. Enumerate finite words over its constant alphabet together with `A,A^(-1),B,B^(-1)` and test their four truth-table values. If the criterion holds, this enumeration terminates with a finite AND word. When `G` is fixed independently of the reduction input, the enumeration and the resulting word have constant cost and size relative to that input. They may be enormous; no efficient bound as the group itself grows is claimed.

Equivalently, one can fix the first successful word in a canonical enumeration as part of the reduction machine. Thus the results below give a uniform polynomial-time reduction for **each fixed** `k`. They do not claim a polynomial-time reduction jointly in a variable `k` and the TQBF instance.

## 3. Two equal power-of-two cycles give exact AND

Fix `k>=2`, put `q=2^k` and `n=2q`, and take

    G = S_n,
    alpha = (0 1 ... q-1)(q q+1 ... 2q-1).

The permutation `alpha` is even: each of its two `q`-cycles is odd, because `q` is even. It is nonidentity and has exactly two cycles, both of length `q`.

We now prove directly, without invoking simplicity of alternating groups, that its normal closure is the perfect group `A_n`.

### Normal closure

Let `N=<<alpha>>_(S_n)`. Since `alpha` is even, `N` is contained in `A_n`. Let `t=(0 1)`. Because `q>=4`, the points `0,1,2` are distinct and in the first `q`-cycle. Hence

    alpha t alpha^(-1) t^(-1) = (1 2)(0 1),

which is a 3-cycle. This element lies in `N`: it is the product of `alpha` and the conjugate `t alpha^(-1) t^(-1)`. Since `N` is normal in `S_n`, it contains all 3-cycles.

The 3-cycles generate `A_n`. For completeness, decompose an even permutation into an even number of transpositions and group the transpositions in pairs. Equal transpositions cancel, two distinct transpositions sharing a point form a 3-cycle, and disjoint transpositions satisfy

    (a b)(c d) = (a c b)(a c d).

Thus `N=A_n`.

### Perfectness

For any three distinct points `a,b,c`, choose two further distinct points `d,e`; this is possible because `n>=8`. Put

    x=(a b)(d e),    y=(a c)(d e).

Both belong to `A_n`, both are involutions, and direct multiplication gives

    [x,y] = x y x y = (a b c).

Every 3-cycle is therefore a commutator in `A_n`. Since the 3-cycles generate `A_n`,

    [A_n,A_n]=A_n.

In particular `alpha in [N,N]`. Theorem 2.1 supplies an exact AND word on all `2q=2^(k+1)` payload labels.

### A direct word recipe with linear length in q

For this particular truth code, one can avoid the general finite enumeration entirely. Let `t=(0 1)` and define the group word

    C(A)=A t A^(-1) t^(-1).

It satisfies `C(1)=1` and `C(alpha)=(0 2 1)`. For any ordered triple of distinct labels `(a,b,c)`, choose the fixed permutation `g_(a,b,c)` that sends `0` to `a`, `2` to `b`, and `1` to `c`, and maps the remaining domain labels in increasing order to the remaining target labels in increasing order. Define

    T_(a,b,c)(A)=g_(a,b,c) C(A) g_(a,b,c)^(-1).

Then `T_(a,b,c)(1)=1` and `T_(a,b,c)(alpha)=(a b c)`. Its literal expansion uses two occurrences of `A` or its inverse and four constant factors.

For a target 3-cycle `tau=(a b c)`, choose any two distinct additional labels `d,e`, for example the two least labels outside `{a,b,c}`. Put

    X_tau(A)=T_(a,d,b)(A) T_(a,d,e)(A),
    Y_tau(B)=T_(a,d,c)(B) T_(a,d,e)(B),
    H_tau(A,B)=[X_tau(A),Y_tau(B)].

At input `alpha`, `X_tau` is `(a b)(d e)` and `Y_tau` is `(a c)(d e)`, by the disjoint-transposition identity above. Therefore `H_tau(alpha,alpha)=tau`. If either Boolean input is identity, the corresponding conditional double transposition is identity and the commutator is identity. The literal word `H_tau` contains eight occurrences of `A` or its inverse, eight of `B` or its inverse, and 32 constant factors.

Decompose `alpha` into exactly `q` 3-cycles as follows. Express each of its two `q`-cycles using `q-1` transpositions:

    (a_0 a_1 ... a_(q-1))
      =(a_0 a_(q-1))(a_0 a_(q-2)) ... (a_0 a_1).

Concatenate the two lists and pair adjacent transpositions. Since `q-1` is odd, all pairs except the one crossing between the two cycles share one label and give one 3-cycle each. The single crossing pair consists of disjoint transpositions and gives two 3-cycles. Thus the resulting product has `(q-2)/2 + 2 + (q-2)/2 = q` 3-cycles, say

    alpha=tau_1 tau_2 ... tau_q.

Now the fully specified word

    AND(A,B)=H_(tau_1)(A,B) H_(tau_2)(A,B) ... H_(tau_q)(A,B)

has exactly the required AND truth table. It contains `16q` variable occurrences and `32q` constant factors; these counts refer to the literal template, without cancellation of identity or adjacent inverse constants. Reversing the written group factors gives its chronological gate list.

For `q=4`, the 3-cycle decomposition produced by this recipe is explicitly

    (0 1 2 3)(4 5 6 7)
      =(0 2 3)(0 4 1)(0 4 7)(4 5 6).

The recipe therefore supplies a fully specified three-bit AND compiler with 64 variable occurrences and 128 constant factors. The eight-state involution compiler in Section 7 uses a different truth code and a shorter word. Neither construction is an initialized-state simulation.

## 4. Compiling a quantified formula with succinct gate access

Fix the AND word obtained in Section 3. Let `r` be its number of occurrences of the two variable symbols or their inverses, and let `c` be its number of constant gates. The direct recipe allows `r=16q` and `c=32q`; both are constants depending only on the fixed `q`.

If a word `A` implements `alpha^a` for `a in {0,1}`, define the chronological word

    NOT(A) = A^(-1), [alpha].

Its product is `alpha alpha^(-a)=alpha^(1-a)`. This identity works for every order of `alpha`; the involution assumption is unnecessary. Define

    OR(A,B) = NOT(AND(NOT(A),NOT(B))).

Both operations therefore have exact Boolean semantics on the two whole-payload permutations `1` and `alpha`.

Write the input as

    Phi = Q_0 z_0 ... Q_(m-1) z_(m-1) phi(z_0,...,z_(m-1)),

where `phi` is a Boolean formula or Boolean circuit. Under an assignment prefix `u` of length `i`, define a conceptual word `W(i,u)`. At a leaf `i=m`, the single gate is `alpha` if `phi(u)` is true and identity otherwise. At a universal quantifier apply AND to the two child words; at an existential quantifier apply OR. By induction `W(i,u)` is `alpha` precisely when the quantified suffix is true under `u`.

Every prefix at depth `i` has the same length `ell_i`. With the literal fixed-word expansion just defined,

    ell_m=1,
    ell_i=r*ell_(i+1)+c       at a universal quantifier,
    ell_i=r*ell_(i+1)+c+r+1   at an existential quantifier.

Thus `ell_0` is at most exponential in `m`, with a base depending only on `q`, and its binary representation has `O(m+1)` bits. Let

    V=NOT(W(0,empty)),    M=ell_0+1.

The product of `V` is identity when `Phi` is true and `alpha` when it is false.

Given a binary index `j<M`, the `j`-th gate of `V` is computable in polynomial time. Each fixed AND or OR template has a constant number of constant gates and child segments of known lengths. Compare the index with their boundaries and descend through only the selected child segment. An inverse segment reflects the index, reverses direction, and inverts the returned gate. Record the chosen assignment bit at each quantifier level. At most `O(m)` quantifier levels are visited, and the sole selected leaf evaluates `phi` once. Every arithmetic operand has polynomially many bits.

Consequently this gate-selection algorithm can be uniformly unrolled into polynomial-sized Boolean circuits. Because `q` is fixed, the selected payload permutation has a fixed finite description, and its action on the `k+1` payload bits also has constant-size circuits once the gate is selected. Internal combinational wires do not introduce new state coordinates. No exponential word or table is materialized.

## 5. An exact odd clock cover and the complete dynamics

### Polynomial-size period

Choose disjoint sets of small odd primes whose products `u` and `v` both exceed `M`. For example, take `t=ceil(log_2(M+1))` and use the first `t` odd primes for `u` and the next `t` for `v`. Each product is at least `3^t>M`. The integers `u,v` are odd, squarefree, and coprime. Set `L=uv`.

Only polynomially many dummy coordinates are needed. An elementary polynomial bound for the first `2t` primes suffices here. One way to see such a bound is that for even `T`, the central binomial coefficient divides `lcm(1,...,T)`: for each prime, its valuation in `binomial(T,T/2)` is a sum of at most `floor(log_p T)` terms, each zero or one. Therefore

    2^T/(T+1) <= binomial(T,T/2)
                 <= lcm(1,...,T) <= T^(pi(T)),

so `pi(T) >= (T log 2-log(T+1))/log T`. Taking `T` to be a sufficiently large constant multiple of `(2t+2)^2` supplies at least `2t+1` primes. Trial division through that bound is polynomial time. In particular every prime used is `O(t^2)`, their sum is `O(t^3)`, and `log L=O(t log(t+1))`. Sharper prime estimates are unnecessary.

### Every binary clock encoding

Let `B=ceil(log_2 L)` and `C=2^B`. Compute

    b = (C*v^(-1)) mod u,    0<=b<u,
    a = (C-b*v)/u.

The inverse exists modulo `u`, and `a` is an integer. Since `C>=uv` and `bv<uv`, `a>=1`. Moreover `b>=1`: otherwise the odd integer `u>1` would divide the power of two `C`. Thus

    C=a*u+b*v,    a>=1, b>=1.

Partition the first `au` clock encodings into `a` consecutive `u`-cycles and the remaining `bv` encodings into `b` consecutive `v`-cycles. This covers all binary encodings exactly. Binary comparison, division, and remainder identify the block and its phase in polynomial time; no exponentially long list of blocks is generated.

At phases `0,...,M-1` of every clock cycle apply the corresponding gate of `V`; at all remaining phases apply identity. Both possible clock lengths exceed `M`. Update the clock successor and all payload bits simultaneously from the old clock and payload values.

### Schedule and state width

For each prime factor of `L`, add an o-block with that many identity dummy coordinates. Let `D` be their total number. Make every clock and payload coordinate a singleton o-block. The explicit schedule period is exactly `L`, the least common multiple of its o-block sizes, and the total coordinate count is

    N=D+B+(k+1).

Every substep is the same map `P`: identity dummy updates have no effect, while all clock and payload coordinates update at each substep. This map is a permutation on all `2^N` configurations. Its inverse first recovers the preceding clock encoding and then applies the inverse gate associated with that phase. Every local function has a polynomial-sized Boolean circuit. There is no initialization requirement on any coordinate.

### Every phase and exact orbit lengths

Fix a clock cycle of length `d in {u,v}`. Let `H_j` be the prefix product through phases `0,...,j-1`; write the full-turn payload product from phase zero as `V=K_j H_j`. Starting instead at phase `j`, one complete turn has product

    H_j K_j = H_j V H_j^(-1).

This identity also covers a phase in the identity padding. It is identity in the true case and conjugate to `alpha` in the false case. Accordingly every `P`-orbit over a length-`d` clock cycle has length exactly `d` when `Phi` is true and exactly `qd` when it is false. To justify exactness, a return must first return the clock, so its time is a multiple of `d`; the payload return then requires precisely the orbit length of the complete-turn permutation, which is `1` or `q` for every payload label.

Both clock lengths occur, so

    ord(P)=lcm(u,v)=L           if Phi is true,
    ord(P)=lcm(qu,qv)=qL        if Phi is false.

Now take the full-step map `F=P^L`. Every clock encoding returns to itself. For a `u`-cycle the number of complete turns is `v`, and for a `v`-cycle it is `u`. Both numbers are odd and hence coprime to `q=2^k`. The corresponding payload map is a conjugate of `alpha^v` or `alpha^u`. Each power still consists entirely of cycles of length exactly `q`. Therefore

    F=id on all 2^N states               if Phi is true,
    every F-orbit has length exactly q   if Phi is false.

The dummy values only duplicate these orbits and do not change their lengths. The total number of cycles of `F` is consequently

    Cyc(F)=2^N          if Phi is true,
    Cyc(F)=2^N/q        if Phi is false.

For distinction, the spectrum of the substep permutation `P`, per fixed dummy assignment, is `2q*a` cycles of length `u` and `2q*b` cycles of length `v` in the true case, and `2a` cycles of length `qu` and `2b` cycles of length `qv` in the false case. These are not the cycles counted by `Cyc(F)`.

## 6. Every fixed multiplicative cycle-count factor is hard

Fix a real constant `rho>=1`. Choose a fixed integer `k>=2` with `q=2^k>rho^2`, and use the reduction of Sections 3–5. Suppose an algorithm returns a positive rational estimate `A` satisfying

    Cyc(F)/rho <= A <= rho*Cyc(F)

on the promise class. On a true instance,

    A >= 2^N/rho > 2^N/sqrt(q),

and on a false instance,

    A <= rho*2^N/q < 2^N/sqrt(q).

An exact polynomial-time comparison avoids any representation of `sqrt(q)`: compare `q*A^2` with `2^(2N)`, clearing the positive rational denominator. Alternatively choose an even `k` and compare against the integer power of two `2^(N-k/2)`. The inequalities are strict, so equality cannot occur for a valid approximate answer.

One call to the approximation algorithm would therefore decide TQBF. This establishes PSPACE-hardness in the usual oracle/reduction sense; in particular a polynomial-time approximation algorithm would imply `P=PSPACE`. Counts are positive in both cases, so no convention about multiplicative approximation at zero enters the statement.

The width is `k+1` payload bits, a constant for each fixed `rho`. The clock and dummy widths remain polynomial in the formula size. The theorem does not assert a single fixed payload width that handles arbitrarily large approximation factors, or a factor growing with `N`.

For `q=4`, this gives factor-`rho` hardness for every fixed `rho<2` using three payload bits, with the direct 192-factor black-box template specified in Section 3. For a larger fixed factor, choose a larger fixed power of two. This application does not require the general finite word enumeration from Section 2.

## 7. Sharp exponent for positive involution fixed-point counts

We include enough of the involution construction to make this consequence independent of the earlier companion.

### An explicit eight-label compiler

On the labels `0,...,7`, let

    sigma = (0 1)(2 3)(4 5)(6 7),
    p     = (0 2 3 4 5 6 7),
    r     = (1 2 4)(3 6 5).

Writing `beta=p sigma p^(-1)`, direct multiplication gives

    beta = (0 7)(1 2)(3 4)(5 6),
    w=beta^(-1) sigma^(-1) beta sigma
      =(0 4)(1 5)(2 6)(3 7),
    r w r^(-1)=sigma.

For chronological words `A,B` implementing `sigma^a,sigma^b`, respectively, the chronological word

    [r^(-1)], A, [p^(-1)], B, [p], A^(-1),
    [p^(-1)], B^(-1), [p,r]

implements `sigma^(ab)`. Its middle product is `beta^(-b) sigma^(-a) beta^b sigma^a`, identity if either input is zero and `w` if both are one; the outside conjugation maps `w` to `sigma`. NOT is the inverse word followed by `sigma`, and OR is NOT of AND of the two negations. These identities act on all labels.

The same quantified compiler and indexing argument from Section 4 produce a word `V` of length `M` whose product is identity on a true formula and `sigma` on a false one. Here there are exactly three payload bits.

### A positive-count gap

Choose an odd squarefree product `L>M` of small primes and corresponding identity dummy blocks; let `D` be the number of dummy coordinates and `b0=ceil(log_2 L)`. For any chosen integer `s>=1`, use `B=b0+s` clock bits and write

    C=2^B=hL+R,    0<=R<L.

There are `h` clock cycles of length `L`; the remaining `R` encodings are fixed clock codes, and their payloads remain fixed at every substep. Along the length-`L` cycles execute `V` then identities. Since the odd integer `L>1` cannot divide `C`,

    0<R<L,    R/C<2^(-s).

The schedule period is `L`. The full-step map is identity everywhere on a true formula; on a false formula it is a fixed-point-free involution over the covered clock codes and identity over the remainder. Thus it is an involution in both cases, with strictly positive fixed-point counts

    f=2^N                      in the true case,
    f=8R*2^D < 2^(N-s)         in the false case,

where `N=D+b0+s+3`.

Fix a rational `0<c<1/2`, put `K=D+b0+3` before choosing `s`, and choose

    s=ceil((2cK+2)/(1-2c)).

Then `N=K+s` and `s-2cN>=2`. An estimate within factor `2^(cN)` is at least `2^((1-c)N)` in the true case and less than `2^((1-c)N-2)` in the false case. The computable threshold `2^(floor((1-c)N)-1)` separates the answers. Since `c` is fixed, the padding increases width polynomially. For a fixed real `c<1/2`, choose a fixed rational `c'` with `c<c'<1/2`; a factor-`2^(cN)` algorithm would also satisfy the weaker `c'` guarantee. This proves hardness for every fixed `0<c<1/2` on positive-count involution instances.

### The boundary exponent is achieved by an integer output

Let `F` be any involution on `2^N` states, with `N>=1`, and let its fixed-point count `f` be positive. Every nonfixed orbit has two states, so `f` has the same parity as `2^N`. Hence

    2 <= f <= 2^N.

Without examining the transition map at all, output the integer

    A=2^ceil(N/2).

Then

    max(A/f,f/A)
      <= max(2^(ceil(N/2)-1), 2^floor(N/2))
       = 2^floor(N/2)
      <= 2^(N/2).

This is a polynomial-time approximation at exponent `c=1/2`, and it also meets every weaker exponent guarantee `c>1/2`. For `N=0`, the only positive count is one and is returned exactly. Combined with the preceding hardness, this proves the sharp exponent threshold on the promised positive-count involution class. No claim is made that the displayed estimate is the best possible constant factor for every individual even `N`.

Parity matters at the literal boundary: it removes any need to output an irrational geometric midpoint for odd `N`. Without the involution promise a positive count could be one, and that exact statement would need a separate output-convention discussion. The promise here supplies the required evenness automatically.

The analogous additive threshold is also sharp. Apply the exact odd clock cover of Section 5 to the explicit involution compiler above. Odd complete-turn counts preserve the fixed-point-free involution, giving fixed-point counts `0` and `2^N`. Thus additive error `epsilon*2^N` is hard for every fixed `0<=epsilon<1/2`. The constant estimate `2^(N-1)` achieves error at most `(1/2)*2^N` for every map on `2^N` states.

## 8. Eight labels are minimal for the involution word architecture

Let `X` be a nonempty finite set, and suppose `sigma` is a fixed-point-free involution of `X`. Permit arbitrary constants from `S_X` in a fixed black-box word and require

    W(sigma^a,sigma^b)=sigma^(ab),    a,b in {0,1}.

We claim `|X|>=8`.

An odd number of labels cannot admit a fixed-point-free involution. If `|X|=2` or `6`, `sigma` is a product of respectively one or three disjoint transpositions and is odd. Every commutator in any subgroup of `S_X` is even, because sign is a homomorphism to an abelian group. Therefore `sigma` is not in the derived subgroup of its normal closure, and Theorem 2.1 rules out a word. Equivalently, the sign of any fixed word is an affine parity function of the two Boolean inputs, which cannot realize AND's sign table.

If `|X|=4`, `sigma` is a double transposition. All its conjugates lie in the abelian normal Klein four subgroup

    V4={1,(0 1)(2 3),(0 2)(1 3),(0 3)(1 2)}

after relabeling. Its normal closure is contained in this abelian group, whose commutator subgroup is trivial. Again Theorem 2.1 rules out a word.

These are all positive even cardinalities below eight. The explicit eight-label word in Section 7 attains eight. Consequently eight labels, or three binary payload bits when every encoding is used, are both necessary and sufficient **for this architecture with a fixed-point-free involution truth code**.

This does not prohibit a different network reduction with fewer payload bits. In particular it says nothing about reductions that use input-dependent operations outside a fixed word, different semantic encodings, initialized auxiliary state, or other models. No unproved complexity separation enters this lower bound.

## 9. Relationship to the underlying problem and prior work

The original problem source is Perrot, Sene and Tapin, *Foundations of block-parallel automata networks*, arXiv:2503.04591v2, Section 4.3, Open Problem 8, subsequently Theoretical Computer Science 1058 (2025), 115572. The original BP-Identity manuscript used by this invocation is `problems/bp-identity/results/pspace-completeness.md`, blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`; its earlier counting companion is blob `28bc42368ce4d221c9148734ab4dae32bb7d2393`.

The algebra uses the classical finite-group-program idea of building Boolean operations from commutators, as in [Barrington's bounded-width programs](https://doi.org/10.1016/0022-0000(89)90037-8). PSPACE-completeness of circuit-indexed word identity in fixed nonsolvable finite groups is already recorded in [Bartholdi–Figelius–Lohrey–Weiß, CCC2020, Section5, final paragraph, printed p.29:15](https://drops.dagstuhl.de/storage/00lipics/lipics-vol169-ccc2020/LIPIcs.CCC.2020.29/LIPIcs.CCC.2020.29.pdf). Those classical facts are prior machinery; the exact all-clock block-parallel cycle/gap transfer is developed here. This note does not claim that idea is new. Its proved extensions are the normal-closure criterion in the stated fixed-word model, its application to all-state constant-cycle-length gaps under the exact odd clock cover, the resulting hardness for every fixed multiplicative full-step cycle-count factor, and the scoped sharpness and minimality statements.

These are companion results of the existing BP-Identity work. They add no original-problem count and supply no extra independent persistent review vote. All statements above are analytical; the finite gadget multiplication is displayed explicitly, and no new numerical regression is invoked as a substitute for proof.
