#!/usr/bin/env python3
"""Exact bounded-middle-variable search for a^b+b^c=c^a, a>b>c>1.
Floating-point arithmetic is only a bracket proposal; all exclusions are
certified by exact integers at two consecutive admissible a values.
The analytic lemmas in the companion note justify parity, gcd, and monotonicity.
"""
import argparse
import math
from collections import Counter


def run(B):
    stats = Counter()
    solutions = []
    for b in range(3, B + 1):
        lb = math.log(b)
        for c in range(2, b):
            stats['pairs'] += 1
            if math.gcd(b,c) != 1:
                stats['gcd_excluded'] += 1
                continue
            if c % 2 == 0:
                step, res = 8, 7
            elif b % 2 == 0:
                if c % 8 != 1:
                    stats['mod8_excluded'] += 1
                    continue
                step, res = 2, 1
            else:
                if b % 8 != 1:
                    stats['mod8_excluded'] += 1
                    continue
                step, res = 2, 0
            stats['searched_pairs'] += 1
            lower = 2*b if c == 2 else b
            first = (lower-res)//step+1
            last = (2*b*b-res+step-1)//step
            lc = math.log(c)
            logbc = c*lb
            def approx(k):
                a = step*k+res
                logab = b*math.log(a)
                top = max(logab, logbc)
                return a*lc-top-math.log1p(math.exp(-abs(logab-logbc)))
            bc = b**c
            def exact(k):
                a = step*k+res
                stats['exact_comparisons'] += 1
                return c**a-a**b-bc
            def record(k):
                a = step*k+res
                assert a>b>c>1 and a**b+b**c==c**a
                solutions.append((a,b,c))
            lo,hi=first-1,last
            while hi-lo>1:
                mid=(lo+hi)//2
                if approx(mid)>=0: hi=mid
                else: lo=mid
            d_hi=exact(hi)
            if d_hi==0:
                record(hi)
                continue
            if d_hi>0:
                if hi==first:
                    stats['first_positive'] += 1
                    continue
                d_lo=exact(hi-1)
                if d_lo==0:
                    record(hi-1)
                    continue
                if d_lo<0:
                    stats['exact_adjacent_brackets'] += 1
                    continue
            stats['fallbacks']+=1
            lo,hi=first-1,last
            assert exact(hi)>0
            while hi-lo>1:
                mid=(lo+hi)//2
                d=exact(mid)
                if d==0:
                    record(mid)
                    break
                if d>0: hi=mid
                else: lo=mid
            else:
                stats['fallback_exclusions']+=1
    assert stats['pairs']==(B-2)*(B-1)//2
    assert stats['pairs']==stats['gcd_excluded']+stats['mod8_excluded']+stats['searched_pairs']
    assert stats['searched_pairs']==len(solutions)+stats['first_positive']+stats['exact_adjacent_brackets']+stats['fallback_exclusions']
    print('B =', B)
    for key in ('pairs','gcd_excluded','mod8_excluded','searched_pairs','exact_comparisons','first_positive','exact_adjacent_brackets','fallbacks','fallback_exclusions'):
        print(f'{key}: {stats[key]}')
    print('solutions:', solutions)
    return solutions


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('B',type=int,nargs='?',default=1000)
    args=parser.parse_args()
    if args.B<3: parser.error('B must be at least 3')
    run(args.B)
