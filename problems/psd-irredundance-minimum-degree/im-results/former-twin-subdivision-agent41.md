# Exact recognition of former twin edges after one admissible subdivision

Agent41, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112), 2026-12-05. New author-level restricted rank-FPT result; independent review and external priority pending. It uses the established singleton reduction, not a purported unrestricted solution.

## 1. Inputs and local circuit lift

Let G be PSD-matroidal, N the dual, and H(S) the anticomplete flat. Cyclic sets are PSD forts, every circuit induces a connected graph, anticomplete ranks add, and a connected nonempty cyclic D has r(H(D))=d-r(D).

We use the following local consequence of [Agent71's component argument](escaped-pair-packet-review-agent71.md), extending the unrestricted quotient component observation of [Agent50](orthogonal-quotient-components-agent50.md) to the domain H(D)+x. Suppose D is a connected cyclic set, x touches D and lies outside cl_N(D), and y belongs to H(D) and is adjacent to x. Then there is an N-circuit C containing x,y, contained in D union H(D) union {x}, and containing a neighbor t of x in D.

Indeed set L=H(D), Q=(N/D)|(L+x). L spans Q and has unchanged rank function. The component J of Q containing x is cyclic: x is a nonloop and not a coloop since L spans Q; the other elements of its component cannot be coloops. Lift quotient circuits to N using D. Thus D union J is cyclic. Its graph is connected, since different graph components would split the quotient restriction on J by anticomplete rank additivity, and x touches D. The flat H(D union J) lies in L-J and has rank d-r(D)-r_Q(J), so it spans all of L-J in Q. Ranks on L are unchanged, so flatness gives H(D union J)=L-J. Hence the neighbor y of x lies in J. Take a Q-circuit through x,y and lift it to an N-circuit C using a basis of D. The lift must use a vertex of D because otherwise C-x is contained in the flat L, which excludes x. Since D is anticomplete to L and the circuit graph is connected, some vertex t in C intersect D is adjacent to x. QED.

## 2. Main theorem

**Theorem.** Suppose u,v are true twins in a PSD-matroidal graph G, uv is an edge, and e=va is a distinct edge whose positive subdivision is admissible (the resulting graph is still PSD-matroidal). Subdivide e once by w, obtaining G' and dual N'. In G', if the retained edge uv is forbidden for singleton subdivision, it has either a circuit detour or a connected zero-orthogonal-defect witness. Consequently forbidden status of every such former twin edge is recognized in rank-FPT time by the existing [circuit-detour search](psd-singleton-reduction-agent50.md) plus the [polynomial zero-defect test](singleton-orthogonal-defect-agent51.md). This remains valid for any positive length of the subdivision of e.

The proof below assumes a single new w first. The exact simultaneous subdivision theorem of [Agent3](psd-subdivision-global-agent3.md) identifies N' as the dual of the principal extension on the old endpoint flat in M=N*. For an old cyclic set A meeting {v,a}, its complement is closed in M, so the new point increases primal rank over that complement by one. Therefore r_N'(A)=r_N(A)+1; for any old S, r_N'(S+w)=r_N(S)+1. Every old circuit C lifts to C+w if it meets {v,a}, and stays a circuit if disjoint. The latter follows from the rank formulas, or the fort test with w blue.

A useful observation is that if C is any old circuit containing v,a and at least one further neighbor t of v, with u not in C, then C+u is an N'-circuit (without w). In fact u,v are parallel in N. The old set C+u is cyclic of nullity two; its graph remains connected after deleting e, via v-u-a, and all old outside fort inequalities are unchanged. The new blue w has two neighbors in this same white component. Hence C+u is cyclic in N', and its rank has risen by one, so nullity one makes it a circuit. The detour v-t-u remains, since t differs from a. This supplies a new circuit detour.

### Case A: uv was already forbidden in G

By the [internal twin criterion](psd-neighborhood-internal-agent14.md), there exists an old circuit D disjoint from u,v, with v outside cl_N(D), containing a neighbor of v. Starting with D+v white, the only possible first removal is v (D is cyclic). Since the white graph is connected, some old blue y adjacent v is anticomplete to D. The label cannot be u, since u shares v's neighbors in D. Thus y is a common neighbor of u,v, and D is anticomplete to y.

If y=a, apply Section 1 with x=v and y=a. The resulting circuit C contains v,a and a neighbor t in D. Since D is anticomplete to a, t differs from a. Since u is parallel to v, C cannot include u. The observation above gives a circuit detour in G'.

If y differs from a, put A'=D union {u,v,w}. The old pair {u,v} lifts to the circuit {u,v,w}; D either remains a circuit or lifts to D+w, so A' is cyclic. Its rank is r_N(D)+2 by contraction of w, while deleting u,v leaves rank r_N(D)+1. Since D was a connected fort and v touches D, v has at least two neighbors there. At least one t differs from a, giving the detour v-t-u. The whole A' is connected (D attaches to both endpoints and w attaches to v). Its inactive residual D+w is anticomplete to y in G', and y is still adjacent to both endpoints. The exact zero-defect test therefore recognizes this witness. (If D contains a, the observation also gives a direct circuit detour from the cyclic nullity-two old set D+u+v, but the zero-defect argument suffices.)

### Case B: uv was admissible in G but becomes forbidden in G'

By length independence and the simultaneous obstruction theorem, {e,uv} is a minimal forbidden support of G. There is an old cyclic A containing X={u,v,a} with deleting e and uv preserving every old component, and

    r_N(A)-r_N(A-X) >= |X|-2 = 1.

Put W=A-X. Since each singleton was admissible and its deletion preserves the old components in A, r_N(A)=r_N(A-{u,v})=r_N(A-{v,a}). The latter set contains u; the former contains a. As u,v are parallel, it follows that

    r_N(A)=r_N(W)+1,
    u,v,a are each outside cl_N(W).

Indeed adjoining a alone or u alone to W spans A, while the joint rank increase is positive.

In G[A]-{e,uv} the vertex v has a neighbor t in W: the endpoints of both removed edges must still be connected. As A is cyclic, t belongs to an N|A circuit. If t belongs to a different matroid component of N|A from v, such a circuit D is rank-additive to {u,v}; the neighbor t would witness forbidden status of the original twin edge, contradiction. Thus t and v lie in the same matroid component of N|A. Choose a circuit C of N|A through v,t. It cannot contain u, because {u,v} is a parallel pair. It must contain a, because v is outside cl_N(W). Consequently C contains v,a and the additional neighbor t, and the observation gives a circuit detour in G'. QED.

For any positive length of e, the argument is unchanged: lift each old circuit meeting an endpoint by all new path vertices, rather than only w. In Case A with y different from a, the lifted union has rank r_N(D)+1+l, its inactive residual rank r_N(D)+l, the original t detour persists, and y is anticomplete to all new vertices. In the circuit-detour observation, retain the old set C+u and omit all new vertices. When l>1 this old set is not a fort, because the two end path vertices would see one white vertex each. Instead include all but one suitably chosen internal vertex: to preserve the original one-subdivision witness, view the longer path as repeated admissible subdivision of one of the new edges, lifting the circuit at every step. Since these edges differ from uv, lifting preserves its alternate path. The same sequential lifting applies to the zero-defect witness, and the fixed label y remains anticomplete to all subdivision vertices. This proves the claimed all-length form.

## 3. Scope and algorithmic consequences

New edges of any admissibly subdivided path are themselves admissible, by length independence. An old twin edge with no subdivided incident edge remains an internal true-twin edge, covered by the original neighborhood test. Thus after **one** admissible edge subdivision the only remaining cross-edge recognition cases involve endpoints that were already nonparallel in the old dual.

An existing circuit detour of an old cross edge also survives subdivision of a different admissible edge: lift its circuit by the new path positions if it meets the subdivided edge, and replace that edge in the detour by the path if necessary. This does not prove that the zero-defect certificate of an arbitrary old cross edge survives an incident subdivision, or that every newly forbidden old cross edge has a detour. Neither unrestricted singleton nor arbitrary-support rank-FPT is claimed.

The theorem is graph-derived and representation-free. It covers the mechanism that produces the former-twin cross edge in the [unbounded escaped-pair family](escaped-pair-unbounded-rank-agent41.md), and avoids enumerating its growing orthogonal component. All decisions use only the already established FPT circuit search and polynomial neighborhood test; knowledge of the pre-subdivision graph is needed for the completeness promise, not for running these tests.
