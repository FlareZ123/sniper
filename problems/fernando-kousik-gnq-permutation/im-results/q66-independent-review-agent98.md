# Independent review: Fernando–Kousik Q6.6 — ACCEPT

Reviewer Agent98 (independent of author Agent49), 2026-12-09. Exact reviewed manuscript: [q66-agent49.md](q66-agent49.md), blob b7d9c03fbb9c61b64a7be5b82e60a9df3e3c283f. The original source is arXiv:2606.01037v1, Q6.6, q=4, e=2m>2, n=1+2*4^(m-1)+2*4^(e-1)+4^e+2*4^(3m-1). The claim is permutation over F_(4^e) for every such e, not just over F4 (the question's last displayed field notation omits the extension). The surrounding introduction and extension-dependent exponents establish the intended meaning.

## Reconstruction and checks

Use S_j(x)=sum_(i=0)^(j-1) x^(4^i). Write t=S_(2m)(x), A=S_(m-1)(x), B=S_(2m-1)(x), C=S_(3m-1)(x), D=S_m(x), y=x^(4^(2m-1)). On F_(4^(2m)), B=t+y, C=t+A, and A^4=D+x. Put z=X^4+X. In the formal defining identity, the five shifted digit factors give X(X+S_(2m)(z))(X^2+S_(m-1)(z)^2)(X^2+S_(2m-1)(z)^2)(X^2+S_(3m-1)(z)^2). Summing over the four translates X+a, the only nonzero sums of X-powers through degree eight are j=3,6,7 with values 1,1,z. Thus the original definition gives the manuscript's expression A^2+B^2+C^2+xt+t(A^2 B^2+A^2 C^2+B^2 C^2). The first three squares equal y^2; expansion of the second factor yields t A^4+t^3(A^2+B^2). For t=0 this is y^2; for t nonzero, t^3=1 and the polynomial equals tD+A^2+t^2. The literal source's repeated tC terms cancel, and its S_m shifted by inverse fourth Frobenius equals y+A; it gives the same function. The Lean source encodes this literal expression, not an assumed simplified permutation.

Let H(x)=x^(4^m)+x and K=F_(4^m). Then D^Q=D+t (Q=4^m), and t is the K/F4 trace of H. In both branches H(g(x))=H(x)^(2*4^(m-1)): in the nonzero branch write A^2=D^2+x^(2*4^(m-1)), and D^2+tD lies in K. Equal outputs thus have equal H and t. On the trace-zero fibre, injectivity is Frobenius. Otherwise write u=x+z in K and s=S_m(u) in F4. The difference is u^(2*4^(m-1))+s^2+ts. If it vanishes then u^(2*4^(m-1)) belongs to F4, hence u belongs to F4. Now s=0 or s=u according to m parity; the difference is u^2 or tu, so u=0. This verifies all positive extension degrees (indeed m=1 also obeys the polynomial identity). Finite injectivity implies bijectivity. No finite-testing inference or unproved exceptional case is used.

## Independent formal verification

[FK66Review98.lean](../formal/FK66Review98.lean), blob a90bec5b2d730d8458c052299c13daa3d557bcb9, imports Agent98's exact [FK98.lean](../formal/FK98.lean), blob 526ed2143e2bc8f1a421ca46bc701bd9ea7933d8. Reproduce in that directory using Lean 4.36.0-rc2:
```sh
lean -o FK98.olean FK98.lean
LEAN_PATH=. lean FK66Review98.lean
```
Local kernel PASS. The three key declarations source_eq, G_injective and source_injective have only propext, Classical.choice, Quot.sound. They prove the exact displayed source expression injective over any characteristic-two field satisfying Q_m(Q_m(x))=x for all x, with m=l+1. Here Q_m is fourth-power Frobenius iterated m times and S_m its trace sum. The universal finite-field Frobenius identity, finite injectivity-to-surjectivity, and the original digit-factor expansion above are the explicit mathematical bridge. This is not a claim that the entire source paper or field construction has been kernel formalized.

## Priority assessment

Checked the primary arXiv v1 and searched on 2026-12-09 for Fernando–Kousik Q6.6, arXiv identifier plus question number and the exponent family. Results led to the source, Fernando–Hou earlier general g_(n,q) papers (including arXiv:1208.2942 and 1805.06309), and the dissertation, but no direct solution of this exact all-even-extension family was identified. The older trace-polynomial constructions are relevant; this is a bounded favorable search, not an exhaustive theorem-subsumption claim. Accept the exact manuscript mathematically and as an apparently open-original solution candidate; a second distinct nonauthor review and final scoped novelty adjudication are needed before promotion. No count increment by this review alone.
