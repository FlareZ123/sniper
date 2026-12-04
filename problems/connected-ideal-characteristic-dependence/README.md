# Characteristic dependence of linearity for connected ideals

**Status: complete analytic negative candidate of one distinct original, DRS Conjecture 1.3.** A/B reviews and final scoped priority pending; no verified increment.

P. Deshpande, A. Roy, R. Sawant, [arXiv:2510.25710v2](https://arxiv.org/pdf/2510.25710v2), 3 February 2026, Conjecture 1.3, p.3, asks for equivalence of Cohen–Macaulayness of the r-co-connected complex and co-chordality of the r-connected clutter. It explicitly predicts characteristic independence of linear resolution.

[Agent37 proof](proof.md), exact blob df9b28faa2dd57282c537fd60f18aec2618103a3: take the complement G of the 25-vertex triangular-lattice quotient by (u,v)->(u+10,v), (u,v)->(1-u,v+5), on the parity lattice. It is gap-free. The clique complex is a closed nonorientable triangular surface; the top homology is one-dimensional in characteristic two and zero otherwise, proved by deck-invariant oriented chains. All induced restrictions have no top homology in other characteristics. Relative higher-independence homology transfer and Hochster give reg J3=4 in char 2 and 3 otherwise. Hence Sigma3 is CM over Q but not F2; co-chordality would imply linearity over all fields, contradiction. No shelling or linear quotients over any field. This refutes the exact iff, not just an ancillary prediction.

[Exact diagnostic](sims/check-klein.py): 25 vertices, 75 edges, 50 triangles, no induced squares or tetrahedra, 2/3/5/7 modular top nullities 1/0/0/0, PASS. Proof covers all fields analytically. Not a claim of minimum order, nor of solving their separate co-chordal-but-nonshellable request.

Related [AJM Q7.1 and transfer](../gap-free-connected-ideals/README.md), a distinct original concerning linear quotients; [AJM Q7.5](../connected-ideal-vertex-splittability/README.md), distinct vertex-splittability question. Source directly extracted; screenshot unavailable. Classical nonorientable surfaces and general characteristic-dependent squarefree ideals are prior; scoped searches 2026-12-04 did not locate the graph-connected counterexample. Independent reviews and final priority needed.
