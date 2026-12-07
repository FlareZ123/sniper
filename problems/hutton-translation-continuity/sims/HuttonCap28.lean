import HuttonFinite28

/- Pointwise profile algebra. No continuity or join-distributivity assumed. -/
namespace HuttonFinite28

abbrev Profile := Rat → Rat

def meetP (x y : Profile) : Profile := fun a => mn (x a) (y a)
def joinP (x y : Profile) : Profile := fun a => mx (x a) (y a)
def sharpP (r : Rat) : Profile := fun _ => r

def capProd (q : Profile → Rat) (x y : Profile) : Profile :=
  meetP (meetP x y) (sharpP (mx (q x) (q y)))

theorem le_mn_iff (r a b : Rat) : r <= mn a b ↔ r <= a ∧ r <= b := by
  rcases (Rat.le_total : a <= b ∨ b <= a) with h | h
  · rw [mn_left h]
    exact ⟨fun h' => ⟨h', Rat.le_trans h' h⟩, And.left⟩
  · rw [mn_right h]
    exact ⟨fun h' => ⟨Rat.le_trans h' h, h'⟩, And.right⟩

theorem le_mx_iff (r a b : Rat) : r <= mx a b ↔ r <= a ∨ r <= b := by
  rcases (Rat.le_total : a <= b ∨ b <= a) with h | h
  · rw [mx_right h]
    exact ⟨Or.inr, fun H => H.elim (fun h' => Rat.le_trans h' h) id⟩
  · rw [mx_left h]
    exact ⟨Or.inl, fun H => H.elim id (fun h' => Rat.le_trans h' h)⟩

theorem mn_le_mx (a b : Rat) : mn a b <= mx a b := by
  rcases (Rat.le_total : a <= b ∨ b <= a) with h | h
  · rwa [mn_left h, mx_right h]
  · rwa [mn_right h, mx_left h]

theorem cap_q_min (q : Profile → Rat)
    (hm : forall x y, q (meetP x y) = mn (q x) (q y))
    (hs : forall r, q (sharpP r) = r) (x y : Profile) :
    q (capProd q x y) = mn (q x) (q y) := by
  unfold capProd
  rw [hm, hm, hs, mn_left (mn_le_mx _ _)]

theorem cap_threshold (q : Profile → Rat) (x y : Profile) (a r : Rat) :
    r <= capProd q x y a ↔
    (r <= x a ∧ r <= y a) ∧ (r <= q x ∨ r <= q y) := by
  change r <= mn (mn (x a) (y a)) (mx (q x) (q y)) ↔ _
  rw [le_mn_iff, le_mn_iff, le_mx_iff]

theorem cap_assoc (q : Profile → Rat)
    (hm : forall x y, q (meetP x y) = mn (q x) (q y))
    (hs : forall r, q (sharpP r) = r) (x y z : Profile) :
    capProd q (capProd q x y) z = capProd q x (capProd q y z) := by
  funext a
  have H (r : Rat) : r <= capProd q (capProd q x y) z a ↔
      r <= capProd q x (capProd q y z) a := by
    rw [cap_threshold, cap_threshold, cap_threshold, cap_threshold]
    rw [cap_q_min q hm hs, cap_q_min q hm hs, le_mn_iff, le_mn_iff]
    by_cases A : r <= q x <;> by_cases B : r <= q y <;>
      by_cases C : r <= q z <;> simp [A,B,C, and_assoc, and_comm]
  exact Rat.le_antisymm ((H _).mp (Rat.le_refl)) ((H _).mpr (Rat.le_refl))

theorem cap_sharp (q : Profile → Rat)
    (hs : forall r, q (sharpP r) = r) (x : Profile) (r : Rat) :
    capProd q x (sharpP r) = meetP x (sharpP r) := by
  funext a
  change mn (mn (x a) r) (mx (q x) (q (sharpP r))) = mn (x a) r
  rw [hs]
  apply mn_left
  apply (le_mx_iff _ _ _).mpr
  exact Or.inr ((le_mn_iff (mn (x a) r) (x a) r).mp Rat.le_refl).right

theorem meet_mono_commute (f : Rat → Rat)
    (hf : forall a b, a <= b -> f a <= f b) (a b : Rat) :
    f (mn a b) = mn (f a) (f b) := by
  rcases (Rat.le_total : a <= b ∨ b <= a) with h | h
  · rw [mn_left h, mn_left (hf a b h)]
  · rw [mn_right h, mn_right (hf b a h)]

theorem mn_medial (a b c d : Rat) :
    mn (mn a b) (mn c d) = mn (mn a c) (mn b d) := by
  have H (r : Rat) : r <= mn (mn a b) (mn c d) ↔
      r <= mn (mn a c) (mn b d) := by
    simp only [le_mn_iff]
    exact ⟨fun h => ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩,
           fun h => ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩⟩
  exact Rat.le_antisymm ((H _).mp Rat.le_refl) ((H _).mpr Rat.le_refl)

def g (r : Rat) : Rat := mx r (2*r)

theorem g_mono (a b : Rat) (h : a <= b) : g a <= g b := by
  unfold g
  have h2 : (2 : Rat)*a <= 2*b := Rat.mul_le_mul_of_nonneg_left h (by decide)
  rcases (Rat.le_total : a <= 2*a ∨ 2*a <= a) with h3 | h3
  · rw [mx_right h3]
    exact (le_mx_iff _ _ _).mpr (Or.inr h2)
  · rw [mx_left h3]
    exact (le_mx_iff _ _ _).mpr (Or.inl h)

def qEx (x : Profile) : Rat := mn (x (1/2)) (g (x 1))

theorem qEx_meet (x y : Profile) : qEx (meetP x y) = mn (qEx x) (qEx y) := by
  change mn (mn (x (1/2)) (y (1/2))) (g (mn (x 1) (y 1))) = _
  rw [meet_mono_commute g g_mono, mn_medial]
  rfl

theorem qEx_sharp (r : Rat) : qEx (sharpP r) = r := by
  change mn r (mx r (2*r)) = r
  exact mn_left ((le_mx_iff r r (2*r)).mpr (Or.inl Rat.le_refl))

def exampleX : Profile := fun a => if a <= 1/2 then 4/5 else 1/10
def exampleY : Profile := sharpP (2/5)

theorem non_distributive_left :
    capProd qEx (joinP exampleX exampleY) exampleX (1/2) = 4/5 := by decide +kernel

theorem non_distributive_right :
    joinP (capProd qEx exampleX exampleX) (capProd qEx exampleY exampleX) (1/2) = 2/5 := by decide +kernel

theorem not_finite_distributive :
    capProd qEx (joinP exampleX exampleY) exampleX ≠
    joinP (capProd qEx exampleX exampleX) (capProd qEx exampleY exampleX) := by
  intro h
  have h' := congrFun h (1/2 : Rat)
  rw [non_distributive_left, non_distributive_right] at h'
  exact (by decide +kernel : (4/5 : Rat) ≠ 2/5) h'


theorem cap_comm (q : Profile → Rat) (x y : Profile) :
    capProd q x y = capProd q y x := by
  funext a
  change mn (mn (x a) (y a)) (mx (q x) (q y)) = _
  rw [mn_comm (x a) (y a), mx_comm (q x) (q y)]
  rfl

theorem cap_square (q : Profile → Rat) (x : Profile) :
    capProd q x x = meetP x (sharpP (q x)) := by
  funext a
  change mn (mn (x a) (x a)) (mx (q x) (q x)) = mn (x a) (q x)
  rw [mn_left Rat.le_refl, mx_left Rat.le_refl]

def PeakAxioms (p : Profile → Rat) :=
  (forall x y, p (meetP x y) = mn (p x) (p y)) ∧
  (forall x y, p (joinP x y) = mx (p x) (p y)) ∧
  (forall r, p (sharpP r) = r)

def ProfileMono (q : Profile → Rat) :=
  forall x y, (forall a, x a <= y a) -> q x <= q y

theorem peak_square (p q : Profile → Rat) (hp : PeakAxioms p)
    (hq : forall x, q x <= p x) (x : Profile) :
    p (capProd q x x) = q x := by
  rw [cap_square, hp.1, hp.2.2, mn_right (hq x)]

theorem cap_medial (q : Profile → Rat)
    (ha : forall x y z, capProd q (capProd q x y) z = capProd q x (capProd q y z))
    (x y u v : Profile) :
    capProd q (capProd q x y) (capProd q u v) =
      capProd q (capProd q x u) (capProd q y v) := by
  calc
    _ = capProd q x (capProd q y (capProd q u v)) := ha x y _
    _ = capProd q x (capProd q (capProd q y u) v) := by rw [ha y u v]
    _ = capProd q x (capProd q (capProd q u y) v) := by rw [cap_comm q y u]
    _ = capProd q x (capProd q u (capProd q y v)) := by rw [ha u y v]
    _ = _ := (ha x u _).symm

theorem cap_trunc_necessary (p q : Profile → Rat) (hp : PeakAxioms p)
    (hq : forall x, q x <= p x) (hs : forall r, q (sharpP r) = r)
    (ha : forall x y z, capProd q (capProd q x y) z = capProd q x (capProd q y z))
    (x : Profile) (r : Rat) :
    q (meetP x (sharpP r)) = mn (q x) r := by
  calc
    _ = p (capProd q (meetP x (sharpP r)) (meetP x (sharpP r))) :=
        (peak_square p q hp hq _).symm
    _ = p (capProd q (capProd q x (sharpP r)) (capProd q x (sharpP r))) := by
        rw [cap_sharp q hs x r]
    _ = p (capProd q (capProd q x x) (capProd q (sharpP r) (sharpP r))) :=
        congrArg p (cap_medial q ha x (sharpP r) x (sharpP r))
    _ = p (meetP (capProd q x x) (sharpP r)) := by
        have Hj : capProd q (sharpP r) (sharpP r) = sharpP r := by
          rw [cap_sharp q hs]; funext a; exact mn_left Rat.le_refl
        rw [Hj, cap_sharp q hs]
    _ = mn (q x) r := by rw [hp.1, peak_square p q hp hq, hp.2.2]

theorem cap_meet_necessary (p q : Profile → Rat) (hp : PeakAxioms p)
    (hq : forall x, q x <= p x) (hs : forall r, q (sharpP r) = r)
    (hm : ProfileMono q)
    (ha : forall x y z, capProd q (capProd q x y) z = capProd q x (capProd q y z))
    (x y : Profile) : q (meetP x y) = mn (q x) (q y) := by
  have ht := cap_trunc_necessary p q hp hq hs ha
  have hxy : q (meetP x y) <= mx (q x) (q y) := by
    apply (le_mx_iff _ _ _).mpr
    apply Or.inl
    apply hm
    intro a
    exact ((le_mn_iff (mn (x a) (y a)) (x a) (y a)).mp Rat.le_refl).1
  have hc : q (capProd q x y) = q (meetP x y) := by
    unfold capProd
    rw [ht, mn_left hxy]
  have hsx : q (capProd q x x) = q x := by
    rw [cap_square, ht, mn_left Rat.le_refl]
  have hsy : q (capProd q y y) = q y := by
    rw [cap_square, ht, mn_left Rat.le_refl]
  calc
    _ = q (capProd q x y) := hc.symm
    _ = p (capProd q (capProd q x y) (capProd q x y)) :=
        (peak_square p q hp hq _).symm
    _ = p (capProd q (capProd q x x) (capProd q y y)) :=
        congrArg p (cap_medial q ha x y x y)
    _ = mn (q x) (q y) := by
        change p (meetP (meetP (capProd q x x) (capProd q y y))
          (sharpP (mx (q (capProd q x x)) (q (capProd q y y))))) = _
        rw [hp.1, hp.1, hp.2.2]
        rw [peak_square p q hp hq, peak_square p q hp hq, hsx, hsy,
            mn_left (mn_le_mx _ _)]

theorem cap_assoc_iff_meet (p q : Profile → Rat) (hp : PeakAxioms p)
    (hq : forall x, q x <= p x) (hs : forall r, q (sharpP r) = r)
    (hm : ProfileMono q) :
    (forall x y z, capProd q (capProd q x y) z = capProd q x (capProd q y z)) ↔
    (forall x y, q (meetP x y) = mn (q x) (q y)) :=
  ⟨cap_meet_necessary p q hp hq hs hm, fun h => cap_assoc q h hs⟩

#print axioms cap_q_min
#print axioms cap_assoc
#print axioms cap_sharp
#print axioms qEx_meet
#print axioms qEx_sharp
#print axioms not_finite_distributive
#print axioms cap_assoc_iff_meet
#print axioms cap_trunc_necessary
end HuttonFinite28
