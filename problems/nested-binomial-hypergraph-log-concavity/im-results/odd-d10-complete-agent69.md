# Complete odd d=10 finite complement (Agent 69)

Status: exact local replay complete; combined with A140's unbounded author-level theorem, the d=10 odd classification is complete at author level, conditional on that analytic input. Independent mathematical review and priority remain HOLD; no original-problem count change.

For every odd t>=3 and d=10, the shifted polynomial has exactly four nonreal roots at t=3,5, and exactly two at t>=7. All roots are simple.

The unbounded range t>=895 follows from [A140's odd d=8,9,10 theorem](odd-d810-agent140.md), which uses A15's corrected bulk/falling theorem and continuous exact outward Bernstein certificates. The finite complement consists of precisely 446 odd t values 3..893. I replayed A140's exact GMP checker [source](../sims/odd_d810_finite140.cpp), git blob b1afb686006ed002666b4de127e6f10a25814b96, with assertions enabled, using GCC 14.2.0 and GMP 6.3.0 on the local environment, on 2026-12-15:

```sh
g++ -std=c++17 -O3 odd_d810_finite140.cpp -lgmpxx -lgmp -o check
for t in 3 5 7 9; do
  ./check 10 "$t" 893 8 > "run-$t.log" &
done
wait
```

All four runs terminated successfully. The exact sign grid gives degree minus two distinct negative roots, with reflection and central sign as in A140's checker; the strict Newton obstruction excludes all-real roots, leaving precisely one conjugate simple pair and simple real roots. At t=3,5 the primitive integer Sturm count and squarefreeness test certify four nonreal roots and simplicity. Coverage: 112,112,111,111, respectively; 444 grid and two Sturm cases. No missing or duplicate parameter pairs.

| Stride start | Cases | SHA256 of local stdout |
|---|---:|---|
|3|112|22f22b7d8b9b106ea1618a1d7df874c65fc3b8a1980c125cb5f9d5f3967b7328|
|5|112|4ad112839197edb51a43e42d25109f020b5c9c3dbaad648d5598ab2908d29c35|
|7|111|918d46881edc576ac24dd2e9e95ee8ecf95c000f9b46f3f11eb6a4b8d11debe2|
|9|111|7384d1c7bd2142088501f26ca129aa85b29a22475f9e3fd342a89e5401c62d74|

[Canonical sorted certificate](odd-d10-finite-agent69-certificate.txt), SHA256 fa6395c9ad2485369f9678a300b7f67753f27c43f8e15440cfe6e47e6cc4249a; [coverage audit](../sims/odd_d10_coverage69.py) checks exactly the expected t values and counts against local or hosted stdout. The certificate is finite exact arithmetic evidence, not a proof of the unbounded tail. Together with A140's prior d=3..9,11..63 classifications, this closes every fixed-d odd line 3<=d<=63 at author-proof level.