import Std

namespace AnnularExtension

abbrev C := Fin 3

def prev (j : C) : C := j - 1

inductive Edge where
  | cap (j : C)
  | ringA (n : Nat) (j : C)
  | ringB (n : Nat) (j : C)
  | radial (n : Nat) (j : C)
  deriving DecidableEq, Repr

inductive Vertex where
  | cap (j : C)
  | inV (n : Nat) (j : C)
  | outV (n : Nat) (j : C)
  deriving DecidableEq, Repr

structure Ports where
  a : Edge
  b : Edge
  r : Edge
  layer : Nat

-- Layer 0 is the triangular cap. Layer n+1 is a six-cycle with
-- alternating incoming and outgoing ports. Every radial edge joins
-- the preceding cap/outgoing port to an incoming port in the next layer.
def ports : Vertex → Ports
  | .cap j => ⟨.cap j, .cap (prev j), .radial 0 j, 0⟩
  | .inV n j => ⟨.ringA n j, .ringB n (prev j), .radial n j, n+1⟩
  | .outV n j => ⟨.ringA n j, .ringB n j, .radial (n+1) j, n+1⟩

def selectedEdge (S : Nat → Prop) : Edge → Prop
  | .cap _ => S 0
  | .ringA n _ => S (n+1)
  | .ringB n _ => S (n+1)
  | .radial _ _ => False

def height : Edge → Nat
  | .cap _ => 0
  | .ringA n _ => n+1
  | .ringB n _ => n+1
  | .radial n _ => n+1

def Even (a b c : Bool) : Prop := (a ^^ b ^^ c) = false

def EvenSet (m : Edge → Bool) : Prop := ∀ v : Vertex,
  let p := ports v
  Even (m p.a) (m p.b) (m p.r)

def Bounded (m : Edge → Bool) : Prop := ∃ N : Nat,
  ∀ e, m e = true → height e ≤ N

theorem list_bounded (l : List Edge) : Bounded (fun e => l.contains e) := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons hd tl ih =>
    obtain ⟨N, hN⟩ := ih
    refine ⟨max (height hd) N, ?_⟩
    intro e he
    simp only [List.contains_cons, Bool.or_eq_true] at he
    rcases he with he | he
    · have h : e = hd := by first | exact (beq_iff_eq.mp he).symm | exact beq_iff_eq.mp he
      subst e
      exact Nat.le_max_left _ _
    · exact Nat.le_trans (hN e he) (Nat.le_max_right _ _)

-- Residual family after removing one prescribed occurrence of each selected
-- ring. Selected ring edges now have residual multiplicity 1; radial edges
-- still have multiplicity 2. Only uniqueness and existence are needed here.
structure Residual (I : Type) (S : Nat → Prop) (F : I → Edge → Bool) : Prop where
  even : ∀ i, EvenSet (F i)
  finite : ∀ i, Bounded (F i)
  unique : ∀ e, selectedEdge S e → ∀ i k, F i e = true → F k e = true → i = k
  radialCovered : ∀ n j, ∃ i, F i (.radial n j) = true

theorem even_radial (a b : Bool) (h : Even a b true) :
    (a = true ∧ b = false) ∨ (a = false ∧ b = true) := by
  cases a <;> cases b <;> simp_all [Even]

theorem even_same (a b : Bool) (h : Even a b false) : a = b := by
  cases a <;> cases b <;> simp_all [Even]

theorem both_ring_excludes_radial (a b r : Bool) (ha : a = true) (hb : b = true)
    (h : Even a b r) : r = false := by
  cases r <;> simp_all [Even]

-- On a selected outgoing port, a residual member entering along a ring
-- edge is forced to use the radial edge. Otherwise it would consume both
-- unique residual ring edges, blocking every member covering the radial.
theorem outgoing_forced {I : Type} {S : Nat → Prop} {F : I → Edge → Bool}
    (R : Residual I S F) (i : I) (n : Nat) (j : C) (hs : S (n+1))
    (he : F i (.ringA n j) = true ∨ F i (.ringB n j) = true) :
    F i (.radial (n+1) j) = true := by
  have h := R.even i (.outV n j)
  change Even (F i (.ringA n j)) (F i (.ringB n j)) (F i (.radial (n+1) j)) at h
  cases hr : F i (.radial (n+1) j) with
  | true => rfl
  | false =>
    rw [hr] at h
    have eq := even_same _ _ h
    have ha : F i (.ringA n j) = true := by rcases he with he | he; exact he; exact eq.trans he
    have hb : F i (.ringB n j) = true := eq.symm.trans ha
    obtain ⟨k, hk⟩ := R.radialCovered (n+1) j
    have hk' := R.even k (.outV n j)
    change Even (F k (.ringA n j)) (F k (.ringB n j)) (F k (.radial (n+1) j)) at hk'
    rw [hk] at hk'
    rcases even_radial _ _ hk' with ⟨hka, _⟩ | ⟨_, hkb⟩
    · have e := R.unique (.ringA n j) hs i k ha hka
      subst k
      rw [hr] at hk
      contradiction
    · have e := R.unique (.ringB n j) hs i k hb hkb
      subst k
      rw [hr] at hk
      contradiction

-- A selected six-cycle has incoming and outgoing ports alternating. A
-- residual member entering it must continue to the next layer.
theorem advance {I : Type} {S : Nat → Prop} {F : I → Edge → Bool}
    (R : Residual I S F) (i : I) (n : Nat) (j : C) (hs : S (n+1))
    (hr : F i (.radial n j) = true) :
    ∃ k : C, F i (.radial (n+1) k) = true := by
  have h := R.even i (.inV n j)
  change Even (F i (.ringA n j)) (F i (.ringB n (prev j))) (F i (.radial n j)) at h
  rw [hr] at h
  rcases even_radial _ _ h with ⟨ha, _⟩ | ⟨_, hb⟩
  · exact ⟨j, outgoing_forced R i n j hs (Or.inl ha)⟩
  · exact ⟨prev j, outgoing_forced R i n (prev j) hs (Or.inr hb)⟩

-- No residual family exists if all rings from some point onward have been
-- prescribed. This proves the nonextension direction for arbitrary finite
-- even subgraphs, not only connected circuits or an observed truncation.
theorem selected_tail_impossible {I : Type} {S : Nat → Prop} {F : I → Edge → Bool}
    (R : Residual I S F) (N : Nat) (ht : ∀ n, N ≤ n → S (n+1)) : False := by
  obtain ⟨i, hi⟩ := R.radialCovered N 0
  have reach : ∀ t : Nat, ∃ j : C, F i (.radial (N+t) j) = true := by
    intro t
    induction t with
    | zero => exact ⟨0, hi⟩
    | succ t ih =>
      obtain ⟨j, hj⟩ := ih
      exact advance R i (N+t) j (ht (N+t) (by omega)) hj
  obtain ⟨B, hB⟩ := R.finite i
  obtain ⟨j, hj⟩ := reach (B+1)
  have bad := hB (.radial (N+(B+1)) j) hj
  simp [height] at bad
  omega

-- Hence any CDC extending a prescribed ring subfamily must omit rings
-- arbitrarily far out. This form is the literal cofinal necessity.
theorem omitted_rings_cofinal {I : Type} {S : Nat → Prop} {F : I → Edge → Bool}
    (R : Residual I S F) : ∀ N : Nat, ∃ n : Nat, N ≤ n ∧ ¬ S (n+1) := by
  classical
  intro N
  apply Classical.byContradiction
  intro h
  apply selected_tail_impossible R N
  intro n hn
  exact Classical.byContradiction (fun hs => h ⟨n, hn, hs⟩)

#print axioms outgoing_forced
#print axioms selected_tail_impossible
#print axioms omitted_rings_cofinal

end AnnularExtension
