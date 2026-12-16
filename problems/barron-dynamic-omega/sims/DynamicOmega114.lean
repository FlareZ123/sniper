import Std

namespace DynamicOmega114

abbrev Counts (n : Nat) := Fin n → Nat

def Below {n : Nat} (u v : Counts n) : Prop := ∀ i, u i ≤ v i

def total {n : Nat} (v : Counts n) : Nat := (List.ofFn v).sum

def zeroV {n : Nat} : Counts n := fun _ => 0

def addV {n : Nat} (u v : Counts n) : Counts n := fun i => u i + v i

def subV {n : Nat} (v u : Counts n) : Counts n := fun i => v i - u i

def eraseOne {n : Nat} (v : Counts n) (i : Fin n) : Counts n :=
  fun j => if j = i then v j - 1 else v j

theorem total_succ {n : Nat} (v : Counts (n+1)) :
    total v = v 0 + total (fun i : Fin n => v i.succ) := by
  simp [total, List.ofFn_succ]

theorem total_mono {n : Nat} (u v : Counts n) (h : Below u v) : total u ≤ total v := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ, total_succ]
    exact Nat.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem total_strict {n : Nat} (u v : Counts n) (h : Below u v) (hne : u ≠ v) :
    total u < total v := by
  induction n with
  | zero =>
    exact False.elim (hne (funext fun i => Fin.elim0 i))
  | succ n ih =>
    rw [total_succ, total_succ]
    let ut : Counts n := fun i => u i.succ
    let vt : Counts n := fun i => v i.succ
    by_cases h0 : u 0 = v 0
    · have htail : ut ≠ vt := by
        intro he
        apply hne
        funext i
        exact Fin.cases h0 (fun j => congrFun he j) i
      exact Nat.add_lt_add_of_le_of_lt (h 0) (ih ut vt (fun i => h i.succ) htail)
    · exact Nat.add_lt_add_of_lt_of_le (Nat.lt_of_le_of_ne (h 0) h0)
        (total_mono ut vt (fun i => h i.succ))

theorem total_zero {n : Nat} : total (zeroV (n := n)) = 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ]
    change 0 + total (zeroV (n := n)) = 0
    rw [ih]

theorem total_add {n : Nat} (u v : Counts n) :
    total (addV u v) = total u + total v := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ, total_succ, total_succ]
    change u 0 + v 0 + total (addV (fun i : Fin n => u i.succ) (fun i : Fin n => v i.succ)) = _
    rw [ih]
    omega

theorem total_pos_of_ne_zero {n : Nat} (v : Counts n) (h : v ≠ zeroV) : 0 < total v := by
  have hb : Below zeroV v := fun i => Nat.zero_le _
  have hs := total_strict zeroV v hb (Ne.symm h)
  simpa [total_zero] using hs

abbrev RelPair (n : Nat) := Counts n × Counts n

def leftSum {n : Nat} : List (RelPair n) → Counts n
  | [] => zeroV
  | a :: L => addV a.1 (leftSum L)

def rightSum {n : Nat} : List (RelPair n) → Counts n
  | [] => zeroV
  | a :: L => addV a.2 (rightSum L)

def ClosedRel {n : Nat} (R : Counts n → Counts n → Prop) : Prop :=
  R zeroV zeroV ∧ ∀ a b c d, R a b → R c d → R (addV a c) (addV b d)

-- A finite multiset of relations covering the demand p on the right
-- contains a sub-sum that covers p and whose left length is at most K|p|.
theorem bounded_relation_cover {n : Nat} (R : Counts n → Counts n → Prop)
    (hc : ClosedRel R) (K : Nat) (L : List (RelPair n))
    (hL : ∀ a ∈ L, R a.1 a.2 ∧ total a.1 ≤ K)
    (p : Counts n) (hp : Below p (rightSum L)) :
    ∃ a b : Counts n, R a b ∧ Below a (leftSum L) ∧
      Below b (rightSum L) ∧ Below p b ∧ total a ≤ K * total p := by
  induction L generalizing p with
  | nil =>
    exact ⟨zeroV, zeroV, hc.1, fun _ => Nat.le_refl _, fun _ => Nat.le_refl _, hp,
      by simp [total_zero]⟩
  | cons h L ih =>
    obtain ⟨hr, hk⟩ := hL h List.mem_cons_self
    have ht : ∀ a ∈ L, R a.1 a.2 ∧ total a.1 ≤ K :=
      fun a ha => hL a (List.mem_cons_of_mem _ ha)
    let p' := subV p h.2
    have hrem : Below p' (rightSum L) := by
      intro i
      have hi := hp i
      change p i ≤ h.2 i + rightSum L i at hi
      change p i - h.2 i ≤ rightSum L i
      omega
    obtain ⟨a, b, hab, ha, hb, hpb, hlen⟩ := ih ht p' hrem
    classical
    by_cases he : p' = p
    · refine ⟨a,b,hab,?_,?_,he ▸ hpb,?_⟩
      · intro i
        have hi := ha i
        change a i ≤ h.1 i + leftSum L i
        omega
      · intro i
        have hi := hb i
        change b i ≤ h.2 i + rightSum L i
        omega
      · simpa [he] using hlen
    · refine ⟨addV h.1 a, addV h.2 b, hc.2 _ _ _ _ hr hab, ?_, ?_, ?_, ?_⟩
      · intro i
        have hi := ha i
        change h.1 i + a i ≤ h.1 i + leftSum L i
        omega
      · intro i
        have hi := hb i
        change h.2 i + b i ≤ h.2 i + rightSum L i
        omega
      · intro i
        have hi := hpb i
        change p i - h.2 i ≤ b i at hi
        change p i ≤ h.2 i + b i
        omega
      · have hlt : total p' < total p :=
          total_strict p' p (fun i => Nat.sub_le _ _) he
        rw [total_add]
        calc
          total h.1 + total a ≤ K + K * total p' := Nat.add_le_add hk hlen
          _ = K * (total p' + 1) := by rw [Nat.mul_add, Nat.mul_one]; omega
          _ ≤ K * total p := Nat.mul_le_mul_left K (by omega)

-- The actual target is the difference of p and q. D(u) means that
-- u+q is equivalent to p plus a nonnegative factorization.
def DiffDivisible {n : Nat} (R : Counts n → Counts n → Prop)
    (p q u : Counts n) : Prop := ∃ v, R (addV u q) (addV p v)

def Minimal {n : Nat} (D : Counts n → Prop) (u : Counts n) : Prop :=
  D u ∧ ∀ v, D v → Below v u → v = u

theorem add_sub_of_below {n : Nat} {u v : Counts n} (h : Below u v) :
    addV u (subV v u) = v := by
  funext i
  have hi := h i
  simp [addV, subV]
  omega

theorem addV_comm {n : Nat} (a b : Counts n) : addV a b = addV b a := by
  funext i
  simp [addV, Nat.add_comm]

theorem addV_assoc {n : Nat} (a b c : Counts n) :
    addV (addV a b) c = addV a (addV b c) := by
  funext i
  simp [addV, Nat.add_assoc]

-- Conditional only on the finite relation generation, not on any omega
-- bound or a positive grading. Includes arbitrary group-completion targets.
theorem relation_bullet_cap {n : Nat} (R : Counts n → Counts n → Prop)
    (hc : ClosedRel R) (hrefl : ∀ a, R a a) (K : Nat)
    (hgen : ∀ a b, R a b → ∃ L : List (RelPair n),
      (∀ h ∈ L, R h.1 h.2 ∧ total h.1 ≤ K) ∧ leftSum L = a ∧ rightSum L = b)
    (p q u : Counts n) (hmin : Minimal (DiffDivisible R p q) u) :
    total u ≤ K * total p := by
  obtain ⟨v, hv⟩ := hmin.1
  obtain ⟨L, hL, hl, hr⟩ := hgen _ _ hv
  have hp : Below p (rightSum L) := by
    rw [hr]
    intro i
    simp [addV]
  obtain ⟨a, b, hab, ha, _, hpb, hcap⟩ := bounded_relation_cover R hc K L hL p hp
  rw [hl] at ha
  let w := subV a q
  have hwu : Below w u := by
    intro i
    have hi := ha i
    change a i ≤ u i + q i at hi
    change a i - q i ≤ u i
    omega
  have hawq : Below a (addV w q) := by
    intro i
    change a i ≤ a i - q i + q i
    omega
  have hw : DiffDivisible R p q w := by
    let e := subV (addV w q) a
    refine ⟨addV (subV b p) e, ?_⟩
    have he := hc.2 a b e e hab (hrefl e)
    have heq : addV a e = addV w q := add_sub_of_below hawq
    have hb : addV p (subV b p) = b := add_sub_of_below hpb
    rw [heq, ← hb, addV_assoc] at he
    exact he
  have hwu_eq : w = u := hmin.2 w hw hwu
  have hwa : Below w a := fun i => Nat.sub_le _ _
  rw [← hwu_eq]
  exact Nat.le_trans (total_mono w a hwa) hcap

-- The source recursion on bullets represented as words with fixed excess.
-- For any additive action, peel the first factor and keep excess unchanged.
def admissibleWord {A : Type} (ok : A → Prop) (w : List A) : Prop :=
  ∀ a ∈ w, ok a

theorem word_cons_iff {A : Type} (ok : A → Prop) (a : A) (w : List A) :
    admissibleWord ok (a :: w) ↔ ok a ∧ admissibleWord ok w := by
  simp only [admissibleWord, List.mem_cons]
  constructor
  · intro h
    exact ⟨h a (Or.inl rfl), fun b hb => h b (Or.inr hb)⟩
  · rintro ⟨ha, hw⟩ b (rfl | hb)
    · exact ha
    · exact hw _ hb

#print axioms bounded_relation_cover
#print axioms relation_bullet_cap
#print axioms word_cons_iff
end DynamicOmega114
