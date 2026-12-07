import Std

namespace FactorTwo61

/-- Finite pigeonhole: an injection between finite ordinal types forces the size bound. -/
theorem fin_injection_le {m n : Nat} (f : Fin m → Fin n)
    (hf : Function.Injective f) : m ≤ n := by
  have hn : ((List.finRange m).map f).Nodup := by
    apply List.pairwise_map.mpr
    exact (List.nodup_finRange m).imp (fun hneq heq => hneq (hf heq))
  have hs : (List.finRange m).map f ⊆ List.finRange n := by
    intro x _
    exact List.mem_finRange x
  have h := List.Nodup.length_le_of_subset hn hs
  simpa using h

/-- Encoding a color tuple as a base-q integer. -/
def code (q : Nat) : (k : Nat) → (Fin k → Fin q) → Nat
  | 0, _ => 0
  | k+1, f => (f 0).val + q * code q k (fun i => f i.succ)

theorem code_lt (q : Nat) (_hq : 0 < q) (k : Nat) (f : Fin k → Fin q) :
    code q k f < q^k := by
  induction k with
  | zero => simp [code]
  | succ k ih =>
    simp only [code, Nat.pow_succ]
    have ht := ih (fun i => f i.succ)
    have hf := (f 0).isLt
    have hb : q * (code q k (fun i => f i.succ) + 1) ≤ q * q^k :=
      Nat.mul_le_mul_left q (by omega)
    rw [Nat.mul_add, Nat.mul_one] at hb
    rw [Nat.mul_comm (q^k) q]
    omega

theorem code_injective (q : Nat) (hq : 0 < q) (k : Nat) :
    Function.Injective (code q k) := by
  induction k with
  | zero =>
    intro f g _
    funext i
    exact Fin.elim0 i
  | succ k ih =>
    intro f g h
    simp only [code] at h
    have hm := congrArg (fun x => x % q) h
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (f 0).isLt,
      Nat.mod_eq_of_lt (g 0).isLt] at hm
    have hzero : f 0 = g 0 := Fin.ext hm
    have ht : code q k (fun i => f i.succ) = code q k (fun i => g i.succ) := by
      rw [hzero] at h
      exact Nat.eq_of_mul_eq_mul_left hq (Nat.add_left_cancel h)
    have hs := ih ht
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact hzero
    · exact congrFun hs j

theorem repeated_tuple {q k N : Nat} (hq : 0 < q) (hN : q^k < N)
    (f : Fin N → Fin k → Fin q) : ∃ b b', b ≠ b' ∧ f b = f b' := by
  apply Classical.byContradiction
  intro hn
  let g : Fin N → Fin (q^k) := fun b => ⟨code q k (f b), code_lt q hq k (f b)⟩
  have hg : Function.Injective g := by
    intro a b hab
    apply Classical.byContradiction
    intro hab'
    exact hn ⟨a, b, hab', code_injective q hq k (congrArg Fin.val hab)⟩
  have := fin_injection_le g hg
  omega


theorem two_disjoint_palettes {k t q : Nat} (f : Fin k → Fin q) (g : Fin t → Fin q)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (hd : ∀ i j, f i ≠ g j) : k+t ≤ q := by
  apply fin_injection_le (Fin.addCases f g)
  intro x y
  refine Fin.addCases (fun i => ?_) (fun j => ?_) x <;>
    refine Fin.addCases (fun i' => ?_) (fun j' => ?_) y <;> intro heq
  · simp only [Fin.addCases_left] at heq
    rw [hf heq]
  · simp only [Fin.addCases_left, Fin.addCases_right] at heq
    exact False.elim (hd _ _ heq)
  · simp only [Fin.addCases_left, Fin.addCases_right] at heq
    exact False.elim (hd _ _ heq.symm)
  · simp only [Fin.addCases_right] at heq
    rw [hg heq]

/-- Invalid ordered gadget indices give isolated vertices; the nonisolated graph
    is exactly the manuscript construction. -/
inductive Vertex (k N t : Nat)
  | a : Fin k → Vertex k N t
  | b : Fin N → Vertex k N t
  | x : Fin N → Fin N → Fin t → Vertex k N t
  deriving DecidableEq

def Adj {k N t : Nat} : Vertex k N t → Vertex k N t → Prop
  | .a _, .b _ | .b _, .a _ => True
  | .b b, .x u v _ | .x u v _, .b b => u < v ∧ (b = u ∨ b = v)
  | .x u v i, .x u' v' j => u < v ∧ u = u' ∧ v = v' ∧ i ≠ j
  | _, _ => False

/-- The two shortest forbidden broken-cycle constraints of a strong coloring. -/
def Strong23 {k N t q : Nat} (c : Vertex k N t → Vertex k N t → Fin q) : Prop :=
  (∀ u v, Adj u v → c u v = c v u) ∧
  (∀ u v w, u ≠ v → v ≠ w → u ≠ w →
    Adj u v → Adj v w → Adj w u → c u v ≠ c v w) ∧
  (∀ u v w z, u ≠ v → u ≠ w → u ≠ z → v ≠ w → v ≠ z → w ≠ z →
    Adj u v → Adj v w → Adj w z → Adj z u →
    ¬ (c u v = c v w ∧ c v w = c w z))

theorem twin_ordered {q k N : Nat} (hq : 0 < q) (hN : q^k < N)
    (f : Fin N → Fin k → Fin q) : ∃ b b', b < b' ∧ f b = f b' := by
  obtain ⟨b,b',hne,heq⟩ := repeated_tuple hq hN f
  cases Nat.lt_or_gt_of_ne (show b.val ≠ b'.val from fun h => hne (Fin.ext h)) with
  | inl h => exact ⟨b,b',h,heq⟩
  | inr h => exact ⟨b',b,h,heq.symm⟩

/-- Full lower-bound obstruction on the actual finite graph (already forbidding
    only broken triangles and broken quadrilaterals suffices). -/
theorem no_small_strong_coloring {q k N t : Nat} (hq : 0 < q) (hN : q^k < N)
    (hsmall : q < k+t) (c : Vertex k N t → Vertex k N t → Fin q) :
    ¬ Strong23 c := by
  intro ⟨hsym,htri,hquad⟩
  obtain ⟨b,b',hlt,htwin⟩ := twin_ordered hq hN (fun b i => c (.a i) (.b b))
  let f : Fin k → Fin q := fun i => c (.a i) (.b b)
  let g : Fin t → Fin q := fun j => c (.b b) (.x b b' j)
  have heq : ∀ i, c (.a i) (.b b) = c (.a i) (.b b') := congrFun htwin
  have hne : b ≠ b' := fun h => (Nat.ne_of_lt hlt) (congrArg Fin.val h)
  have hf : Function.Injective f := by
    intro i j hij
    by_cases h : i = j
    · exact h
    · exfalso
      apply hquad (.a i) (.b b) (.a j) (.b b') <;> try simp [Adj, h, hne]
      constructor
      · rw [hsym (.b b) (.a j) (by trivial)]
        exact hij
      · rw [hsym (.b b) (.a j) (by trivial), ← heq j]
  have hg : Function.Injective g := by
    intro i j hij
    by_cases h : i = j
    · exact h
    · exfalso
      apply htri (.x b b' i) (.b b) (.x b b' j) <;> try simp [Adj, h, Ne.symm h, hlt]
      rw [hsym (.x b b' i) (.b b) (by simp [Adj, hlt])]
      exact hij
  have hd : ∀ i j, f i ≠ g j := by
    intro i j hij
    apply hquad (.x b b' j) (.b b) (.a i) (.b b') <;> try simp [Adj, hlt, hne]
    constructor
    · rw [hsym (.x b b' j) (.b b) (by simp [Adj, hlt]),
          hsym (.b b) (.a i) (by trivial)]
      exact hij.symm
    · rw [hsym (.b b) (.a i) (by trivial)]
      exact heq i
  have := two_disjoint_palettes f g hf hg hd
  omega

/-- Double-counted edge budget per gadget, avoiding division. -/
theorem gadget_budget {k h : Nat} (hk : 3 ≤ k) (hh : h ≤ 2*k-3) :
    h*(h-1)+4*h ≤ 2*k*h := by
  by_cases hz : h = 0
  · simp [hz]
  · have hb : h-1+4 ≤ 2*k := by omega
    calc
      h*(h-1)+4*h = h*(h-1+4) := by rw [Nat.mul_add, Nat.mul_comm h 4]
      _ ≤ h*(2*k) := Nat.mul_le_mul_left h hb
      _ = 2*k*h := Nat.mul_comm ..

theorem exceeds_twice {k : Nat} (hk : 4 ≤ k) : 2*k < 3*k-3 := by omega

theorem explicit_lower {k : Nat} (hk : 3 ≤ k)
    (c : Vertex k ((3*k-4)^k+1) (2*k-3) → Vertex k ((3*k-4)^k+1) (2*k-3) → Fin (3*k-4)) :
    ¬ Strong23 c :=
  no_small_strong_coloring (by omega) (by omega) (by omega) c

#print axioms fin_injection_le
#print axioms code_lt
#print axioms code_injective
#print axioms repeated_tuple
#print axioms two_disjoint_palettes
#print axioms no_small_strong_coloring
#print axioms gadget_budget
#print axioms explicit_lower
#print axioms exceeds_twice

end FactorTwo61
