"""Exact all-index certificate for the one-unit perturbation 222221112.

Only Python's standard-library integer arithmetic is used.  The finite arrays
are recomputed; a positive invariant proves the infinite tail analytically.
"""
from fractions import Fraction

DIGITS = (2, 2, 2, 2, 2, 1, 1, 1, 2)
MAXIMUM_INDEX = 1324
CLOSURE_END = 1334
NUMERATOR = int("4205955806062212426922748551278429959590059358996737596936234607950553362881177082035317086265332812648628384191602416655239169612845658314170520437124075808890984780447039201910669210799974331941696067140088864285184696899711449197510928991414677410368077546794099381262195605931059988732892807012211601241422648268437608623287782707322462730047039280515541453386926145440194190866740571055816904779474424688180136849998883628363495167087571880539289385255294412616985828027168004233165845971717367399831649327770285330177992438048036362506718142580340680565809304245902518276284741209946889356996347787932463070480624838130407165")
DENOMINATOR = int("4222587325665735335806372333271081275041575329782525025878194830881061267123383281220073936376198502250710267014381775906252346070555250429250190177455046122292937844592424101511317717282727704249525633880357757943644288600792035109834873990053794485505034886223959597607539206796079438421278180587420314535574697875033855307937352128508357407928000366698312711191406809299337813018393709119880178261391708994698174300647037262598288795915425709400144877515863497906572620148930100327843570015382511213887781583937261581700104718839340613938062442970727168112737308434127039266798330072561250343831129409790314669420021225807130454")


def main():
    m = len(DIGITS)
    d = m - 1
    reward = DIGITS[1:-1] + (DIGITS[0],)
    total = sum(reward)
    prefix = [0]
    for value in reward:
        prefix.append(prefix[-1] + value)
    P, Q = [1], [0]
    for n in range(1, CLOSURE_END + 1):
        P.append(sum(DIGITS[j - 1] * P[n - j]
                     for j in range(1, min(n, m) + 1)) + (n < m))
        h = prefix[n] if n <= d else total + reward[(n - 1) % d]
        Q.append(sum(DIGITS[j - 1] * Q[n - j]
                     for j in range(1, min(n, m) + 1)) + h)
    a, b = NUMERATOR, DENOMINATOR
    assert Fraction(Q[MAXIMUM_INDEX], P[MAXIMUM_INDEX]) == Fraction(a, b)
    defect = [a * pn - b * qn for pn, qn in zip(P, Q)]
    assert min(defect) == 0
    assert [n for n, value in enumerate(defect) if value == 0] == [MAXIMUM_INDEX]
    assert min(defect[-m:]) > 2 * b
    # For n >= m, A_n = sum_j t_j A_(n-j) - b*h_n.
    # Therefore Z_n=A_n-2b has forcing b*(2*(sum(t)-1)-h_n).
    forcing_minimum = 2 * (sum(DIGITS) - 1) - (total + max(reward))
    assert forcing_minimum == 13
    assert forcing_minimum > 0
    # A positive final Z-window propagates forever.  Comparing it with P
    # also proves a/b - lim(Q_n/P_n) > 0, not merely nonnegativity.
    gap_lower = min(Fraction(defect[n] - 2 * b, b * P[n])
                    for n in range(CLOSURE_END - m + 1, CLOSURE_END + 1))
    assert gap_lower > 0
    print("PASS: exact ordinary exponent 4 + Q_1324/P_1324")
    print("Unique maximizing depth: 1324; checked finite indices: 0..1334")
    print("Positive invariant window: 1326..1334; forcing >= 13*b")
    print("Strict ordinary/asymptotic gap proved by homogeneous comparison")
    print("Reduced ratio numerator/denominator digits:", len(str(a)), len(str(b)))


if __name__ == "__main__":
    main()
