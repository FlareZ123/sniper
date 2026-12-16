import Std

namespace ArchdeaconCore57

-- The degree cutoff in the repeated-variable polynomial.
theorem four_exception_root_count (r b : Nat) (hr : 2 ≤ r) (hb : b ≤ 4) :
    2 * (r - 2) < 2 * r + 1 - b := by omega

theorem fewer_good_root_count (n b s : Nat) (h : 2*s < n-b) :
    2*s+1 ≤ n-b := by omega

def L (a b c d : Int) : Int × Int × Int := (a+b-c-d,a-b+c-d,a-b-c+d)

-- Missing core vertex 0,1,2,3 respectively. Contributions use (-1)^(3-j).
theorem map0 (u v w : Int) :
    L 0 (-u) (-v) (-w) = (-(u-v-w),u-v+w,u+v-w) := by
  unfold L; congr 2 <;> omega

theorem map1 (u v w : Int) :
    L u 0 v w = (u-v-w,u+v-w,u-v+w) := by
  unfold L; congr 2 <;> omega

theorem map2 (u v w : Int) :
    L (-u) (-v) 0 (-w) = (-(u+v-w),-(u-v-w),-(u-v+w)) := by
  unfold L; congr 2 <;> omega

theorem map3 (u v w : Int) : L u v w 0 = (u+v-w,u-v+w,u-v-w) := by
  simp [L]

def nz (a : Int) : Nat := if a = 0 then 0 else 1

def support (a b c d : Int) : Nat :=
    nz (a+b-c-d) + nz (a-b+c-d) + nz (a-b-c+d)

-- Uniform correction for a full star with a constant outsider sign.
theorem star_constant_outsider (a b c d : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hc : c = 1 ∨ c = -1) (hd : d = 1 ∨ d = -1)
    (hodd : a*b*c*d = -1) :
    support (a+2*d) (b+2*d) (c+2*d) d =
      (if a = -d ∧ b = -d ∧ c = -d then 0 else 1) := by
  rcases ha with h|h <;> rcases hb with i|i <;> rcases hc with j|j <;> rcases hd with k|k <;>
    subst a <;> subst b <;> subst c <;> subst d <;> simp_all [support,nz]

-- Equal-offset gauge drops out of all pairing expressions.
theorem support_translate (a b c d k : Int) :
    support (a+k) (b+k) (c+k) (d+k) = support a b c d := by
  unfold support
  have h1 : a+k+(b+k)-(c+k)-(d+k) = a+b-c-d := by omega
  have h2 : a+k-(b+k)+(c+k)-(d+k) = a-b+c-d := by omega
  have h3 : a+k-(b+k)-(c+k)+(d+k) = a-b-c+d := by omega
  rw [h1,h2,h3]

-- A finite statement sufficient for the planar-core +2 penalty.
def sign2 (v : Int) : Prop := v = -2 ∨ v = 2

theorem support_two_nonzero (a b c d : Int)
    (ha : a = 0 ∨ sign2 a) (hb : b = 0 ∨ sign2 b)
    (hc : c = 0 ∨ sign2 c) (hd : d = 0 ∨ sign2 d)
    (h : nz a + nz b + nz c + nz d = 2) : support a b c d ≤ 2 := by
  unfold sign2 at *
  rcases ha with h1|h1|h1 <;> rcases hb with h2|h2|h2 <;>
  rcases hc with h3|h3|h3 <;> rcases hd with h4|h4|h4 <;>
  subst a <;> subst b <;> subst c <;> subst d <;> simp_all [support,nz]

theorem support_even_four (a b c d : Int)
    (ha : sign2 a) (hb : sign2 b) (hc : sign2 c) (hd : sign2 d)
    (h : a*b*c*d = 16) : support a b c d ≤ 1 := by
  unfold sign2 at *
  rcases ha with h1|h1 <;> rcases hb with h2|h2 <;> rcases hc with h3|h3 <;> rcases hd with h4|h4 <;>
    subst a <;> subst b <;> subst c <;> subst d <;> simp_all [support,nz]

-- An integer loss of at least one in the four star counts cannot improve on
-- paying the single core coordinate; a modal tuple with compatible sum is optimal.
theorem modal_obstruction (m actual core : Nat) (hm : m < actual) (hc : core ≤ 1) :
    m + 1 ≤ actual + core := by omega

theorem modal_compatible (m actual core : Nat) (hm : m ≤ actual) :
    m ≤ actual + core := by omega

theorem two_slack (H e o z extra : Nat) (h : H + z ≤ e+o+extra)
    (hz : 2 ≤ z) (he : extra ≤ 2) : H ≤ e+o := by omega

#print axioms four_exception_root_count
#print axioms map0
#print axioms map1
#print axioms map2
#print axioms map3
#print axioms star_constant_outsider
#print axioms support_translate
#print axioms support_two_nonzero
#print axioms support_even_four
#print axioms modal_obstruction
#print axioms modal_compatible
#print axioms two_slack

end ArchdeaconCore57
