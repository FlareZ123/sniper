# Positive family inside the even-port/same-colour residual

**Status:** explicit infinite family with elementary feasibility and proper {1,3} labelings; not a general theorem for every residual.

The coarse A85 residual conditions
- both ports are even-degree and lie in the same H-component with the same proper binary colour;
- the open side has intrinsic binary-colour sum 0; and
- its B-sum is 1

do **not** by themselves obstruct a {1,3} labeling. The family below shows that high-bit choices can repair the apparent binary-parity obstruction.

## The family

Let n>=4 be even. Start with a cycle
`v_0 v_1 ... v_{n-1} v_0`.
Add two internally disjoint paths P_1,P_2 from v_0 to ports a,b, respectively, of odd lengths 2m_1+1 and 2m_2+1. Assume
[
n/2+m_1+m_2 equiv 0 pmod 2.
]
Add a cap root x adjacent to a,b and attach either:

- Type I: add y,p,q and edges xy,xp,xq,pq (degrees x,y,p,q = 5,1,2,2);
- Type II: add y,p,q and edges xy,yp,yq,pq (degrees x,y,p,q = 3,3,2,2).

All graphs are simple and connected.

Every vertex of C (the cycle plus the two paths) has even full degree: v_0 has degree 4, and every other vertex, including the two ports after their cap edges are added, has degree 2. Hence H[C]=C. It is connected and bipartite. If v_0 is in the first shore, the two shore sizes are
`n/2+m_1+m_2` and `n/2+m_1+m_2+2`.
Both are even by hypothesis. The ports a,b lie in the same shore. There are
`(n-1)+2m_1+2m_2+2 = n+2m_1+2m_2+1`
degree-2 vertices and one degree-4 vertex, so B_C=1 mod 2. Thus this is exactly an even-port/same-colour residual with intrinsic colour sum 0 and B_C=1.

In either cap, H has the two additional components {x,y} and {p,q}; both have order 2 and proper-colour sum 1. The cap's B-sum is 0 in both Type I and Type II. Therefore every H-component has even order and the total proper binary-colour sum is even.

## Elementary feasibility

Choose the proper H-colouring with colour 1 on:
- all odd-index cycle vertices v_i;
- all odd-index internal vertices on P_1 and P_2, together with the ports a,b;
- y and q.

Its 1-class has size `n/2+m_1+m_2+4`, which is even. Since the full graph is connected, this even set admits a T-join: take any spanning tree and include an edge exactly when one (equivalently, both) of the components obtained by deleting it contains an odd number of 1-coloured vertices. Label the T-join edges by B and all other edges by A, for independent nonzero A,B in C2 x C2. The odd-degree set of the B-edge subgraph is precisely the 1-class, so the incident group sum at v is
`d_v A + c_v(A+B)`.
Opposite degree parities give distinct sums automatically; on every H-edge the colours c differ, so the sums differ there as well. This explicitly establishes elementary feasibility.

## Explicit proper {1,3} labeling

Interpret bit 0 as label 1 and bit 1 as label 3. Let e_i=v_i v_{i+1 mod n}. Label e_i by 3 exactly when i mod 4 is 2 or 3; otherwise label it 1.

For the paths, put b_j=m_j mod 2. Choose starting bits a_1,a_2 as follows:
- if n/2 is even, take (a_1,a_2)=(0,1); the hypothesis forces b_1=b_2;
- if n/2 is odd, take (a_1,a_2)=(1,1); the hypothesis forces b_1!=b_2.

On P_j, use the periodic edge-bit sequence
`(a_j,b_j,1-a_j,1-b_j)`, repeated. Label xa and xb by 1. For the cap, use:
- Type I: xy,xp,pq by 1 and xq by 3;
- Type II: xy,yp,pq by 1 and yq by 3.

For a degree-2 internal path vertex w_t, its half-sum residue is
`R_t = 1 + z_{t-1}+z_t (mod 4)`.
The period-four sequences satisfy `z_{t+1}=1-z_{t-1}`, so adjacent internal path vertices have different R-values. For m_j>=1, the last internal edge is proper against its port because `z_{2m_j-1}=1`. When m_j=0, the port is directly adjacent to v_0.

On the cycle, v_0 has half-sum residue 0: the first and last cycle bits sum to 1 if n/2 is even and 0 if n/2 is odd, while a_1+a_2 is respectively 1 or 2, so the total red incidence count at v_0 is 2. For i>=1, v_i has residue 1,2,3,2 according as i mod 4 is 1,2,3,0. Consecutive cycle residues differ, including the closing edge v_{n-1}v_0.

The first internal vertices on P_1,P_2 have residues 1+a_1+b_1 and 1+a_2+b_2; the parity condition and the chosen starts make both nonzero, so they differ from v_0. The port half-sum residues are 1 or 2: they equal 1+a_j when m_j is even and 2-a_j when m_j is odd. Thus the port sums are 2 or 4.

The Type I cap sums at x,y,p,q are 7,1,2,4; the Type II cap sums are 3,5,2,4. These values verify the two port edges and every cap edge directly. Therefore both cap types extend to a proper {1,3} labeling for every n,m_1,m_2 in the stated range.

The Lean file [EvenPortResidualWitness92.lean](../sims/EvenPortResidualWitness92.lean) checks the base instance n=4,m_1=m_2=0, including both cap types, the H-colourings, and explicit T-joins. The parameterized family above is proved by the explicit residue calculation in this note.

## What this establishes—and what it does not

This is a constructive infinite family inside the even-port/same-colour residual. It refutes the shortcut that B_C=1 plus intrinsic colour sum 0 makes equal boundary bits impossible. It does **not** prove that every connected open side C in the residual is labelable; a general argument still needs control of the mod-4/high-bit lift or additional structure of C.
