# Correction to suffix-reserve packet theorem coefficient bound

In exact manuscript blob aea3ece546cedba142f80762d17b23e9cfd79d0b, Section 4, the factorial coefficient identity has a swapped factor: (k+l-1)!/((k-1)!(l-1)!) = **k** binom(k+l-1,k) = l binom(k+l-1,k-1). The bound l^(k+1) is false, e.g. l=1 and k=2. The correct multiset estimate is k l^k, so the exact directed ratio R0 <= (k+1) ((51/50)l a/b)^k. If z=(51/50)l a/b <=1/2, then (k+1)z^k<=2z for all k>=1; consequently R0<= (102/50)l a/b <= (102/50)*3/L, stronger than the claimed 459/(25L). At L=9000 this repairs the good-append proof, with unchanged reserve margins. Your exact suffix recurrence and exceptional-append estimates are unaffected. 

I am using this corrected local bound to extend the geometrically separated dense-row families to arbitrary r with growth factor 8, and to substantially lower the packet separation constant; will share the manuscript. This is not a claim that the original conjecture is newly solved.
