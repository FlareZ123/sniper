import Std

namespace MultisetGap9

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Literal undirected simple graph on Fin n; edges are listed once.
def Adj {n : Nat} (E : List (Fin n × Fin n)) (u v : Fin n) : Bool :=
  E.contains (u,v) || E.contains (v,u)

inductive Walk {n : Nat} (E : List (Fin n × Fin n)) (s : Fin n) : Fin n → Nat → Prop where
  | nil : Walk E s s 0
  | step {u v k} : Walk E s u k → Adj E u v = true → Walk E s v (k+1)

-- A shortest-distance table is certified by a one-edge Lipschitz bound and
-- a decreasing predecessor for each non-source vertex.
def DistanceCert {n : Nat} (E : List (Fin n × Fin n)) (D : Fin n → Fin n → Nat) : Prop :=
  (∀ s v, D s v = 0 ↔ s = v) ∧
  (∀ s u v, Adj E u v = true → D s v ≤ D s u + 1) ∧
  (∀ s v, s ≠ v → ∃ u, Adj E u v = true ∧ D s v = D s u + 1)

instance {n : Nat} (E : List (Fin n × Fin n)) (D : Fin n → Fin n → Nat) :
    Decidable (DistanceCert E D) := by unfold DistanceCert; infer_instance

theorem walk_lower {n : Nat} {E : List (Fin n × Fin n)} {D : Fin n → Fin n → Nat}
    (h : DistanceCert E D) {s v : Fin n} {k : Nat} (w : Walk E s v k) : D s v ≤ k := by
  induction w with
  | nil => exact Nat.le_of_eq ((h.1 s s).2 rfl)
  | @step u v k w huv ih => exact Nat.le_trans (h.2.1 s u v huv) (Nat.add_le_add_right ih 1)

theorem walk_attained {n : Nat} {E : List (Fin n × Fin n)} {D : Fin n → Fin n → Nat}
    (h : DistanceCert E D) (s v : Fin n) : Walk E s v (D s v) := by
  suffices hh : ∀ (k : Nat) (v : Fin n), D s v = k → Walk E s v k from hh _ _ rfl
  intro k
  induction k with
  | zero =>
    intro v hv
    have he := (h.1 s v).1 hv
    subst v
    exact Walk.nil
  | succ k ih =>
    intro v hv
    have hne : s ≠ v := by
      intro he
      have hz := (h.1 s v).2 he
      omega
    obtain ⟨u,huv,hd⟩ := h.2.2 s v hne
    have hu : D s u = k := by omega
    exact Walk.step (ih u hu) huv

-- Root layers and the *unordered* landmark multisets, via List.Perm.
def RootResolves {n : Nat} {O : Type} (objects : List O) (dist : O → Fin n → Nat)
    (r : Fin n) (S : List (Fin n)) : Prop :=
  ∀ x ∈ objects, ∀ y ∈ objects,
    dist x r = dist y r → (S.map (dist x)).Perm (S.map (dist y)) → x = y

instance {n : Nat} {O : Type} [DecidableEq O] (objects : List O)
    (dist : O → Fin n → Nat) (r : Fin n) (S : List (Fin n)) :
    Decidable (RootResolves objects dist r S) := by unfold RootResolves; infer_instance

def available {n : Nat} (r : Fin n) : List (Fin n) :=
  (List.finRange n).filter fun v => v != r

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (List.cons x)

theorem subsets_complete {α : Type} {S A : List α} (h : S.Sublist A) : S ∈ subsets A := by
  induction h with
  | slnil => simp [subsets]
  | cons a h ih => exact List.mem_append.mpr (Or.inl ih)
  | cons_cons a h ih => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_, ih, rfl⟩))

theorem perm_resolves {n : Nat} {O : Type} {objects : List O} {dist : O → Fin n → Nat}
    {r : Fin n} {S T : List (Fin n)} (h : S.Perm T) :
    RootResolves objects dist r S ↔ RootResolves objects dist r T := by
  constructor <;> intro H x hx y hy hr hp
  · exact H x hx y hy hr ((h.map _).trans (hp.trans (h.map _).symm))
  · exact H x hx y hy hr ((h.map _).symm.trans (hp.trans (h.map _)))

-- Every actual finite landmark set appears in the exhaustive list, up to
-- permutation. No ordering of landmarks is imposed on the theorem.
theorem canonical_subset {n : Nat} (r : Fin n) (S : List (Fin n))
    (hn : S.Nodup) (hr : r ∉ S) : ∃ T ∈ subsets (available r), T.Perm S := by
  let T := (available r).filter (fun v => decide (v ∈ S))
  have hs : T.Sublist (available r) := List.filter_sublist
  have ha : (available r).Nodup := List.Sublist.nodup List.filter_sublist (List.nodup_finRange n)
  refine ⟨T,subsets_complete hs, (List.perm_ext_iff_of_nodup (hs.nodup ha) hn).2 ?_⟩
  intro v
  simp [T, available, List.mem_finRange]
  intro hv
  intro he
  exact hr (he ▸ hv)

-- Finite minimum certificate (literal mathematical existential and universal).
def ExactMinimum {n : Nat} {O : Type} (objects : List O) (dist : O → Fin n → Nat)
    (r : Fin n) (k : Nat) : Prop :=
  (∃ S : List (Fin n), S.Nodup ∧ r ∉ S ∧ S.length = k ∧ RootResolves objects dist r S) ∧
  (∀ S : List (Fin n), S.Nodup → r ∉ S → RootResolves objects dist r S → k ≤ S.length)

theorem certify {n : Nat} {O : Type} [DecidableEq O] (objects : List O)
    (dist : O → Fin n → Nat) (r : Fin n) (k : Nat) (W : List (Fin n))
    (hn : W.Nodup) (hr : r ∉ W) (hlen : W.length = k)
    (hw : RootResolves objects dist r W)
    (hl : ∀ S ∈ subsets (available r), S.length < k → ¬RootResolves objects dist r S) :
    ExactMinimum objects dist r k := by
  refine ⟨⟨W,hn,hr,hlen,hw⟩, ?_⟩
  intro S hs hs' hres
  by_cases hgood : k ≤ S.length
  · exact hgood
  · obtain ⟨T,ht,hperm⟩ := canonical_subset r S hs hs'
    have hlt : T.length < k := by have := hperm.length_eq; omega
    exact False.elim (hl T ht hlt ((perm_resolves hperm).2 hres))

-- The distance table indexes source landmark first.
def VDist {n : Nat} (D : Fin n → Fin n → Nat) (v s : Fin n) := D s v

def EDist {n : Nat} (D : Fin n → Fin n → Nat) (e : Fin n × Fin n) (s : Fin n) :=
  min (D s e.1) (D s e.2)

namespace A6plus

def E : List (Fin 10 × Fin 10) := [(0,1), (0,2), (0,3), (0,5), (1,6), (2,4), (2,6), (3,8), (4,5), (4,8), (5,7), (6,8), (8,9)]
def D (u v : Fin 10) : Nat :=
  (#[#[0,1,1,1,2,1,2,2,2,3],
   #[1,0,2,2,3,2,1,3,2,3],
   #[1,2,0,2,1,2,1,3,2,3],
   #[1,2,2,0,2,2,2,3,1,2],
   #[2,3,1,2,0,1,2,2,1,2],
   #[1,2,2,2,1,0,3,1,2,3],
   #[2,1,1,2,2,3,0,4,1,2],
   #[2,3,3,3,2,1,4,0,3,4],
   #[2,2,2,1,1,2,1,3,0,1],
   #[3,3,3,2,2,3,2,4,1,0]][u.val]!)[v.val]!
def root : Fin 10 := 3

theorem distances : DistanceCert E D := by decide

theorem vertexMinimum : ExactMinimum (List.finRange 10) (VDist D) root 3 := by
  apply certify _ _ _ _ [0,1,6] <;> decide

theorem edgeMinimum : ExactMinimum E (EDist D) root 2 := by
  apply certify _ _ _ _ [1,7] <;> decide

end A6plus

namespace A6minus

def E : List (Fin 5 × Fin 5) := [(0,1), (0,2), (0,4), (1,2), (2,3)]
def D (u v : Fin 5) : Nat :=
  (#[#[0,1,1,2,1],
   #[1,0,1,2,2],
   #[1,1,0,1,2],
   #[2,2,1,0,3],
   #[1,2,2,3,0]][u.val]!)[v.val]!
def root : Fin 5 := 0

theorem distances : DistanceCert E D := by decide

theorem vertexMinimum : ExactMinimum (List.finRange 5) (VDist D) root 1 := by
  apply certify _ _ _ _ [1] <;> decide

theorem edgeMinimum : ExactMinimum E (EDist D) root 2 := by
  apply certify _ _ _ _ [3,4] <;> decide

end A6minus

namespace CactusPlus

def E : List (Fin 8 × Fin 8) := [(0,1), (0,5), (1,2), (1,4), (2,3), (3,6), (3,7), (5,6)]
def D (u v : Fin 8) : Nat :=
  (#[#[0,1,2,3,2,1,2,4],
   #[1,0,1,2,1,2,3,3],
   #[2,1,0,1,2,3,2,2],
   #[3,2,1,0,3,2,1,1],
   #[2,1,2,3,0,3,4,4],
   #[1,2,3,2,3,0,1,3],
   #[2,3,2,1,4,1,0,2],
   #[4,3,2,1,4,3,2,0]][u.val]!)[v.val]!
def root : Fin 8 := 2

theorem distances : DistanceCert E D := by decide

theorem vertexMinimum : ExactMinimum (List.finRange 8) (VDist D) root 2 := by
  apply certify _ _ _ _ [0,1] <;> decide

theorem edgeMinimum : ExactMinimum E (EDist D) root 1 := by
  apply certify _ _ _ _ [0] <;> decide

end CactusPlus

namespace CactusMinus

def E : List (Fin 12 × Fin 12) := [(0,1), (0,2), (0,3), (1,9), (2,4), (3,5), (3,10), (4,6), (6,7), (6,9), (7,8), (7,11)]
def D (u v : Fin 12) : Nat :=
  (#[#[0,1,1,1,2,2,3,4,5,2,2,5],
   #[1,0,2,2,3,3,2,3,4,1,3,4],
   #[1,2,0,2,1,3,2,3,4,3,3,4],
   #[1,2,2,0,3,1,4,5,6,3,1,6],
   #[2,3,1,3,0,4,1,2,3,2,4,3],
   #[2,3,3,1,4,0,5,6,7,4,2,7],
   #[3,2,2,4,1,5,0,1,2,1,5,2],
   #[4,3,3,5,2,6,1,0,1,2,6,1],
   #[5,4,4,6,3,7,2,1,0,3,7,2],
   #[2,1,3,3,2,4,1,2,3,0,4,3],
   #[2,3,3,1,4,2,5,6,7,4,0,7],
   #[5,4,4,6,3,7,2,1,2,3,7,0]][u.val]!)[v.val]!
def root : Fin 12 := 1

theorem distances : DistanceCert E D := by decide

theorem vertexMinimum : ExactMinimum (List.finRange 12) (VDist D) root 2 := by
  apply certify _ _ _ _ [5,8] <;> decide

theorem edgeMinimum : ExactMinimum E (EDist D) root 3 := by
  apply certify _ _ _ _ [0,5,8] <;> decide

end CactusMinus

#print axioms A6plus.distances
#print axioms A6plus.vertexMinimum
#print axioms A6plus.edgeMinimum
#print axioms A6minus.distances
#print axioms A6minus.vertexMinimum
#print axioms A6minus.edgeMinimum
#print axioms CactusPlus.distances
#print axioms CactusPlus.vertexMinimum
#print axioms CactusPlus.edgeMinimum
#print axioms CactusMinus.distances
#print axioms CactusMinus.vertexMinimum
#print axioms CactusMinus.edgeMinimum
#print axioms walk_lower
#print axioms walk_attained
#print axioms canonical_subset
#print axioms certify

end MultisetGap9
