import Lean

namespace C5Minimum99

abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def cycle (i j : Fin 5) : Bool :=
  ((i.val + 1) % 5 == j.val) || ((j.val + 1) % 5 == i.val)

def Contains {n : Nat} (A : Graph n) : Prop :=
  ∃ f : Fin 5 → Fin n, Function.Injective f ∧
    ∀ i j, A (f i) (f j) = cycle i j

def toggle {n : Nat} (A : Graph n) (u v : Fin n) : Graph n :=
  fun x y => if (x = u ∧ y = v) ∨ (x = v ∧ y = u)
    then !(A x y) else A x y

def comp {n : Nat} (A : Graph n) : Graph n :=
  fun x y => if x = y then false else !(A x y)

def Sym {n : Nat} (A : Graph n) : Prop := ∀ x y, A x y = A y x

def Loopless {n : Nat} (A : Graph n) : Prop := ∀ x, A x x = false

def Saturated {n : Nat} (A : Graph n) : Prop :=
  ¬ Contains A ∧ ∀ u v, u ≠ v → Contains (toggle A u v)

-- These are exact finite properties of the labeled 5-cycle, not assumptions
-- about its witnesses in the host.
theorem cycle_private_common : ∀ i j : Fin 5, i ≠ j → cycle i j = false →
    ∃ k l : Fin 5, k ≠ i ∧ k ≠ j ∧ l ≠ i ∧ l ≠ j ∧
      cycle i k = true ∧ cycle j k = true ∧
      cycle i l = true ∧ cycle j l = false := by decide

theorem cycle_other_neighbor : ∀ i j : Fin 5, i ≠ j →
    ∃ k : Fin 5, k ≠ i ∧ k ≠ j ∧ cycle i k = true := by decide

def twice (i : Fin 5) : Fin 5 := ⟨(2 * i.val) % 5, by omega⟩

theorem twice_injective : Function.Injective twice := by
  intro i j h
  exact (by decide : ∀ i j : Fin 5, twice i = twice j → i = j) i j h

theorem cycle_twice : ∀ i j : Fin 5,
    (if i = j then false else !(cycle (twice i) (twice j))) = cycle i j := by decide

theorem contains_comp {n : Nat} {A : Graph n} (h : Contains A) : Contains (comp A) := by
  obtain ⟨f, hf, he⟩ := h
  refine ⟨fun i => f (twice i), fun _ _ h => twice_injective (hf h), ?_⟩
  intro i j
  have eqiff : f (twice i) = f (twice j) ↔ i = j :=
    ⟨fun h => twice_injective (hf h), fun h => congrArg (fun x => f (twice x)) h⟩
  simp only [comp, eqiff, he]
  exact cycle_twice i j

theorem comp_comp {n : Nat} {A : Graph n} (loop : Loopless A) : comp (comp A) = A := by
  funext x y
  by_cases h : x = y
  · subst y
    exact (by simp [comp] : comp (comp A) x x = false).trans (loop x).symm
  · simp [comp, h]

theorem toggle_comp {n : Nat} (A : Graph n) (u v : Fin n) (huv : u ≠ v) :
    toggle (comp A) u v = comp (toggle A u v) := by
  funext x y
  by_cases hxy : x = y
  · subst y
    have no : ¬ ((x = u ∧ x = v) ∨ (x = v ∧ x = u)) := by
      intro h
      rcases h with ⟨a,b⟩ | ⟨a,b⟩
      · exact huv (a.symm.trans b)
      · exact huv (b.symm.trans a)
    simp [toggle, comp, no]
  · simp [toggle, comp, hxy]
    split <;> simp

theorem saturated_comp {n : Nat} {A : Graph n} (loop : Loopless A)
    (h : Saturated A) : Saturated (comp A) := by
  constructor
  · intro c
    have hc := contains_comp c
    rw [comp_comp loop] at hc
    exact h.1 hc
  · intro u v huv
    rw [toggle_comp A u v huv]
    exact contains_comp (h.2 u v huv)

theorem comp_sym {n : Nat} {A : Graph n} (sym : Sym A) : Sym (comp A) := by
  intro x y
  by_cases h : x = y
  · subst y; rfl
  · simp [comp, h, Ne.symm h, sym x y]

theorem comp_loopless {n : Nat} (A : Graph n) : Loopless (comp A) := by
  intro x; simp [comp]

theorem toggle_eq_of_left {n : Nat} (A : Graph n) {u v x y : Fin n}
    (hxu : x ≠ u) (hxv : x ≠ v) : toggle A u v x y = A x y := by
  simp [toggle, hxu, hxv]

theorem toggle_eq_of_right {n : Nat} (A : Graph n) {u v x y : Fin n}
    (hyu : y ≠ u) (hyv : y ≠ v) : toggle A u v x y = A x y := by
  simp [toggle, hyu, hyv]

theorem witness_endpoints {n : Nat} {A : Graph n} {u v : Fin n}
    (free : ¬ Contains A) {f : Fin 5 → Fin n}
    (inj : Function.Injective f) (w : ∀ i j, toggle A u v (f i) (f j) = cycle i j) :
    (∃ i, f i = u) ∧ (∃ j, f j = v) := by
  classical
  constructor
  · by_cases h : ∃ i, f i = u
    · exact h
    · exfalso
      apply free
      refine ⟨f, inj, ?_⟩
      intro i j
      have hi : f i ≠ u := fun he => h ⟨i,he⟩
      have hj : f j ≠ u := fun he => h ⟨j,he⟩
      simpa [toggle, hi, hj] using w i j
  · by_cases h : ∃ j, f j = v
    · exact h
    · exfalso
      apply free
      refine ⟨f, inj, ?_⟩
      intro i j
      have hi : f i ≠ v := fun he => h ⟨i,he⟩
      have hj : f j ≠ v := fun he => h ⟨j,he⟩
      simpa [toggle, hi, hj] using w i j

-- A deletion witness supplies both a common and a private neighbor.
theorem local_profile {n : Nat} {A : Graph n} (sat : Saturated A)
    {u v : Fin n} (huv : u ≠ v) (edge : A u v = true) :
    ∃ w x : Fin n, w ≠ u ∧ w ≠ v ∧ x ≠ u ∧ x ≠ v ∧
      A u w = true ∧ A v w = true ∧ A u x = true ∧ A v x = false := by
  obtain ⟨f, inj, he⟩ := sat.2 u v huv
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := witness_endpoints sat.1 inj he
  have hij : i ≠ j := by intro h; exact huv (hi.symm.trans ((congrArg f h).trans hj))
  have noedge : cycle i j = false := by
    have h := he i j
    rw [hi, hj] at h
    simpa [toggle, edge] using h.symm
  obtain ⟨k,l,hki,hkj,hli,hlj,ik,jk,il,jl⟩ := cycle_private_common i j hij noedge
  have hku : f k ≠ u := fun h => hki (inj (h.trans hi.symm))
  have hkv : f k ≠ v := fun h => hkj (inj (h.trans hj.symm))
  have hlu : f l ≠ u := fun h => hli (inj (h.trans hi.symm))
  have hlv : f l ≠ v := fun h => hlj (inj (h.trans hj.symm))
  refine ⟨f k,f l,hku,hkv,hlu,hlv,?_,?_,?_,?_⟩
  · have h := he i k; rw [hi,toggle_eq_of_right A hku hkv,ik] at h; exact h
  · have h := he j k; rw [hj,toggle_eq_of_right A hku hkv,jk] at h; exact h
  · have h := he i l; rw [hi,toggle_eq_of_right A hlu hlv,il] at h; exact h
  · have h := he j l; rw [hj,toggle_eq_of_right A hlu hlv,jl] at h; exact h

theorem has_neighbor {n : Nat} {A : Graph n} (sat : Saturated A)
    {u v : Fin n} (huv : u ≠ v) : ∃ w, w ≠ u ∧ A u w = true := by
  obtain ⟨f, inj, he⟩ := sat.2 u v huv
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := witness_endpoints sat.1 inj he
  have hij : i ≠ j := by intro h; exact huv (hi.symm.trans ((congrArg f h).trans hj))
  obtain ⟨k,hki,hkj,ik⟩ := cycle_other_neighbor i j hij
  have hku : f k ≠ u := fun h => hki (inj (h.trans hi.symm))
  have hkv : f k ≠ v := fun h => hkj (inj (h.trans hj.symm))
  refine ⟨f k,hku,?_⟩
  have h := he i k
  rw [hi,toggle_eq_of_right A hku hkv,ik] at h
  exact h

-- Construct four distinct neighbors. Starting with a, pick a neighbor b
-- and a nonneighbor c inside N(u). A neighbor d of c either differs from b
-- (done), or equals b; then a nonneighbor of b is a fourth point.
theorem four_neighbors {n : Nat} {A : Graph n} (sym : Sym A)
    (sat : Saturated A) {u v : Fin n} (huv : u ≠ v) :
    ∃ L : List (Fin n), L.length = 4 ∧ L.Nodup ∧ ∀ x ∈ L, A u x = true := by
  obtain ⟨a,hau,ha⟩ := has_neighbor sat huv
  obtain ⟨b,c,hbu,hba,hcu,hca,hb,hab,hc,hac⟩ := local_profile sat (Ne.symm hau) ha
  have hbc : b ≠ c := by intro h; rw [h] at hab; rw [hab] at hac; contradiction
  obtain ⟨d,e,hdu,hdc,heu,hec,hd,hcd,he,hce⟩ := local_profile sat (Ne.symm hcu) hc
  have hda : d ≠ a := by intro h; rw [h, sym c a, hac] at hcd; contradiction
  by_cases hdb : d = b
  · obtain ⟨w,z,hwu,hwb,hzu,hzb,hw,hbw,hz,hbz⟩ := local_profile sat (Ne.symm hbu) hb
    have hza : z ≠ a := by intro h; rw [h,sym b a,hab] at hbz; contradiction
    have hzc : z ≠ c := by
      intro h
      rw [h,sym b c,← hdb,hcd] at hbz
      contradiction
    refine ⟨[a,b,c,z], rfl, ?_, ?_⟩
    · simp [List.nodup_cons, Ne.symm hba, Ne.symm hca, Ne.symm hza, hbc, Ne.symm hzb, Ne.symm hzc]
    · intro x hx
      simp at hx
      rcases hx with rfl | rfl | rfl | rfl <;> assumption
  · refine ⟨[a,b,c,d], rfl, ?_, ?_⟩
    · simp [List.nodup_cons, Ne.symm hba, Ne.symm hca, Ne.symm hda, hbc, Ne.symm hdb, Ne.symm hdc]
    · intro x hx
      simp at hx
      rcases hx with rfl | rfl | rfl | rfl <;> assumption

/-- Literal graph theorem: a loopless symmetric saturated host of at least
    two vertices has order at least nine. No exhaustive graph search. -/
theorem min_order {n : Nat} {A : Graph n} (h2 : 2 ≤ n)
    (sym : Sym A) (loop : Loopless A) (sat : Saturated A) : 9 ≤ n := by
  let u : Fin n := ⟨0, by omega⟩
  let v : Fin n := ⟨1, by omega⟩
  have huv : u ≠ v := by intro h; have h' := congrArg Fin.val h; simp [u,v] at h'
  obtain ⟨L,hlen,hnd,hL⟩ := four_neighbors sym sat huv
  obtain ⟨M,hmen,hmnd,hM⟩ := four_neighbors (comp_sym sym) (saturated_comp loop sat) huv
  have hdis : ∀ x ∈ L, ∀ y ∈ M, x ≠ y := by
    intro x hx y hy hxy
    subst y
    have hl := hL x hx
    have hm := hM x hy
    by_cases h : u = x <;> simp [comp, h, hl] at hm
  have hn : (L ++ M).Nodup := List.nodup_append.mpr ⟨hnd,hmnd,hdis⟩
  have hnot : u ∉ L ++ M := by
    intro h
    rcases List.mem_append.mp h with h | h
    · have h' := hL u h; rw [loop] at h'; contradiction
    · have h' := hM u h; simp [comp] at h'
  have hn9 : (u :: (L ++ M)).Nodup := List.nodup_cons.mpr ⟨hnot,hn⟩
  have hsize := hn9.length_le_of_subset (l₂ := List.finRange n) (fun {x} _ => List.mem_finRange x)
  simpa [hlen,hmen] using hsize

-- Exact scalar identity in the extremal n=9 case. The graph-theoretic
-- degree-sum counting and the triangle-incidence reconstruction are prose.
theorem matching_counts (a b cross : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hcrossA : 12 = 2*a + cross)
    (hcrossB : 16 = 2*(6-b) + cross) : a = 2 ∧ b = 2 := by omega

def rook (u v : Fin 9) : Bool :=
  (u != v) && ((u.val / 3 == v.val / 3) || (u.val % 3 == v.val % 3))

def rowType (u v : Fin 9) : Bool := u.val / 3 == v.val / 3

theorem rook_turn : ∀ a b c : Fin 9, a ≠ c →
    rook a b = true → rook b c = true → rook a c = false →
    rowType a b ≠ rowType b c := by decide

theorem odd_turns : ∀ a b c d e : Bool,
    a ≠ b → b ≠ c → c ≠ d → d ≠ e → e ≠ a → False := by
  intro a b c d e
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem rook_free : ¬ Contains rook := by
  intro h
  obtain ⟨f,inj,he⟩ := h
  have t (i j k : Fin 5) (hik : i ≠ k)
      (hij : cycle i j = true) (hjk : cycle j k = true)
      (hik' : cycle i k = false) : rowType (f i) (f j) ≠ rowType (f j) (f k) :=
    rook_turn (f i) (f j) (f k) (fun h => hik (inj h))
      ((he i j).trans hij) ((he j k).trans hjk) ((he i k).trans hik')
  exact odd_turns _ _ _ _ _
    (t 0 1 2 (by decide) (by decide) (by decide) (by decide))
    (t 1 2 3 (by decide) (by decide) (by decide) (by decide))
    (t 2 3 4 (by decide) (by decide) (by decide) (by decide))
    (t 3 4 0 (by decide) (by decide) (by decide) (by decide))
    (t 4 0 1 (by decide) (by decide) (by decide) (by decide))

def cell (r c : Nat) : Fin 9 := ⟨(3*r+c)%9, by omega⟩

-- Concrete cycle ordering after toggling each pair. The two edge cases
-- are transposes, and the nonedge case is the length-four grid path.
def rookWitness (u v : Fin 9) (i : Fin 5) : Fin 9 :=
  let r := u.val / 3
  let c := u.val % 3
  let s := v.val / 3
  let d := v.val % 3
  if r = s then
    match i.val with
    | 0 => u
    | 1 => cell ((r+1)%3) c
    | 2 => cell ((r+1)%3) d
    | 3 => v
    | _ => cell r (3-c-d)
  else if c = d then
    match i.val with
    | 0 => u
    | 1 => cell r ((c+1)%3)
    | 2 => cell s ((c+1)%3)
    | 3 => v
    | _ => cell (3-r-s) c
  else
    match i.val with
    | 0 => u
    | 1 => cell r (3-c-d)
    | 2 => cell (3-r-s) (3-c-d)
    | 3 => cell (3-r-s) d
    | _ => v

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rook_witness_literal : ∀ u v : Fin 9, u ≠ v →
    (∀ i j : Fin 5, rookWitness u v i = rookWitness u v j → i = j) ∧
    (∀ i j : Fin 5, toggle rook u v (rookWitness u v i) (rookWitness u v j) = cycle i j) := by decide

theorem rook_sym : Sym rook := by
  intro u v
  exact (by decide : ∀ u v : Fin 9, rook u v = rook v u) u v

theorem rook_loopless : Loopless rook := by
  intro u
  exact (by decide : ∀ u : Fin 9, rook u u = false) u

theorem rook_saturated : Saturated rook := by
  refine ⟨rook_free, ?_⟩
  intro u v huv
  obtain ⟨hi,he⟩ := rook_witness_literal u v huv
  exact ⟨rookWitness u v, fun _ _ h => hi _ _ h, he⟩

/-- The lower bound and a literal saturated witness in one theorem. -/
theorem exact_minimum : (∀ (n : Nat) (A : Graph n),
    2 ≤ n → Sym A → Loopless A → Saturated A → 9 ≤ n) ∧
    (∃ A : Graph 9, Sym A ∧ Loopless A ∧ Saturated A) :=
  ⟨fun _ _ h2 sym loop sat => min_order h2 sym loop sat,
    ⟨rook,rook_sym,rook_loopless,rook_saturated⟩⟩

#print axioms min_order
#print axioms matching_counts
#print axioms rook_saturated
#print axioms exact_minimum

end C5Minimum99
