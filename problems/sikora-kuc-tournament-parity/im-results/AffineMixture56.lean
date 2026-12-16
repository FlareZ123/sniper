import Std

/- Exact finite algebra used by the affine-mixture Poisson smoothing theorem.
   No analytic probability or limiting theorem is claimed here. -/
namespace AffineMixture56

abbrev Word (d : Nat) := Fin d → Bool

def zeroWord (d : Nat) : Word d := fun _ => false
def addWord {d : Nat} (a b : Word d) : Word d := fun i => xor (a i) (b i)
def wordSum {d : Nat} : List (Word d) → Word d
  | [] => zeroWord d
  | a :: xs => addWord a (wordSum xs)
def shift {d : Nat} (b : Word d) (n : Nat) : Word d :=
  if n % 2 = 0 then zeroWord d else b

theorem shift_succ {d : Nat} (b : Word d) (n : Nat) :
    shift b (n+1) = addWord b (shift b n) := by
  have hn : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases hn with h | h
  · have hs : (n+1)%2 ≠ 0 := by omega
    funext i
    simp [shift, h, hs, addWord, zeroWord]
  · have h' : n%2 ≠ 0 := by omega
    have hs : (n+1)%2 = 0 := by omega
    funext i
    simp [shift, h', hs, addWord, zeroWord]

theorem xor_rearrange {d : Nat} (a b c e : Word d) :
    addWord (addWord a c) (addWord b e) = addWord (addWord a b) (addWord c e) := by
  funext i
  simp only [addWord]
  cases a i <;> cases b i <;> cases c i <;> cases e i <;> decide

theorem affine_word_sum {d : Nat} (H : Word d → Prop) (b : Word d)
    (hz : H (zeroWord d)) (hadd : ∀ a c, H a → H c → H (addWord a c))
    (xs : List (Word d)) (hs : ∀ a ∈ xs, H (addWord a b)) :
    H (addWord (wordSum xs) (shift b xs.length)) := by
  induction xs with
  | nil =>
      have he : addWord (wordSum ([] : List (Word d))) (shift b 0) = zeroWord d := by
        funext i
        rfl
      change H (addWord (wordSum ([] : List (Word d))) (shift b 0))
      rwa [he]
  | cons a xs ih =>
      have ha := hs a (by simp)
      have ht := ih (fun c hc => hs c (by simp [hc]))
      change H (addWord (addWord a (wordSum xs)) (shift b (xs.length+1)))
      rw [shift_succ, xor_rearrange]
      exact hadd _ _ ha ht

def total {α : Type} (xs : List α) (w : α → Nat) : Nat := (xs.map w).sum

theorem weighted_upper {α : Type} (xs : List α) (w f : α → Nat) (D : Nat)
    (h : ∀ a ∈ xs, f a ≤ D) :
    total xs (fun a => w a * f a) ≤ total xs w * D := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have ha := Nat.mul_le_mul_left (w a) (h a (by simp))
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [total, List.map_cons, List.sum_cons, Nat.add_mul] at *
    omega

/-- The l-infinity upper bound on a finite convolution, in integer weights.
    Taking xs to enumerate the group gives the exact normalized statement. -/
theorem convolution_upper {d : Nat} (xs : List (Word d)) (p q : Word d → Nat)
    (D : Nat) (hp : ∀ x, p x ≤ D) (x : Word d) :
    total xs (fun y => q y * p (addWord x y)) ≤ total xs q * D :=
  weighted_upper xs q (fun y => p (addWord x y)) D (fun _ _ => hp _)

/-- Lower bound on the normalizer contributed by the good tail. -/
theorem weighted_tail_lower {α : Type} (xs : List α) (w f : α → Nat)
    (good : α → Bool) (L : Nat) (h : ∀ a ∈ xs, good a = true → L ≤ f a) :
    total (xs.filter good) w * L ≤ total xs (fun a => w a * f a) := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    cases hg : good a with
    | false =>
      simp only [List.filter_cons, hg, Bool.false_eq_true, ite_false, total,
        List.map_cons, List.sum_cons] at *
      omega
    | true =>
      have ha := Nat.mul_le_mul_left (w a) (h a (by simp) hg)
      simp only [List.filter_cons, hg, ite_true, total, List.map_cons,
        List.sum_cons, Nat.add_mul] at *
      omega

/-- Once n mod 4 is fixed, the feasibility bit n/2 mod 2 is fixed. -/
theorem residue_feasibility (p n k : Nat) (hp : p ≤ 1) (h : n%4 = k%4) :
    ((n/2)%2 = (p*n)%2) ↔ ((k/2)%2 = (p*k)%2) := by
  have hhalf : (n/2)%2 = (k/2)%2 := by omega
  have hpar : n%2 = k%2 := by omega
  have hp' : p = 0 ∨ p = 1 := by omega
  rcases hp' with h0 | h1
  · simp [h0, hhalf]
  · simp [h1, hhalf, hpar]

/-- Fixing each occupancy residue fixes the total residue. -/
inductive SameResidues : List Nat → List Nat → Prop
  | nil : SameResidues [] []
  | cons {a b xs ys} : a%4 = b%4 → SameResidues xs ys → SameResidues (a::xs) (b::ys)

theorem sum_residues (xs ys : List Nat) (h : SameResidues xs ys) :
    xs.sum%4 = ys.sum%4 := by
  induction h with
  | nil => rfl
  | cons h ht ih =>
    simp only [List.sum_cons]
    omega

/-- Low rates cannot carry more mass than their count times the cutoff. -/
theorem low_rate_bound (xs : List Nat) (B : Nat) :
    (xs.filter (fun x => x ≤ B)).sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : a ≤ B
    · simp [h, Nat.succ_mul]
      omega
    · simp [h, Nat.succ_mul]
      omega

/-- Disjoint filtering exactly partitions the total rate. -/
theorem rate_partition (xs : List Nat) (B : Nat) :
    (xs.filter (fun x => x ≤ B)).sum + (xs.filter (fun x => B < x)).sum = xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : a ≤ B
    · have h' : ¬ B < a := by omega
      simp [h, h'] at *
      omega
    · have h' : B < a := by omega
      simp [h, h'] at *
      omega

/-- High-rate active components carry at least the mass not accounted for by
    the cardinality-cutoff budget. -/
theorem high_rate_mass (xs : List Nat) (B A : Nat)
    (h : xs.length * B + A ≤ xs.sum) :
    A ≤ (xs.filter (fun x => B < x)).sum := by
  have hl := low_rate_bound xs B
  have hp := rate_partition xs B
  omega

#print axioms shift_succ
#print axioms affine_word_sum
#print axioms convolution_upper
#print axioms weighted_tail_lower
#print axioms residue_feasibility
#print axioms sum_residues
#print axioms high_rate_mass
end AffineMixture56
