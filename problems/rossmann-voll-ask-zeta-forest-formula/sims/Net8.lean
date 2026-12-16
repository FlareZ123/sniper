import Std

namespace Net8
abbrev Edge := Nat × Nat
abbrev Profile := Nat → Int

def pendants : List Edge := [(0,3),(1,4),(2,5)]
def roots : List Edge := [(0,6),(1,6),(2,6),(3,6),(4,6),(5,6)]
def allowed : List Edge := pendants ++ [(3,4),(3,5),(4,5)] ++ roots
def Adj (l : List Edge) (u v : Nat) : Prop := (u,v) ∈ l ∨ (v,u) ∈ l
inductive Reach (l : List Edge) : Nat → Nat → Prop
  | refl (v : Nat) : Reach l v v
  | step {u v w : Nat} : Adj l u v → Reach l v w → Reach l u w

def IsTree (l : List Edge) : Prop :=
  l.Nodup ∧ l.length = 6 ∧ (∀ e ∈ l, e ∈ allowed) ∧ ∀ v < 7, Reach l 6 v

def sum6 (b : Profile) : Int := b 0+b 1+b 2+b 3+b 4+b 5
def wt (b : Profile) (e : Edge) : Int := b e.1+b e.2
def weight (b : Profile) (l : List Edge) : Int := (l.map (wt b)).sum
def Lower (b : Profile) (z : Int) : Prop := ∀ l, IsTree l → z ≤ 2*sum6 b-weight b l

def t0 : List Edge := pendants ++ [(0,6),(1,6),(2,6)]
def t1 : List Edge := pendants ++ [(3,4),(3,5),(0,6)]
def t2 : List Edge := pendants ++ [(3,4),(4,5),(1,6)]
def t3 : List Edge := pendants ++ [(3,5),(4,5),(2,6)]

-- For reachability, spell out the middle vertex explicitly.
macro "via" v:term : tactic => `(tactic| refine Reach.step (v := $v) (by unfold Adj; decide) ?_)

theorem tree0 : IsTree t0 := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro e he; simp [t0,pendants,allowed,roots] at he ⊢; rcases he with rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · intro v hv
    have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · via 0; exact Reach.refl _
    · via 1; exact Reach.refl _
    · via 2; exact Reach.refl _
    · via 0; via 3; exact Reach.refl _
    · via 1; via 4; exact Reach.refl _
    · via 2; via 5; exact Reach.refl _
    · exact Reach.refl _

theorem tree1 : IsTree t1 := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro e he; simp [t1,pendants,allowed,roots] at he ⊢; rcases he with rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · intro v hv
    have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · via 0; exact Reach.refl _
    · via 0; via 3; via 4; via 1; exact Reach.refl _
    · via 0; via 3; via 5; via 2; exact Reach.refl _
    · via 0; via 3; exact Reach.refl _
    · via 0; via 3; via 4; exact Reach.refl _
    · via 0; via 3; via 5; exact Reach.refl _
    · exact Reach.refl _

theorem tree2 : IsTree t2 := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro e he; simp [t2,pendants,allowed,roots] at he ⊢; rcases he with rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · intro v hv
    have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · via 1; via 4; via 3; via 0; exact Reach.refl _
    · via 1; exact Reach.refl _
    · via 1; via 4; via 5; via 2; exact Reach.refl _
    · via 1; via 4; via 3; exact Reach.refl _
    · via 1; via 4; exact Reach.refl _
    · via 1; via 4; via 5; exact Reach.refl _
    · exact Reach.refl _

theorem tree3 : IsTree t3 := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro e he; simp [t3,pendants,allowed,roots] at he ⊢; rcases he with rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · intro v hv
    have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · via 2; via 5; via 3; via 0; exact Reach.refl _
    · via 2; via 5; via 4; via 1; exact Reach.refl _
    · via 2; exact Reach.refl _
    · via 2; via 5; via 3; exact Reach.refl _
    · via 2; via 5; via 4; exact Reach.refl _
    · via 2; via 5; exact Reach.refl _
    · exact Reach.refl _

theorem net_upper (k z : Int) (b : Profile) (hb : b 6 = 0)
    (h0 : b 0 ≤ k) (h1 : b 1 ≤ k) (h2 : b 2 ≤ k) (hz : Lower b z) : z ≤ 3*k/2 := by
  have a := hz t0 tree0
  have c := hz t1 tree1
  have d := hz t2 tree2
  have e := hz t3 tree3
  simp [t0,t1,t2,t3,pendants,weight,wt,sum6,hb] at a c d e
  omega

def witness (k : Int) (v : Nat) : Int := if v < 3 then k else if v < 6 then (k+1)/2 else 0

theorem witness_edge (k : Int) (hk : 0 ≤ k) (e : Edge) (he : e ∈ allowed) :
  wt (witness k) e ≤ 2*((k+1)/2) + (if pendants.contains e then k-(k+1)/2 else 0)
    - (if roots.contains e then 2*((k+1)/2)-k else 0) := by
  simp [allowed,pendants,roots] at he
  rcases he with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [wt,witness,pendants,roots] <;> omega

theorem weight_bound (k : Int) (hk : 0 ≤ k) (l : List Edge) (hsub : ∀ e ∈ l, e ∈ allowed) :
    weight (witness k) l ≤ (l.length : Int)*(2*((k+1)/2)) +
      (l.countP pendants.contains : Int)*(k-(k+1)/2) -
      (l.countP roots.contains : Int)*(2*((k+1)/2)-k) := by
  induction l with
  | nil => simp [weight]
  | cons e l ih =>
    have he := witness_edge k hk e (hsub e (by simp))
    have hl := ih (fun f hf => hsub f (by simp [hf]))
    simp only [weight,List.map_cons,List.sum_cons,List.length_cons,List.countP_cons,Int.natCast_add,Int.natCast_one,Int.add_mul] at hl ⊢
    cases hp : pendants.contains e <;> cases hr : roots.contains e <;>
      simp only [hp,hr, Bool.false_eq_true, ite_false, ite_true, Int.natCast_one, Int.natCast_zero, Int.zero_mul, Int.one_mul, Int.add_zero, Int.sub_zero] at he ⊢ <;> omega

theorem root_present (l : List Edge) (ht : IsTree l) : 0 < l.countP roots.contains := by
  have h := ht.2.2.2 0 (by decide)
  cases h with
  | step ha _ =>
    apply List.countP_pos_iff.mpr
    rcases ha with ha|ha
    · have hbad := ht.2.2.1 _ ha
      simp [allowed,pendants,roots] at hbad
    · refine ⟨_,ha,?_⟩
      have hh := ht.2.2.1 _ ha
      simp [allowed,pendants,roots] at hh
      rcases hh with hh|hh|hh|hh|hh|hh|hh|hh|hh|hh|hh|hh <;>
        simp_all [roots]

theorem pendant_cap (l : List Edge) (hn : l.Nodup) : l.countP pendants.contains ≤ 3 := by
  rw [List.countP_eq_length_filter]
  have hf : (l.filter pendants.contains).Nodup := List.Nodup.sublist List.filter_sublist hn
  have hs : l.filter pendants.contains ⊆ pendants := by
    intro a ha
    exact List.contains_iff_mem.mp (List.mem_filter.mp ha).2
  exact hf.length_le_of_subset hs

theorem net_lower (k : Int) (hk : 0 ≤ k) : Lower (witness k) (3*k/2) := by
  intro l ht
  have h := weight_bound k hk l ht.2.2.1
  have hp := pendant_cap l ht.1
  have hr := root_present l ht
  have hp' : (l.countP pendants.contains : Int) ≤ 3 := by exact_mod_cast hp
  have hr' : 1 ≤ (l.countP roots.contains : Int) := by exact_mod_cast hr
  have a := Int.mul_le_mul_of_nonneg_right hp' (show 0 ≤ k-(k+1)/2 by omega)
  have c := Int.mul_le_mul_of_nonneg_right hr' (show 0 ≤ 2*((k+1)/2)-k by omega)
  simp [ht.2.1, Int.one_mul] at h c
  simp [sum6,witness]
  omega

theorem witness_bounded (k : Int) (hk : 0 ≤ k) : ∀ v, 0 ≤ witness k v ∧ witness k v ≤ k := by
  intro v
  by_cases h : v < 3
  · simp [witness,h,hk]
  · by_cases h' : v < 6
    · simp [witness,h,h']; constructor <;> omega
    · simp [witness,h,h',hk]

-- Exact maximum of the minimum over *all* augmented spanning trees.
theorem net_exact (k : Int) (hk : 0 ≤ k) :
    (∀ b z, b 6 = 0 → (∀ v < 6, 0 ≤ b v ∧ b v ≤ k) → Lower b z → z ≤ 3*k/2) ∧
    (∃ b, b 6 = 0 ∧ (∀ v < 6, 0 ≤ b v ∧ b v ≤ k) ∧ Lower b (3*k/2)) := by
  constructor
  · intro b z hroot hbox hl
    exact net_upper k z b hroot (hbox 0 (by decide)).2 (hbox 1 (by decide)).2 (hbox 2 (by decide)).2 hl
  · exact ⟨witness k, by simp [witness], fun v _ => witness_bounded k hk v, net_lower k hk⟩

#print axioms net_upper
#print axioms net_lower
#print axioms net_exact
end Net8
