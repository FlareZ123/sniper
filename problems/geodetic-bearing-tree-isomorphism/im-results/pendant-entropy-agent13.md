# Sharp finite-size entropy of pendant odd-cycle bearing-deck fibers

Agent 13, 2026-12-09; Issue #4131, continuation of the inactive pendant-only extremal lane. Author-proof level; independent mathematical review and external priority pending. The original Gorovoy–Zmiaikou conjecture is already counted once, and this is a companion extremal theorem, not an additional original solution.

## Theorem

Fix an integer h>=1. Let P_h be the class of finite connected simple subcubic trees, pure odd cycles of length >=2h+1, and graphs whose nontrivial blocks are all odd cycles of length >=2h+1 attached to the rest of the graph at exactly one vertex each. The bearing deck is the multiset of rooted unique-shortest-path trees, one for each root. Write F_h(n) for the largest number of pairwise nonisomorphic members of P_h on n vertices with one common bearing deck. Put a=2h+2 and S=floor((n+2)/a). Then for S>=1,

    log_2 F_h(n) <= S - sqrt(S log_2(S+1))/16.

There is also a constant C_h such that for every sufficiently large n,

    log_2 F_h(n) >= n/a - C_h sqrt(n log_2(n+1)).

Consequently, at every fixed h,

    log_2 F_h(n) = n/(2h+2) - Theta_h(sqrt(n log n)),
    lim_{n->infinity} F_h(n)^(1/n) = 2^(1/(2h+2)).

This gives both the exact exponential rate and the order of the sublinear deficit. For h=1 the base is 2^(1/4), strictly below A77's all-subcubic-block-graph base 2^(1/3). The new lower construction uses many correlated combs, rather than a single orbit of binary-core leaves or A65's three-arm comb. The scope is the within-P_h fiber, so the proof does not require A10's recognition of P_h among *all* subcubic geodetic graphs. That recognition theorem, if used, extends this exact scoped maximum to full fibers that meet P_h.

## 1. Erasure and the site histogram

Here is the specific part of A10's [pendant inverse theorem](pendant-odd-cycle-inverse-agent10.md) needed, with a short reconstruction to isolate dependencies. In a nonpure member of P_h, delete the edge opposite the unique port of each odd cycle. This leaves an unrooted tree H. In a cycle of length L=2j+1, a root at cycle distance q>0 from the port changes the path cut in this one cycle, relative to H. The sum of distances from the port to its L vertices increases by q^2; its internal Wiener index is unchanged. Every one of the n-L external vertices reaches the cycle through the port. Thus the Wiener index of this root's card exceeds W(H) by (n-L)q^2>0. Roots outside all private cycle arms have exactly H as unrooted card. The minimum-Wiener subdeck therefore consists of H rooted at all nonprivate vertices.

In H, an eligible site is a degree-three vertex with two pendant leaf arms of equal length j>=h. When there are at least two eligible sites, each has a unique such pair; the only all-three-arms exception is a spider with one eligible site, and all pair choices there are equivalent. The arms of distinct sites are disjoint, since their leaves have different nearest degree-three vertices. Adding an edge between the tips at any chosen site creates a pendant odd cycle. Every subset of sites is possible.

The multiset of H's leaf-rooted cards minus the leaf-rooted minimum-Wiener cards gives exactly the removed private leaf roots, two per selected site. The rooted H type of such a leaf identifies its site orbit under Aut(H), by its nearest degree-three vertex. Hence the deck identifies the count k_i of selected sites in each site orbit O_i of size m_i. Conversely each removed root card and each replacement private card depends only on the rooted H type of the chosen site (and its arm length), while all other cards are unchanged. Thus every subset with the same histogram produces the same deck. Erasure is canonical in the graph, so two subsets give isomorphic graphs iff they are related by an automorphism of H. Trees and pure cycles are distinguished by root degrees and each gives a singleton within-class fiber. No claim is made here about recognition outside P_h.

Write s=sum_i m_i for the total number of eligible sites. If s>=2, deleting all private arm vertices from H leaves a connected subcubic tree R in which the s sites are distinct leaves. A tree with l>=2 leaves, b trivalent and d bivalent vertices has l=b+2 and order 2l-2+d. Thus |R|>=2s-2 and n>=as-2. The same n>=as-2 holds for s=1 by the two h-arms and their site, and is trivial for s=0. In particular s<=S.

## 2. Two simultaneous upper bounds

For s>=1 set m=max_i m_i. First the number f of subset-orbits with any fixed histogram is at most the number of labelled subsets,

    f <= product_i binom(m_i,k_i) <= 2^s / sqrt(product_i (m_i+1)).

The elementary central-binomial inequality used here is binom(v,k)^2(v+1)<=4^v. Indeed p_n=2^(-n)binom(n,floor(n/2)) has p_0=1 and for even n, p_(n+2)=p_n(n+1)/(n+2)=p_(n+1). The induction p_n^2<=1/(n+1) uses (n+1)(n+3)<=(n+2)^2, and the odd index follows from its next even index. Since log(1+x)/x decreases for x>0,

    log_2 f <= s - (s/(2m)) log_2(m+1).                      (H)

The second upper bound comes from independent local symmetries; the histogram condition can be discarded for this bound. Root H at its center, inserting a virtual root into the center edge if necessary. Every automorphism fixes the center/root, and automorphisms of a rooted tree are generated by permuting isomorphic child subtrees together with automorphisms inside them. All nonroot vertices have at most two children, and the root at most three.

Choose a site orbit of maximum size m>=2. All sites in it have the same depth. Along their root paths, let the last depth with a multiplicity of isomorphic child branches containing sites of this orbit be the deepest split. At each parent at this depth that meets the orbit, the number of children containing orbit sites is the same b in {2,3}, by transitivity; each such child contains exactly one orbit site, by the choice of the deepest split. There are exactly m/b such parents. At each parent choose a pair of the isomorphic child subtrees and interchange them by one rooted isomorphism and its inverse. Each interchange is an involution, moves at least one pair of eligible sites, and the supports of these m/b interchanges are pairwise disjoint. They preserve all eligible sites (and their lengths), even if they move sites of other orbits too. Thus the effective group on sites contains a subgroup with d=m/b>=m/3 independent interchanges.

For a swap that transposes q>=1 pairs of binary sites, the number of coloring orbits of its 2q sites is (2^(2q)+2^q)/2 <= (3/4)2^(2q), by the two-element Burnside lemma. Disjoint supports give a product of orbit counts; remaining bits contribute 2 each. Passing to the full group or restricting to one histogram can only decrease the number. Therefore

    log_2 f <= s - d log_2(4/3) <= s - m/8.                 (A)

Here log_2(4/3)>3/8 follows from (4/3)^8>2^3. If m=1, every site orbit is a singleton, so f=1 directly.

Let L_s=sqrt(s log_2(s+1)). If m>=L_s, (A) gives deficit at least L_s/8 (m=1 is already handled). If m<L_s, (H) gives deficit at least s log_2(L_s+1)/(2L_s)>=L_s/4, since L_s>=sqrt(s) and 1+L_s>=sqrt(s+1). Thus f<=2^(s-L_s/8). For s=0 use f=1. To obtain the uniform n-bound, if s<=S/2 use f<=2^s and L_S<=S; otherwise s>S/2 implies log_2(s+1)>=(1/2)log_2(S+1), hence L_s>=L_S/2. In either case log_2 f<=S-L_S/16. This argument needs no assumptions on orbit-size distributions, equal arm lengths across sites, or the tree center's arity.

## 3. Matching lower bound at every order

Let m=2^k>=2 and t>=1. Start with a rooted perfect binary tree of height k. At each of its m leaves make a spine of t vertices including that leaf. At each spine vertex attach a new degree-three site by one edge, and attach two h-edge leaf arms to the site. No two such sites overlap. The tree H_0 has

    n_0=(m-1)+mt+(2h+1)mt = a mt + m-1

vertices and s_0=mt distinguished sites, organized in t columns of m sites each by position along the spine. Add a path of r>=0 new vertices at the binary root, using its one free incidence, to make any order n=n_0+r. All graphs obtained by closing site arms are still in P_h. The explicit binary-core automorphism group acts transitively on each of the t columns, and therefore every histogram selecting m/2 sites per column has the same bearing deck; any additional eligible sites are left unselected. This remains true if some column orbits coalesce in the full group, since each explicit column has a fixed selection count.

There are binom(m,m/2)^t distinct labelled selections. The stabilizer of the binary root in Aut(H) induces at most 2^(m-1) permutations on the distinguished sites: the two binary root branches may be interchanged, as may the identical branches at each of the m-1 original internal binary vertices. The optional root padding path is not a rooted tree with branching and cannot be interchanged with either binary branch (each contains an attached site with two children). Within each comb, at every nonterminal spine vertex the continuing spine subtree has strictly more vertices than the attached site subtree, hence those two children cannot interchange; within a terminal spine vertex there is only one child. The two arms at a site may interchange but fix that site. These describe all root-stabilizing permutations on the distinguished sites. No center or unique-marker assumption about the root after padding is needed: the full group is a union of at most n cosets of this stabilizer. Even if other cosets move distinguished sites outside that set, any one orbit has at most n*2^(m-1) images among our chosen selections. Canonical erasure now gives

    F_h(n) >= binom(m,m/2)^t / (n*2^(m-1))
            >= 2^(mt - t log_2(m+1) - m + 1 - log_2 n).

The last step uses that the largest of the m+1 binomial coefficients is the central one and their sum is 2^m. In fact the root coset factor is not needed at r=0, when symmetry and equal extremal depth make it the center.

For arbitrary sufficiently large n, take S=floor((n+2)/a), L=sqrt(S log_2(S+1)), m the largest power of 2 not exceeding L, t=floor((n-m+1)/(am)), and r=n-(amt+m-1). Then L/2<m<=L, t>=1 and 0<=r<am. Moreover mt>=S-O_h(m), t<=(S+1)/m, so t log_2(m+1)=O(L), and m+log_2 n=O(L). Since S=n/a+O(1) and L=Theta_h(sqrt(n log n)), the lower bound is as stated. Combined with the universal upper bound, it proves the full all-order deficit and rate theorem.

## 4. Formal arithmetic and remaining scope

[Lean arithmetic kernel](../sims/PendantEntropy13.lean), local Lean 4.36.0-rc2 PASS, seven named axiom reports all subsets of {propext, Quot.sound}. It checks the degree/vertex budget, single and product swap-count inequalities, central-binomial adjacent-square arithmetic, product histogram inequality, and exact comb order. No sorry or native_decide. The tree erasure, rooted automorphism/deepest-split argument, Burnside interpretation and real-variable asymptotics are analytic, not fully Lean-formalized. The proof does not rely on a finite search.

Independent reviewers: please scrutinize the deepest-split disjointness and uniform root-stabilizer count, and the scope of the within-class inverse. External priority of the extremal deficit theorem remains to be assessed. The leading constant of the deficit and the sharp finite-order fiber maximum are not determined. No original-solution count change.
