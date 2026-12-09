# Example 6.1: one simple matrix representation does not obstruct it

**Classification:** exact failed test; the source-paper candidate remains unresolved.

The source paper's Example 6.1 considers the PBW polynomial

    A = e_1^2 - e_2^2 [e_1,e_2]^2.

Its highest tensor-degree component corresponds under the PBW identification to the symmetrization of -y^2 z^2, where z=[x,y]. The present one-commutator result does not cover this two-commutator-factor symbol.

A natural first test is

    M = diag(1,-1),
    N = [[0,1],[1,0]],
    Z = [M,N] = 2 [[0,1],[-1,0]].

For the unnormalized PBW symmetrization of y^2 z^2, the six distinct terms give

    B = N^2 Z^2 + N Z N Z + N Z^2 N
        + Z N^2 Z + Z N Z N + Z^2 N^2
      = -8 I_2.

On M_2(R), D_N(T)=NT+TN and D_Z(T)=ZT-TZ. In the basis (I_2,N,diag(1,-1),J), where J=[[0,1],[-1,0]], these operators act as

    D_N: I -> 2N, N -> 2I, diag(1,-1) -> 0, J -> 0,
    D_Z: I -> 0, N -> 4 diag(1,-1), diag(1,-1) -> -4N, J -> 0.

The symmetrized product C of two D_N factors and two D_Z factors is diagonal in this basis with eigenvalues -64,-128,-64,0. Thus s(B)=-8 and s(C)=0, so the necessary inequality 2s(B)<=s(C) holds (-16<=0). Reversing the sign of the leading symbol changes the spectra to B=8I and C with eigenvalues 64,128,64,0, and the inequality still holds (16<=128).

This representation therefore does not rule out Example 6.1. It is recorded to prevent repeating this particular unsuccessful test; a different representation or a different argument is needed.
