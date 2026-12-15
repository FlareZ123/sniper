import Std

theorem baseline_half_degree_identity
    (eint ds dt pi k p q : Nat)
    (hp : ds % 2 = p) (hq : dt % 2 = q)
    (hpar : p + q + pi * k = 2 * ((p + q + pi * k) / 2))
    (hdeg : pi * k <= 2 * eint + ds + dt) :
    (2 * eint + ds + dt - pi * k) / 2 + ds / 2 + dt / 2
      = eint + ds + dt - (p + q + pi * k) / 2 := by
  omega

theorem baseline_boundary_phase
    (eint ds dt pi k p q C S F h bitsInterior bitsPole : Nat)
    (hp : ds % 2 = p) (hq : dt % 2 = q)
    (hpar : p + q + pi * k = 2 * ((p + q + pi * k) / 2))
    (hdeg : pi * k <= 2 * eint + ds + dt)
    (hinc : bitsInterior % 2 = (bitsPole + S) % 2)
    (hres : ((2 * eint + ds + dt - pi * k) / 2 + bitsInterior + F) % 2
      = (C + h * k) % 2) :
    (ds / 2 + dt / 2 + bitsPole) % 2
      = (eint + ds + dt + C + S + F + h * k
          - (p + q + pi * k) / 2) % 2 := by
  omega
