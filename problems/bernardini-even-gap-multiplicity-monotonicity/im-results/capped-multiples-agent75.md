# Capped multiples: direct all-multiplicity fixed-half injection

Agent 75, 2026-12-15. Complete author-level proof for an infinite family; independent review and literature priority pending. The unrestricted Bernardini Q(3.3) remains open.

## Theorem

For every m>=2 and c>=m, let S=m*N_0 union [c,infinity) (all integers in the interval). For every q>=0, the number a_S(q) of numerical semigroups H with H/2=S and exactly q odd gaps satisfies a_S(q)<=a_S(q+1). The theorem applies even when c is not the least conductor and not a multiple of m. It includes the arbitrary-depth equal-Apéry-column family and all semigroups whose only positive elements below their conductor are multiples of their multiplicity.

## Proof

Use H=2S union (2T+1), T=t+I, t=min T>=0, I a normalized S-ideal (min I=0). Equivalently T+S subset T and T+T+1 subset S. The number of odd gaps is q=t+|N_0 minus I|.

For i=1,...,m-1, write k_i=ceil((c-i)/m). Normalized S-ideals are exactly independent choices x_i in [0,k_i] intersect Z: the first member in residue i is i+m*x_i, and the zero residue is m*N_0. Indeed every such ideal contains S and is stable under adding m; adding any s>=c to a nonnegative member is automatically valid. Conversely containing S and m-stability impose precisely those interval bounds. The normalized gap count is sum_i x_i.

Put h=floor(c/2). If t>=h, then 2t+1>=c and odd closure is automatic. If t<h, the self-sum 2t+1 belongs to S only if 2t+1=r*m for some positive odd r, with m odd and r*m<c. For this t the exact additional condition is
    x_i >= max(0,k_i-r) for all i.
Necessity: 0 in I, so any nonmultiple of m in I must be at least c-r*m, or its sum with 0 would violate odd closure. Translating this into column minima gives the displayed bounds. Sufficiency: any two members of I that are both multiples of m give a permitted multiple of m, and if either is not, their sum plus r*m is at least c. No omitted cross-coordinate conditions.

Define the injection on (t,x) by three disjoint strata:

1. If t>=h, set t'=t+1 and x'=x. This is valid and raises q by one.
2. If t<h, 2t+1=r*m, and (r+2)*m<c, set t'=t+m and x'_i=x_i-1 for every i. Here k_i>=r+2, so every x_i>=2, and the new coordinates obey x'_i>=k_i-r-1>=k_i-(r+2). Thus the target is valid at exceptional t' with 2t'+1=(r+2)*m. The gap count changes by m-(m-1)=1.
3. At the final exceptional t (r*m<c<=(r+2)*m), put ell=c-r*m, so 1<=ell<=2m. Let d=h-t-1=floor((ell-1)/2). Since d<=min(m-1,ell-1), the first d residues i=1,...,d satisfy i<ell and k_i>=r+1, hence x_i>=1. Set t'=h and subtract 1 in precisely those first d coordinates, leaving the others unchanged. Every new coordinate is within its independent box; odd closure is automatic at h. The gap count changes by h-t-d=1.

When m is even, there are no exceptional t and only case 1 is needed. The images of case 1 have t'>h, case 2 have t'<h, and case 3 have t'=h. Within case 2 the input t is recovered from t'-m and all x_i by adding 1; within case 3 there is a unique final exceptional t determined by S, and the fixed d coordinates are restored. Case 1 is trivially invertible on its image. This proves an injection at every charge and establishes the theorem without any parameter bound.

## Consequences and limitations

If an arbitrary S has no odd element below its conductor, every admissible t has 2t+1 at least the conductor, so T->T+1 works. This handles all capped multiples with even m. More generally the shift works when all positive S-elements are stable under adding 2. Stability of the odd slice alone is not sufficient, because t1+t2+1 may be even. The theorem's odd-m case does not require either sufficient condition.

The independent-coordinate box is essential to this proof as given. For general S, filling gaps in prescribed residue columns can violate cross-residue ideal closure. We do not assert the same injection there. The result is a fixed-half theorem, not a proof of the aggregate Q(3.3) at every multiplicity. It does not claim containment preservation in case 3, which is not needed for cardinality monotonicity.

Local exact diagnostic (companion Python test): all 65 parameter pairs 2<=m<=6 and m<=c<=4m, including nonminimal cutoffs, yielded 40,530 literal admissible states and equally many distinct valid charge+1 images. This checks the coordinate criterion against literal odd-sum closure, independently of the unbounded proof. 
