import Std

namespace EllipseCapCritic

-- The exact stationary normal-chord lower bound follows after the
-- substitution z = R*V; it requires no calculus.
theorem normal_factor (z : Rat) :
    4*(z+1)*(z+1)*(z+1)-27*z*z = (z-2)*(z-2)*(4*z+1) := by grind

theorem normal_lower (z : Rat) (hz : 0 <= z) :
    27*z*z <= 4*(z+1)*(z+1)*(z+1) := by
  have h : 0 <= (z-2)*(z-2) := by
    by_cases hz2 : 0 <= z-2
    · exact Rat.mul_nonneg hz2 hz2
    · have hneg : 0 <= 2-z := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  have h' : 0 <= 4*z+1 := by grind
  have h'' := Rat.mul_nonneg h h'
  have hf := normal_factor z
  grind

theorem normal_coordinate (R u : Rat) :
    (R+1)*(R-(R-1)*u) = R*R-(R*R-1)*u+R := by grind

theorem normal_bound_at_three (R : Rat) (h2 : 2 <= R) (h3 : R <= 3) :
    9*(R+1)*(R+1)*(R+1) <= 64*R*R := by
  have h : 0 <= R-2 := by grind
  have hh := Rat.mul_nonneg h h
  have hf : 64*R*R-9*(R+1)*(R+1)*(R+1) =
      (3-R)*(9*(R-2)*(R-2)+26*(R-2)+13) := by grind
  have h1 : 0 <= 3-R := by grind
  have h2' : 0 <= 9*(R-2)*(R-2)+26*(R-2)+13 := by
    have := Rat.mul_nonneg (show (0:Rat)<=9 by grind) hh
    grind
  have h3' := Rat.mul_nonneg h1 h2'
  grind

-- All exact rational comparisons used in the cap and perimeter bounds.
theorem constants :
    (16:Rat)*(21/10)*(21/10-2) <= (21/10)*(21/10)-1 ∧
    (27:Rat)*(21/10)*(21/10) > (399/100)*(31/10)*(31/10)*(31/10) ∧
    (21:Rat)/10/6400+1/40960000 < (19/1000)*(19/1000) ∧
    (11:Rat)/20*(1-(1-(11/20)*(11/20))*(11/10)*(11/10)) > (21/10)*(21/10)/80 ∧
    (488:Rat)/125 < (1978/1000)*(1978/1000) ∧
    (1997:Rat)/1000*(1997/1000) < 399/100 ∧
    (21:Rat)/10*(27/20)*(27/20)+(2/5)*(2/5) < 399/100 ∧
    (2:Rat)*99*99 < 3*81*81 := by grind

-- Opposite-half distance is at least the distance to the nearer major tip.
-- x and y are normalized horizontal coordinates, s and t are heights.
theorem half_endpoint (R x y s t : Rat)
    (hR2 : 2 <= R) (hR3 : R <= 3)
    (hx0 : 0 <= x) (hx1 : x <= 1) (hy0 : -1 <= y) (hy1 : y <= 1)
    (hs0 : 0 <= s) (hs1 : s <= 1) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hx : x*x+s*s=1) (hy : y*y+t*t=1) :
    R*(1-x)*(1-x)+s*s <= R*(x-y)*(x-y)+(s+t)*(s+t) := by
  have hxs := Rat.mul_nonneg hx0 (show 0 <= 1-x by grind)
  have hss := Rat.mul_nonneg hs0 (show 0 <= 1-s by grind)
  have htt := Rat.mul_nonneg ht0 (show 0 <= 1-t by grind)
  have hx' : 0 <= x+s-1 := by grind
  have hy' : 0 <= t-(1-y*y) := by grind
  have h1 := Rat.mul_nonneg hs0 hy'
  have h2 := Rat.mul_nonneg hx' (show 0 <= 1+y by grind)
  have h3 := Rat.mul_nonneg hx0 (show 0 <= R-1-y by grind)
  have h4 := Rat.mul_nonneg (show 0 <= 3-R by grind) (show 0 <= 1+y by grind)
  have h5 : 0 <= 2*R*x+(1+y)*(2*s-(R-1)) := by grind
  have h6 := Rat.mul_nonneg (show 0 <= 1-y by grind) h5
  grind

-- The five-site construction compares the two symmetric major-side
-- points with the top and the two bottom sites.
theorem five_site_gap (R h s p q : Rat)
    (_hp : p*p+h*h=1) (hq : q*q+s*s=1) :
    R*p*p+(1+h)*(1+h) - (R*(p+s)*(p+s)+(q-h)*(q-h))
      = 2*h*(1+q)-2*R*p*s-(R-1)*s*s := by grind

-- Exact abstract reduction on a cyclic finite list. Distances are Rat here;
-- the real version uses precisely the same order implications.
def prev (n v : Nat) : Nat := if v=0 then n-1 else v-1
def next (n v : Nat) : Nat := if v+1=n then 0 else v+1
def diag (n i j : Nat) : Prop := i<n ∧ j<n ∧ i≠j ∧ j≠prev n i ∧ j≠next n i
def ear (n : Nat) (dist : Nat → Nat → Rat) (i : Nat) : Prop :=
    ∀ j, diag n i j → dist i (prev n i) < dist i j ∧ dist i (next n i) < dist i j

def cyc4 (n a b c e : Nat) : Prop :=
    (a<b ∧ b<c ∧ c<e ∧ e<n) ∨
    (b<c ∧ c<e ∧ e<a ∧ a<n) ∨
    (c<e ∧ e<a ∧ a<b ∧ b<n) ∨
    (e<a ∧ a<b ∧ b<c ∧ c<n)

def bracket (n a b c e : Nat) : Prop := cyc4 n a b c e ∨ cyc4 n a e c b

theorem min_diagonal_bracket_or_ear
    (n j : Nat) (dist : Nat → Nat → Rat) (d : Rat)
    (hn : 5 <= n) (hj : 2 <= j) (hj' : j+3 <= n)
    (hs : ∀ a b, dist a b = dist b a)
    (hd : dist 0 j = d)
    (hm : ∀ a b, diag n a b → d <= dist a b) :
    ear n dist 1 ∨
    ∃ a b c e, bracket n a b c e ∧ dist a c = d ∧
      d <= dist a b ∧ d <= dist a e ∧
      prev n c = b ∧ next n c = e ∨
      bracket n a b c e ∧ dist a c = d ∧
      d <= dist a b ∧ d <= dist a e ∧
      prev n c = e ∧ next n c = b := by
  by_cases h : j=2
  · subst j
    by_cases h01 : dist 0 1 < d
    · by_cases h12 : dist 1 2 < d
      · left
        have h10 : dist 1 0 < d := by rw [hs]; exact h01
        intro k hk
        have hk' := hm 1 k hk
        simp [prev, next, show 1+1≠n by omega]
        constructor <;> grind
      · right
        refine ⟨2,1,0,n-1,Or.inr ?_⟩
        have h20 : dist 2 0=d := by rw [hs]; exact hd
        have h21 : d <= dist 2 1 := by rw [hs]; grind
        have h2n : diag n 2 (n-1) := by
          unfold diag prev next
          simp [show 2+1≠n by omega]
          omega
        refine ⟨?_,h20,h21,hm _ _ h2n,?_,?_⟩
        · unfold bracket cyc4
          omega
        · simp [prev]
        · simp [next, show 0+1≠n by omega]
    · right
      refine ⟨0,1,2,3,Or.inl ?_⟩
      have h03 : diag n 0 3 := by
        unfold diag prev next
        simp [show 0+1≠n by omega]
        omega
      refine ⟨?_,hd,by grind,hm _ _ h03,?_,?_⟩
      · unfold bracket cyc4
        omega
      · simp [prev]
      · simp [next, show 2+1≠n by omega]
  · right
    refine ⟨0,j-1,j,j+1,Or.inl ?_⟩
    have hb : diag n 0 (j-1) := by
      unfold diag prev next
      simp [show 0+1≠n by omega]
      omega
    have he : diag n 0 (j+1) := by
      unfold diag prev next
      simp [show 0+1≠n by omega]
      omega
    refine ⟨?_,hd,hm _ _ hb,hm _ _ he,?_,?_⟩
    · unfold bracket cyc4
      omega
    · simp [prev, show j≠0 by omega]
    · simp [next, show j+1≠n by omega]

theorem min_diagonal_cap_ear
    (n j : Nat) (dist : Nat → Nat → Rat) (d : Rat)
    (hn : 5 <= n) (hj : 2 <= j) (hj' : j+3 <= n)
    (hs : ∀ a b, dist a b = dist b a)
    (hd : dist 0 j = d)
    (hm : ∀ a b, diag n a b → d <= dist a b)
    (hc : ∀ a b c e, bracket n a b c e → dist a c <= dist a b →
       dist a c <= dist a e → dist c b < dist a c ∧ dist c e < dist a c) :
    ∃ i, ear n dist i := by
  rcases min_diagonal_bracket_or_ear n j dist d hn hj hj' hs hd hm with h | h
  · exact ⟨1,h⟩
  · rcases h with ⟨a,b,c,e,h⟩
    rcases h with ⟨hb,hd',hab,hae,hp,hn'⟩ | ⟨hb,hd',hab,hae,hp,hn'⟩
    · have hlt := hc a b c e hb (hd' ▸ hab) (hd' ▸ hae)
      rw [hd'] at hlt
      refine ⟨c,?_⟩
      intro k hk
      rw [hp, hn']
      have hmk := hm _ _ hk
      constructor <;> grind
    · have hlt := hc a b c e hb (hd' ▸ hab) (hd' ▸ hae)
      rw [hd'] at hlt
      refine ⟨c,?_⟩
      intro k hk
      rw [hp, hn']
      have hmk := hm _ _ hk
      constructor <;> grind

#print axioms normal_factor
#print axioms normal_lower
#print axioms normal_coordinate
#print axioms normal_bound_at_three
#print axioms constants
#print axioms half_endpoint
#print axioms five_site_gap
#print axioms min_diagonal_bracket_or_ear
#print axioms min_diagonal_cap_ear
end EllipseCapCritic
