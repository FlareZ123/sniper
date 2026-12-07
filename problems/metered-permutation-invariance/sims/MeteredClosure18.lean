import Std

namespace MeteredClosure18

/-- The window still occupied immediately before arrival i. -/
def Occ (t : Nat) (x : Nat → Nat) (i p : Nat) : Prop :=
  ∃ j, j < i ∧ i ≤ j + t ∧ x j = p

/-- Successful first-free trace on a street of length n, indexed from zero. -/
def Trace (t m n : Nat) (a x : Nat → Nat) : Prop :=
  ∀ i, i < m → 1 ≤ a i ∧ a i ≤ x i ∧ x i ≤ n ∧
    ¬ Occ t x i (x i) ∧ ∀ p, a i ≤ p → p < x i → Occ t x i p

def Blocker (t : Nat) (a x : Nat → Nat) (i j : Nat) : Prop :=
  j < i ∧ i ≤ j + t ∧ a i ≤ x j ∧ x j < x i

def Frontier (t : Nat) (a x : Nat → Nat) (S : List Nat) (j : Nat) : Prop :=
  j ∉ S ∧ ∃ i ∈ S, Blocker t a x i j

def Closed (t : Nat) (a x : Nat → Nat) (S : List Nat) : Prop :=
  ∀ i ∈ S, ∀ j, Blocker t a x i j → j ∈ S

/-- Spatial and temporal bands of the currently selected cars. -/
def Good (t m n : Nat) (x : Nat → Nat) (S : List Nat) : Prop :=
  S.Nodup ∧ ∀ i ∈ S, i < m ∧ n + 1 ≤ x i + S.length ∧ m ≤ i + S.length * t

theorem displacement {t m n : Nat} {a x : Nat → Nat} (h : Trace t m n a x)
    {i : Nat} (hi : i < m) : x i ≤ a i + t := by
  have hh := h i hi
  let L := List.range' (a i) (x i - a i)
  let W := (List.range' (i-t) (min i t)).map x
  have hL : L.Nodup := List.nodup_range' ..
  have hs : ∀ p ∈ L, p ∈ W := by
    intro p hp
    have hp' := List.mem_range'_1.mp hp
    obtain ⟨j,hji,hjt,hx⟩ := hh.2.2.2.2 p (by omega) (by omega)
    apply List.mem_map.mpr
    refine ⟨j, ?_, hx⟩
    apply List.mem_range'_1.mpr
    omega
  have hlen := hL.length_le_of_subset hs
  simp [L,W] at hlen
  omega

theorem frontier_of_not_closed {t : Nat} {a x : Nat → Nat} {S : List Nat}
    (h : ¬ Closed t a x S) : ∃ j, Frontier t a x S j := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro i hi j hj
  apply Classical.byContradiction
  intro hjnot
  exact hn ⟨j,hjnot,i,hi,hj⟩

/-- A nonempty predicate on a bounded initial interval has an x-maximizer. -/
theorem bounded_max {P : Nat → Prop} (x : Nat → Nat) (m : Nat)
    (hne : ∃ j, j < m ∧ P j) : ∃ j, j < m ∧ P j ∧ ∀ k, k < m → P k → x k ≤ x j := by
  classical
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : ∃ j, j < m ∧ P j
    · obtain ⟨j,hj,hP,hmax⟩ := ih h
      by_cases hp : P m ∧ x j < x m
      · refine ⟨m, by omega, hp.1, ?_⟩
        intro k hk hkP
        by_cases he : k = m
        · simp [he]
        · have := hmax k (by omega) hkP
          omega
      · refine ⟨j, by omega,hP,?_⟩
        intro k hk hkP
        by_cases he : k = m
        · subst k
          apply Classical.byContradiction
          intro ht
          exact hp ⟨hkP,by omega⟩
        · exact hmax k (by omega) hkP
    · have hp : P m := by
        obtain ⟨j,hj,hP⟩ := hne
        have he : j = m := by
          apply Classical.byContradiction
          intro hn
          exact h ⟨j,by omega,hP⟩
        simpa [he] using hP
      refine ⟨m,by omega,hp,?_⟩
      intro k hk hkP
      have he : k = m := by
        apply Classical.byContradiction
        intro hn
        exact h ⟨k,by omega,hkP⟩
      simp [he]

/-- Adding the spatially highest omitted blocker enlarges each band by at most
one unit spatially and t arrivals temporally. -/
theorem highest_step {t m n : Nat} {a x : Nat → Nat} {S : List Nat} {j : Nat}
    (h : Trace t m n a x) (g : Good t m n x S)
    (f : Frontier t a x S j)
    (hmax : ∀ k, Frontier t a x S k → x k ≤ x j) :
    Good t m n x (j :: S) := by
  obtain ⟨hjnot,i,hi,hji,hjt,haj,hxj⟩ := f
  have gi := g.2 i hi
  have hspace : n + 1 ≤ x j + (S.length + 1) := by
    apply Classical.byContradiction
    intro hn
    have hq : S.length ≤ n := by omega
    let p := n - S.length
    have hp1 : a i ≤ p := by dsimp [p]; omega
    have hp2 : p < x i := by dsimp [p]; omega
    obtain ⟨k,hki,hkt,hxk⟩ := (h i gi.1).2.2.2.2 p hp1 hp2
    have hknot : k ∉ S := by
      intro hk
      have := (g.2 k hk).2.1
      dsimp [p] at hxk
      omega
    have hf : Frontier t a x S k := ⟨hknot,i,hi,hki,hkt,by omega,by omega⟩
    have hm := hmax k hf
    dsimp [p] at hxk
    omega
  refine ⟨List.nodup_cons.mpr ⟨hjnot,g.1⟩, ?_⟩
  intro k hk
  simp only [List.mem_cons, List.length_cons, Nat.succ_mul] at hk ⊢
  rcases hk with rfl | hk
  · omega
  · have := g.2 k hk
    omega

theorem grow_or_closed {t m n Q : Nat} {a x : Nat → Nat} {S : List Nat}
    (h : Trace t m n a x) (g : Good t m n x S) (hle : S.length ≤ Q) :
    ∃ T : List Nat, Good t m n x T ∧ S.length ≤ T.length ∧ T.length ≤ Q ∧
      (T.length = Q ∨ Closed t a x T) := by
  classical
  let P := fun k => ∀ S : List Nat, Good t m n x S → S.length + k = Q →
    ∃ T : List Nat, Good t m n x T ∧ S.length ≤ T.length ∧ T.length ≤ Q ∧
      (T.length = Q ∨ Closed t a x T)
  have hp : ∀ k, P k := by
    intro k
    induction k with
    | zero =>
      intro S g he
      exact ⟨S,g,by omega,by omega,Or.inl (by omega)⟩
    | succ k ih =>
      intro S g he
      by_cases hc : Closed t a x S
      · exact ⟨S,g,by omega,by omega,Or.inr hc⟩
      · obtain ⟨j,hj⟩ := frontier_of_not_closed hc
        have hb : ∀ j, Frontier t a x S j → j < m := by
          intro j hf
          obtain ⟨_,i,hi,hji,_,_,_⟩ := hf
          have := (g.2 i hi).1
          omega
        obtain ⟨j',_,hf,hm⟩ := bounded_max (P := Frontier t a x S) x m ⟨j,hb j hj,hj⟩
        have gg := highest_step h g hf (fun k hk => hm k (hb k hk) hk)
        obtain ⟨T,hT,hlo,hhi,hend⟩ := ih (j'::S) gg (by simp; omega)
        exact ⟨T,hT,by simp at hlo; omega,hhi,hend⟩
  exact hp (Q-S.length) S g (by omega)

theorem closed_pref_band {t m n : Nat} {a x : Nat → Nat} {S : List Nat}
    (h : Trace t m n a x) (g : Good t m n x S) (hc : Closed t a x S) :
    ∀ i ∈ S, n + 1 ≤ a i + S.length := by
  intro i hi
  have gi := g.2 i hi
  have hh := h i gi.1
  by_cases he : a i = x i
  · omega
  · obtain ⟨j,hji,hjt,hxj⟩ := hh.2.2.2.2 (a i) (by omega) (by omega)
    have hj := hc i hi j ⟨hji,hjt,by omega,by omega⟩
    have := (g.2 j hj).2.1
    omega

theorem truncated_pref_band {t m n : Nat} {a x : Nat → Nat} {S : List Nat}
    (h : Trace t m n a x) (g : Good t m n x S) :
    ∀ i ∈ S, n + 1 ≤ a i + S.length + t := by
  intro i hi
  have gi := g.2 i hi
  have := displacement h gi.1
  omega

/-- Either a completed q-car witness in the last qt arrivals, or a truncated
Q-car witness with t additional sites of slack. The roots are the trailing run. -/
theorem closure_witness {t m n Q : Nat} {a x : Nat → Nat} {S : List Nat}
    (h : Trace t m n a x) (g : Good t m n x S) (hle : S.length ≤ Q) :
    ∃ T : List Nat, Good t m n x T ∧ S.length ≤ T.length ∧ T.length ≤ Q ∧
      ((T.length < Q ∧ ∀ i ∈ T, n + 1 ≤ a i + T.length) ∨
        (T.length = Q ∧ ∀ i ∈ T, n + 1 ≤ a i + Q + t)) := by
  obtain ⟨T,gT,hlo,hhi,hend⟩ := grow_or_closed h g hle
  refine ⟨T,gT,hlo,hhi,?_⟩
  by_cases he : T.length = Q
  · exact Or.inr ⟨he,by simpa [he] using truncated_pref_band h gT⟩
  · have hc : Closed t a x T := hend.resolve_left he
    exact Or.inl ⟨by omega,closed_pref_band h gT hc⟩

/-- The final R top sites are occupied by the last t cars. -/
def Tail (t m n R : Nat) (x : Nat → Nat) : Prop :=
  ∀ p, n + 1 ≤ p + R → p ≤ n → Occ t x m p

theorem tail_le_meter {t m n R : Nat} {x : Nat → Nat}
    (hr : R ≤ n) (h : Tail t m n R x) : R ≤ t := by
  let L := List.range' (n+1-R) R
  let W := (List.range' (m-t) (min m t)).map x
  have hL : L.Nodup := List.nodup_range' ..
  have hs : ∀ p ∈ L, p ∈ W := by
    intro p hp
    have hp' := List.mem_range'_1.mp hp
    obtain ⟨j,hji,hjt,hx⟩ := h p (by omega) (by omega)
    exact List.mem_map.mpr ⟨j, List.mem_range'_1.mpr (by omega), hx⟩
  have hlen := hL.length_le_of_subset hs
  simp [L,W] at hlen
  omega

theorem tail_roots {t m n R : Nat} {x : Nat → Nat}
    (hr : R ≤ n) (h : Tail t m n R x) :
    ∃ S : List Nat, S.Nodup ∧ S.length = R ∧
      ∀ i ∈ S, i < m ∧ m ≤ i+t ∧ n+1 ≤ x i + R := by
  induction R with
  | zero => exact ⟨[],by simp,by simp,by simp⟩
  | succ r ih =>
    have ht : Tail t m n r x := by
      intro p hp hpn
      exact h p (by omega) hpn
    obtain ⟨S,hd,hl,hS⟩ := ih (by omega) ht
    obtain ⟨j,hji,hjt,hx⟩ := h (n-r) (by omega) (by omega)
    have hn : j ∉ S := by
      intro hj
      have := (hS j hj).2.2
      omega
    refine ⟨j::S,List.nodup_cons.mpr ⟨hn,hd⟩,by simp [hl],?_⟩
    intro i hi
    simp only [List.mem_cons] at hi
    rcases hi with rfl | hi
    · omega
    · have := hS i hi
      omega

theorem tail_closure {t m n R Q : Nat} {a x : Nat → Nat}
    (h : Trace t m n a x) (hr : R ≤ n) (hR : Tail t m n R x)
    (hQ : R ≤ Q) :
    ∃ T : List Nat, T.Nodup ∧ R ≤ T.length ∧ T.length ≤ Q ∧
      (∀ i ∈ T, i < m ∧ m ≤ i+T.length*t) ∧
      ((T.length < Q ∧ ∀ i ∈ T, n+1 ≤ a i+T.length) ∨
        (T.length = Q ∧ ∀ i ∈ T, n+1 ≤ a i+Q+t)) := by
  obtain ⟨S,hd,hl,hS⟩ := tail_roots hr hR
  have g : Good t m n x S := by
    refine ⟨hd,?_⟩
    intro i hi
    have hs := hS i hi
    have hp : 1 ≤ S.length := by
      cases S with
      | nil => simp at hi
      | cons j l => simp
    have ht : t ≤ S.length*t := by
      simpa using Nat.mul_le_mul_right t hp
    omega
  obtain ⟨T,gT,hlo,hhi,hend⟩ := closure_witness (Q := Q) h g (by omega)
  exact ⟨T,gT.1,by omega,hhi,fun i hi => ⟨(gT.2 i hi).1,(gT.2 i hi).2.2⟩,hend⟩

end MeteredClosure18

#print axioms MeteredClosure18.displacement
#print axioms MeteredClosure18.highest_step
#print axioms MeteredClosure18.grow_or_closed
#print axioms MeteredClosure18.closed_pref_band
#print axioms MeteredClosure18.closure_witness

#print axioms MeteredClosure18.tail_le_meter
#print axioms MeteredClosure18.tail_closure
