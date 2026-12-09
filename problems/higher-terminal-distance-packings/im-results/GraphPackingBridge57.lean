import Std

/-! Independent graph-to-discrete-geodesic and finite-packing bridge.
    No assumptions on a distance function are made: it is constructed from
    the least length of actual graph walks. -/
namespace GraphPacking57

universe u
variable {V : Type u}

inductive Walk (adj : V → V → Prop) : V → V → Nat → Prop where
  | nil (v : V) : Walk adj v v 0
  | cons {a b c : V} {n : Nat} : adj a b → Walk adj b c n → Walk adj a c (n+1)

namespace Walk
variable {adj : V → V → Prop}

theorem append {a b c : V} {m n : Nat} (p : Walk adj a b m)
    (q : Walk adj b c n) : Walk adj a c (m+n) := by
  induction p with
  | nil v => simpa using q
  | @cons a b c m hab p ih =>
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using Walk.cons hab (ih q)

theorem reverse {a b : V} {n : Nat} (sym : ∀ a b, adj a b → adj b a)
    (p : Walk adj a b n) : Walk adj b a n := by
  induction p with
  | nil v => exact .nil v
  | @cons a b c m hab p ih => exact ih.append (.cons (sym a b hab) (.nil a))

theorem split {a b : V} {n k : Nat} (p : Walk adj a b n) (hk : k ≤ n) :
    ∃ z, Walk adj a z k ∧ Walk adj z b (n-k) := by
  induction p generalizing k with
  | nil v => have : k=0 := by omega
             subst k
             exact ⟨v,.nil v,.nil v⟩
  | @cons a b c n hab p ih =>
    cases k with
    | zero => exact ⟨a,.nil a,.cons hab p⟩
    | succ k =>
      obtain ⟨z,p₁,p₂⟩ := ih (k:=k) (by omega)
      exact ⟨z,.cons hab p₁,by simpa using p₂⟩
end Walk

structure Graph (V : Type u) where
  adj : V → V → Prop
  sym : ∀ a b, adj a b → adj b a
  connected : ∀ a b, ∃ n, Walk adj a b n

private theorem exists_least (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ m, P m ∧ ∀ k, P k → m ≤ k := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ k, k < n ∧ P k
    · obtain ⟨k,hk,hP⟩ := h
      exact ih k hk hP
    · exact ⟨n,hn,fun k hP => by
        by_cases hlt : k < n
        · exact False.elim (h ⟨k,hlt,hP⟩)
        · omega⟩

namespace Graph
variable (G : Graph V)

private theorem shortest_exists (a b : V) :
    ∃ n, Walk G.adj a b n ∧ ∀ m, Walk G.adj a b m → n ≤ m := by
  obtain ⟨n,hn⟩ := G.connected a b
  exact exists_least _ n hn

noncomputable def dist (a b : V) : Nat := Classical.choose (G.shortest_exists a b)

theorem dist_walk (a b : V) : Walk G.adj a b (G.dist a b) :=
  (Classical.choose_spec (G.shortest_exists a b)).1

theorem dist_le_walk {a b : V} {n : Nat} (p : Walk G.adj a b n) : G.dist a b ≤ n :=
  (Classical.choose_spec (G.shortest_exists a b)).2 n p

theorem dist_self (a : V) : G.dist a a = 0 := by
  have := G.dist_le_walk (.nil a)
  omega

theorem dist_sym (a b : V) : G.dist a b = G.dist b a := by
  exact Nat.le_antisymm (G.dist_le_walk ((G.dist_walk b a).reverse G.sym))
    (G.dist_le_walk ((G.dist_walk a b).reverse G.sym))

theorem dist_tri (a b c : V) : G.dist a c ≤ G.dist a b + G.dist b c :=
  G.dist_le_walk ((G.dist_walk a b).append (G.dist_walk b c))

theorem geodesic_point (a b : V) (n : Nat) (hn : n ≤ G.dist a b) :
    ∃ z, G.dist a z = n ∧ G.dist z b = G.dist a b - n := by
  obtain ⟨z,p,q⟩ := (G.dist_walk a b).split hn
  have hp := G.dist_le_walk p
  have hq := G.dist_le_walk q
  have ht := G.dist_tri a z b
  exact ⟨z,by omega,by omega⟩

def Separated (L : Nat) (xs : List V) : Prop := xs.Pairwise (fun a b => L ≤ G.dist a b)

theorem separated_nodup (L : Nat) (hL : 0 < L) (xs : List V) (h : G.Separated L xs) :
    xs.Nodup := by
  apply List.nodup_iff_pairwise_ne.mpr
  exact h.imp (fun {a b} hab he => by subst b; rw [G.dist_self] at hab; omega)

theorem separated_length (L : Nat) (hL : 0 < L) (univ : List V)
    (hu : ∀ a : V, a ∈ univ) (xs : List V) (h : G.Separated L xs) :
    xs.length ≤ univ.length :=
  (G.separated_nodup L hL xs h).length_le_of_subset (fun a _ => hu a)

private theorem bounded_max (P : Nat → Prop) (B : Nat)
    (hex : ∃ n, P n) (hb : ∀ n, P n → n ≤ B) :
    ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  obtain ⟨j,hj⟩ := hex
  obtain ⟨d,hd,hmin⟩ := exists_least (fun d => ∃ n, P n ∧ d = B-n) (B-j) ⟨j,hj,rfl⟩
  obtain ⟨n,hn,heq⟩ := hd
  exact ⟨n,hn,fun m hm => by
    have h := hmin (B-m) ⟨m,hm,rfl⟩
    have h₁ := hb n hn
    have h₂ := hb m hm
    omega⟩

/-- The actual maximum cardinality of a distance-L packing, not just an
    assumed abstract bound. Finite vertices are specified by an exhaustive list. -/
theorem packing_max_exists (L : Nat) (hL : 0 < L) (univ : List V)
    (hu : ∀ a : V, a ∈ univ) :
    ∃ rho, (∃ xs : List V, G.Separated L xs ∧ xs.length = rho) ∧
      ∀ xs : List V, G.Separated L xs → xs.length ≤ rho := by
  obtain ⟨n,hn,hmax⟩ := bounded_max
    (fun n => ∃ xs : List V, G.Separated L xs ∧ xs.length = n)
    univ.length ⟨0,[],.nil,rfl⟩ (fun n ⟨xs,hs,hlen⟩ => hlen ▸ G.separated_length L hL univ hu xs hs)
  exact ⟨n,hn,fun xs hs => hmax xs.length ⟨xs,hs,rfl⟩⟩

end Graph
end GraphPacking57

#print axioms GraphPacking57.Graph.geodesic_point
#print axioms GraphPacking57.Graph.packing_max_exists
