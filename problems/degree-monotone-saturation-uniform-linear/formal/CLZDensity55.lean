import Std

namespace CLZDensity55

/-- Edge count after removing all independent degree-two tips. Each tip
adds two edges to the core; the core's degree-two chains require at least
one selected edge per internal degree-two vertex in total. -/
theorem core_density (b m t twiceE twiceCore m2 : Nat)
    (hb : b = m+t) (he : twiceE = twiceCore+4*t)
    (hc : twiceCore+m2 >= 3*m) (ht : t >= m2) :
    twiceE >= 3*b := by omega

/-- If the stripped core itself has average degree at least three, each
removed degree-two tip contributes one unit of degree surplus. -/
theorem tip_surplus (b m t twiceE twiceCore : Nat)
    (hb : b = m+t) (he : twiceE = twiceCore+4*t)
    (hc : twiceCore >= 3*m) : twiceE >= 3*b+t := by omega

/-- If the degree-four class has a next class of order at least two,
all its vertices have an external edge; its induced subcubic density
forces equality and exactly one external edge per vertex. -/
theorem quartic_boundary (b twiceInternal ext : Nat)
    (hs : 4*b = twiceInternal+ext)
    (hi : twiceInternal >= 3*b) (hx : ext >= b) :
    twiceInternal = 3*b ∧ ext = b := by omega

/-- Sum the deficits below five, using the previous cubic rigidity
and the small degree-four class case. -/
theorem small_quartic (n twiceE b0 b1 b2 b3 b4 : Nat)
    (hn : n >= 135)
    (h0 : b0 <= 3) (h1 : b1 <= 4) (h2 : b2 <= 4)
    (h3 : b3 <= 9) (h4 : b4 <= 11)
    (hs : twiceE+5*b0+4*b1+3*b2+2*b3+b4 >= 5*n) :
    3*twiceE >= 13*n := by omega

/-- If the next degree class is too small for the mean-degree theorem,
its at most 90 incident edges bound the degree-four class. -/
theorem small_next (n twiceE b : Nat) (hn : n >= 135)
    (hb : b <= 90) (hs : twiceE+b >= 5*n) :
    3*twiceE >= 13*n := by omega

/-- Next-degree e at least five, with at least three induced degree
on average in that class. A cubic degree-four core attaches one edge
per vertex. Every other vertex has degree at least e. -/
theorem dense_next (n twiceE h e : Nat) (he : e >= 5)
    (hn : n <= (e-2)*h)
    (hs : twiceE >= 4*n+(e-4)*h) : 3*twiceE >= 13*n := by
  have hm : e-2 <= 3*(e-4) := by omega
  have hh := Nat.mul_le_mul_right h hm
  rw [Nat.mul_assoc] at hh
  omega

/-- A next-degree at least seven needs only the trivial total
incident-degree capacity, without the induced mean-degree estimate. -/
theorem high_next (n twiceE h e : Nat) (he : e >= 7)
    (hn : n <= (e+1)*h)
    (hs : twiceE >= 4*n+(e-4)*h) : 3*twiceE >= 13*n := by
  have hm : e+1 <= 3*(e-4) := by omega
  have hh := Nat.mul_le_mul_right h hm
  rw [Nat.mul_assoc] at hh
  omega

/-- Singleton next class: at most five of the degree-four vertices
miss the single higher vertex, so its degree pays for almost all the
low-class vertices. -/
theorem singleton_excess (b h e : Nat) (hb : b >= 12) (hh : h >= 1)
    (he : e+5 >= b) : (e-4)*h+10 >= b+h := by
  have hx : e-4 >= b-9 := by omega
  have hm := Nat.mul_le_mul_right h hx
  have hbase : 1 <= b-10 := by omega
  have hprod := Nat.mul_le_mul_right (h-1) hbase
  have hdec : (b-9)*h = (b-9)+(b-9)*(h-1) := by
    have heq : h = 1+(h-1) := by omega
    calc
      (b-9)*h = (b-9)*(1+(h-1)) := congrArg (fun z => (b-9)*z) heq
      _ = (b-9)+(b-9)*(h-1) := by rw [Nat.mul_add, Nat.mul_one]
  have hprod2 := Nat.mul_le_mul_right (h-1) (show b-10 <= b-9 by omega)
  simp only [Nat.one_mul] at hprod
  omega

/-- Finish the singleton case, accounting for at most 20 vertices
and 41 degree-deficit units below degree four. -/
theorem singleton_density (n twiceE b l h e : Nat)
    (hn : n >= 135) (hpart : n = b+l+h) (hl : l <= 20)
    (hb : b >= 12) (hh : h >= 1) (he : e+5 >= b)
    (hs : twiceE+41 >= 4*n+(e-4)*h) : 3*twiceE >= 13*n := by
  have hpay := singleton_excess b h e hb hh he
  omega

#print axioms core_density
#print axioms tip_surplus
#print axioms quartic_boundary
#print axioms small_quartic
#print axioms small_next
#print axioms dense_next
#print axioms high_next
#print axioms singleton_excess
#print axioms singleton_density
end CLZDensity55
