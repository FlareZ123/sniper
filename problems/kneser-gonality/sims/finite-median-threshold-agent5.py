from math import comb

checked = beyond_diagonals = 0
for k in range(4, 151):
    for t in range(2, k-1):
        r = k-t
        n0 = (t+1)*(r+1)
        if k*k > (t-1)*(n0-1):
            continue
        N = comb(n0, k)
        B = sum(comb(k,j)*comb(n0-k,j) for j in range(r+1))
        assert 2*B < N, (k,t,n0)
        checked += 1
        beyond_diagonals += (r >= 12)
assert (checked,beyond_diagonals) == (9781,8381)
print(f"{checked} exact majority checks; {beyond_diagonals} have r>=12")
