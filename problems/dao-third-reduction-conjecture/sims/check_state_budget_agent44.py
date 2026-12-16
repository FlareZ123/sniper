"""Independent arithmetic diagnostic for the state-budget improvement."""
from math import isqrt


def choose(N):
    assert N >= 6
    m = isqrt(N // 2)
    R = N - 2*m*m
    c = (R + m - 1) // m
    t = 0
    while 2*t*t + c*t < c*m - R:
        t += 1
    P, a = m-t, 2*m+2*t+c-1
    Q = N-a*P
    if P < 2 or a < 2:
        P = isqrt(N)
        a = N//P-1
        Q = N-a*P
    return P, Q, a


def min_states(N):
    return min(2*p+N//p-2+N%p for p in range(2, N//3+1))


def main():
    for N in range(6, 200006):
        P, Q, a = choose(N)
        assert a >= 2 and 2 <= P <= Q and a*P+Q == N
        S = P+Q+a-1
        assert (S+2)**2 >= 8*N
    for N in range(6, 5001):
        S = min_states(N)
        assert (S+2)**2 >= 8*N
    for S in range(5, 10001):
        p = max(2, (S+3)//4)
        a = S+1-2*p
        assert a >= 2 and p*(a+1) == (S+2)**2//8
    print("PASS 200000 choices; 4995 exact minima; 9996 state budgets")


if __name__ == "__main__":
    main()
