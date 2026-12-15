#!/usr/bin/env python3
"""Exhaustive one-step test of the rank-three (h,E,G) dominance transition."""

def all_outputs(h, v, w, sigma, c):
    H, V, W = h + sigma, v + h, w + v
    out = []
    for y in range(min(c, W // 2) + 1):
        for x1 in range(H + 1):
            for x2 in range(V + 1):
                if 2*x1 + x2 + y == c:
                    hp, vp, wp = H-x1, V-x2, W-2*y
                    E = 2*hp + vp
                    G2 = 2*E + wp
                    out.append((hp, E, G2, y, x1, x2))
    return out


def greedy_output(h, v, w, sigma, c):
    H, V, W = h + sigma, v + h, w + v
    ycap = W // 2
    if V:
        y = min(c, ycap)
        r = c-y
        x1 = 0 if r <= V else (r-V+1)//2
        x2 = r-2*x1
    else:
        assert h == v == 0 and H in (0, 1)
        allowed = [yy for yy in range(min(c, ycap)+1)
                   if c-yy in ({0, 2} if H else {0})]
        if not allowed:
            return None
        y = max(allowed)
        r = c-y
        x1, x2 = r//2, 0
    if x1 > H or x2 > V:
        return None
    hp, vp, wp = H-x1, V-x2, W-2*y
    E = 2*hp+vp
    return hp, E, 2*E+wp, y, x1, x2


def main():
    checked = feasible = 0
    for h in range(7):
      for v in range(7):
       for w in range(9):
        for sigma in (0, 1):
         H, V, W = h+sigma, v+h, w+v
         if V == 0 and H > 1:
             continue
         for c in range(2*H+V+W//2+2):
          outputs = all_outputs(h, v, w, sigma, c)
          got = greedy_output(h, v, w, sigma, c)
          assert (got is not None) == bool(outputs), (h,v,w,sigma,c,got,outputs)
          if got is not None:
           feasible += 1
           gh, gE, gG, *_ = got
           for other in outputs:
            oh, oE, oG, *_ = other
            assert gh >= oh and gE >= oE and gG == oG, (h,v,w,sigma,c,got,other)
          checked += 1
    print(f"PASS: {checked} state/target cases, {feasible} feasible; "
          "greedy dominates every feasible allocation")


if __name__ == "__main__":
    main()
