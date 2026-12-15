/* Agent 106: root-number sweep over primitive HL-pairs at h=10.
   A root number of -1 forces odd (hence positive) algebraic rank by the
   parity theorem for elliptic curves over Q; ellrank is then run to seek a
   generator and an explicit pythapotent witness. */
h = 10;
M = 12;
for (m = 2, M,
  for (n = 1, m-1,
    if (gcd(m,n) == 1 && (m-n)%2 == 1,
      c = m^2+n^2;
      ds = [2*m*n, m^2-n^2];
      for (j = 1, 2,
        d = ds[j];
        C2 = c^(2*h);
        D2 = d^(2*h);
        E = ellinit([0, C2-D2, 0, -C2*D2, 0]);
        w = ellrootno(E);
        if (w == -1,
          print("ODD_RANK_CANDIDATE c=", c, " d=", d, " m=", m, " n=", n);
          print("conductor=", ellglobalred(E)[1]);
          print("rank_bounds_and_generators=", ellrank(E, 3));
        );
      );
    );
  );
);
print("SWEEP_COMPLETE max_euclid_parameter=", M);
