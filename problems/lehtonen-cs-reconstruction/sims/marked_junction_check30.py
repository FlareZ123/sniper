"""Literal diagnostic of the mixed-step marked-exchange theorem."""
from marked_ladder_check30 import unit, literal


def run(A=26):
    n = 0
    for a in range(2, A+1):
        for b in range(a+1, (a+1)*(a-1)):
            e = min(b%a, a-b%a)
            if not e:
                continue
            for s in range(a, 2*a-1):
                if not unit(a,b,s) or e <= s-a+1:
                    continue
                assert literal(a,b,s), (a,b,s)
                n += 1
    print('larger-remainder literal alignments:', n)


if __name__ == '__main__':
    run()
