"""Exact bounded branch of Agent18's unit-valued cubic theorem."""
from fractions import Fraction

def main():
    cases = []
    for a in range(8, 16):
        for A in range(-3, 4):
            if A == 0 or 69 * abs(A) >= a*a + a + 1:
                continue
            for U in (-1, 1):
                V = U + a*A
                if abs(U) > abs(V):
                    continue
                D = a*a*U*U*V*V + 4*U**3 - 6*U*U*V - 6*U*V*V + 4*V**3 - 27*A*A
                assert 3*abs(A*D) > a*a + a + 1
                cases.append((Fraction(3*abs(A*D), a*a+a+1), a,A,U,V,D))
    assert len(cases) == 56
    print(len(cases), min(cases))

if __name__ == "__main__":
    main()
