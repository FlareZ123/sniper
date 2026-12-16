import Lean
open List

namespace PrivateRank
abbrev Clique := List Nat
abbrev Family := List Clique

def hit (F : Family) (v : Nat) : Family := F.filter fun C => C.contains v
def miss (F : Family) (v : Nat) : Family := F.filter fun C => !C.contains v

def legal (F : Family) : List Nat → Prop
  | [] => True
  | v :: vs => (∃ C ∈ F, v ∈ C) ∧ legal (miss F v) vs

def privateInc (F : Family) : Prop :=
  ∀ C ∈ F, ∀ v ∈ C, ∃ u ∈ C, u ≠ v ∧
    ∀ D ∈ F, v ∈ D → u ∈ D → D = C

def separated (L : Family) : Prop :=
  ∀ C ∈ L, ∃ u ∈ C, ∀ D ∈ L, u ∈ D → D = C

theorem mem_hit {F : Family} {C : Clique} {v : Nat} :
    C ∈ hit F v ↔ C ∈ F ∧ v ∈ C := by
  simp [hit]

theorem mem_miss {F : Family} {C : Clique} {v : Nat} :
    C ∈ miss F v ↔ C ∈ F ∧ v ∉ C := by
  simp [miss]

theorem partition_length (F : Family) (v : Nat) :
    (hit F v).length + (miss F v).length = F.length := by
  induction F with
  | nil => simp [hit, miss]
  | cons C F ih =>
    simp only [hit, miss, List.filter_cons] at *
    by_cases h : v ∈ C
    · simp [h] at *
      omega
    · simp [h] at *
      omega

theorem separated_legal (L : Family) : ∀ F : Family,
    L.Nodup → (∀ C ∈ L, C ∈ F) → separated L →
    ∃ seq : List Nat, legal F seq ∧ seq.length = L.length := by
  induction L with
  | nil =>
    intro F _ _ _
    exact ⟨[], trivial, rfl⟩
  | cons C L ih =>
    intro F hn hsub hs
    obtain ⟨u, hu, hus⟩ := hs C (by simp)
    have hmiss : ∀ D ∈ L, D ∈ miss F u := by
      intro D hd
      apply mem_miss.mpr
      refine ⟨hsub D (by simp [hd]), ?_⟩
      intro hdu
      have he := hus D (by simp [hd]) hdu
      have hn' : C ∉ L := (List.nodup_cons.mp hn).1
      exact hn' (he ▸ hd)
    have hs' : separated L := by
      intro D hd
      obtain ⟨w, hw, hws⟩ := hs D (by simp [hd])
      exact ⟨w, hw, fun E he => hws E (by simp [he])⟩
    obtain ⟨seq, hseq, hlen⟩ := ih (miss F u) (List.nodup_cons.mp hn).2 hmiss hs'
    exact ⟨u :: seq, ⟨⟨C, hsub C (by simp), hu⟩, hseq⟩, by simp [hlen]⟩

theorem star_separated (F : Family) (v : Nat) (hp : privateInc F) :
    separated (hit F v) := by
  intro C hc
  obtain ⟨hcF, hv⟩ := mem_hit.mp hc
  obtain ⟨u, hu, _, huniq⟩ := hp C hcF v hv
  exact ⟨u, hu, fun D hd hdu => huniq D (mem_hit.mp hd).1 (mem_hit.mp hd).2 hdu⟩

theorem star_bound (F : Family) (v r : Nat) (hn : F.Nodup) (hp : privateInc F)
    (hb : ∀ seq, legal F seq → seq.length ≤ r) :
    (hit F v).length ≤ r := by
  obtain ⟨seq, hs, hl⟩ := separated_legal (hit F v) F
    ((List.filter_sublist ..).nodup hn) (fun C hc => (mem_hit.mp hc).1) (star_separated F v hp)
  exact hl ▸ hb seq hs

theorem private_miss (F : Family) (v : Nat) (hp : privateInc F) :
    privateInc (miss F v) := by
  intro C hc w hw
  obtain ⟨u, hu, hne, huniq⟩ := hp C (mem_miss.mp hc).1 w hw
  exact ⟨u, hu, hne, fun D hd => huniq D (mem_miss.mp hd).1⟩

theorem triangular_bound (r : Nat) : ∀ F : Family,
    F.Nodup → privateInc F → (∀ C ∈ F, C ≠ []) →
    (∀ seq, legal F seq → seq.length ≤ r) →
    2 * F.length ≤ r * (r + 1) := by
  induction r with
  | zero =>
    intro F hn hp hnon hb
    cases F with
    | nil => simp
    | cons C F =>
      have hc : C ≠ [] := hnon C (by simp)
      cases C with
      | nil => contradiction
      | cons v C =>
        have hleg : legal ((v :: C) :: F) [v] := by
          exact ⟨⟨v :: C, by simp, by simp⟩, trivial⟩
        have := hb [v] hleg
        simp at this
  | succ r ih =>
    intro F hn hp hnon hb
    cases F with
    | nil => simp
    | cons C F =>
      let G := C :: F
      have hc : C ≠ [] := hnon C (by simp)
      obtain ⟨v, vs, hC⟩ := List.exists_cons_of_ne_nil hc
      have hv : v ∈ C := by simp [hC]
      have hstar : (hit G v).length ≤ r + 1 := star_bound G v (r + 1) hn hp hb
      have hrest : ∀ seq, legal (miss G v) seq → seq.length ≤ r := by
        intro seq hs
        have hvs : legal G (v :: seq) := ⟨⟨C, by simp [G], hv⟩, hs⟩
        have hh := hb (v :: seq) hvs
        simp only [List.length_cons] at hh
        omega
      have htri := ih (miss G v) ((List.filter_sublist ..).nodup hn) (private_miss G v hp)
        (fun D hd => hnon D (mem_miss.mp hd).1) hrest
      have hpart := partition_length G v
      change 2 * G.length ≤ (r + 1) * (r + 1 + 1)
      rw [show (r + 1) * (r + 1 + 1) = r * (r + 1) + 2 * (r + 1) by rw [Nat.add_mul, Nat.mul_add]; omega]
      omega

end PrivateRank
#print axioms PrivateRank.triangular_bound
