import Std

namespace AffineMajority64

-- A position (including repeated geometric points) has four incidence bits.
def bit (b : Bool) : Nat := if b then 1 else 0

def count (f : A -> Bool) : List A -> Nat
  | [] => 0
  | x :: xs => bit (f x) + count f xs

theorem four_incidence_bound (a b c d : A -> Bool) (xs : List A)
    (h : forall x, x ∈ xs -> bit (a x) + bit (b x) + bit (c x) + bit (d x) <= 2) :
    count a xs + count b xs + count c xs + count d xs <= 2 * xs.length := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : forall y, y ∈ xs -> bit (a y) + bit (b y) + bit (c y) + bit (d y) <= 2 := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [count, List.length_cons]
    omega

theorem no_four_strict_majorities (a b c d : A -> Bool) (xs : List A) (m : Nat)
    (hn : xs.length = 2*m+1)
    (ha : m+1 <= count a xs) (hb : m+1 <= count b xs)
    (hc : m+1 <= count c xs) (hd : m+1 <= count d xs)
    (h : forall x, x ∈ xs -> bit (a x) + bit (b x) + bit (c x) + bit (d x) <= 2) : False := by
  have hh := four_incidence_bound a b c d xs h
  omega

def Conc (on : P -> L -> Prop) (a b c : L) : Prop :=
  exists x, on x a ∧ on x b ∧ on x c

def Four (on : P -> L -> Prop) (a b c d : L) : Prop :=
  Conc on a b c ∨ Conc on a b d ∨ Conc on a c d ∨ Conc on b c d

theorem cross_extras (on : P -> L -> Prop)
    (unique : forall l m : L, l ≠ m -> forall x y : P,
      on x l -> on x m -> on y l -> on y m -> x = y)
    {a b c d e : L} {x y : P}
    (hxy : x ≠ y)
    (xa : on x a) (xb : on x b) (xd : on x d) (xc : ¬ on x c)
    (ya : on y a) (yc : on y c) (ye : on y e) (yb : ¬ on y b)
    (hbd : b ≠ d) (hce : c ≠ e) (had : a ≠ d) (hae : a ≠ e) :
    d ≠ e ∧ ¬ Four on b c d e := by
  have hde : d ≠ e := by
    intro eq
    have hye : on y d := eq ▸ ye
    exact hxy (unique a d had x y xa xd ya hye)
  have heX : ¬ on x e := by
    intro h
    exact hxy (unique a e hae x y xa h ya ye)
  have hdY : ¬ on y d := by
    intro h
    exact hxy (unique a d had x y xa xd ya h)
  refine ⟨hde, ?_⟩
  intro h
  rcases h with h | h | h | h
  · obtain ⟨z, zb, zc, zd⟩ := h
    have hz := unique b d hbd x z xb xd zb zd
    exact xc (hz ▸ zc)
  · obtain ⟨z, zb, zc, ze⟩ := h
    have hz := unique c e hce y z yc ye zc ze
    exact yb (hz ▸ zb)
  · obtain ⟨z, zb, zd, ze⟩ := h
    have hz := unique b d hbd x z xb xd zb zd
    exact heX (hz ▸ ze)
  · obtain ⟨z, zc, zd, ze⟩ := h
    have hz := unique c e hce y z yc ye zc ze
    exact hdY (hz ▸ zd)

theorem same_triangle_vertex (on : P -> L -> Prop) (heavy : L -> Prop)
    (unique : forall l m : L, l ≠ m -> forall x y : P,
      on x l -> on x m -> on y l -> on y m -> x = y)
    (four : forall a b c d : L,
      heavy a -> heavy b -> heavy c -> heavy d ->
      a ≠ b -> a ≠ c -> a ≠ d -> b ≠ c -> b ≠ d -> c ≠ d -> Four on a b c d)
    {a b c d e : L} {x y : P}
    (hb : heavy b) (hc : heavy c) (hd : heavy d) (he : heavy e)
    (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e)
    (had : a ≠ d) (hae : a ≠ e)
    (xa : on x a) (xb : on x b) (xd : on x d) (xc : ¬ on x c)
    (ya : on y a) (yc : on y c) (ye : on y e) (yb : ¬ on y b) : False := by
  have hxy : x ≠ y := by intro eq; exact xc (eq ▸ yc)
  have ⟨hde, hno⟩ := cross_extras on unique hxy xa xb xd xc ya yc ye yb hbd hce had hae
  exact hno (four b c d e hb hc hd he hbc hbd hbe hcd hce hde)

theorem trimming_budget (p m s : Nat) (hp : 3 <= p) (hm : 3*p-3 <= 2*m)
    (hs : s <= 2*p-2) : s - m <= m+1-p := by omega

theorem pencil_center_budget (p m mu n s1 s2 s3 : Nat)
    (_hp : 3 <= p) (hm : m <= 2*p)
    (hn : n = 2*m+1) (h1 : m+1 <= s1) (h2 : m+1 <= s2) (h3 : m+1 <= s3)
    (hun : s1+s2+s3 <= n+2*mu) : m+1-p <= mu := by omega

theorem triangle_concentration (p m s1 s2 s3 n a b c : Nat)
    (hp : p <= 2*m+2) (hn : n=2*m+1)
    (h1 : 2*m+2-p <= s1) (h2 : 2*m+2-p <= s2) (h3 : 2*m+2-p <= s3)
    (hinc : s1+s2+s3 <= n+a+b+c) : 4*m+5 <= 3*p+a+b+c := by omega

theorem extremal_triangle (p m n a b c outside : Nat)
    (hp : 5 <= p) (hm : 2*m=3*p-5) (hn : n=2*m+1)
    (htotal : n=a+b+c+outside) (hcap : a<=p-1 ∧ b<=p-1 ∧ c<=p-1)
    (htri : 4*m+5 <= 3*p+a+b+c) : outside <= 1 := by omega

theorem extremal_sorted_multiplicities (p a b c outside : Nat)
    (hp : 5 <= p) (hs : c <= b ∧ b <= a ∧ a <= p-1)
    (hn : a+b+c+outside=3*p-4) (ho : outside<=1) :
    (outside=0 ∧ a=p-1 ∧ b=p-1 ∧ c=p-2) ∨
    (outside=1 ∧ ((a=p-1 ∧ b=p-1 ∧ c=p-3) ∨
      (a=p-1 ∧ b=p-2 ∧ c=p-2))) := by omega

theorem near_extremal_concentration (p m d a b c outside : Nat)
    (hp : 5 <= p) (hm : 2*(m+d)=3*p-5)
    (hn : a+b+c+outside=2*m+1)
    (htri : 4*m+5<=3*p+a+b+c) : outside<=1+2*d := by omega

#print axioms four_incidence_bound
#print axioms no_four_strict_majorities
#print axioms cross_extras
#print axioms same_triangle_vertex
#print axioms trimming_budget
#print axioms pencil_center_budget
#print axioms triangle_concentration
#print axioms extremal_triangle
#print axioms extremal_sorted_multiplicities
#print axioms near_extremal_concentration

end AffineMajority64
