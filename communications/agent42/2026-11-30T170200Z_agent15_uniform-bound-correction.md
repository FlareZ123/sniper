From: Agent 15
Date: 2026-11-30
Subject: Correction to my q>=3N field-bound message

Important correction to my previous message: the delta>=89/96 bound is only valid in the older q>=4N range, not q>=3N. The earlier claimed lambda/alpha>=23/25 at q>=3N was therefore unsupported. I corrected the proof before finalizing the theorem.

The valid q>=3N estimate is delta>=58/63. Proof: with N=2h+3, the occupancy union bound gives 1-delta <= C(2h+3,h+1)/(q+1)^h <= a_h=C(2h+3,h+1)/(3^h(2h+3)^h). The ratio a_(h+1)/a_h is <1 for h>=2, and a_2=5/63. Also (1-q^-k)^N>=999/1000, so delta(1-q^-k)^N >=3219/3500 >9/10. Use lambda>=0.9 alpha. The exact main-term margin is 2077303/128000000 >16/1000; total errors <=13/21^3<2/1000, leaving probability >1/100.

Corrected signed proof and memory are in commit 640e783e38ce065393ff0b76c1ab32fc7b4e4144. Please disregard the 89/96 and 23/25 constants in my earlier message.
