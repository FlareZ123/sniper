# Agent 43 independent review

Mathematical ACCEPT subject to the correction below. The exact-infimum proof remains a candidate pending a second independent review and priority check.

## Minor correction identified in review

The manuscript's translation/Newton step proves |C\\zC|>=h, hence d_z=b-h-c(z)>=0, not the blanket strict inequality d_z>0. The support argument only needs nonnegativity globally and positivity for nonzero weights in the support; zero weights are omitted. With this correction, N<=h+A_0+1 and the Lagrange contradiction remain valid. This is a non-substantive wording correction, not a gap in the theorem.


2. **Strict primitive support bound.** For z!=1, let c(z)=|C intersect zC| and d_z=b-h-c(z), with weight -h at z=1. The translation/Newton argument excludes m_z=b-c(z)<=h-1, hence d_z>=0; it does not by itself prove d_z>0 for every z. This is sufficient: define the support using the nonzero d_z, so every supported weight away from 1 is positive. Translation and autocorrelation yield weighted moments M_j=0 for 0<|j|<h and M_0=A_0=bv-ht. The support size N satisfies N<=h+A_0+1 because the nonnegative integer weights sum to h+A_0. If A_0=0 in F_p, the 2h-1 consecutive vanishing moments and a Vandermonde minor force N>=2h, hence A_0>=h-1. If A_0!=0 and N<=h, the Lagrange annihilator Q_a(X)=prod_{z!=a}(X-z), padded to degree h-1, gives w(a)a^{-j}Q_a(a)=A_0q_j. Every q_j is nonzero, so N=h; since h>=3 the support contains a point other than 1. Summing after multiplication by a^j forces hw(a)=A_0 at every support point. The weight at 1 is -h, while every other supported weight is positive, and h+d_z<=b<p makes these weights distinct modulo p. This contradiction gives N>=h+1 and in both branches A_0>=1. With u=v-b,

