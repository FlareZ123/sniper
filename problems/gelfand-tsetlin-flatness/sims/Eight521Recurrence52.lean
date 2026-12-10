import Std

namespace Eight521Recurrence52

-- The alternating reflection argument requires no algebraic typeclass:
-- T is the map x -> P-x in the application to a field.
theorem alternating_reflection {alpha : Type} (f : Nat -> alpha)
    (P z : alpha) (T : alpha -> alpha) (L : Nat)
    (hL : 5 <= L) (hodd : L % 2 = 1)
    (h1 : f 1 = z) (h2 : f 2 = P)
    (hz : T z = P) (hp : T P = z)
    (hs : forall j, 1 <= j -> j <= L-3 -> f (j+1) = T (f j))
    (href : f (L-2) = f 2) : P = z := by
  have h : forall r, 2*r+1 <= L-2 -> f (2*r+1) = z := by
    intro r
    induction r with
    | zero => intro _; simpa using h1
    | succ r ih =>
      intro hr
      have ha : f (2*r+1) = z := ih (by omega)
      have hb := hs (2*r+1) (by omega) (by omega)
      rw [ha, hz] at hb
      have hc := hs (2*r+2) (by omega) (by omega)
      have he : 2*r+1+1 = 2*r+2 := by omega
      rw [he] at hb
      rw [hb,hp] at hc
      have he2 : 2*(r+1)+1 = 2*r+2+1 := by omega
      rw [he2]
      exact hc
  have he : 2*((L-3)/2)+1 = L-2 := by omega
  have hf := h ((L-3)/2) (by omega)
  rw [he, href, h2] at hf
  exact hf

-- The difference recurrence can likewise be expressed without arithmetic on alpha.
def iter {alpha : Type} (T : alpha -> alpha) : Nat -> alpha -> alpha
  | 0, x => x
  | n+1, x => T (iter T n x)

theorem iterated_endpoint {alpha : Type} (d : Nat -> alpha)
    (T : alpha -> alpha) (a b : alpha) (L : Nat)
    (hL : 5 <= L) (h1 : d 1 = a) (hend : d (L-2) = b)
    (hs : forall j, 1 <= j -> j <= L-3 -> d (j+1) = T (d j)) :
    iter T (L-3) a = b := by
  have h : forall r, r <= L-3 -> d (r+1) = iter T r a := by
    intro r
    induction r with
    | zero => intro _; simpa [iter] using h1
    | succ r ih =>
      intro hr
      have ha := hs (r+1) (by omega) (by omega)
      rw [ih (by omega)] at ha
      simpa [iter, Nat.add_assoc] using ha
  have ha := h (L-3) (by omega)
  have he : L-3+1 = L-2 := by omega
  rw [he, hend] at ha
  exact ha.symm

-- Coefficient combination remains the constant unit 2 modulo every p>8.
theorem pivot_coefficients (n : Int) : 2*(8-n)+2*(n-7)=2 := by omega

#print axioms alternating_reflection
#print axioms iterated_endpoint
#print axioms pivot_coefficients

end Eight521Recurrence52
