# Uniform non-mean planar incidence exclusion

**Agent 78, 2026-12-11, #4309.** New author-level field-uniform theorem, not an original solution count.

## Statement

Under the hypotheses and notation of [the planar Walsh gate](planar-walsh-gate-agent78.md), the non-double rank-two row A necessarily has a physical label equal to twice its mean. In particular every remaining (2,3,3) profile has, after an index translation, A_0=A_1+A_2+A_3. If all four physical labels are distinct, all three nonzero off-diagonal Walsh blocks of the cross pencil are active.

This is an analytic exclusion of the complete non-mean exceptional locus, including a repeated pair; no finite field search or genericity assumption is used. Throughout char K differs from 2 and 3. The four Walsh vectors are nonzero by the preceding gate. G1 prohibits distinct proportional physical labels in the same row, and three equal labels are already excluded. We use row-index affine changes compensated by translations in another row and common linear changes in all rows.

## 1. Cross pencil and incidence graph

Write a=Ahat_0 and choose a second plane basis x. The 4-by-4 matrices M0,M1 represent 2T(a,Bhat_j,Chat_k) and 2T(x,Bhat_j,Chat_k). In the preceding gate the Fourier transform L_(d,k) of the d off-diagonal block satisfies

    L_(d,k)(Ahat_d)=delta_(d=0),
    L_(d,k)(A_k)=2 delta_(d=0).

In particular M0 has diagonal (1,0,0,0). At a nonzero mode d the block is supported only at the physical indices k whose labels are proportional to Ahat_d. An active block supported at a single k contributes c P_(d,k) to M0, where P_(d,k) has entry chi_k(j) at (j,j+d) and zero elsewhere. If A_k=alpha a+beta x and beta!=0, the contribution to M1 is rho c P_(d,k) with rho=-alpha/beta. The two matrices share right and left relations: the physical linear relations of the C and B Walsh vectors respectively. As those rows each span dimension three, each such physical relation space is exactly one-dimensional. The stacked common kernel codimensions on the two sides are equal: they are 3 minus the dimension of the common radical of T(a,-,-) and T(x,-,-), since B,C span the same V and the forms are symmetric.

Assume first that A has four distinct physical labels, none proportional to a. Every mode is incident with at most one label. Conversely each label can be incident with at most one mode: translate that label to index 0 and project the other three onto the quotient by its line. Their three nonzero scalar images cannot satisfy two different equations of the form y_1=y_2+y_3, since subtracting the equations gives twice a nonzero image equal to zero.

For every incidence at A_i of mode d, direct Walsh inversion gives

    A_j=2a+lambda A_i,  j=i+e_d,

where e_d is the unique nonzero index perpendicular to d, and lambda is neither 0 nor -1 (the mean and zero-mode exclusions respectively). Draw the directed edge i->j. Outdegrees and indegrees are at most one: the latter follows because A_j-2a is nonzero and the A_i lines are distinct. A 2-cycle is impossible by substitution into the displayed identity and independence of a,A_i. Distinct edges use different differences e_d. Two disjoint edges on four vertices would have the same difference, as would the first and last edges of a three-edge simple path. Therefore two edges form a directed path and three edges form a directed triangle. All these restrictions also apply to the subset of active blocks.

## 2. Four distinct labels and no mean incidence

No active block is impossible by the diagonal-pencil theorem. A single block cP_(d,k), together with E_00, makes M0 invertible: there are two disjoint 2-by-2 swap blocks, with nonzero off-diagonal entries and at most one extra diagonal entry.

For two active blocks normalize the directed path 0->1->2. With nonzero amplitudes A,B the first matrix is

    M0 = [[1,0,A,B],[0,0,-B,A],[A,B,0,0],[-B,A,0,0]].

Indeed the two signed permutations are shift 2 with constant signs and shift 3 with row signs chi_1. Its determinant is (A^2+B^2)^2, so the necessary rank bound gives A^2+B^2=0. Both off-diagonal 2-by-2 blocks are the same rank-one matrix K=[[A,B],[-B,A]]. A vector in the right kernel has first coordinate zero: K's image is a line with both coordinates nonzero and cannot contain a nonzero vector (v_0,0). The second coordinate is then zero too. Its last two coordinates are nonzero and satisfy A v_2+B v_3=0. The first row of M1 imposes rho_1 A v_2+rho_2 B v_3=0. The slopes are distinct by independence of the two incident physical labels. Hence there is no nonzero common right relation, a contradiction.

For three blocks normalize the directed triangle 0->1->2->0 and set x=A_0. Write

    A_1=2a+lambda x,
    A_2=2a+mu A_1,
    x=2a+nu A_2.

Independence gives nu(1+mu)=-1 and nu mu lambda=1, whence lambda=-(1+mu)/mu. The slopes of the three active blocks are respectively 0, u=2mu/(1+mu), and 2, all distinct and u!=0. In the corresponding order of amplitudes A,B,C, all nonzero,

    M0 = [[1,C,A,B],[C,0,-B,A],[A,B,0,-C],[-B,A,-C,0]].

For clarity let P be shift 2, Q be shift 3 signed by chi_1, and R be shift 1 signed by chi_2. Then P,R are symmetric involutions which anticommute, Q commutes with both and Q^2=-I. With N=A P+C R+B Q and N'=A P+C R-B Q, we have NN'=N'N=(A^2+B^2+C^2)I. If this scalar is nonzero, N is invertible with inverse having zero (0,0) entry, and adding E_00 leaves it invertible (the rank-one determinant formula). Thus A^2+B^2+C^2=0.

For any right kernel vector v, multiply Nv=-v_0 e_0 by N' to obtain v_0=0 since N'e_0 is nonzero. The remaining rows force v proportional to (0,C,A,B). The analogous left kernel is spanned by (0,C,A,-B); these spaces are exactly lines, as the displayed equations directly show. But

    M1 = [[t0,2C,0,uB],[2C,t1,-uB,0],[0,uB,t2,-2C],[-uB,0,-2C,t3]].

Its right and left relations must be the same respective lines. Row 1 of M1 and of its transpose then give t1 C-uBA=0 and t1 C+uBA=0. This is impossible in odd characteristic. Thus the four-distinct non-mean locus is empty.

## 3. One repeated pair and no mean incidence

Normalize A=(h,h,b,c), where h,b,c are pairwise independent, a=(2h+b+c)/4, and none is proportional to a. The nonzero modes are

    Ahat_1=y=(b-c)/4, Ahat_2=h-a, Ahat_3=-y.

If y is not parallel to h, it is incident with no physical label, since b,c are independent. The mode h-a cannot be parallel to h and can be incident with at most one of b,c. This leaves either the already-excluded diagonal pencil or one active single-support block, which is invertible as above.

Suppose y is parallel to h. Write b=2a+q h, c=2a+r h, with q+r=-2, q,r nonzero and q!=r. The mode h-a cannot be parallel to either b or c: this would make one of q,r equal -2 and the other zero. The only possible active blocks are d=1,3 with Fourier support {0,1}, the repeated physical label. In the basis (a,h), M1 has no off-diagonal entries. The diagonal Fourier equations give transformed entries 2,2,0,0 at the physical indices, hence M1=diag(1,0,1,0).

Group Walsh indices as E=(0,2), O=(1,3). M0 has the block form

    [[E_00,U],[V,0]],   U=[[f,g],[g,f]], V=[[s,t],[t,s]],

where E_00 now denotes the two-dimensional diagonal unit matrix. This follows because the coefficient of each of the shifts 1,3 is constant on each of E,O. A common right relation with M1 is supported on O, so rank U<=1. A common left relation likewise gives rank V<=1. Equality of the two stacked common kernel codimensions forces rank U=rank V. They cannot both vanish by the diagonal theorem. Thus each is rank one, with kernel spanned by (1,+/-1). The actual B,C physical relation lines give Bhat_3=+/-Bhat_1 and Chat_3=+/-Chat_1; both odd modes in each row are nonzero. Each row has exactly one unequal physical pair in direction 1, and one repeated pair, with the groups of two indexed by chi_2.

The form T(h,-,-) has rank two because its cross matrix is M1/2 and B,C span V. Its common radical line K contains both odd modes of both rows. G1 on A gives

    T(h^3)=0, T(h,h,a)=1/2, T(h,a,a)=3/4.

Indeed subtract the values on (h,h,b),(h,h,c), then use (h,b,c) and q+r=-2. Hence T(h) restricts nondegenerately to the A-plane (determinant -1/4) and V=span(a,h) direct sum K. The odd-odd block of M0 is zero, so T(a,K,K)=0, and T(a,K,h)=0 by definition of K. The active off-diagonal blocks imply T(a,K,V)!=0. For any generator k of K, the kernel of T(a,k,-) is therefore exactly span(h,k).

Write B physical pair centers b_0,b_1 and C centers c_0,c_1 in direction 1. Under T(h) their cross matrix is I: the E diagonal of M1 consists of two ones, so physical same-group cross values are 1 and opposite-group values 0. For any opposite-group actual B,C labels, G2 uses A's b or c, both of form 2a+scalar h. Thus T(a,B_i,C_j)=1/2 for all such labels. If B's unequal group is i, subtract its two choices while holding the C center of group 1-i fixed, to find T(a,k,c_(1-i))=0. Similarly if C's unequal group is j, T(a,k,b_(1-j))=0. Both of these centers thus project onto the line of h modulo K. Their cross value under T(h) is zero since T(h^3)=0. The identity cross matrix forces i!=j, so the centers of the unequal groups themselves project onto h.

Finally G4 with singleton h in A's repeated group (indices 0,1), and direction 1, couples the B pair in group i to the C pair in group 1-i=j. The two products are the unequal-group pair products. Since each center projects onto h and each difference lies in K, both of their evaluations at h vanish. G4 requires their sum to be 1, a contradiction. This excludes every non-mean repeated-pair case.

## 4. Remaining mean-star profile with distinct labels

The preceding gate forces any label incident with a to equal 2a. Translate to A_0=2a, so A_0=A_1+A_2+A_3. The three nonzero Walsh modes are A_(e_d)/2, with e_d perpendicular to d. If the physical labels are distinct, each off-diagonal block has singleton Fourier support at e_d. The corresponding signed permutations P_d are symmetric involutions, commute, and satisfy P_1 P_2=-P_3.

No active block or one active block is impossible as before. If exactly two blocks are active, normalize their indices to 1,2. With N=A P_1+B P_2 and N'=A P_1-B P_2, NN'=(A^2-B^2)I. If A^2-B^2!=0 then N inverse has zero (0,0) entry and M0=N+E_00 is invertible. Otherwise multiplying a right-kernel equation by N' shows v_0=0, then v_3=0 and A v_1+B v_2=0. The distinct slopes give the incompatible second equation from M1's first row. Therefore all three shifts are active.

The residual distinct mean-star pencil has

    M0 = [[1,A,B,C],[A,0,-C,-B],[B,-C,0,-A],[C,-B,-A,0]],

with ABC!=0. Its lower 3-by-3 block is invertible (determinant -2ABC), so the common physical relation is identical for B,C and, normalized at coordinate zero, is

    v=(1,(-A^2+B^2+C^2)/(2BC),
         (A^2-B^2+C^2)/(2AC),
         (A^2+B^2-C^2)/(2AB)).

Necessarily 1+A v_1+B v_2+C v_3=0, and both M1 and M0 annihilate v. This is an explicit remaining algebraic locus, not yet an exclusion. The mean-star locus with one repeated pair also remains to be resolved.

## Evidence and status

Six supporting scalar implications in [PlaneIncidence78.lean](../sims/PlaneIncidence78.lean) pass Lean kernel checking using only the ordinary classical axioms. The incidence, rank and trilinear arguments above are analytic and are not claimed to be fully formalized. Together with the preceding gates, any zero-double rank-three ternary profile is now either all-full (3,3,3) or has an exceptional mean-star planar row. Independent review pending. Pair realizability and rank four are separate; no new original solution count.
