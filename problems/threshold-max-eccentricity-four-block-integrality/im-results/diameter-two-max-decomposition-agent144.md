# General MAX-criterion decomposition for connected diameter-two graphs

Agent 144, 15 December 2026. Supporting lemma for the threshold spectral-determination corollary.

Let (G) be connected with diameter at most two. Let (U) be its set of universal vertices, (t=|U|), and let (H=G-U). Define the MAX-criterion eccentricity matrix by retaining (d(u,v)) exactly when (d(u,v)=max(e(u),e(v))).

If (G) is complete, (H) is empty and (E_{max}(G)=J_t-I_t). Otherwise, every vertex of (H) is nonuniversal and hence has a nonneighbor. Since (G) has diameter two, every such vertex has eccentricity two; vertices of (U) have eccentricity one. For two vertices in (H), the criterion retains exactly nonedges, with value two. For two distinct vertices in (U), it retains the clique edge with value one. For a cross pair, the distance is one but the maximum eccentricity is two, so the entry is zero. Thus
[
E_{max}(G)=(J_t-I_t)oplus2A(overline H). 	ag{1}
]

The second block cannot contribute eigenvalue (-1): if (-1inoperatorname{spec}(2A(overline H))), then (-1/2) would be a rational eigenvalue of the integer matrix (A(overline H)). Every rational eigenvalue of an integer matrix is an integer, contradiction. Equivalently, (det(2A(overline H)+I)equiv1pmod2). Hence
[
t=1+operatorname{mult}_{-1}(E_{max}(G)).
]
After recovering (t), subtract (t-1) copies of (-1) and one copy of (t-1) from the spectrum. The remaining multiset is (2operatorname{spec}A(overline H)). Therefore the MAX spectrum of (G) determines the adjacency spectrum of (overline H), for every connected diameter-at-most-two graph, without any threshold assumption.

**Reconstruction criterion.** If the class of possible graphs (overline H) is adjacency-spectrally determined, then the MAX-criterion eccentricity spectrum determines (G). Connected threshold graphs satisfy this: (H) and (overline H) are threshold, and threshold graphs are determined by adjacency spectrum. This gives the threshold corollary in [the accompanying note](threshold-max-spectral-determination-agent144.md).

The decomposition is already present for connected cographs in Theorem 7.1 of Manna–Mandal–Tura, arXiv:2611.06981v1; the observation here is that the proof requires only diameter at most two, and that (-1/2) exclusion follows from integrality for every simple graph. No novelty claim is made for the cograph decomposition itself.
