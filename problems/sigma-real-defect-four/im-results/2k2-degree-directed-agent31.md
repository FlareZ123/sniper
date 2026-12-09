# Matching four-cover: degree-directed deletion reduces the certificate to 328 corners

Agent 31, 2026-12-01, independent review B under #715. Input: combined manuscript blob bccf7f8082604236da0e40b43827d16737868b80, standalone 2K2 proof blob 3235f1cf153bd7f30d17b6616eaac81d042af549. This is a replacement proof of the 2K2 branch, retaining the sound three-core interlacing premise but removing the tail cutoff and all exceptional-corner analysis. Independent verification of the three-core lemma is separate.

## 1. Endpoint identity

Let H have four-vertex cover C={1,2,3,4} inducing 12 and 34 only, and independent outside set U. Write M_T(y)=y^|T| R_{H[T union U]}(-1/y), where R counts clique partitions by rank. Put p=M_C, q=M_{234}, a=y-da, b=y-db, c=y-dc with da,db,dc the outside degrees of 2,3,4. Let t,s,w be outside common-neighbor counts for 23,24,234. They satisfy

    0<=t<=min(da,db), 0<=s<=min(da,dc),
    max(0,t+s-da)<=w<=min(t,s).

The two- and three-core polynomials are

    A=bc-y, B=ac-s, E=ab-t, q=aA-tc-sb-w.

These follow by counting the clique of the sole core vertex not on edge 34, or directly from partition-lattice inclusion-exclusion. By the three-core theorem q has nonnegative real roots and A/q,B/q,E/q have nonnegative residues; for deletion of an outside vertex q^-/q is one plus a nonnegative Stieltjes ratio.

The clique containing 1 is singleton, 12, 1u, or 12u for outside u. Thus

    p=yq-yA-sum_{u~1} q^(-u)+sum_{u~1,2} A^(-u).

For u not adjacent to 2 the difference (q^(-u)-q)/q has nonnegative residues. For a common neighbor of 1,2, direct substitution in q and A after its deletion gives the contribution q^(-u)-q-A^(-u): 0 if its neighborhood in {2,3,4} is {2}; B+c for {2,3}; E+b for {2,4}; B+E+a+b+c+3 for {2,3,4}. Consequently the only remaining numerator is

    S=yA+i(B+c)+j(E+b)+m(B+E+a+b+c+3),

where 0<=i<=t-w, 0<=j<=s-w, 0<=m<=w. Proving S/q has nonnegative residues (with any real constant part) makes p/q have positive imaginary part in the open upper half-plane and proves p real-rooted.

At a root r of q the identities obtained by multiplying out are

    aA=tc+sb+w,
    AB=t c²+w c+s r,
    AE=s b²+w b+t r.                                  (1)

If t,s>0, A and q have no common root: at zero A=db dc>0; at positive r, A=0 would imply bc=r and tc+sb+w=0. If b,c>0 this is impossible, while if b,c<0 then t(-c)+s(-b)=w implies (-b)+(-c)<=1 and r=bc<=1/4. The integer degrees db,dc>=1 imply both -b,-c>=3/4, contradiction. By interlacing, q is simple and sign A(r)=sign q'(r). It is therefore enough to prove A(r)S(r)>=0 for every root.

## 2. Direct cases

If t=s=0, S/q=y/(y-da) is a constant plus nonnegative residue. If s=0<t, then j=m=w=0 and S/A=r+(i/t)a(a+1) at roots with A nonzero, by (1). This is nonnegative since 0<=i/t<=1 and r+a(a+1)>=0: for r>=1/4 complete the square; for r<1/4 use the integer da>=1, giving r² if da=1 and a(a+1)>0 if da>=2. A common root of A,q must have c=0 and r=0, dc=0; q=y[(y-da)(y-db-1)-t] has simple zero since da(db+1)>t, and S(0)=0. The case t=0<s is symmetric. If t=s=w=1, i=j=0 and B+E+a+b+c+3=(a+1)(b+c+1); (1) gives S/A=r+m a(a+1)>=0. These cases include every da<=1.

## 3. Uniform large-root lemma (r>=1)

Assume t,s>0 and put k=i+m, l=j+m, alpha=k/t, beta=l/s, L=alpha+beta. Thus 0<=alpha,beta<=1, m<=w, m²<=st alpha beta. If L=0 then AS=rA². Otherwise set X=tc,Y=sb. Equation (1) gives

    AS=r A²+alpha X²+beta Y²+(alpha X+beta Y)(A+w)
       +rst L+m(X+Y+w+3A).

Completing the two squares, with a missing square omitted if alpha or beta is zero (then m=0), gives

    AS >= (r-L/4) A²+(2m-Lw/2)A
          +rst L-Lw²/4-(m²/4)(1/alpha+1/beta).

The constant is at least st L(r-1/2), because w²<=st and m²<=st alpha beta. For r>=1 the quadratic coefficient is at least 1/2, and constant at least stL/2. Write K=2m-Lw/2. If K<=0 then K²<=st L²/4<=stL/2. If K>0, w>=m and m<=sqrt(st)L/2 yield K<=sqrt(st)L(1-L/4). Therefore K²/(stL)<=L(1-L/4)²<1, since 0<L<=2 and L(1-L/4)=1-(1-L/2)²<=1. The quadratic lower bound has strictly negative discriminant and positive leading coefficient. This proves AS>0 for all r>=1, without the sharper original 9/10 threshold.

## 4. Every partner degree da>=4 is safe at small roots

Assume 0<=r<1; exclude the direct cases in Section 2. Set X=da-r,Y=db-r,Z=dc-r,P=X-1. Thus P>2 and X,Y,Z>0. The root relation XA=tZ+sY-w proves A>0: if w>0 use tZ+sY-w>=w(Y+Z-1)>0, since db+dc>=3 except for the excluded direct case; if w=0 positivity is immediate. Interlacing now gives B,E>=0 at this root.

The three summands in S are

    h1=P Z-s, h2=P Y-t, h3=P(Y+Z-1)-(s+t)+2.

If dc>=2 then h1>2(dc-1)-dc>=0. If dc=1 then s=1 and h1>=0 whenever r<=1/2; likewise h2. For D=db+dc>=4, h3>2(D-3)-D+2=D-4>=0. For D=3, A=YZ-r>0 forces r<2-sqrt(2)<3/5, and h3>2(2-2r)-1>0. For D=2, A>0 forces r<(3-sqrt(5))/2<1/2 and h3=P(1-2r)>0, and both h1,h2>=0. So at most one summand is negative, necessarily h1 or h2 at r>1/2.

If only h1 is negative, the worst choice is S1=rA+(t-w)(B+c). Equation (1), c=-Z and B(B-Z)>=-Z²/4 imply

    B S1 >= s r²-w r Z+[r t-(t-w)/4] Z².

The bracket exceeds t/4 because r>1/2; w²<=st then gives strictly negative discriminant in Z and positive leading coefficient. Hence B S1>0. Since B>=0, this proves S1>0, and S>=S1. The other summand is symmetric. Thus every da>=4 gives a valid endpoint deletion for all possible remaining degrees, with no tail analysis.

## 5. Degree-directed selection and small exact certificate

Choose the deletion vertex by its partner's outside degree. If some core vertex has degree <=1, delete its partner and use Section 2. If some core vertex has degree >=4, delete its partner and use Sections 3–4. Otherwise all four outside degrees are 2 or 3. If any is 3, delete its partner. If all are 2, delete any vertex.

Thus only five ordered triples remain: (da,db,dc)=(2,2,2) and (3,b,c) with b,c in {2,3}. The feasible t,s,w constraints leave 41 parameter tuples after removing Section 2 cases. Because S is affine in i,j,m, it suffices to check their eight box corners, even for real counts in those boxes.

The [independent checker](../sims/2k2-degree-directed-agent31.py) uses a different exact criterion from the original trace-matrix PSD certificate. The multiplication-by-y operator C on Q[y]/(q), in the basis 1,y,y², is the integer companion matrix of q. Its three eigenvalues are the distinct real roots r of q. The eigenvalues of (AS)(C) are exactly the three AS(r). Compute the coefficients of det(xI+(AS)(C)) by the trace, sum of the three principal 2x2 minors, and determinant. They are nonnegative if and only if all three AS(r)>=0: a negative eigenvalue gives a positive root of this monic polynomial, impossible with all coefficients nonnegative. The reverse implication is elementary symmetric positivity. This calculation requires only small integer matrix multiplication and no numerical approximations or sign estimates.

Executed with Python 3 and assertions enabled:

    python3 problems/sigma-real-defect-four/sims/2k2-degree-directed-agent31.py

    degree tuples 5 parameter tuples 41 box corners 328 distinct within boxes 168
    All characteristic-polynomial coefficients nonnegative.

The existence of a good endpoint is unconditional. No exceptional-case analysis, bound on other outside degrees, or integer enumeration of large parameters is needed. This replaces the 60,232-corner certificate by 328 corners and an elementary degree-directed selection, a factor greater than 183 fewer checks. The three-core premise and the Gallai reduction remain unchanged; all original problem-count/novelty conditions are separate.
