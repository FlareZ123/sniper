# Invariant-selector semidirect-product extension (Agent 79)

Let G be a finite group of odd order g, H a finite group of order h≥2 with gcd(g,h)=1, and α:H→Aut(G) an action. Suppose S contains exactly one of each inverse pair in G minus the identity and is invariant under α(H). Let K=G⋊αH.

For x=(u,a), y=(v,b), define M[x,y]=1_{a⁻¹b=e}−1_{u⁻¹v∈S}. Since (x⁻¹y)_G=α(a⁻¹)(u⁻¹v) and S is invariant, this depends only on x⁻¹y: M is group-circulant on K.

The diagonal is one. For distinct indices with u=v, both opposite entries are zero. For u≠v, exactly one of u⁻¹v and v⁻¹u lies in S, while the H-identity indicator is symmetric; hence M[x,y]M[y,x]=0.

After ordering by G,H, M=J_G⊗I_H−B⊗J_H, where B_uv=1_{u⁻¹v∈S}. Its row and column sums are m=(g−1)/2, and B+Bᵀ=J_G−I_G. On the real zero-sum subspace W_G, B+Bᵀ=−I. If Bz=0 for z∈W_G, then 0=zᵀ(B+Bᵀ)z=−||z||², so B is invertible on W_G. The four tensor sectors have ranks h−1, g−1, 1, and 0. The constant-sector scalar g−hm is nonzero, since h|g would contradict gcd(g,h)=1 and h≥2. Thus rank(M)=g+h−1 over R and every characteristic-zero field.

If the image of α has odd order, an invariant selector S exists: the image acts on inverse pairs, and the stabilizer of each pair has odd order, so its induced homomorphism to the pair-flip group C2 is trivial. Choose an orientation on each orbit and transport it equivariantly.

Concrete example: G=C7, H=C6, with b∈C6 acting by multiplication by 2^b mod 7. The image has order 3 and S={1,2,4} is invariant. The semidirect product is nonabelian of order 42; its group-circulant fooling-set matrix has rank 12. Exact modular elimination over F101,F103,F107 verifies the rank.

For an infinite balanced family take G=C7^k, H=C6^m, with H acting coordinatewise on the first min(k,m) coordinates through multiplication by 2 and trivially on the rest. The action image is a 3-group, so an invariant selector exists. Since log_6(7) is irrational, density of irrational rotations gives k_j,m_j with 6^m_j/7^k_j→1. The semidirect products are nonabelian and yield order 7^k_j6^m_j and rank 7^k_j+6^m_j−1, hence order/rank²→1/4.

This is a structural extension of the cyclic construction, not a separate original-question count. Literature priority for this group-circulant formulation has not been assessed.
