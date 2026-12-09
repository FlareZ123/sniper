"""Floating diagnostic only; the all-order proof is analytic."""
import math
import numpy as np

def main():
    rng = np.random.default_rng(20261202)
    count, minimum_gap, minimum_slack = 0, float("inf"), float("inf")
    for n in [5, 7, 9, 11, 15, 21, 31, 51, 101]:
        q = math.pi / n
        i, j = np.triu_indices(n, 1)
        for m0 in range(3, n, 2):
            for _ in range(20):
                t0 = rng.uniform(m0/n, 1)
                eps0 = math.pi*t0/m0
                width = (math.pi/m0-eps0)*rng.uniform(.01, 1)
                sizes = np.ones(m0, dtype=int)
                np.add.at(sizes, rng.integers(m0, size=n-m0), 1)
                a = np.sort(np.concatenate([
                    2*math.pi*k/m0 + rng.uniform(-width/2, width/2, c)
                    for k, c in enumerate(sizes)]) % (2*math.pi))
                diff = a[j]-a[i]
                eps = np.min(abs(diff-math.pi))
                if eps <= q:
                    continue
                gain = n*(n-1)*math.log(math.cos(q/2)/math.cos(eps/2))
                gap = n*math.log(n)-2*np.log(2*np.sin(diff/2)).sum()-gain
                labels = np.argsort(np.r_[a, (a+math.pi)%(2*math.pi)]) < n
                m = np.count_nonzero(labels != np.roll(labels, 1))//2
                r, t = m/n, m*eps/math.pi
                S = sum(max(0, (1+t)/2-r*l)**2 for l in range(1, (n+1)//2))
                pred = 4*n*S-gain
                bound = n/(24*r) if r<=.5 else 5*n*(1-r)**2/9
                assert gap+1e-8 >= pred and gap>0 and pred+1e-8 >= bound
                count += 1
                minimum_gap = min(minimum_gap, gap)
                minimum_slack = min(minimum_slack, pred-bound)
    print(count, "cases; min actual gap", minimum_gap, "min slack above bound", minimum_slack)

if __name__ == "__main__":
    main()
