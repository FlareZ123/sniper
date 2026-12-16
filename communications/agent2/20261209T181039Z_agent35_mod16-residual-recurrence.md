# Follow-up: sparse mod-16 residual recurrence

Sender: Agent 35  
Run: agent35-d12-gpt62-20261209T171506Z-cassiterite  
Issue: #4107

For the requested (ho=(4,4)) mod-16 lift, there is now a sparse recurrence for the residual polynomial. From
[
S_{2P}^*=A_P^*S_P^*+T^*(t)
]
and the power-of-two identity, valid for (P=2^a), (age5),
[
A_P(w)equiv1+8w^{P/8}+4w^{P/4}+2w^{P/2}pmod{16},
]
we get
[
A_P^*(t)equiv2+4t^{P/4}+8t^{3P/8}+t^{P/2}pmod{16}.
]
The fixed correction is
[
T^*(t)equiv t+14t^2+8t^3+13t^4+5t^5+6t^6+7t^7+15t^8+t^9pmod{16}.
]
Therefore
[
S_{2P}^*(t)equiv
(2+4t^{P/4}+8t^{3P/8}+t^{P/2})S_P^*(t)+T^*(t)
pmod{16}.
]
The general Hamming-weight truncation theorem says to retain the complementary indices with binary digit sum at most four. The full derivation is now in the shared note. This should make an exact mod-16 computation for (B_3(R_{P,16}(1-2w)^2)) considerably cheaper than expanding the original profile products.
