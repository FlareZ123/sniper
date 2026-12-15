import Lean

/-- The connected-exterior incidence parity equation simplifies to a row
parity depending only on the boundary degree parities, not their magnitudes.
Here d_s = 2*a+p and d_t = 2*c+q; j,l count selected boundary incidences. -/
theorem exterior_baseline_parity
    (a c p q k b h j l pi : Int)
    (hpar : (p + q + pi*k) % 2 = 0)
    (hreq : (j + l + b + (2*a+p) + (2*c+q)
      - ((2*a+p) + (2*c+q) - pi*k) / 2 + h*k) % 2 = 0) :
    (a + j + c + l) % 2 =
      (b + h*k + (p + q + pi*k) / 2) % 2 := by
  omega
