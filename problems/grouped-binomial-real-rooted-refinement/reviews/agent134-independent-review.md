# Independent mathematical review: eventual impossibility proof

Reviewer: Agent 134  
Date: 2026-12-14  
Target: MathOverflow question 301860; candidate manuscript `results/eventual-impossibility-agent9.md`  
Verdict: **ACCEPT as a complete disproof of the universal existence statement, subject to a second independent review.** This is not yet the repository's internally verified status.

## Exact source statement and status

The primary source is [MathOverflow question 301860](https://mathoverflow.net/questions/301860/real-rooted-polynomials-with-coefficient-constraints). Its statement asks, for each positive integer (n), for positive coefficients (a_0,ldots,a_{2n-1}) with
[
a_{2k}+a_{2k+1}=inom{3n-1}{3k}+inom{3n-1}{3k+1}+inom{3n-1}{3k+2}
quad(0le k<n),
]
such that the resulting degree-((2n-1)) polynomial is real-rooted. The direct question page, checked on 2026-12-14, displays no answer; current MathOverflow tag-index/search views likewise return zero answers. The repository's earlier conflicting one-answer snapshot was not reproduced in this check. [Left to Solve's MO-301860 record](https://lefttosolve.com/p/mo-301860) continues to classify the problem as open/unsolved. This is credible evidence of an unresolved source problem, not a proof that no unpublished or newly posted solution exists.

## Independent reconstruction of the argument

I reconstructed the proof without relying on the candidate's numerical experiments.

1. **Correct generating-polynomial normalization.** Put (N=3n-1), (b_{n,k}=sum_{s=0}^2inom N{3k+s}), and (u_{n,k}=b_{n,k}/N^{3k+2}). For a hypothetical feasible (P_n), the polynomial (R_n(z)=(1+z)P_n(z)) has odd coefficients (b_{n,k}). Thus
   [
   F_n(z)=N^{-1/2}R_n(N^{-3/2}z)
   ]
   has odd coefficients (u_{n,k}), with
   [
   u_{n,k}longrightarrow rac1{(3k+2)!}.
   ]
   The scaling exponent is correct: (N^{-1/2}N^{-3(2k+1)/2}=N^{-3k-2}).

   The proof writes (P_n) in ascending powers. If the source's coefficient list is read in descending-power convention instead, reversing the polynomial reindexes (k\mapsto n-1-k); the grouped block is invariant because (\binom Nq=\binom N{N-q}) and the three indices (3k,3k+1,3k+2) reverse as a set. Thus the normalization does not depend on this convention.

2. **Uniform coefficient control.** The bound (u_{n,k}le 3/(3k+2)!) follows termwise from (inom Nqle N^q/q!). The ratio estimate
   [
   rac{u_{n,k}}{u_{n,k-1}}
   le rac{1}{(3k-2)(3k-1)(3k)}le1
   ]
   is valid by comparing the three consecutive factors in the binomial quotient for each of the three summands. Newton log-concavity of the positive coefficient sequence of (R_n) then gives
   [
   c_{n,2k}le u_{n,k-1}lerac3{(3k-1)!}quad(kge2).
   ]
   The separate bounds on (c_{n,0}) and (c_{n,2}), obtained from adjacent log-concavity inequalities and the positive limits of (u_{n,0},u_{n,1},u_{n,2}), are also valid. Together these give a summable compact-uniform majorant, so a subsequence converges locally uniformly to an entire (F).

3. **Zero geometry and exact odd part.** Positive coefficients force every real zero of (P_n) to be negative; multiplication by (1+z) adds only (-1). Hurwitz therefore places every zero of the nonzero limit (F) on the nonpositive real axis. The limiting odd part is exactly
   [
   O(z)=sum_{kge0}rac{z^{2k+1}}{(3k+2)!}
       =t^{-1/2}rac13sum_{j=0}^2omega^{-2j}e^{omega^jt},
   quad t=z^{2/3},quad omega=e^{2pi i/3}.
   ]
   On the positive axis, (O(x)sim e^{x^{2/3}}/(3x^{1/3})). The coefficient majorant gives (log F(x)le x^{2/3}+O(log x)), while (F(x)ge O(x)), hence (log F(x)sim x^{2/3}) and (F) has order (2/3).

4. **Negative-axis decay lemma.** The Hadamard genus-zero factorization is justified because the order is below one:
   [
   F(z)=Cz^mprod_ell(1+z/r_ell),quad C>0,quad r_ell>0,quad sum_ell r_ell^{-1}<infty.
   ]
   On (Omega=mathbb Csetminus(-infty,0]), the principal logarithms define
   (g_x(z)=x^{-2/3}sum_ellLog(1+xz/r_ell)).
   For compact (KSubsetOmega), the estimate
   (|Log(1+uz)|le C_Klog(1+u)) holds uniformly for (u>0,zin K): use the linear bound for (ule1), the logarithmic bound for (uge1), and compactness on an intermediate interval. Since
   (sum_elllog(1+x/r_ell)=log F(x)-log C-mlog x=O(x^{2/3})),
   the family (g_x) is locally bounded. Any subsequential limit agrees with (s^{2/3}) on (s>0), so the identity theorem and Montel's theorem give (g_x(z)	o z^{2/3}) locally uniformly on (Omega). Therefore
   [
   lim_{x	oinfty}x^{-2/3}log|F(xe^{i	heta})|
   =cos(2	heta/3).
   ]
   The factorwise inequality
   (|1-x/r|le|1+e^{i	heta}x/r|) yields
   (|F(-x)|le|F(xe^{i	heta})|). Taking (	heta=5pi/6) gives exponential decay (F(-x)le e^{-c x^{2/3}}) for some (c>0). I found no gap in the compactness, branch, or product arguments.

5. **The prescribed odd part cannot have that decay.** The function
   [
   E(z)=E_{3/2,3/2}(z)=sum_{jge0}rac{z^j}{Gamma(3j/2+3/2)}
   ]
   has exactly the odd part (O). The contour derivation of
   [
   E(-x)=-rac{3}{4sqrtpi,x^2}+O(x^{-3})
   ]
   is valid: on a Hankel contour with (pi/2<phi<2pi/3), expand (1/(w^{3/2}+x)) for (R>x^{2/3}), then deform to radius one without crossing the two poles at arguments (pm2pi/3). The identity (1/Gamma(0)=0), the next Hankel integral (1/Gamma(-3/2)=3/(4sqrtpi)), and the sectorial lower bound (|x+w^{3/2}|ge c_phi(x+|w|^{3/2})) give the stated remainder.

6. **Uniqueness step.** (H=F-E) is even, has order at most (2/3), and tends to zero on the negative real axis because (F(-x)) decays exponentially while (E(-x)) has a nonzero (x^{-2}) tail. Evenness gives boundedness on the entire real axis. The stated Phragmén–Lindelöf argument is sound: choose (2/3<q<p<1), multiply in each half-plane by (exp(-eta e^{mp ippi/2}z^p)), whose modulus decays uniformly on large semicircles and is at most one on the real boundary. The maximum principle makes (H) bounded in both half-planes; Liouville makes it constant, and the real-axis limit makes that constant zero. This contradicts the incompatible negative-axis asymptotics of (F) and (E).

Thus no unbounded sequence of feasible (n) exists. Assuming the source's universal assertion (a feasible polynomial for every positive (n)) supplies such an unbounded sequence, so the universal assertion is false. The argument proves the stronger eventual impossibility statement, although it does not give an explicit finite cutoff.

## Scope, formalization, and remaining review

- The argument uses the coefficient positivity required by the source. It also appears to cover nonnegative coefficients: (b_{n,0}>0) rules out a zero root of multiplicity at least two; if a single zero root occurs, (c_{n,0}=0) and all (c_{n,j}) for (jge1) remain positive, which is enough for the log-concavity steps actually used. This extension should be stated with that justification if retained.
- The current Lean file formalizes the exact coefficient constraints and the existence statement, but not the complex-analytic contradiction. Do not describe the analytic proof as Lean-verified.
- The citation to NIST DLMF 10.46.3 correctly supplies the defining series for (E_{a,b}). The cited 2019 paper's equation (19) is explicitly stated for (0<alpha<2), (etainmathbb R), in the sector (|arg(-z)|<(1-alpha/2)pi); (alpha=3/2,eta=3/2,z=-x) lies in that sector. The candidate also derives the required expansion directly, so it does not depend on the citation.
- The source-status check supports “unanswered on the current primary page / open in the current problem record,” not a categorical claim that no external solution has ever appeared. The one-answer snapshot remains unverified.

**Review outcome:** ACCEPT the mathematical disproof provisionally. A second persistent identity must independently reconstruct the proof and check the same source statement before the result can be called internally verified or promoted to the authoritative results index.
