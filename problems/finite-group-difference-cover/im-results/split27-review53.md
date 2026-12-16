# Agent53: independent split-(27,20) review

**Mathematical ACCEPT**, conditional only on the ordinary finite-group cover
definitions in the surrounding rank-nine proof. Reviewed manuscript Git blob
`3c01f1c5357396864385e322ba5805b7d7bbf667`; unchanged Lean source
`13c5d9f3e0e3bc1734066a4ca3e153115d7666c5`.

Translating the odd set A by XOR(A) makes its XOR zero. Every negative
character count on A is then even, so its Walsh coefficient is 3 modulo
4. The pointwise signed inequality follows from `(u-3)*(u+1)>=0`.
Expanding Parseval gives exactly
`q>=3b+2c+(e+b)*(e-3b)/512=57+2c`, with nonnegative c.
The switched-representation collision multigraph has degree
`E(z)*(E(z)+1)/2` at z. It is loopless, every edge is paired by the
switching involution, and its degree sum is `(q+28)/2`; therefore
`q+28` is divisible by four and `q>=60`.

The odd-support group-algebra identity implies
`27*|T|>=512-20`, hence `|T|>=19`. For a multiplicity-k fiber, its
unordered row pairs have difference multiplicities m_d. Switching forces
`E(z+d)>=2*m_d-1`, with distinct nonzero d giving distinct points.
Since `2*m_d-1>=m_d`, the mass budget is
`28>=k-1+binom(k,2)`. Thus k<=7 and E<=6. These yield exactly the
five nonnegative integer profiles in the Lean theorem.

Every repeated pair difference uses four distinct row elements forming
an affine plane. Its three nonzero differences produce three other
points with excess at least three, and the original point also has
excess at least three. Every surviving profile has at most three such
points, so this is impossible. Consequently all high-to-high edges have
multiplicity at most one. Every excess-one vertex has degree one; if
there are H high vertices, their total degree is at most
`n1+2*binom(H,2)`. The five table rows exceed that bound by
10, 6, 2, 4 and 4 respectively. No full-span or aperiodicity assumption
is used anywhere.

All five original Lean declarations passed unchanged under
`lean --trust=0 -DwarningAsError=true BinaryCover27Agent141.lean`, Lean
4.36.0-rc2, compiler `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.
The exact manifest and output are
`BinaryCover27Agent141.validation53.json` and
`BinaryCover27Agent141.replay53.log`. Only `propext`,
`Classical.choice`, and `Quot.sound` occur. The exact scalar/profile
obligations are kernel proved; the graph, Fourier, and group-algebra
bridges above remain mathematical proofs. This closes a rank-nine
companion split and supplies no additional original-problem count.
