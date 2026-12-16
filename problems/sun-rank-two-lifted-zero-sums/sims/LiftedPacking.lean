import Std

namespace LiftedPacking
abbrev V := Int × Int

def vsum (s : List V) : V := ((s.map Prod.fst).sum, (s.map Prod.snd).sum)
def zmod (d : Int) (v : V) : Prop := d ∣ v.1 ∧ d ∣ v.2
def scale (d : Int) (v : V) : V := (d*v.1,d*v.2)
def quot (d : Int) (v : V) : V := (v.1/d,v.2/d)
def good (d : Int) (s : List V) : Prop :=
  s ≠ [] ∧ zmod d (vsum s) ∧ ¬ zmod (d*d) (vsum s)
def admissible (d : Int) (s : List V) : Prop := ∀ v ∈ s, ¬ zmod d v

def Forces (d : Int) (N : Nat) : Prop :=
  ∀ s : List V, N ≤ s.length → admissible d s → ∃ a : List V, List.Sublist a s ∧ good d a

def Packs (d : Int) (k N : Nat) : Prop :=
  ∀ s : List V, N ≤ s.length → admissible d s →
    ∃ B : List (List V), ∃ r : List V,
      B.length = k ∧ s.Perm (B.flatten ++ r) ∧ (∀ b ∈ B, good d b)

instance (d : Int) (v : V) : Decidable (zmod d v) := by
  unfold zmod; infer_instance

theorem scale_quot {d : Int} {v : V} (h : zmod d v) : scale d (quot d v) = v := by
  rcases v with ⟨x,y⟩
  exact Prod.ext (Int.mul_ediv_cancel_of_dvd h.1) (Int.mul_ediv_cancel_of_dvd h.2)

theorem zmod_scale_iff {d t : Int} (hd : d ≠ 0) (v : V) :
    zmod (d*t) (scale d v) ↔ zmod t v := by
  unfold zmod scale
  simp only [Int.mul_dvd_mul_iff_left hd]

theorem dvd_square_transfer {d t x : Int} (h : (d*t)*(d*t) ∣ x) : d*d ∣ x := by
  rcases h with ⟨k,hk⟩
  refine ⟨t*t*k, ?_⟩
  rw [hk]
  simp [Int.mul_left_comm, Int.mul_comm]

theorem zmod_square_transfer {d t : Int} {v : V} (h : zmod ((d*t)*(d*t)) v) : zmod (d*d) v :=
  ⟨dvd_square_transfer h.1,dvd_square_transfer h.2⟩

theorem quot_admissible_single {d t : Int} {v : V} (hd : d ≠ 0)
    (hz : zmod d v) (ha : ¬ zmod (d*t) v) : ¬ zmod t (quot d v) := by
  intro h
  apply ha
  rw [← scale_quot hz]
  exact (zmod_scale_iff hd (quot d v)).2 h

theorem vsum_nil : vsum [] = (0,0) := rfl

theorem vsum_cons (v : V) (s : List V) :
    vsum (v::s) = (v.1+(vsum s).1,v.2+(vsum s).2) := rfl

theorem vsum_append (s t : List V) :
    vsum (s++t) = ((vsum s).1+(vsum t).1,(vsum s).2+(vsum t).2) := by
  simp [vsum,List.sum_append]

theorem vsum_perm {s t : List V} (h : s.Perm t) : vsum s = vsum t := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [vsum_cons,ih]
  | swap x y l => simp only [vsum_cons]; congr 1 <;> omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem good_perm {d : Int} {s t : List V} (h : s.Perm t) (hs : good d s) : good d t := by
  refine ⟨?_,?_,?_⟩
  · intro hn; exact hs.1 (h.trans (hn ▸ List.Perm.refl []) |>.eq_nil)
  · rw [← vsum_perm h]; exact hs.2.1
  · rw [← vsum_perm h]; exact hs.2.2

theorem sublist_flatten {B C : List (List V)} (h : List.Sublist B C) : List.Sublist B.flatten C.flatten := by
  induction h with
  | slnil => exact List.Sublist.refl _
  | cons a _ ih => exact ih.trans (List.sublist_append_right a _)
  | cons_cons a _ ih => exact ih.append_left a

theorem good_scaled {d t : Int} {v : V} (hd : d ≠ 0)
    (hz : zmod t v) (hn : ¬ zmod (t*t) v) :
    zmod (d*t) (scale d v) ∧ ¬ zmod ((d*t)*(d*t)) (scale d v) := by
  refine ⟨(zmod_scale_iff hd v).2 hz,?_⟩
  intro h
  apply hn
  have hdiv (x : Int) (hx : (d*t)*(d*t) ∣ d*x) : t*t ∣ x := by
    have he : (d*t)*(d*t) = d*(d*(t*t)) := by simp [Int.mul_left_comm,Int.mul_comm]
    rw [he] at hx
    have hh := (Int.mul_dvd_mul_iff_left hd).1 hx
    exact Int.dvd_trans (Int.dvd_mul_left d (t*t)) hh
  exact ⟨hdiv v.1 h.1,hdiv v.2 h.2⟩

theorem vsum_quot_blocks {d : Int} {B : List (List V)}
    (h : ∀ b ∈ B, zmod d (vsum b)) :
    vsum B.flatten = scale d (vsum (B.map (fun b => quot d (vsum b)))) := by
  induction B with
  | nil => simp [vsum,scale]
  | cons b B ih =>
    have hb := scale_quot (h b (by simp))
    have ht : ∀ b ∈ B, zmod d (vsum b) := fun b hm => h b (by simp [hm])
    simp only [List.flatten_cons,List.map_cons,vsum_append,vsum_cons,ih ht]
    apply Prod.ext
    · have hbx := congrArg Prod.fst hb
      simp only [scale] at hbx ⊢
      rw [Int.mul_add]
      omega
    · have hby := congrArg Prod.snd hb
      simp only [scale] at hby ⊢
      rw [Int.mul_add]
      omega

theorem good_quot_blocks {d t : Int} {B : List (List V)} (hd : d ≠ 0)
    (hz : ∀ b ∈ B, zmod d (vsum b))
    (hne : ∀ b ∈ B, b ≠ [])
    (hg : good t (B.map (fun b => quot d (vsum b)))) : good (d*t) B.flatten := by
  have hh := good_scaled hd hg.2.1 hg.2.2
  rw [← vsum_quot_blocks hz] at hh
  refine ⟨?_,hh⟩
  cases B with
  | nil => exact False.elim (hg.1 rfl)
  | cons b B =>
    intro hn
    exact hne b (by simp) (List.append_eq_nil_iff.mp hn).1

-- A packed family of blocks and its remainder is a disjoint selection from s.
theorem block_selection {s : List V} {B : List (List V)} {r : List V}
    (hp : s.Perm (B.flatten ++ r)) {C : List (List V)} (hc : List.Sublist C B) :
    ∃ u : List V, List.Sublist u s ∧ C.flatten.Perm u := by
  have hsub := (sublist_flatten hc).trans (List.sublist_append_left B.flatten r)
  obtain ⟨u, hperm, hu⟩ := List.exists_perm_sublist hsub hp.symm
  exact ⟨u,hu,hperm.symm⟩

theorem no_good_block_quot {d t : Int} {s b : List V} (hd : d ≠ 0)
    (hn : ∀ a : List V, List.Sublist a s → ¬ good (d*t) a)
    (hb : good d b) (hsel : ∃ u, List.Sublist u s ∧ b.Perm u) :
    ¬ zmod t (quot d (vsum b)) := by
  intro h
  have hz : zmod (d*t) (vsum b) := by
    have hh := (zmod_scale_iff hd (quot d (vsum b))).2 h
    rwa [scale_quot hb.2.1] at hh
  have hg : good (d*t) b := ⟨hb.1,hz,fun h => hb.2.2 (zmod_square_transfer h)⟩
  obtain ⟨u,hu,hp⟩ := hsel
  exact hn u hu (good_perm hp hg)

theorem singleton_sum (v : V) : vsum [v] = v := by
  rcases v with ⟨x,y⟩
  simp [vsum]

theorem flatten_singles (s : List V) : (s.map (fun v => [v])).flatten = s := by
  induction s with
  | nil => rfl
  | cons v s ih => simp [ih]

theorem forces_from_blocks {d t : Int} {k : Nat} {s : List V} {B : List (List V)} {r : List V}
    (hd : d ≠ 0) (F : Forces t k) (hp : s.Perm (B.flatten ++ r))
    (hlen : k ≤ B.length) (hz : ∀ b ∈ B, zmod d (vsum b))
    (hne : ∀ b ∈ B, b ≠ []) (ha : ∀ b ∈ B, ¬ zmod t (quot d (vsum b))) :
    ∃ a : List V, List.Sublist a s ∧ good (d*t) a := by
  let q := B.map (fun b => quot d (vsum b))
  have hqa : admissible t q := by
    intro v hv
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hv
    exact ha b hb
  obtain ⟨a,hs,hg⟩ := F q (by simpa [q] using hlen) hqa
  obtain ⟨C,hC,he⟩ := List.sublist_map_iff.mp hs
  rw [he] at hg
  have hgood := good_quot_blocks hd (fun b hb => hz b (hC.subset hb))
    (fun b hb => hne b (hC.subset hb)) hg
  obtain ⟨u,hu,hperm⟩ := block_selection hp hC
  exact ⟨u,hu,good_perm hperm hgood⟩

-- Fully general conditional multiplier: no coprimality is assumed.
theorem multiplier (d : Nat) (t : Int) (k : Nat) (hd : 1 ≤ d)
    (_hk : 0 < k) (F : Forces t k)
    (P : ∀ j : Nat, 0 < j → Packs (Int.ofNat d) j (d*j+3*(d-1))) :
    Forces (Int.ofNat d*t) (d*k+3*(d-1)) := by
  intro s hs ha
  apply Classical.byContradiction
  intro hn
  have hn' : ∀ a : List V, List.Sublist a s → ¬ good (Int.ofNat d*t) a := by
    intro a hsub hg
    exact hn ⟨a,hsub,hg⟩
  have hd0 : (Int.ofNat d) ≠ 0 := Int.ofNat_ne_zero.mpr (by omega)
  let f : V → Bool := fun v => decide (zmod (Int.ofNat d) v)
  let a := s.filter f
  let b := s.filter (fun v => !f v)
  let singles : List (List V) := a.map (fun v => [v])
  have hp : s.Perm (a++b) := (List.filter_append_perm f s).symm
  have hl : s.length = a.length+b.length := by simpa using hp.length_eq
  have hA : ∀ v ∈ a, zmod (Int.ofNat d) v := by
    intro v hv
    have hh := (List.mem_filter.mp hv).2
    exact of_decide_eq_true hh
  have hB : admissible (Int.ofNat d) b := by
    intro v hv
    have hh := (List.mem_filter.mp hv).2
    simpa [f] using hh
  have hsingZ : ∀ c ∈ singles, zmod (Int.ofNat d) (vsum c) := by
    intro c hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hc
    rw [singleton_sum]
    exact hA v hv
  have hsingNE : ∀ c ∈ singles, c ≠ [] := by
    intro c hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hc
    simp
  have hsingA : ∀ c ∈ singles, ¬ zmod t (quot (Int.ofNat d) (vsum c)) := by
    intro c hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hc
    rw [singleton_sum]
    apply quot_admissible_single hd0 (hA v hv)
    exact ha v (hp.symm.subset (List.mem_append_left b hv))
  by_cases hq : k ≤ a.length
  · have hpp : s.Perm (singles.flatten ++ b) := by simpa [singles,flatten_singles] using hp
    exact hn (forces_from_blocks hd0 F hpp (by simpa [singles] using hq) hsingZ hsingNE hsingA)
  · have hj : 0 < k-a.length := by omega
    have hmul : d*k = d*a.length+d*(k-a.length) := by
      rw [← Nat.mul_add]
      congr 1
      omega
    have hle : a.length ≤ d*a.length := by
      exact Nat.le_mul_of_pos_left _ (by omega)
    have hbLen : d*(k-a.length)+3*(d-1) ≤ b.length := by omega
    obtain ⟨G,r,hG,hpG,hgood⟩ := P (k-a.length) hj b hbLen hB
    let B := singles++G
    have hpB : s.Perm (B.flatten ++ r) := by
      have hh := hp.trans (List.Perm.append_left a hpG)
      simpa [B,singles,List.flatten_append,flatten_singles,List.append_assoc] using hh
    have hBlen : k ≤ B.length := by simp [B,singles,hG]; omega
    have hBZ : ∀ c ∈ B, zmod (Int.ofNat d) (vsum c) := by
      intro c hc
      rcases List.mem_append.mp hc with h | h
      · exact hsingZ c h
      · exact (hgood c h).2.1
    have hBNE : ∀ c ∈ B, c ≠ [] := by
      intro c hc
      rcases List.mem_append.mp hc with h | h
      · exact hsingNE c h
      · exact (hgood c h).1
    have hBA : ∀ c ∈ B, ¬ zmod t (quot (Int.ofNat d) (vsum c)) := by
      intro c hc
      rcases List.mem_append.mp hc with h | h
      · exact hsingA c h
      · have hsub : List.Sublist [c] B := List.singleton_sublist.mpr (List.mem_append_right singles h)
        obtain ⟨u,hu,hperm⟩ := block_selection hpB hsub
        exact no_good_block_quot hd0 hn' (hgood c h) ⟨u,hu,by simpa using hperm⟩
    exact hn (forces_from_blocks hd0 F hpB hBlen hBZ hBNE hBA)

#print axioms multiplier
-- A short-witness gate, with a bound on the number of selected terms.
def ShortForces (d : Int) (N L : Nat) : Prop :=
  ∀ s : List V, N ≤ s.length → admissible d s →
    ∃ a : List V, List.Sublist a s ∧ good d a ∧ a.length ≤ L

theorem packs_mono {d : Int} {k N M : Nat} (h : N ≤ M) (P : Packs d k N) : Packs d k M :=
  fun s hs ha => P s (Nat.le_trans h hs) ha

theorem single_pack {d : Int} {N : Nat} (F : Forces d N) : Packs d 1 N := by
  intro s hs ha
  obtain ⟨a,hsu,hgood⟩ := F s hs ha
  obtain ⟨r,hperm⟩ := hsu.exists_perm_append
  refine ⟨[a],r,rfl,by simpa using hperm,?_⟩
  intro b hb
  have he : b = a := List.mem_singleton.mp hb
  subst b
  exact hgood

-- All three finite gates imply arbitrarily many pairwise disjoint witnesses.
theorem packing_from_gates (p : Nat) (hp : 2 ≤ p)
    (F : Forces (Int.ofNat p) (4*p-3))
    (G : Packs (Int.ofNat p) 2 (5*p-3))
    (H : ShortForces (Int.ofNat p) (6*p-5) p) :
    ∀ j : Nat, 0 < j → Packs (Int.ofNat p) j (p*j+3*(p-1)) := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    by_cases h1 : j = 1
    · subst j
      exact packs_mono (by omega) (single_pack F)
    by_cases h2 : j = 2
    · subst j
      exact packs_mono (by omega) G
    have hj3 : 3 ≤ j := by omega
    intro s hs ha
    have hmul : p*j = p*(j-1)+p := by
      rw [← Nat.mul_succ]
      congr 1
      omega
    have hmul2 : 3*p ≤ p*j := by
      rw [Nat.mul_comm 3 p]
      exact Nat.mul_le_mul_left p hj3
    obtain ⟨a,hsub,hgood,hshort⟩ := H s (by omega) ha
    obtain ⟨r,hperm⟩ := hsub.exists_perm_append
    have hlen : s.length = a.length+r.length := by simpa using hperm.length_eq
    have hra : admissible (Int.ofNat p) r := by
      intro v hv
      exact ha v (hperm.symm.subset (List.mem_append_right a hv))
    obtain ⟨B,u,hB,hpB,hgB⟩ := ih (j-1) (by omega) (by omega) r (by omega) hra
    refine ⟨a::B,u,?_,?_,?_⟩
    · simp [hB]; omega
    · simpa [List.flatten_cons,List.append_assoc] using hperm.trans (hpB.append_left a)
    · intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact hgood
      · exact hgB b hb

theorem multiplier_from_gates (p : Nat) (t : Int) (k : Nat) (hp : 2 ≤ p)
    (_hk : 0 < k) (F : Forces t k)
    (A : Forces (Int.ofNat p) (4*p-3))
    (B : Packs (Int.ofNat p) 2 (5*p-3))
    (C : ShortForces (Int.ofNat p) (6*p-5) p) :
    Forces (Int.ofNat p*t) (p*k+3*(p-1)) :=
  multiplier p t k (by omega) _hk F (packing_from_gates p hp A B C)

#print axioms packing_from_gates
#print axioms multiplier_from_gates

end LiftedPacking
