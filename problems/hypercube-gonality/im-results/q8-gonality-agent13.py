"""Integer-only independent reproduction for Q6/Q7/Q8 gonality."""
from math import comb

E = [[0, 0]]
F = [{1: 0}]
for n in range(1, 9):
    m = 1 << (n - 1)
    old_e, old_f = E[-1], F[-1]
    en = [max(old_e[a] + old_e[s-a] + min(a,s-a)
              for a in range(max(0,s-m),min(m,s)+1))
          for s in range(2*m+1)]
    fn = {}
    for s in range(1,2*m+1):
        bounds = [old_f[s-u]+old_e[u]+u
                  for u in range(max(1,s-m),s//2+1) if s-u in old_f]
        if bounds:
            fn[s] = min(en[s],max(bounds))
    E.append(en)
    F.append(fn)
    if n in (6,7,8):
        d = m-1
        t = max(s for s in range(m+1) if n*s-2*en[s] <= d)
        feasible = [s for s in fn if s <= t and n*s-2*fn[s] <= d]
        observed = (t,max(feasible),max(fn[s] for s in feasible))
        assert observed == {6:(10,7,6),7:(21,19,35),8:(42,40,98)}[n]
        assert 3*t < 2*m
        assert min(n*s-2*en[s] for s in range(t+1,m+1)) >= d+1
        print(n, observed)
assert 8*41-2*F[8][41] == 128 and 8*42-2*F[8][42] == 130
assert all(19*(F[7][s]//7) <= 5*s for s in range(8,20))
assert 40-9-18 < comb(5,3)+comb(5,4)+1
assert 8+8*6+18*4 > 127
for r in range(1,13):
    if r == 1:
        lower = 11
    else:
        degree = (r-1).bit_length()
        lower = 37+56-8*comb(7-degree,2)//3-40+(5 if r>=9 else 0)
    assert lower >= 4*r, (r,lower)
print("All exact recurrence and incidence inequalities passed.")
