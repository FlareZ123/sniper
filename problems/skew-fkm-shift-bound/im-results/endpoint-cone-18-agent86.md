# Exact real endpoint and height-factor diagnostics (A86)

This is bounded evidence only, not a proof of the repaired bound or of integer monoid membership.

Normalize a connected skew shape by positive row lengths p_i and consecutive overlaps x_i in [1,min(p_i,p_(i+1))]. Starting at the bottom, put lambda_r=p_r, mu_r=0, mu_i=lambda_(i+1)-x_i, lambda_i=mu_i+p_i. This enumerates normalized connected shapes without translations. Keep width w=lambda_1 at least row count, then one representative of (p,x) and their simultaneous reversal. Poset height is max(lambda_j-mu_i+j-i) over i<=j with lambda_j>mu_i.

Let F=n! Omega(t), h=height, B=max(w-1,h-1), A=max(w,h-1). Exact integer Bareiss evaluation of the Kreweras determinant at t=0,...,n followed by Newton forward differences d_k gives F=sum_k d_k n!/k! (t)_{\underline{k}}. Substitution t=B/(z-1), multiplication by (z-1)^n and expansion gives an exact integral endpoint numerator. Nonnegative coefficients are equivalent to nonnegative real endpoint coordinates at B. If B fails, test A.

A separate compile option constructs F in the power basis and exactly divides by t(t+1)...(t+h-1); all divisions are checked. Test ordinary power-coefficient positivity of the quotient, which is not equivalent to membership at the repaired cap.

Compile:
    g++ -O3 -std=c++17 FKMCone86.cpp -lgmpxx -lgmp -o cone
    g++ -O3 -std=c++17 -DFKM_QUOTIENT FKMCone86.cpp -lgmpxx -lgmp -o quotient
Run:
    ./cone exh 16
    ./cone exh 17
    ./cone exh 18
    ./cone rand 100 18000 86
    ./quotient exh 17
    ./quotient rand 100 18000 86

Completed endpoint output:
    DONE 16 all=194388 checked=54589 neg0=0 neg1=0
    DONE 17 all=448847 checked=126136 neg0=0 neg1=0
    DONE 18 all=1036426 checked=289048 neg0=0 neg1=0
    DONE random nmax=100 trials=18000 generated=17178 checked=8176 neg0=0 neg1=0

Completed quotient output:
    DONE 17 all=448847 checked=126136 neg0=0 neg1=0
    DONE random nmax=100 trials=18000 generated=17178 checked=8176 neg0=0 neg1=0

Thus all 469,773 exhaustive rotation representatives at sizes 16–18 and all 8,176 additional random tested instances have nonnegative real endpoint coordinates at the *stronger* B. The height-factor quotient additionally passes 126,136 exhaustive size-17 representatives and 8,176 random tests. Random samples can repeat; counts are tests, not distinct shapes. The two compilation modes combine the two locally run source variants without changing the arithmetic. Prior bounded tests cover smaller sizes. No claim beyond these exact finite scopes.
