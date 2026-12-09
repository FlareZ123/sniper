import Std

/-! Corrected cap descent for two mixed monomials with common full support.
The literal finite cap arithmetic is kernel-checked; the ideal/product
bridge, selection of maximal count states and their staircase order are
proved in the accompanying manuscript. -/
namespace SameSupport6
abbrev Vec (n : Nat) := Fin n -> Nat

def total : (n : Nat) -> Vec n -> Nat
  | 0, _ => 0
  | n+1, f => f 0 + total n (fun i => f i.succ)

theorem total_mono {n : Nat} (a b : Vec n) (h : forall i, a i <= b i) :
    total n a <= total n b := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total]
    exact Nat.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem total_at {n : Nat} (a : Vec n) (i : Fin n) : a i <= total n a := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [total]
    · simp only [total]
      have h := ih (fun l => a l.succ) j
      omega

theorem total_two {n : Nat} (a : Vec n) (i j : Fin n) (hne : i ≠ j) :
    a i + a j <= total n a := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    revert hne
    refine Fin.cases ?_ (fun i' => ?_) i
    · refine Fin.cases ?_ (fun j' => ?_) j
      · intro h; exact False.elim (h rfl)
      · intro _
        simp only [total]
        exact Nat.add_le_add_left (total_at (fun l => a l.succ) j') _
    · refine Fin.cases ?_ (fun j' => ?_) j
      · intro _
        simp only [total]
        have h := total_at (fun l => a l.succ) i'
        omega
      · intro h
        have hn : i' ≠ j' := fun he => h (congrArg Fin.succ he)
        have h2 := ih (fun l => a l.succ) i' j' hn
        simp only [total]
        omega

theorem total_difference {n : Nat} (a b : Vec n) (h : forall i, b i <= a i) :
    total n a = total n b + total n (fun i => a i - b i) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    have h1 := ih (fun i => a i.succ) (fun i => b i.succ) (fun i => h i.succ)
    have h0 := h 0
    omega

theorem total_two_drop {n : Nat} (a b : Vec n) (i j : Fin n) (hne : i ≠ j)
    (hm : forall l, b l <= a l) (hi : b i < a i) (hj : b j < a j) :
    total n b + 2 <= total n a := by
  have h := total_difference a b hm
  have h2 := total_two (fun l => a l - b l) i j hne
  omega

def cap (d r z : Nat) : Nat := (z+(d-1-r))/d
def hit (d r z : Nat) : Prop := (z+(d-1-r)) % d = 0

theorem cap_mono {d r z z' : Nat} (h : z <= z') : cap d r z <= cap d r z' :=
  Nat.div_le_div_right (Nat.add_le_add_right h _)

theorem hit_drop {d r z z' : Nat} (hd : 0 < d) (hh : hit d r z)
    (hz : z' < z) : cap d r z' + 1 <= cap d r z := by
  unfold hit at hh
  unfold cap
  have h := Nat.div_add_mod (z+(d-1-r)) d
  rw [hh, Nat.add_zero, Nat.mul_comm] at h
  apply Nat.succ_le_of_lt
  apply (Nat.div_lt_iff_lt_mul hd).2
  omega

theorem hit_positive {d r z : Nat} (hd : 0 < d) (hh : hit d r z)
    (hz : 0 < z) : 1 <= cap d r z := by
  have h := hit_drop (z' := 0) hd hh hz
  omega

def caps {n : Nat} (d : Nat) (r z : Vec n) : Vec n := fun i => cap d (r i) (z i)
def corrected {n : Nat} (d : Nat) (r z : Vec n) (i : Fin n) : Vec n :=
  fun j => if j = i then cap d (r j) (z j)-1 else cap d (r j) (z j)

theorem corrected_le {n : Nat} (d : Nat) (r z : Vec n) (i : Fin n) :
    forall j, corrected d r z i j <= caps d r z j := by
  intro j; simp only [corrected, caps]; split <;> omega

theorem cap_le_corrected {n : Nat} (d : Nat) (r z w : Vec n) (i : Fin n)
    (hd : 0 < d) (hh : hit d (r i) (z i))
    (h : forall j, w j <= z j) (hi : w i < z i) :
    forall j, caps d r w j <= corrected d r z i j := by
  intro j
  simp only [caps, corrected]
  split
  · rename_i he; subst j
    have H := hit_drop hd hh hi
    omega
  · exact cap_mono (h j)

theorem total_corrected {n : Nat} (d : Nat) (r z : Vec n) (i : Fin n)
    (hp : 0 < cap d (r i) (z i)) :
    total n (corrected d r z i) + 1 = total n (caps d r z) := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    revert hp
    refine Fin.cases ?_ (fun j => ?_) i
    · intro hp
      simp only [total, corrected, caps, ↓reduceIte]
      have he : (fun k : Fin n => if k.succ = (0 : Fin (n+1)) then
        cap d (r k.succ) (z k.succ)-1 else cap d (r k.succ) (z k.succ)) =
        (fun k => cap d (r k.succ) (z k.succ)) := by
        funext k; simp [Fin.succ_ne_zero]
      rw [he]
      omega
    · intro hp
      have H := ih (fun k => r k.succ) (fun k => z k.succ) j hp
      have hn : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      change (corrected d r z j.succ 0 + total n (fun k => corrected d r z j.succ k.succ)) + 1 =
        caps d r z 0 + total n (fun k => caps d r z k.succ)
      have h0 : corrected d r z j.succ 0 = caps d r z 0 := by simp [corrected, caps, hn]
      have he : (fun k : Fin n => corrected d r z j.succ k.succ) =
        corrected d (fun k => r k.succ) (fun k => z k.succ) j := by
        funext k; simp [corrected]
      have he2 : (fun k : Fin n => caps d r z k.succ) =
        caps d (fun k => r k.succ) (fun k => z k.succ) := rfl
      rw [h0, he, he2]
      omega

/-- Two distinct hits that both decrease when a generator is removed
contradict the gain bound for the feasible shorter count. -/
theorem repeated_hit_impossible {n : Nat} (d : Nat) (r z w : Vec n)
    (i j : Fin n) (len gamma : Nat) (hd : 0 < d) (hne : i ≠ j)
    (hi : hit d (r i) (z i)) (hj : hit d (r j) (z j))
    (hm : forall l, w l <= z l) (hwi : w i < z i) (hwj : w j < z j)
    (hgain : total n (caps d r z) + gamma = len)
    (hshort : len <= total n (caps d r w) + gamma + 1) : False := by
  have h1 := hit_drop hd hi hwi
  have h2 := hit_drop hd hj hwj
  have h3 := total_two_drop (caps d r z) (caps d r w) i j hne
    (fun l => cap_mono (hm l)) (by simp only [caps]; omega) (by simp only [caps]; omega)
  omega

def exps {n : Nat} (u v : Vec n) (s t : Nat) : Vec n :=
  fun i => u i*s + v i*t

theorem exps_strict {n : Nat} (u v : Vec n) (s t s' t' : Nat)
    (hu : forall i, 0 < u i) (hv : forall i, 0 < v i)
    (hs : s <= s') (ht : t <= t') (hst : s < s' \/ t < t') :
    forall i, exps u v s t i < exps u v s' t' i := by
  intro i
  unfold exps
  rcases hst with hs' | ht'
  · have h1 := Nat.mul_lt_mul_of_pos_left hs' (hu i)
    have h2 := Nat.mul_le_mul_left (v i) ht
    omega
  · have h1 := Nat.mul_le_mul_left (u i) hs
    have h2 := Nat.mul_lt_mul_of_pos_left ht' (hv i)
    omega

/-- Literal corrected cap domination for strictly comparable counts. -/
theorem dominated_corrected {n : Nat} (d : Nat) (r u v : Vec n)
    (s t s' t' : Nat) (i j : Fin n) (hd : 0 < d)
    (hu : forall i, 0 < u i) (hv : forall i, 0 < v i)
    (hs : s <= s') (ht : t <= t') (hst : s < s' \/ t < t')
    (hj : hit d (r j) (exps u v s' t' j)) :
    forall l, corrected d r (exps u v s t) i l <=
      corrected d r (exps u v s' t') j l := by
  have h := exps_strict u v s t s' t' hu hv hs ht hst
  intro l
  exact Nat.le_trans (corrected_le d r (exps u v s t) i l)
    (cap_le_corrected d r (exps u v s' t') (exps u v s t) j hd hj
      (fun i => Nat.le_of_lt (h i)) (h j) l)

/-- Exact cap domination of the meet by both *corrected* cap vectors
for incomparable mixed counts. -/
theorem corrected_meet {n : Nat} (d : Nat) (r u v : Vec n)
    (s t s' t' : Nat) (i j : Fin n) (hd : 0 < d)
    (hu : forall i, 0 < u i) (hv : forall i, 0 < v i)
    (hs : s < s') (ht : t' < t)
    (hi : hit d (r i) (exps u v s t i))
    (hj : hit d (r j) (exps u v s' t' j)) :
    forall l, caps d r (exps u v s t') l <= min
      (corrected d r (exps u v s t) i l) (corrected d r (exps u v s' t') j l) := by
  have H1 := exps_strict u v s t' s t hu hv (Nat.le_refl _) (Nat.le_of_lt ht) (Or.inr ht)
  have H2 := exps_strict u v s t' s' t' hu hv (Nat.le_of_lt hs) (Nat.le_refl _) (Or.inl hs)
  intro l
  exact Nat.le_min.mpr ⟨cap_le_corrected d r _ _ i hd hi (fun k => Nat.le_of_lt (H1 k)) (H1 i) l,
    cap_le_corrected d r _ _ j hd hj (fun k => Nat.le_of_lt (H2 k)) (H2 j) l⟩

def overlap {n : Nat} (a b : Vec n) : Vec n := fun i => min (a i) (b i)
def unite {n : Nat} (a b : Vec n) : Vec n := fun i => max (a i) (b i)
def inc {n : Nat} (a b : Vec n) : Vec n := fun i => b i - a i

theorem overlap_inc {n : Nat} (a b : Vec n) :
    total n (overlap a b) + total n (inc a b) = total n b := by
  have h := total_difference b (overlap a b) (fun i => Nat.min_le_right _ _)
  have he : (fun i => b i - overlap a b i) = inc a b := by
    funext i; simp only [overlap, inc, Nat.min_def]; split <;> omega
  rw [he] at h; omega

theorem unite_inc {n : Nat} (a b : Vec n) :
    total n (unite a b) = total n a + total n (inc a b) := by
  have h := total_difference (unite a b) a (fun i => Nat.le_max_left _ _)
  have he : (fun i => unite a b i - a i) = inc a b := by
    funext i; simp only [unite, inc, Nat.max_def]; split <;> omega
  rw [he] at h; omega

theorem unite_bound {n : Nat} (env a b : Vec n) (ha : forall i, a i <= env i) :
    total n (unite env b) <= total n env + total n (inc a b) := by
  rw [unite_inc]
  have h := total_mono (inc env b) (inc a b) (fun i => by
    simp only [inc]; have H := ha i; omega)
  omega

theorem corrected_step {n : Nat} (a b m : Vec n) (s s' t' gamma : Nat)
    (hm : forall i, m i <= min (a i) (b i))
    (hmeet : s+t' <= total n m + gamma)
    (hgain : total n b + gamma + 1 <= s'+t') :
    s + total n (inc a b) + 1 <= s' := by
  have h := total_mono m (overlap a b) hm
  have h2 := overlap_inc a b
  omega

def good {n : Nat} (s : Nat) (a : Vec n) : List (Nat × Vec n) -> Prop
  | [] => True
  | (s',b)::rest => s + total n (inc a b) + 1 <= s' /\ good s' b rest

def endS {n : Nat} (s : Nat) : List (Nat × Vec n) -> Nat
  | [] => s
  | (s',_)::rest => endS s' rest

def envelope {n : Nat} (a : Vec n) : List (Nat × Vec n) -> Vec n
  | [] => a
  | (_,b)::rest => envelope (unite a b) rest

theorem envelope_bound {n : Nat} (rest : List (Nat × Vec n)) (s : Nat)
    (a env : Vec n) (ha : forall i, a i <= env i) (hg : good s a rest) :
    total n (envelope env rest) + s + rest.length <= total n env + endS s rest := by
  induction rest generalizing s a env with
  | nil => simp [envelope, endS]
  | cons hd rest ih =>
    rcases hd with ⟨s', b⟩
    simp only [good] at hg
    have h1 := unite_bound env a b ha
    have h2 := ih s' b (unite env b) (fun i => Nat.le_max_right _ _) hg.2
    have h3 := hg.1
    simp only [envelope, endS, List.length_cons]
    omega

theorem corrected_descent {n : Nat} (rest : List (Nat × Vec n))
    (s t gamma k : Nat) (a q : Vec n) (hg : good s a rest)
    (hfirst : total n a + gamma + 1 <= s+t)
    (hq : forall i, q i <= envelope a rest i)
    (hk : k = total n q + gamma + 1) :
    k + rest.length <= endS s rest + t := by
  have h := envelope_bound rest s a a (fun _ => Nat.le_refl _) hg
  have hq' := total_mono q (envelope a rest) hq
  omega

theorem threshold (R B s t last k m : Nat) (hm : 1 <= m)
    (hB : last+t <= B) (h : k + m <= last+t+1)
    (hsingle : m = 1 -> last = s /\ s+t <= R) :
    k <= max R (B-1) := by
  by_cases h1 : m = 1
  · have hh := hsingle h1
    have hr : R <= max R (B-1) := Nat.le_max_left _ _
    omega
  · have hr : B-1 <= max R (B-1) := Nat.le_max_right _ _
    omega

#print axioms total_two_drop
#print axioms cap_mono
#print axioms hit_drop
#print axioms hit_positive
#print axioms total_corrected
#print axioms repeated_hit_impossible
#print axioms exps_strict
#print axioms dominated_corrected
#print axioms corrected_meet
#print axioms corrected_step
#print axioms envelope_bound
#print axioms corrected_descent
#print axioms threshold
end SameSupport6
