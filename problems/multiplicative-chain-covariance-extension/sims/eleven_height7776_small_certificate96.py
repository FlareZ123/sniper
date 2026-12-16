"""Exact two-square obstruction with eleven indices and coefficients <=6.

No numerical library is used. Every free-pair coefficient is checked and
the two variance constants are evaluated by literal integer divisibility.
"""

import json

INDICES = [1,4,6,24,36,144,216,864,1296,5184,7776]
A = [-2,4,0,-6,4,3,-6,0,5,-2,-2]
B = [-3,0,6,-4,-6,6,3,-6,0,4,-1]


def main():
    assert len(INDICES) == len(A) == len(B) == 11
    assert INDICES == sorted(set(INDICES))
    constants = [sum(x*x for x in A),sum(x*x for x in B)]
    free = []
    for i in range(11):
        for j in range(i+1,11):
            quotient,remainder = divmod(INDICES[j],INDICES[i])
            if remainder:
                contributions = [2*A[i]*A[j],2*B[i]*B[j]]
                assert sum(contributions) == 0
                free.append({'indices':[INDICES[i],INDICES[j]],
                             'individual_unknown_coefficients':contributions})
            elif quotient in (4,6):
                constants[0] += A[i]*A[j]
                constants[1] += B[i]*B[j]
    assert [row['indices'] for row in free] == [[4,6],[24,36],[144,216],[864,1296],[5184,7776]]
    assert sum(constants) == -1
    assert max(map(abs,A+B)) == 6
    print(json.dumps({'accepted':True,'indices':INDICES,
                      'first_coefficients':A,'second_coefficients':B,
                      'individual_constant_variances':constants,
                      'sum_of_two_variances':sum(constants),
                      'free_pair_cancellations':free,
                      'largest_absolute_coefficient':max(map(abs,A+B))},indent=2))


if __name__ == '__main__':
    main()
