import Std

namespace ScalarBarrier100

theorem base_identity (p : Rat) :
    1 - (3*p^2*(1-p) + (1-p)^4 + 3*p^2*(1-p)^2 + 4*p^3*(1-p)) =
      p*(3*p-2)^2 := by grind

def tailMass (p : Rat) : Nat → Rat
  | 0 => 0
  | k+1 => tailMass p k + p*(1-p)^(4+k)

theorem tail_identity (p : Rat) (k : Nat) :
    tailMass p k = (1-p)^4 - (1-p)^(4+k) := by
  induction k with
  | zero => simp [tailMass]; grind
  | succ k ih =>
    rw [tailMass, ih, Nat.add_succ, Rat.pow_succ]
    grind

theorem deficit (p : Rat) (k : Nat) :
    1 - (3*p^2*(1-p) + 3*p^2*(1-p)^2 + 4*p^3*(1-p) + tailMass p k) =
      p*(3*p-2)^2 + (1-p)^(4+k) := by
  rw [tail_identity]
  have h := base_identity p
  grind

theorem deficit_pos (p : Rat) (k : Nat) (hp : 0 < p) (hq : p < 1) :
    0 < p*(3*p-2)^2 + (1-p)^(4+k) := by
  have hq' : 0 < 1-p := by grind
  have hpow : 0 < (1-p)^(4+k) := Rat.pow_pos hq'
  have hsq : 0 ≤ (3*p-2)^2 := by
    rw [show (2 : Nat) = 1+1 from rfl, Rat.pow_succ, Rat.pow_one]
    by_cases h : 0 ≤ 3*p-2
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(3*p-2) := by grind
      have he := Rat.mul_nonneg h' h'
      have heq : -(3*p-2)*(-(3*p-2)) = (3*p-2)*(3*p-2) := by grind
      rwa [heq] at he
  have hm : 0 ≤ p*(3*p-2)^2 := Rat.mul_nonneg (Rat.le_of_lt hp) hsq
  grind

def wt (w : List Bool) : Nat := 2 ^ (w.count true)

def baseWords : List (List Bool) := [
  [true,true,false], [true,false,true], [false,true,true],
  [true,true,true,false], [true,true,false,true], [true,false,true,true], [false,true,true,true],
  [true,true,false,false], [true,false,true,false], [true,false,false,true]]

def tailWords (k : Nat) : List (List Bool) :=
  (List.range k).map (fun i => List.replicate (4+i) false ++ [true])

def words (k : Nat) : List (List Bool) := baseWords ++ tailWords k

def levelWeight (D : List (List Bool)) (n : Nat) : Nat :=
  ((D.filter (fun w => w.length == n)).map wt).sum

def prob (p : Rat) (w : List Bool) : Rat := p^(w.count true)*(1-p)^(w.count false)

def mass (p : Rat) (D : List (List Bool)) : Rat := (D.map (prob p)).sum

theorem tail_succ (k : Nat) : tailWords (k+1) = tailWords k ++ [List.replicate (4+k) false ++ [true]] := by
  simp [tailWords,List.range_succ]

theorem tail_mass (p : Rat) (k : Nat) : mass p (tailWords k) = tailMass p k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [tail_succ,tailMass]
    simp [mass,List.sum_append,prob,List.count_append,List.count_replicate] at ih ⊢
    rw [ih]
    grind

theorem literal_deficit (p : Rat) (k : Nat) :
    1 - mass p (words k) = p*(3*p-2)^2 + (1-p)^(4+k) := by
  unfold words mass
  rw [List.map_append,List.sum_append]
  change 1 - (mass p baseWords + mass p (tailWords k)) = _
  rw [tail_mass]
  have he : mass p baseWords = 3*p^2*(1-p)+3*p^2*(1-p)^2+4*p^3*(1-p) := by
    simp [mass,baseWords,prob]
    grind
  rw [he]
  exact deficit p k

theorem base_weight_3 : levelWeight baseWords 3 = 12 := by decide

theorem base_weight_4 : levelWeight baseWords 4 = 44 := by decide

theorem level_add (D E : List (List Bool)) (n : Nat) :
    levelWeight (D++E) n = levelWeight D n + levelWeight E n := by
  simp [levelWeight,List.filter_append,List.sum_append]

theorem singleton_tail_weight (k n : Nat) :
    levelWeight [List.replicate (4+k) false ++ [true]] n = if n=5+k then 2 else 0 := by
  by_cases h : n = 5+k
  · subst n; simp [levelWeight,wt,List.count_append,List.count_replicate,show 4+k+1=5+k by omega]
  · have h' : 4+k+1 ≠ n := by omega
    simp [levelWeight,h,h']

theorem tail_weights (k n : Nat) :
    levelWeight (tailWords k) n = if 5 ≤ n ∧ n ≤ 4+k then 2 else 0 := by
  induction k with
  | zero => simp [tailWords,levelWeight]; omega
  | succ k ih =>
    rw [tail_succ,level_add,ih,singleton_tail_weight]
    split <;> split <;> split <;> omega

theorem base_weights (n : Nat) : levelWeight baseWords n = if n=3 then 12 else if n=4 then 44 else 0 := by
  by_cases h3 : n=3
  · subst n; decide
  by_cases h4 : n=4
  · subst n; decide
  simp [levelWeight,baseWords,h3,h4,Ne.symm h3,Ne.symm h4]

theorem all_level_weights (k n : Nat) :
    levelWeight (words k) n = (if n=3 then 12 else if n=4 then 44 else 0) +
      (if 5 ≤ n ∧ n ≤ 4+k then 2 else 0) := by
  rw [words,level_add,base_weights,tail_weights]

-- Explicit weighted replacement of the (non-UD) witness before appending the marker.
def baseReplacement : List (List Bool) := [
  [true,true,true], [true,true,false],
  [true,false,true,true], [true,false,true,false], [true,false,false,true], [true,false,false,false],
  [false,true,true,true], [false,true,true,false], [false,true,false,true], [false,true,false,false],
  [false,false,true,true], [false,false,true,false], [false,false,false,true]]

def replacement (k : Nat) : List (List Bool) := baseReplacement ++ tailWords k

theorem replacement_base_weights (n : Nat) : levelWeight baseReplacement n = levelWeight baseWords n := by
  by_cases h3 : n=3
  · subst n; decide
  by_cases h4 : n=4
  · subst n; decide
  simp [levelWeight,baseWords,baseReplacement,Ne.symm h3,Ne.symm h4]

theorem replacement_weights (k n : Nat) : levelWeight (replacement k) n = levelWeight (words k) n := by
  rw [replacement,words,level_add,level_add,replacement_base_weights]

theorem replacement_size (k : Nat) : (replacement k).length = k+13 := by simp [replacement,baseReplacement,tailWords]

def incompatible (u v : List Bool) : Prop := ¬ u <+: v ∧ ¬ v <+: u

instance (u v : List Bool) : Decidable (incompatible u v) := by unfold incompatible; infer_instance

theorem base_incompatible : baseReplacement.Pairwise incompatible := by decide

theorem base_short (w : List Bool) (h : w ∈ baseReplacement) : w.length ≤ 4 ∧ 0 < w.count true := by
  simp [baseReplacement] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem short_incompatible (w : List Bool) (h : w ∈ baseReplacement) (i : Nat) :
    incompatible w (List.replicate (4+i) false ++ [true]) := by
  obtain ⟨hl,ha⟩ := base_short w h
  constructor
  · intro hp
    have he := List.prefix_iff_eq_take.mp hp
    have ht : w.length ≤ (List.replicate (4+i) false).length := by simp; omega
    rw [List.take_append_of_le_length ht,List.take_replicate] at he
    have hz := congrArg (List.count true) he
    simp [List.count_replicate] at hz
    omega
  · intro hp
    have he := List.IsPrefix.length_le hp
    simp at he
    omega

theorem different_tails (i j : Nat) (h : i < j) :
    incompatible (List.replicate (4+i) false ++ [true]) (List.replicate (4+j) false ++ [true]) := by
  constructor
  · intro hp
    have hi : 4+i < (List.replicate (4+i) false ++ [true]).length := by simp
    have he := hp.getElem hi
    rw [List.getElem_append_right (by simp)] at he
    simp only [List.length_replicate,Nat.sub_self,List.getElem_cons_zero] at he
    rw [List.getElem_append_left (by simp; omega),List.getElem_replicate] at he
    contradiction
  · intro hp
    have he := hp.length_le
    simp at he
    omega

theorem tail_incompatible (k : Nat) : (tailWords k).Pairwise incompatible := by
  rw [tailWords,List.pairwise_map,List.pairwise_iff_getElem]
  intro i j hi hj hij
  simp only [List.getElem_range]
  exact different_tails i j hij

theorem replacement_prefixfree (k : Nat) : (replacement k).Pairwise incompatible := by
  rw [replacement,List.pairwise_append]
  refine ⟨base_incompatible,tail_incompatible k,?_⟩
  intro w hw v hv
  rw [tailWords,List.mem_map] at hv
  obtain ⟨i,hi,rfl⟩ := hv
  exact short_incompatible w hw i

def UD (D : List (List Bool)) : Prop :=
  ∀ xs ys : List (List Bool), (∀ w ∈ xs, w ∈ D) → (∀ w ∈ ys, w ∈ D) →
    xs.flatten = ys.flatten → xs = ys

theorem not_ud (k : Nat) : ¬ UD (words k) := by
  intro h
  have h' := h [[true,true,false],[true,true,false,true]]
    [[true,true,false,true],[true,false,true]]
    (by intro w hw; simp at hw; rcases hw with rfl | rfl <;> simp [words,baseWords])
    (by intro w hw; simp at hw; rcases hw with rfl | rfl <;> simp [words,baseWords]) rfl
  contradiction

theorem size (k : Nat) : (words k).length = k+10 := by simp [words,baseWords,tailWords]

theorem source_nodup (k : Nat) : (words k).Nodup := by
  rw [words,List.nodup_append]
  refine ⟨by decide, (tail_incompatible k).imp (fun {a b} h (he : a = b) => by subst b; exact h.1 (by simp)), ?_⟩
  intro w hw v hv he
  have hw' : w.length ≤ 4 := by
    simp [baseWords] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  rw [tailWords,List.mem_map] at hv
  obtain ⟨i,hi,rfl⟩ := hv
  rw [he] at hw'
  simp at hw'
  omega

theorem source_both_letters (k : Nat) (w : List Bool) (hw : w ∈ words k) :
    true ∈ w ∧ false ∈ w := by
  rw [words,List.mem_append] at hw
  rcases hw with hb|ht
  · simp [baseWords] at hb
    rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · rw [tailWords,List.mem_map] at ht
    obtain ⟨i,hi,rfl⟩ := ht
    simp [List.mem_replicate]

def remaining (D : List (List Bool)) : Nat → Nat
  | 0 => 1
  | n+1 => 3*remaining D n - levelWeight D (n+1)

theorem source_residual (k n : Nat) (hn : 4 ≤ n) (hk : n ≤ 4+k) : remaining (words k) n = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=3
    · subst n
      simp [remaining, all_level_weights]
    · have h' : n≥4 := by omega
      rw [remaining,ih h' (by omega),all_level_weights]
      have hn3 : n+1 ≠ 3 := by omega
      have hn4 : n+1 ≠ 4 := by omega
      have hn5 : 5 ≤ n+1 := by omega
      simp [hn3,hn4,hn5,hk]

def residual : Nat → Nat
  | 0 => 1
  | k+1 => 3*residual k - 2

theorem residual_one (k : Nat) : residual k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [residual,ih]

theorem initial_residual : (3^4:Nat) - (12*3+44) = 1 := by decide

theorem marker_lower (K N : Nat) (hle : K ≤ N) (n : Nat)
    (hcover : 2^N ≤ n*2^(N-K)) : 2^K ≤ n := by
  have he : N = K+(N-K) := by omega
  have hn : 2^N = 2^K*2^(N-K) := by
    exact (congrArg (fun x : Nat => 2^x) he).trans (Nat.pow_add 2 K (N-K))
  rw [hn] at hcover
  exact Nat.le_of_mul_le_mul_right hcover (Nat.two_pow_pos _)

#print axioms base_identity
#print axioms tail_identity
#print axioms deficit
#print axioms deficit_pos
#print axioms literal_deficit
#print axioms all_level_weights
#print axioms replacement_prefixfree
#print axioms replacement_weights
#print axioms replacement_size
#print axioms not_ud
#print axioms size
#print axioms source_nodup
#print axioms source_both_letters
#print axioms source_residual
#print axioms residual_one
#print axioms initial_residual
#print axioms marker_lower
end ScalarBarrier100
