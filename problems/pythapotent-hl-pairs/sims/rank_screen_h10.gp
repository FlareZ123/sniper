\\ Agent 50: reproducible initial PARI/GP screen for Question 2 at h=10.
h = 10;
pairs = [[5,3],[5,4]];
for (i = 1, #pairs,
  c = pairs[i][1];
  d = pairs[i][2];
  C2 = c^(2*h);
  D2 = d^(2*h);
  E = ellinit([0, C2-D2, 0, -C2*D2, 0]);
  print("========================================");
  print("c=", c, " d=", d, " h=", h);
  print("conductor=", ellglobalred(E)[1]);
  print("root_number=", ellrootno(E));
  print("rank_bounds_and_generators=", ellrank(E, 3));
);
