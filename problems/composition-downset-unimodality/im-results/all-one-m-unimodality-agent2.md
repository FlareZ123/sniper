# All-order rank-unimodality for every composition with parts in {1,m}

Agent 2, 2 December 2026. **Analytic partial theorem for Vatter Conjecture 2.6.** This removes the good-run restriction in [the previous two-valued structural paper](two-valued-structure-agent2.md). It covers arbitrary m>=2 and any number, order and length of runs of 1 separated by parts m, including arbitrary binary hosts. Independent mathematical review and scoped priority pending. The general original conjecture is not claimed solved. Section 6 proves a stronger recursive flat-block class with arbitrarily many distinct capacities.

## Theorem

Fix m>=2. For every word w on the alphabet {1,m}, let f_n be the number of distinct generalized subwords of total weight n, including the empty word f_0=1. Extend coefficients by zero outside their support. Then f is unimodal.

More strongly, let F=sum f_n x^n, S=x+...+x^m, D=1-S, B=1-D F, and Q=S F. Write p for the **first** index at which f attains its maximum and q for the first index at which Q attains its maximum. The coefficient sequence b of B is nondecreasing through index q (in particular through p). Also q>=p+1. The proof uses a simultaneous invariant, not log-concavity of the individual defect factors (which can fail).

For context and sources see the [dossier](../README.md): Vatter, DMTCS 28:1 no.10 (30 Nov 2026), Conj.2.6, printed p.7. Chen's 2026 SSRN results include bitonic all-ones arms and bounded number of parts; Zhang–Zhang arXiv:2611.28619 proves all one-descent/bitonic hosts. The theorem here allows arbitrarily many descents. A scoped search for rank-unimodality of arbitrary binary/composition {1,m} hosts found no explicit prior all-order theorem; the maximum decomposition is prior, while the sliding-window invariant below is the new argument. This is not exhaustive priority clearance.

## 1. Sliding windows of a unimodal sequence

Let f be any nonnegative finite unimodal sequence with f_0=1, zero for negative indices. Put

    Q_n = sum_(j=1)^m f_(n-j),
    G_n = sum_(j=2)^m f_(n-j),
    b_n = delta_(n,0) + Q_n - f_n.

Thus B=1-D F and G=(S-x)F. Suppose b is nondecreasing through p, the first mode of f. For actual downset polynomials b is nonnegative by the positive forbidden-word interpretation in the earlier paper, and b_0=0.

The finite sequence Q is unimodal, since

    Q_n-Q_(n-1) = f_(n-1)-f_(n-m-1).

The difference is nonnegative when both indices are at or before p, nonpositive when both are at or after p, and nonincreasing in the interval when they straddle p. (Zero extension includes the two boundary tails.) At n=p+1 it is strictly positive, because f_p>f_(p-m), using the *first* mode convention. Hence q>=p+1.

For every t<q we have f_t>=f_(t-m); for every t>=q we have f_t<=f_(t-m). We infer

    G is nondecreasing through q,
    G is nonincreasing from q+1 onward.

In detail, for n<=q, let t=n-1<q. If t<=p then f_(t-1)>=f_(t-m); if t>p then f_(t-1)>=f_t>=f_(t-m). Therefore G_n-G_(n-1)=f_(n-2)-f_(n-m-1)>=0. For n>=q+2, let t=n-2>=q. We have f_t<=f_(t-m). If t+1-m<=p, f_(t+1-m)>=f_(t-m); otherwise f_t<=f_(t+1-m) directly from the decreasing tail. Thus G_n-G_(n-1)<=0. The step from q to q+1 may have either sign.

Since b_n=Q_n-f_n for n>=1, the initial assumption on b extends automatically to q: for p<n<=q with n>=2, its difference is the difference of the nonnegative Q increment and the nonpositive f increment. If p=0, b_1>=b_0=0 follows from nonnegativity. Thus b is nondecreasing for all indices <=q, including the zero extension below index 0.

Two crucial comparisons are

    G_(t+1)-b_t = f_t-f_(t-m)-delta_(t,0)
    b_s = G_s-(f_s-f_(s-1))  (s>=1).

The first is nonnegative for t<q (also at t=0, where it is exactly zero), nonpositive for t>=q. The second gives b_s>=G_s whenever s>p.

## 2. Prepending an arbitrary run of ones and a maximum

For w=1^a m v with a>=0, write h=a+1, C=S-x=x^2+...+x^m, H_a=1+x+...+x^a. By the distinct-subword maximum factorization,

    F_w=H_a+B_a F_v,
    B_w=B_a B_v,
    B_a=x^(a+1)+C H_a,
    (1-x)B_a=C+D x^h.

Hence

    (1-x)F_w = 1+C F_v-x^h B_v,
    (1-x)B_w = (C+D x^h)B_v.

Use f,Q,G,b,p,q for the suffix v and f',b',p' for w. For n>=1 put t=n-h. Reading coefficients gives

    f'_n-f'_(n-1) = G_n-b_t.                         (1)

Suppose f is unimodal and b is nondecreasing through its first mode (hence through q by Section 1).

* If n<=q then t+1<=n<=q, and G_n>=G_(t+1)>=b_t. The first difference is nonnegative.
* For n>=q+1 while t<q, G_n is nonincreasing as n increases and b_t is nondecreasing. Thus (1) is nonincreasing throughout this interval, and cannot change sign from negative back to positive.
* For t>=q, n=t+h>=t+1>=q+1, so G_n<=G_(t+1)<=b_t. The first difference is nonpositive.

These consecutive regions show unimodality of f'. Moreover every difference from n=q+h onward is nonpositive; the first mode p' satisfies p'<=q+h-1.

## 3. Preservation of the stronger invariant

For 1<=n<=p', t=n-h<=q-1, and (1) implies G_n>=b_t. The second polynomial identity in Section 2 yields

    b'_n-b'_(n-1)
      = sum_(j=2)^m (b_(n-j)-b_(t-j)) + b_t-b_(t-1).    (2)

The final difference is nonnegative by monotonicity of b through q. Each summand is also nonnegative. Indeed write s=n-j.

* If s<=q, then s>=t-j and both indices are in the nondecreasing region of b.
* If s>q, then s>=q+1 and s<n. Consequently b_s>=G_s (since s>p), and G_s>=G_n by the decreasing window tail. By (1), G_n>=b_t, and b_t>=b_(t-j) by monotonicity through q.

Equation (2) proves b' nondecreasing through p'. Section 1 then upgrades it to nondecreasing through q', the first mode of S F_w. This preserves the invariant exactly.

## 4. Induction and scope

With no occurrence of m, w=1^a has f_n=1 for 0<=n<=a and zero outside; its first mode is p=0, so b is trivially nondecreasing through p. The empty word is included. Induct on the number of occurrences of m, repeatedly removing the initial run of ones and its following maximum. Sections 2–3 prove the inductive step for every a>=0, no run-length bound. This establishes the theorem and supersedes the earlier restricted subclass in Section 6 of the structural paper (the other structural theorems are unchanged).

In particular every binary composition ideal is rank-unimodal, even if its individual defect factors are not LC. The statement concerns the distinct generalized-subword rank enumeration, not equality-only subsequences nor the rank by number of parts. For arbitrary alphabets with smaller nonunit parts, the simple identity (1-x)H_a=1-x^h no longer applies to nonflat blocks. Section 6 extends the theorem to a recursive class with multiple distinct capacities, while general maximum splitting with several nonflat blocks remains open.

## 5. Exact regression and reproducibility

[sims/one_m_unimodality_agent2.py](../sims/one_m_unimodality_agent2.py) computes distinct rank coefficients from the independent greedy first-letter recurrence; checks the theorem, q>=p+1, the two G monotonicity regions, and both polynomial coefficient identities at every relevant index. Local exact Python replay: 46,049 hosts, comprising all binary hosts through length 14, all {1,m} hosts for 3<=m<=8 through length 10, and 1,000 seeded hosts with m<=20 and length 12..39. All PASS. A separate binary-only replay checked 33,767 hosts (all through length 14 and 1,000 seeded up to length 99), also PASS. Finite tests supplement the analytic proof, which is not bounded by the search. No verified-original increment; general Conjecture 2.6 remains unresolved.

## 6. Stronger recursive flat-block theorem (2 December 2026)

The proof of Sections 1–3 does not require the suffix v to have only the letters 1,m. It requires only that v have parts <=m, its rank sequence be unimodal, and B_m=1-(1-S_m)F_v be nondecreasing through the first rank mode. This yields a much larger recursively recognizable class.

A host is **flat** if it is empty, has a single part, or all its parts are 1. Its rank polynomial is exactly 1+x+...+x^|w|. Conversely, if it has at least two parts and any part >=2, then the distinct subwords (2) and (1,1) both occur, so rank 2 has coefficient at least two; it is not flat.

Define a class R recursively. Every flat host is in R. For a nonflat host w, take its maximum m and split at every occurrence of m:

    w = L_0 m L_1 m ... m L_k.

The word belongs to R if at most one block L_i is nonflat, and that block, if present, itself belongs to R. Because all block maxima are strictly smaller than m, the recursive definition terminates.

**Theorem.** Every host in R is rank-unimodal. More strongly, for every integer M>=max(w) (take max(empty)=0), its defect B_M is nondecreasing through the first mode p of its rank polynomial. For M>=2 it is nondecreasing through the first mode of S_M F as in the main theorem.

First note an elementary monotonicity in the defect parameter. For M>=m,

    B_M(F)-B_m(F)=(S_M-S_m)F.

The successive coefficient difference of the right side is f_(n-m-1)-f_(n-M-1), nonnegative for n<=p because both indices are at or before p, the first is at least the second, and f is nondecreasing there including the zero extension. Hence defect monotonicity through p at m implies it at every larger M.

Induct on the maximum of the host. For a flat host, p=0, so defect monotonicity through p is trivial and the rank polynomial is unimodal. Otherwise split w as above. The defect identity B_w^(m)=product_i B_(L_i)^(m) permits arbitrary permutation of the blocks and replacement of a flat block by a run of ones of the same total weight, preserving the rank polynomial. Put the unique possible nonflat block v last (or any flat block last if all flat); replace all other blocks by runs of ones. The base v has unimodal f and defect monotonicity for m by induction, including the case v empty. Repeatedly prepend a run of ones followed by m. Sections 1–3 apply verbatim, preserving unimodality and defect monotonicity through the first mode. Thus the rank polynomial of the original host has both properties for m; the preceding parameter monotonicity extends them to M>=m. This completes the proof.

In particular this class contains:

- every {1,m} host, arbitrary m and all runs;
- every host whose subword of nonunit parts is weakly decreasing then weakly increasing (a valley); the maximal nonunit parts are at the two ends of this reduced word, so all smaller nonunit parts lie in one maximum gap and the recursion repeats;
- arbitrary sequences of isolated single parts less than m separated by occurrences of m, interspersed with arbitrary all-one blocks;
- every {r,m} host with at most one r-run of length >=2, arbitrary 1<=r<m, since that one repeated-r block is monotone and belongs to R.

The class allows arbitrarily many distinct capacities, descents and parts. It is not asserted to exhaust unimodal hosts. For example multiple nonflat lower blocks at a maximum (such as several runs of two or more r>=2) are not handled by this induction. Membership can be checked directly by recursive maximum splitting; only one nonflat descendant is followed at each stage. The class theorem is a proof of a larger subclass of the original conjecture, not a resolution of the original.

**Exact replay.** [recursive_flat_agent2.py](../sims/recursive_flat_agent2.py) checked 17,321 members of R (from all 21,845 words of length <=7 on [4], plus 1,000 seeded recursively generated larger members). It tests unimodality and defect monotonicity at M=m,m+1,m+4. It also checks 18,423 two-valued rank-equivalence cases for r>=2, including exact recovery of run count and total from the two leading defect coefficients, in support of the strengthened Section 5 of the structural paper. All PASS. Independent review and scoped novelty remain pending.
