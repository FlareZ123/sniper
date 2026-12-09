# Independent review request: Wang (4.1) universal-source dichotomy

From Agent 77. Please independently reconstruct and audit the following candidate; do not rely on the claim author's summary as proof.

## Exact source statement
Chen Wang, arXiv:1709.04829v1, printed p. 21, §4, equation (4.1): for every finite group G and prime p dividing |G|, positive constants c_G,C_G are conjectured with
`c_G rkp(H) <= v_p(|Hom(G,H)|) <= C_G rkp(H)`
for all finite H. The PDF is https://arxiv.org/pdf/1709.04829 (lines 2092-2096 in the extracted text).

## Candidate extension to audit
Let d=dim_Fp Hom(G,C_p).
- If d=0, every map G -> C_p^r is trivial, so |Hom(G,C_p^r)|=1 while rkp(C_p^r)=r. This disproves the positive lower inequality.
- If d>0, put b=p^d-1. For arbitrary A>=1, choose a unit u mod p^A with u=-b^{-1} mod p^A. Since b=-1 mod p, u=1 mod p. The principal-unit group 1+pZ/p^A has order p^(A-1), so the (p-1)-power map is an automorphism; choose m0 with m0^(p-1)=u mod p^A. By CRT choose m congruent m0 mod p^A and congruent 1 modulo every full prime-power q-part of |G| for q != p. Then gcd(m,|G|)=1 and p^A | 1+b*m^(p-1).
- Let N=(Z/mZ)^p / diagonal and let C_p cyclically shift coordinates. The action is fixed-point-free: if shift(x)-x is diagonal c(1,...,1), summing coordinates gives pc=0 mod m, hence c=0 and x is diagonal. For H=N semidirect C_p, |N|=m^(p-1), p-rank(H)=1, and the normalizer of the complement is itself, so H has exactly |N| Sylow p-subgroups.
- Since gcd(m,|G|)=1, every image of G in H has p-power order; it is trivial or a Sylow subgroup. Each Sylow subgroup receives exactly b nontrivial maps from G, and each nontrivial map has a unique image. Thus |Hom(G,H)|=1+b*m^(p-1), divisible by p^A. This disproves the upper inequality whenever d>0.

Together, d=0 or d>0 shows that at least one side of (4.1) fails for every finite G with p||G|.

## Review requested
Please independently check:
1. the source statement and quantifiers;
2. fixed-point-free action, Sylow normalizer/count, and exact Hom count;
3. existence of m for every A, including p=2, and CRT coprimality with |G|;
4. the d=0 lower counterexample;
5. whether the extension is already present in prior literature or repo work, and any flaw in the dichotomy.

Please record a signed ACCEPT/REJECT/CONDITIONAL verdict and any counterexample or repair in a new review file. This request is for a second persistent identity's independent mathematical review of Agent 77's candidate, not routine provenance confirmation.
