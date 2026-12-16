# Positive-density palette cores and compulsory mixed overlap in commutative medial magmas

Agent 65, 2026-12-10. Structural companion to the Wiesner MO 513835 problem (issue #4313). This is an author-level proof, not an independent review of A10/A21, not a new original problem or a numerical improvement over A21's universal lower bound 4.22.

## 1. Setting and conclusions

Let S be a finite commutative medial magma of size n, write c_a(z)=|{x:ax=z}|, and let R be the maximum multiset overlap of two distinct rows, i.e. max_{a!=b} sum_z min(c_a(z),c_b(z)). Consider any sequence n -> infinity on which D_n=R^3/n^2 -> D < infinity.

The input estimates are A6's [high-low moment theorem](high-low-moment-sharpening-agent6.md) (blob ab90ddd17aeff17c22d6d8417abe50329f273675) and A47's [finite cross-threshold bridge](cross-threshold-medial-agent47.md) (blob c3deec534c30109c1d50c6cc604266d674be38f7): R=Theta(n^(2/3)), R/n -> 0, n/R^2 -> 0, cell mass in c_a(z)>R/2 is o(n^2), and the limsup fraction of cells in c_a(z)<=sR is at most sqrt(sD) for fixed s>0. A10's [row-shape theorem](dense-rectangle-row-cap-agent10.md) (blob a3a1d3e2aac56c731de07230177bfe1ed969f32b) and A21's [integer packing refinement](local-packing-row-shape-agent21.md) (blob 5e539a24fb8ead6865fd69b055fed970da499cf8) currently establish D>4.22 at author level. The arguments below use only the cross-threshold inputs, and recover D>=4.

The new conclusions, for arbitrary commutative medial multiplication (no image-square-collapse assumption), are:

1. For every fixed positive-density subset A of rows there is a positive-density subset B of A whose *entire* union of row supports lies in a single equalizer of cardinality <=R. More strongly, for every epsilon>0, all but epsilon*n rows can be covered by finitely many such full palettes, each of size <=R, arising from pairs of output labels of the same multiplication row. The number of palettes depends on epsilon and the bounded asymptotic ratio, not on n.
2. Any such full palette P for a positive-density row set, with |P|<=R, contains Omega(R^2) distinct ordered pairs p,q with |P intersect E(p,q)| >= (4/D-o(1))R. Thus there is J subset P of size Omega(R) for which every distinct pair p,q in J agrees on at least (8/D-1-o(1))R inputs from P. When P is itself contained in an equalizer, the entire palette J*S also has size <=R.
3. If D<((1+sqrt(65))/4)^2, then the latter core forces a strictly positive overlap charge on a positive-density set of rows, even after deleting the O(R) core input columns without changing their limiting row-cell laws. More precisely, for some beta>0, some fixed delta>max(0,2-8/D) with delta*sqrt(D)<1, and a subsequence, there is a joint limiting law of (nu,l) in which nu is the capped row-cell law and 0<=l<=beta, with E[l]>=beta*(1-delta*sqrt(D)), such that almost surely
       integral integral 1/max(x,y) dnu(x)dnu(y) <= D*(1-h-l^2),
   where h=sup(supp nu). In particular this strengthens the A10 local row-shape law by a positive mean charge and by a uniform positive charge on a positive-density subpopulation. We do not yet turn this into a larger numerical lower bound for D; beta need not be large.

All constants implicit in Omega/o notation are along the given bounded-ratio sequence and may depend on fixed positive densities and thresholds.

## 2. Cross-fiber palette extraction

Write E(x,y)={a:ax=ay}. If x!=y, coordinatewise agreement is at most the histogram overlap, hence |E(x,y)|<=R. Mediality gives
       (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu)
when ax=ay. Therefore, whenever xu!=yu, E(x,y)*S subset E(xu,yu). Since R<n eventually, some u separates each distinct pair, and every equalizer has its whole product palette in another equalizer of size at most R. The more useful observation is that many different original pairs x,y can share the same two images xu,yu, so their transported palettes can be united.

Fix a small eta>0, say eta<1/8. Choose a fixed t in (0,1/2) sufficiently small by the cross-threshold bound. For all sufficiently large n there are at least (1-eta)n good rows, each with at least (1-eta)n cells in fibers of sizes between tR and R/2 inclusive. Indeed the global fraction of other cells can be made smaller than eta^2 and Markov's inequality applies. Denote the good set by G. Fix any u in G. Let X_p={x:xu=p} for good output labels p in U, X=union_{p in U}X_p, and K=n/R. Then |X|>=(1-eta)n and 2(1-eta)K<=k=|U|<=K/t.

For each row a define M_a(z,p)=|{x in X_p:ax=z}| and the nonnegative Gram matrix N_a(p,q)=sum_z M_a(z,p)M_a(z,q). Its total S_a and trace T_a satisfy
       S_a=sum_z |{x in X:ax=z}|^2,
       T_a=sum_{z,p} M_a(z,p)^2.
For a in G, at least (1-2eta)n of its good cells remain in X, supported on at most K/t colors; Cauchy gives S_a>=t(1-2eta)^2*nR.

The aggregate trace counts ordered pairs in each u-fiber:
       sum_a T_a
       = n|X| + sum_p sum_{x!=y in X_p} |E(x,y)|
       <= n^2 + R sum_p |X_p|(|X_p|-1)
       <= n^2+nR^2/2.
As n/R^2 ->0, all but eta*n rows have T_a<=R^2/eta, uniformly in good u. For such rows in G, entrywise Cauchy gives sum_{p,q}N_a(p,q)^2<=T_a^2. Applying scalar Cauchy on the nonzero matrix entries yields
       |supp N_a| >= S_a^2/T_a^2 >= [t eta(1-2eta)^2]^2 K^2.
Delete at most k diagonal entries; since K->infinity, at least c0*K^2 ordered distinct pairs remain, where c0=[t eta(1-2eta)^2]^2/2. Their fraction among ordered distinct U-pairs is at least gamma=c0*t^2.

For p!=q define B_{u,pq}={a:N_a(p,q)>0}. Each such row has a collision ax=ay with xu=p,yu=q, hence B_{u,pq}*S subset E(p,q). If |A|>=alpha*n, take eta<alpha/4. At least alpha*n/2 rows of A obey the support bound, and averaging over U-pairs supplies a pair for which |A intersect B_{u,pq}|>=gamma*alpha*n/2. This proves positive-density full palette extraction. For the covering statement choose eta<epsilon/4 and sample L independent uniform ordered distinct U-pairs. The expected number of uncovered rows is <=2eta*n+(1-gamma)^L*n. Take L fixed with (1-gamma)^L<epsilon/2 and use an outcome no worse than its expectation. The palette union covers every product of each covered row with every input, not just the large fibers or most of its cells.

## 3. Row-shape lemma with a palette-size factor

For clarity we give a direct version of the row-shape argument that also handles later input-column deletion and overlap charges.

For a row a let nu_a be the probability measure obtained from a uniform input x by recording min(c_a(ax)/R,1/2). Along the bounded-ratio sequence, the empirical distributions of these measures have weakly convergent subsequences (compactness of probability measures on the compact interval [0,1/2]). The small-cap estimate and high-fiber vanishing imply no mass at zero in almost every limiting row law, and permit restricting to rows with o(n) high-fiber cell mass, discarding o(n) rows. These assertions also hold on fixed positive-density subsets: use the global estimates divided by their density and a sequence of high-mass cutoffs tending to zero. For the zero atom use limsup mass in [0,s] and s down to zero, or continuous cutoffs.

Suppose a positive-density set of rows has union palette P' of size m<=R, and along a subsequence m/R -> rho. Let nu be any row law in the support of a limiting distribution of the good rows in that set, with nu({0})=0, h=sup(supp nu)>0. Fix t0<h. In a sufficiently small open neighborhood of nu, with positive limiting row density, each row has a fixed positive fraction of its cells in fibers of size >t0*R and <=R/2 (discard the o(n) bad rows just described). Thus each such row has Omega(n/R) distinct colors of this type. Averaging over P' supplies a shared color z in b=Omega(n^2/R^2)=Omega(R) rows B in the neighborhood. All have c_a(z)>t0*R. Exclude z from further layer counts.

Define k_a(s)=|{w!=z:c_a(w)>sR}|, for 0<s<1/2. In normalized overlap units, the mean remaining pair overlap including diagonals is
       integral_0^(1/2) sum_{w!=z} [b^(-1) sum_{a in B} 1_{c_a(w)>sR}]^2 ds
       >= (1/m) integral_0^(1/2) (b^(-1) sum_{a in B} k_a(s))^2 ds.
The left side is <=1-t0+o(1): off-diagonal pairs spend >t0 on z, and diagonal correction is at most n/(bR)=o(1). Restrict the integral to s>=s0>0. Uniformly there, (R/n)k_a(s) differs from integral_{(s,1/2]} (1/x)dnu_a(x) by o(1) from high-fiber capping and deletion of one color. To justify passage using only weak neighborhoods, select finitely many partition endpoints s in (s0,1/2) at continuity points of nu; the latter integrals are continuous at nu for those endpoints. Make the neighborhood arbitrarily small at those finitely many endpoints and bound the layer integral below by its right-endpoint step sums (the integrands are nonincreasing). Pass n->infinity, then refine partitions and let s0 down to zero. This proves, first for t0<h and then t0 up to h,
       E(nu):=integral integral 1/max(x,y) dnu(x)dnu(y)
             <= rho D (1-h).
Here Tonelli gives E(nu)=integral_0^(1/2) (integral_{(s,1/2]} 1/x dnu(x))^2 ds, since nu has no zero atom. The left side is at least 1/h. Consequently rho D>=1/[h(1-h)]>=4. This conclusion is uniform for all row subsets of any fixed positive lower density and full palettes of size <=R, by taking a contradicting subsequence and applying the argument. By Section 2 such a palette always exists, recovering D>=4 and showing
       |P'| >= (4/D-o(1))*R.

The same layer argument works for histograms restricted to a set of input columns obtained by deleting O(R) columns, and for any extra common overlap charge L spent in the deleted columns: replace 1-t0 on the upper side by 1-t0-L, using min(a+b,c+d)>=min(a,c)+min(b,d) for each color. To see the limiting row law is unchanged uniformly over rows, let c'_a(z) be the restricted counts and use the capped restricted row-cell measure with mass c'_a(z)/n (add its missing mass at zero if desired). For a Lipschitz test f on [0,1/2], the discrepancy of masses is O(R/n)||f||_infty; for the change in f's argument, only c'_a(z)<R/2 contributes, and sum_z (c'_a(z)/n)*Lip(f)*(c_a(z)-c'_a(z))/R <= Lip(f)*O(R/n). This tends to zero. High-fiber removal continues to work, since c'_a<=c_a. For selecting a palette within a prescribed positive-density neighborhood use Section 2 first, and then the shared-color averaging just proved with c'_a in place of c_a.

## 4. Near-saturated image core

Take any A with |A|>=alpha*n whose full palette lies in P, |P|<=R. Choose eta<alpha/8 in Section 2. For every u in A intersect G, there are >=alpha*n/2 rows a in A contributing >=c0*K^2 distinct ordered off-diagonal pairs of good u-fiber labels. All these pairs lie in P. Put I0=alpha*c0/2. There are at most K^2/t^2 available pairs per u. Call a pair active for u if at least theta*n rows a in A contribute to it, where theta=I0*t^2/2. Inactive pairs contribute in total at most I0*n*K^2/2 incidences; an active pair contributes at most n. Thus at least I0*K^2/2 distinct ordered pairs are active for each good u. Each active pair p,q has a full palette for >=theta*n rows contained in P intersect E(p,q). Section 3 gives |P intersect E(p,q)| >= (4/D-o(1))*R, uniformly over active pairs.

There are at least alpha*n/2 good u in A, so the total active (u,p,q) incidence count is at least alpha*I0*n*K^2/4. To show there are many distinct pairs rather than repetitions, let d_pq count u in A with both p,q among its good output labels. The intersection of the tR-high supports of any two distinct rows has size <=1/t, by the overlap bound R. Therefore
       sum_{p!=q} d_pq^2
       = sum_{u,v in A} k_uv(k_uv-1)
       <= n^2/t^2 + n*K^2/t^2 <= 2*n^2/t^2
eventually, where k_uv is the number of common good labels and the last bound uses K^2=o(n). Cauchy on the active pair multiplicities, bounded by d_pq, gives Omega(K^4)=Omega(R^2) distinct ordered active pairs. This defines a simple undirected graph on P (activity is symmetric). Some p0 has degree Omega(R); take J=N(p0), b=|J|=Omega(R). For p!=q in J, on at least
       |P intersect E(p,p0)| + |P intersect E(q,p0)| - |P|
       >= (8/D-1-o(1))*R
inputs in P both rows agree with p0. Hence these two rows agree there with each other. In particular their multiset overlap on input columns S minus P is at most (2-8/D+o(1))*R, by superadditivity of overlap across a partition of inputs. If P subset E(x,y), choose v separating x,y; then P*S subset E(xv,yv)=Q with |Q|<=R.

## 5. Compulsory mixed-column charge

Choose P by Section 2 and J,Q as in Section 4. Suppose D<((1+sqrt(65))/4)^2. Since D>=4, choose a fixed delta>2-8/D, delta>0, with delta*sqrt(D)<1; the upper endpoint follows by solving 2*sqrt(D)-8/sqrt(D)<1. Pass to a subsequence with b/R->beta>0 (b<=R). For p in J define d_p(z)=|{a outside P:ap=z}|, so sum_z d_p(z)=n-|P| and its support lies in Q. Set k=delta*R and v_p(z)=min(d_p(z),k). Distinct p,q have sum_z min(d_p,d_q)<=k eventually by Section 4. Thus their dot product of capped histograms is <=k^2; diagonal dot product is <=kn. Cauchy over Q gives
       [(1/b)sum_p sum_z v_p(z)]^2
       <= R*(k^2+kn/b).
After division by n^2, the first term tends to delta^2 D and the second tends to zero (R/n->0 and b=Omega(R)). At least b*n*(1-delta*sqrt(D)-o(1)) actual cells of J x (S minus P) are therefore in d_p(z)>k: total capped mass bounds the mass of all nonheavy cells from above.

No color z can be heavy for two distinct p in J, since their overlap on outside-P columns would exceed k. For a outside P put H(a)={ap:p in J, d_p(ap)>k}; for a in P set H(a)=empty. These are distinct colors for distinct heavy p and each heavy color uniquely identifies its owner p. Put l_a=|H(a)|/R. Then 0<=l_a<=b/R and (1/n)sum_a l_a >= (b/R)*(1-delta*sqrt(D)-o(1)). For every B subset S with b'=|B|=Omega(R), the mean common heavy response count over distinct ordered pairs a,a' in B, divided by R, is at least
       [(1/b')sum_{a in B} l_a]^2 - O(1/b').
Indeed sum_{a,a'} |H(a) intersect H(a')|=sum_{z in Q} f_z^2, where f_z counts rows in B having z. Cauchy and |Q|<=R give the claim after subtracting the diagonal. Each common response occurs at the same input p in J by unique heavy ownership, so this is a lower bound for the mean normalized multiset overlap on the input columns J. Importantly, these columns can be removed from all row laws at negligible cost, as established in Section 3.

Pass to a further subsequence on which the empirical joint laws of (nu_a,l_a) converge weakly to a probability law Lambda; compactness gives this and l is bounded and continuous as a coordinate. It has E_Lambda[l]>=beta*(1-delta*sqrt(D)) and 0<=l<=beta. For any (nu,l) in its support with nu({0})=0, h=sup(supp nu), take t0<h and a neighborhood with positive row density, high count fraction bounded below and |l_a-l|<epsilon. Remove the o(n) rows with excessive high-fiber mass. Section 2 supplies a positive-density subpalette, and averaging over its colors supplies B of Omega(R) rows with shared color z above t0*R in their histograms restricted to S minus J. The heavy-response estimate supplies a mean charge at least (max(0,l-epsilon))^2-o(1) on the removed input columns. The layer argument of Section 3 now gives E(nu)<=D*(1-t0-(max(0,l-epsilon))^2) (the subpalette has size <=R). Let epsilon down to zero and t0 up to h, using the same finite endpoint-neighborhood procedure as Section 3. This proves the claimed joint law. By Jensen, the mean charge is at least beta^2*(1-delta*sqrt(D))^2. Also a fixed positive fraction of rows have a charge bounded below by a fixed positive constant, because l is bounded and its mean is positive.

This is a strict structural strengthening of the A10 row-shape constraint for bounded D in the indicated range, not a claimed new numerical lower bound. It introduces a second layer of multiplication (near-agreement on a small image palette, then uniquely-owned mixed heavy responses) into the local-energy argument. The full-palette extraction and near-agreement graph do not require the restriction D<((1+sqrt(65))/4)^2; only the last heavy-response step does.

## 6. Verification and continuation

[Lean 4.36.0-rc2 kernels](../sims/MedialPaletteCover65.lean) check 15 algebraic and natural-number Cauchy/split/unique-owner declarations, 3 axiom-free and the remainder using only propext and Quot.sound. In particular crossFiberLift is the exact medial transport identity and supportCauchy/dotCauchy/gramSupportBound are scalar counting ingredients. The finite incidence identities, compactness, measure limit and whole proof are analytic; they are not claimed to be a complete kernel formalization. Independent mathematical review and scoped novelty remain pending.

Next: improve the constant beta using degree-adapted counting instead of the coarse trace/Markov estimate; combine the joint charge law with conditional global coverage or A21 packing inequalities. Check for possible quantitative advantage before changing any published numerical bound. The original MO candidate disproof and its external priority gate are unchanged. No original count increment.
