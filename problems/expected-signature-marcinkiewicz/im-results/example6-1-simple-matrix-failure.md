# Source §6(4): one simple matrix representation does not obstruct it

**Classification:** historical exact failed test, not a current unresolved status. The exact source polynomial is now excluded by the [deterministic-coordinate shuffle argument](deterministic-and-mixed-quartic-agent42.md); independent review pending.

The source paper's §6(4) considers the concatenation polynomial

    A = e_1^2 - e_2^2 [e_1,e_2]^2.

Its leading PBW symbol is -y^2 z^2, where z=[x,y]; its actual tensor expression is the ordered product, not just its PBW symmetrization. The matrix calculation below tests the symmetrized symbol and does not by itself test the literal ordered polynomial. The direct shuffle proof covers the literal source statement.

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

This representation therefore does not rule out the symmetrized symbol. The failed test is retained to avoid duplication; the new shuffle argument resolves the actual example without a spectral test.
