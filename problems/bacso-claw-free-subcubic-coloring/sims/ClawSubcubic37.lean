import Std
namespace ClawSubcubic37

def GoodPath (n : Nat) (c : Nat → Bool) : Prop :=
  ∀ i, 0 < i → i < n → (c (i-1) ≠ c i ∨ c (i+1) ≠ c i)

def alt (a : Bool) (i : Nat) : Bool := if i % 2 = 0 then a else !a

theorem alt_adj (a : Bool) (i : Nat) : alt a (i+1) ≠ alt a i := by
  have h : i % 2 = 0 ∨ i % 2 = 1 := by omega
  rcases h with h | h
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [alt,h,h']
  · have h' : i%2 ≠ 0 := by omega
    have h'' : (i+1)%2 = 0 := by omega
    simp [alt,h',h'']

theorem free_path (n : Nat) (hn : 1 ≤ n) (a b : Bool) :
    ∃ c : Nat → Bool, c 0 = a ∧ c n = b ∧ GoodPath n c := by
  refine ⟨fun i => if i = n then b else alt a i, ?_, ?_, ?_⟩
  · simp [alt, show 0 ≠ n by omega]
  · simp
  · intro i hi hin
    left
    have hi0 : i ≠ n := by omega
    have hi1 : i-1 ≠ n := by omega
    have heq : i-1+1 = i := by omega
    simpa [hi0,hi1,heq] using Ne.symm (alt_adj a (i-1))

theorem demanded_path (n : Nat) (hn : 3 ≤ n) (a b : Bool) :
    ∃ c : Nat → Bool, c 0 = a ∧ c 1 = a ∧ c n = b ∧ GoodPath n c := by
  refine ⟨fun i => if i = n then b else if i = 0 then a else alt a (i-1), ?_, ?_, ?_, ?_⟩
  · simp [show 0 ≠ n by omega]
  · simp [alt,show 1 ≠ n by omega]
  · simp
  · intro i hi hin
    by_cases h : i = 1
    · subst i
      right
      simp [alt,show 2 ≠ n by omega,show 1 ≠ n by omega]
    · left
      have h1 : i-1 ≠ n := by omega
      have h2 : i ≠ n := by omega
      have h3 : i-1 ≠ 0 := by omega
      have h4 : i ≠ 0 := by omega
      have h5 : i-1-1+1 = i-1 := by omega
      simpa [h1,h2,h3,h4,h5] using Ne.symm (alt_adj a (i-1-1))

theorem demand_one_edge (a b : Bool) :
    (∃ c : Nat → Bool, c 0 = a ∧ c 1 = b ∧ c 1 = a ∧ GoodPath 1 c) ↔ a=b := by
  constructor
  · rintro ⟨c,_,hb,ha,_⟩
    exact ha.symm.trans hb
  · intro h
    subst b
    refine ⟨fun _ => a, rfl,rfl,rfl,?_⟩
    intro i hi hin
    omega

theorem demand_two_edges (a b : Bool) :
    (∃ c : Nat → Bool, c 0 = a ∧ c 2 = b ∧ c 1 = a ∧ GoodPath 2 c) ↔ a ≠ b := by
  constructor
  · rintro ⟨c,h0,h2,h1,hp⟩
    have h := hp 1 (by decide) (by decide)
    simp [h0,h1,h2] at h
    exact Ne.symm h
  · intro h
    refine ⟨fun i => if i = 2 then b else a, by simp, by simp, by simp, ?_⟩
    intro i hi hin
    have h' : i = 1 := by omega
    subst i
    simp [Ne.symm h]

def HasBoth (x : Bool) (ns : List Bool) : Prop := x ∈ ns ∧ (!x) ∈ ns

theorem triangle_majority (b : Bool) : HasBoth (!b) [b,!b] := by
  simp [HasBoth]

theorem triangle_minority (b : Bool) : HasBoth b [!b,!b,b] := by
  simp [HasBoth]

theorem diamond_central (b a : Bool) : HasBoth a [!a,b,!b] := by
  cases a <;> cases b <;> simp [HasBoth]

theorem diamond_tip (b a : Bool) : HasBoth b [a,!a] := by
  cases a <;> cases b <;> simp [HasBoth]

#print axioms alt_adj
#print axioms free_path
#print axioms demanded_path
#print axioms demand_one_edge
#print axioms demand_two_edges
#print axioms triangle_majority
#print axioms triangle_minority
#print axioms diamond_central
#print axioms diamond_tip
end ClawSubcubic37
