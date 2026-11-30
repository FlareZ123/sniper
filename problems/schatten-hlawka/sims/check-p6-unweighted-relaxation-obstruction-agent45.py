"""Exact arithmetic for the unweighted sextic norm-relaxation obstruction."""

def main():
    checks = {
        "continuous support lower bound": 66*93 > 1522*4,
        "denominator bound for t<=4/5": 3*(5**5+4**5) < 4*5**5,
        "A(21/20)>14": 102400001 > 14*7284101,
        "V(21/20)>23": 14*4084101-2 > 23*2476099,
        "half omission at 21/20": 66*14+64*23 > 1522,
        "quarter omission at 21/20": 129*14+23 > 1522,
        "pair moment root<6/7": 1522*7**6 < 4096*6**6,
        "other input moment root>11/20": 129*20**6 > 4096*11**6,
        "3^(5/6)<5/2": 3**5*2**6 < 5**6,
        "half lift lower bound>6/7": 20*7 > 6*23,
        "quarter lift lower bound>6/7": 104*7 > 6*115,
    }
    for name, condition in checks.items():
        if not condition:
            raise ArithmeticError(name)
    assert 2*3**6+2**6 == 1522
    assert 2**6+1+1 == 66 and 2*2**6+1 == 129
    print("PASS:", len(checks), "exact inequalities; all supports and lift constraints accept the profile")
    print("This is an infeasible Schatten norm profile admitted by the scalar relaxation, not a matrix counterexample.")

if __name__ == "__main__":
    main()

