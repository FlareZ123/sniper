import EqualityAgent11

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace Classification80
open FailedZeroForcing
variable {V : Type} [DecidableEq V]

-- Each witness is an actual legal forcing sequence, not merely a bound.
def At (G : Graph V) (t : Nat) : Prop :=
  (∃ W : List V, W.Nodup ∧ W.length = t ∧ Fort G W) ∧
  (∀ W : List V, W.Nodup → W.length < t → ¬ Fort G W) ∧
  (∃ W : List V, W.Nodup ∧ W.length = t ∧ Peel G W) ∧
  (∀ W : List V, W.Nodup → Peel G W → W.length ≤ t)

-- F=Z=k in terms of actual attained extrema of blue-set cardinality.
def EqualAt {n : Nat} (G : Graph (Fin n)) (k : Nat) : Prop :=
  FailedUpper G k ∧ ZeroLower G k ∧
  (∃ W : List (Fin n), W.Nodup ∧ n - W.length = k ∧ ¬ Peel G W) ∧
  (∃ W : List (Fin n), W.Nodup ∧ n - W.length = k ∧ Peel G W)

def NoIso (G : Graph V) : Prop := ∀ v, ∃ u, u ≠ v ∧ G u v

def Twin (G : Graph V) (a b : V) : Prop :=
  a ≠ b ∧ ∀ x, x ≠ a → x ≠ b → (G x a ↔ G x b)

def TwinFree (G : Graph V) : Prop := ∀ a b, ¬ Twin G a b

def WedgeTwin (H : Graph V) : Prop := ∀ u a b, a ≠ b → H u a → H u b → Twin H a b

def TripleWitness (H : Graph V) : Prop :=
  ∀ W : List V, W.Nodup → W.length = 3 →
    ∃ w x, w ∉ W ∧ x ∈ W ∧ ¬ H w x ∧ ∀ y, y ∈ W → y ≠ x → H w y

def Deg (H : Graph V) (k : Nat) : Prop :=
  ∃ (u : V) (L : List V), L.Nodup ∧ L.length = k ∧ ∀ x, x ∈ L → H u x

theorem length_le_n {n : Nat} {L : List (Fin n)} (h : L.Nodup) : L.length ≤ n := by
  have h' := h.length_le_of_subset (l₂ := List.finRange n) (fun a _ => List.mem_finRange a)
  simpa using h'

theorem equalAt_iff {n k : Nat} {G : Graph (Fin n)} :
    EqualAt G k ↔ k ≤ n ∧ At G (n-k) := by
  constructor
  · rintro ⟨hF,hZ,⟨A,hA,hAl,hAf⟩,⟨B,hB,hBl,hBp⟩⟩
    have hk : k ≤ n := by omega
    have hAn := length_le_n hA
    have hBn := length_le_n hB
    have hAl' : A.length = n-k := by omega
    have hBl' : B.length = n-k := by omega
    have hsmall : ∀ L : List (Fin n), L.Nodup → L.length < n-k → Peel G L := by
      intro L hd hl
      apply Classical.byContradiction
      intro hn
      have := hF L hd hn
      omega
    have hfort : Fort G A := by
      apply Classical.byContradiction
      intro hf
      have hne : A ≠ [] := by intro e; subst A; exact hAf Peel.nil
      obtain ⟨u,x,hu⟩ := unique_witness hne hf
      have hpos := List.length_pos_iff.mpr hne
      have he := List.length_erase_of_mem hu.2.1
      exact hAf (Peel.step hu (hsmall _ (hA.erase x) (by omega)))
    refine ⟨hk,⟨A,hA,hAl',hfort⟩,?_,⟨B,hB,hBl',hBp⟩,?_⟩
    · intro L hd hl hf
      exact peel_no_fort (hsmall L hd hl) hf (fun _ hx => hx)
    · intro L hd hp
      have := hZ L hd hp
      have := length_le_n hd
      omega
  · rintro ⟨hk,⟨A,hA,hAl,hAf⟩,hnof,⟨B,hB,hBl,hBp⟩,hmax⟩
    refine ⟨?_,?_,⟨A,hA,by omega,?_⟩,⟨B,hB,by omega,hBp⟩⟩
    · intro L hd hf
      apply Classical.byContradiction
      intro hn
      exact hf (peel_small hnof L hd (by omega))
    · intro L hd hp
      have := hmax L hd hp
      omega
    · intro hp
      exact peel_no_fort hp hAf (fun _ hx => hx)

theorem at_bounds {n t : Nat} {G : Graph (Fin n)} (hs : Sym G) (hir : Irrefl G)
    (ha : At G t) : 1 ≤ t ∧ t ≤ 4 := by
  obtain ⟨⟨A,hA,hAl,hAf⟩,hnof,_,hmax⟩ := ha
  have hn := length_le_n hA
  have hpos := List.length_pos_iff.mpr hAf.1
  constructor
  · omega
  · apply Classical.byContradiction
    intro hh
    obtain ⟨W,hw,hl,hp⟩ := strict_gap hs hir (by omega : 5 ≤ t) (by omega : t ≤ n) hnof
    have := hmax W hw hp
    omega

theorem first_force {G : Graph V} {W : List V} (hne : W ≠ []) (hp : Peel G W) :
    ∃ u x, Force G W u x ∧ Peel G (W.erase x) := by
  cases hp with
  | nil => exact False.elim (hne rfl)
  | @step W u x hf hp => exact ⟨u,x,hf,hp⟩

theorem force_compl {G : Graph V} {W : List V} {u x : V} (h : Force G W u x)
    (hn : W.Nodup) {y : V} (hy : y ∈ W.erase x) : compl G u y := by
  have hy' := hn.mem_erase_iff.mp hy
  exact ⟨fun e => h.1 (e ▸ hy'.2),fun e => hy'.1 (h.2.2.2 y hy'.2 e)⟩

theorem peel_upper_codegree {G : Graph V} {s : Nat} (hB : Bound (compl G) s)
    {W : List V} (hd : W.Nodup) (hp : Peel G W) : W.length ≤ s+2 := by
  apply Classical.byContradiction
  intro hn
  have hn1 : W ≠ [] := List.length_pos_iff.mp (by omega)
  obtain ⟨u,x,hf,hp'⟩ := first_force hn1 hp
  have hl := List.length_erase_of_mem hf.2.1
  have hn2 : W.erase x ≠ [] := List.length_pos_iff.mp (by omega)
  obtain ⟨v,y,hf',hp''⟩ := first_force hn2 hp'
  have hl' := List.length_erase_of_mem hf'.2.1
  have huv : u ≠ v := by
    intro e
    subst v
    exact (force_compl hf hd hf'.2.1).2 hf'.2.2.1
  have hh := hB u v huv ((W.erase x).erase y) ((hd.erase x).erase y) (by
    intro z hz
    exact ⟨force_compl hf hd (List.mem_of_mem_erase hz),force_compl hf' (hd.erase x) hz⟩)
  omega

theorem singleton_fort {G : Graph V} (a : V) : Fort G [a] ↔ ¬ ∃ u, u ≠ a ∧ G u a := by
  constructor
  · intro h ⟨u,hu,hua⟩
    obtain ⟨z,hz,hne,_⟩ := h.2 u (by simpa using hu) a (by simp) hua
    exact hne (by simpa using hz)
  · intro h
    refine ⟨by simp,?_⟩
    intro u hu y hy huy
    have e : y = a := by simpa using hy
    subst y
    exact False.elim (h ⟨u,by simpa using hu,huy⟩)

theorem pair_fort {G : Graph V} {a b : V} (hab : a ≠ b) : Fort G [a,b] ↔ Twin G a b := by
  constructor
  · intro h
    refine ⟨hab,?_⟩
    intro x hxa hxb
    have hnot : x ∉ [a,b] := by simp [hxa,hxb]
    constructor
    · intro hxa'
      obtain ⟨z,hz,hne,hxz⟩ := h.2 x hnot a (by simp) hxa'
      have hz' : z = b := by simpa [hne] using hz
      exact hz' ▸ hxz
    · intro hxb'
      obtain ⟨z,hz,hne,hxz⟩ := h.2 x hnot b (by simp) hxb'
      have hz' : z = a := by simpa [hne] using hz
      exact hz' ▸ hxz
  · intro h
    refine ⟨by simp,?_⟩
    intro x hx y hy hxy
    have hx' : x ≠ a ∧ x ≠ b := by simpa using hx
    rcases (show y = a ∨ y = b by simpa using hy) with e | e
    · subst y
      exact ⟨b,by simp,Ne.symm hab,(h.2 x hx'.1 hx'.2).mp hxy⟩
    · subst y
      exact ⟨a,by simp,hab,(h.2 x hx'.1 hx'.2).mpr hxy⟩

theorem twin_compl {G : Graph V} {a b : V} : Twin (compl G) a b ↔ Twin G a b := by
  classical
  unfold Twin
  constructor <;> rintro ⟨hab,h⟩ <;> refine ⟨hab,?_⟩
  · intro x hxa hxb
    have h' := h x hxa hxb
    simp [compl,hxa,hxb] at h'
    constructor
    · intro ha
      apply Classical.byContradiction
      intro hb
      exact (h'.mpr hb) ha
    · intro hb
      apply Classical.byContradiction
      intro ha
      exact (h'.mp ha) hb
  · intro x hxa hxb
    have h' := h x hxa hxb
    simp [compl,hxa,hxb,h']

theorem no_small2 {G : Graph V} (h : NoIso G) (W : List V) (hd : W.Nodup)
    (hl : W.length < 2) : ¬ Fort G W := by
  cases W with
  | nil => intro hf; exact hf.1 rfl
  | cons a T =>
    have ht : T.length = 0 := by simp at hl; omega
    rw [List.eq_nil_of_length_eq_zero ht]
    exact fun hf => (singleton_fort a).mp hf (h a)

theorem no_small3 {G : Graph V} (h : NoIso G) (ht : TwinFree (compl G)) (W : List V)
    (hd : W.Nodup) (hl : W.length < 3) : ¬ Fort G W := by
  by_cases hlt : W.length < 2
  · exact no_small2 h W hd hlt
  · obtain ⟨a,b,rfl⟩ := length_two_list (by omega : W.length = 2)
    have hab : a ≠ b := by simpa using hd
    exact fun hf => ht a b (twin_compl.mpr ((pair_fort hab).mp hf))

theorem triple_witness_iff {G : Graph V} (hir : Irrefl G) :
    TripleWitness (compl G) ↔ ∀ W : List V, W.Nodup → W.length = 3 → ¬ Fort G W := by
  constructor
  · intro h W hd hl hf
    obtain ⟨w,x,hw,hx,hn,hrest⟩ := h W hd hl
    have hwx : w ≠ x := fun e => hw (e ▸ hx)
    have hg : G w x := by
      classical
      simpa [compl,hwx] using hn
    obtain ⟨z,hz,hne,hgz⟩ := hf.2 w hw x hx hg
    exact (hrest z hz hne).2 hgz
  · intro h W hd hl
    have hne : W ≠ [] := List.length_pos_iff.mp (by omega)
    obtain ⟨u,x,hf⟩ := unique_witness hne (h W hd hl)
    refine ⟨u,x,hf.1,hf.2.1,fun e => e.2 hf.2.2.1,?_⟩
    intro y hy hyx
    exact ⟨fun e => hf.1 (e ▸ hy),fun e => hyx (hf.2.2.2 y hy e)⟩

theorem no_small4 {G : Graph V} (hir : Irrefl G) (h : NoIso G)
    (ht : TwinFree (compl G)) (hw : TripleWitness (compl G)) (W : List V)
    (hd : W.Nodup) (hl : W.length < 4) : ¬ Fort G W := by
  by_cases hlt : W.length < 3
  · exact no_small3 h ht W hd hlt
  · exact (triple_witness_iff hir).mp hw W hd (by omega)

theorem extend_peel {G : Graph V} (hs : Sym G) (hi : NoIso G) {u : V} {L : List V}
    (hd : L.Nodup) (hp : Peel G L) (h : ∀ x, x ∈ L → compl G u x) :
    ∃ W : List V, W.Nodup ∧ W.length = L.length+1 ∧ Peel G W := by
  obtain ⟨a,ha,hag⟩ := hi u
  have hua : G u a := hs hag
  have haL : a ∉ L := fun e => (h a e).2 hua
  have huL : u ∉ L := fun e => (h u e).1 rfl
  refine ⟨a::L,by simp [haL,hd],by simp,?_⟩
  exact peel_cons hp (by simp [Ne.symm ha,huL]) hua (fun x hx => (h x hx).2)

theorem deg_from_peel {G : Graph V} {W : List V} (hd : W.Nodup) (hp : Peel G W)
    {t : Nat} (hl : W.length = t+1) : Deg (compl G) t := by
  have hn : W ≠ [] := List.length_pos_iff.mp (by omega)
  obtain ⟨u,x,hf,_⟩ := first_force hn hp
  refine ⟨u,W.erase x,hd.erase x,?_,fun y hy => force_compl hf hd hy⟩
  have := List.length_erase_of_mem hf.2.1
  omega

theorem two_force_extension_small {G : Graph V} (hs : Sym G) {t : Nat} (ht : 3 ≤ t)
    (hnof : ∀ L : List V, L.Nodup → L.length < t → ¬ Fort G L)
    {u v : V} (huv : u ≠ v) {A : List V} (hnd : A.Nodup) (hlen : A.length = t-1)
    (ha : ∀ a, a ∈ A → compl G u a ∧ compl G v a) :
    ∃ W : List V, W.Nodup ∧ W.length = t+1 ∧ Peel G W := by
  classical
  have hp := peel_small hnof A hnd (by omega)
  have huA : u ∉ A := fun h => (ha u h).1.1 rfl
  have hvA : v ∉ A := fun h => (ha v h).2.1 rfl
  have hu0 : ∀ a, a ∈ A → ¬G u a := fun a h => (ha a h).1.2
  have hv0 : ∀ a, a ∈ A → ¬G v a := fun a h => (ha a h).2.2
  obtain ⟨x,hxu,hxv,hx⟩ := no_twins hs (by omega : 2 < t) hnof huv
  by_cases huvG : G u v
  · rcases hx with ⟨hux,hnvx⟩ | ⟨hvx,hnux⟩
    · have hxA : x ∉ A := fun h => hu0 x h hux
      refine ⟨u::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,Ne.symm hxu,huA,hxA,hnd]
      · have p2 := peel_cons hp (u := u) (x := x) (by simp [Ne.symm hxu,huA]) hux hu0
        exact peel_cons p2 (u := v) (x := u) (by simp [Ne.symm huv,Ne.symm hxv,hvA]) (hs huvG)
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnvx
            · exact hv0 a hem)
    · have hxA : x ∉ A := fun h => hv0 x h hvx
      refine ⟨v::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,Ne.symm hxv,hvA,hxA,hnd]
      · have p2 := peel_cons hp (u := v) (x := x) (by simp [Ne.symm hxv,hvA]) hvx hv0
        exact peel_cons p2 (u := u) (x := v) (by simp [huv,Ne.symm hxu,huA]) huvG
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnux
            · exact hu0 a hem)
  · rcases hx with ⟨hux,hnvx⟩ | ⟨hvx,hnux⟩
    · obtain ⟨y,hyv,hvy⟩ := no_isolate hs (by omega : 1 < t) hnof v
      have hyu : y ≠ u := fun he => huvG (hs (he ▸ hvy))
      have hyx : y ≠ x := fun he => hnvx (he ▸ hvy)
      have hxA : x ∉ A := fun h => hu0 x h hux
      have hyA : y ∉ A := fun h => hv0 y h hvy
      refine ⟨y::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,hyx,hyA,hxA,hnd]
      · have p2 := peel_cons hp (u := u) (x := x) (by simp [Ne.symm hxu,huA]) hux hu0
        exact peel_cons p2 (u := v) (x := y) (by simp [Ne.symm hyv,Ne.symm hxv,hvA]) hvy
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnvx
            · exact hv0 a hem)
    · obtain ⟨y,hyu,huy⟩ := no_isolate hs (by omega : 1 < t) hnof u
      have hyv : y ≠ v := fun he => huvG (he ▸ huy)
      have hyx : y ≠ x := fun he => hnux (he ▸ huy)
      have hxA : x ∉ A := fun h => hv0 x h hvx
      have hyA : y ∉ A := fun h => hu0 y h huy
      refine ⟨y::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,hyx,hyA,hxA,hnd]
      · have p2 := peel_cons hp (u := v) (x := x) (by simp [Ne.symm hxv,hvA]) hvx hv0
        exact peel_cons p2 (u := u) (x := y) (by simp [Ne.symm hyu,Ne.symm hxu,huA]) huy
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnux
            · exact hu0 a hem)

theorem at_codegree {G : Graph V} (hs : Sym G) {t : Nat} (ht : 3 ≤ t)
    (ha : At G t) : Bound (compl G) (t-2) := by
  intro u v huv L hd hc
  apply Classical.byContradiction
  intro h
  have hlong : t-1 ≤ L.length := by omega
  let A := L.take (t-1)
  have hsub := List.take_sublist (t-1) L
  have hlenA : A.length = t-1 := by simp [A,List.length_take,Nat.min_eq_left hlong]
  obtain ⟨W,hw,hl,hp⟩ := two_force_extension_small hs ht ha.2.1 huv (hsub.nodup hd) hlenA (fun a ha => hc a (hsub.subset ha))
  have := ha.2.2.2 W hw hp
  omega

theorem at_noiso {G : Graph V} (hs : Sym G) {t : Nat} (ht : 2 ≤ t) (ha : At G t) : NoIso G := by
  intro v
  obtain ⟨u,hu,hg⟩ := no_isolate hs (by omega : 1 < t) ha.2.1 v
  exact ⟨u,hu,hs hg⟩

theorem at_twinfree {G : Graph V} {t : Nat} (ht : 3 ≤ t) (ha : At G t) : TwinFree (compl G) := by
  intro a b htwin
  have hab := htwin.1
  exact ha.2.1 [a,b] (by simp [hab]) (by simp; omega) ((pair_fort hab).mpr (twin_compl.mp htwin))

-- Local conditions, valid without assuming connectivity.
def Active (G : Graph V) (x : V) : Prop := ∃ y, y ≠ x ∧ G y x

def Gap1 (G : Graph V) : Prop :=
  (∃ x, ¬ Active G x) ∧ (∃ x, Active G x) ∧
  ∀ x y, x ≠ y → Active G x → Active G y → G x y

def Gap2 (G : Graph V) : Prop := NoIso G ∧ Deg (compl G) 1 ∧ WedgeTwin (compl G)

def Gap3 (G : Graph V) : Prop := NoIso G ∧ TwinFree (compl G) ∧ Bound (compl G) 1

def Gap4 (G : Graph V) : Prop := NoIso G ∧ TwinFree (compl G) ∧ Bound (compl G) 2 ∧
  ¬ Bound (compl G) 1 ∧ TripleWitness (compl G)

theorem singleton_peel {G : Graph V} {v : V} (h : Active G v) : Peel G [v] := by
  obtain ⟨u,hu,hg⟩ := h
  exact peel_cons (W := []) Peel.nil (by simpa using hu) hg (by simp)

theorem active_of_peel {G : Graph V} {W : List V} (hp : Peel G W) {v : V} (hv : v ∈ W) : Active G v := by
  apply Classical.byContradiction
  intro h
  apply peel_no_fort hp ((singleton_fort v).mpr h)
  intro w hw
  have he : w = v := by simpa using hw
  exact he.symm ▸ hv

theorem at_one_iff {G : Graph V} (hs : Sym G) : At G 1 ↔ Gap1 G := by
  constructor
  · intro h
    obtain ⟨A,hA,hAl,hAf⟩ := h.1
    obtain ⟨a,rfl⟩ := List.length_eq_one_iff.mp hAl
    obtain ⟨B,hB,hBl,hBp⟩ := h.2.2.1
    obtain ⟨b,rfl⟩ := List.length_eq_one_iff.mp hBl
    refine ⟨⟨a,(singleton_fort a).mp hAf⟩,⟨b,active_of_peel hBp (by simp)⟩,?_⟩
    intro u v huv hu hv
    apply Classical.byContradiction
    intro hng
    obtain ⟨x,hxu,hg⟩ := hu
    have hux : G u x := hs hg
    have hxv : x ≠ v := fun e => hng (e ▸ hux)
    have hp : Peel G [x,v] := peel_cons (singleton_peel hv) (by simp [Ne.symm hxu,huv]) hux (by
      intro y hy
      have e : y = v := by simpa using hy
      exact e.symm ▸ hng)
    have hh := h.2.2.2 [x,v] (by simp [hxv]) hp
    simp at hh
  · rintro ⟨⟨a,ha⟩,⟨b,hb⟩,hc⟩
    refine ⟨⟨[a],by simp,by simp,(singleton_fort a).mpr ha⟩,?_,⟨[b],by simp,by simp,singleton_peel hb⟩,?_⟩
    · intro W hd hl hf
      have he : W = [] := List.eq_nil_of_length_eq_zero (by omega)
      exact hf.1 he
    · intro W hd hp
      apply Classical.byContradiction
      intro hn
      have hn' : W ≠ [] := List.length_pos_iff.mp (by omega)
      obtain ⟨u,x,hf,hp'⟩ := first_force hn' hp
      have hl := List.length_erase_of_mem hf.2.1
      have hr : W.erase x ≠ [] := List.length_pos_iff.mp (by omega)
      obtain ⟨y,ys,hy⟩ := List.exists_cons_of_ne_nil hr
      have hy' : y ∈ W.erase x := by rw [hy]; simp
      have hc' := force_compl hf hd hy'
      have hu : Active G u := ⟨x,Ne.symm (fun e => hf.1 (e ▸ hf.2.1)),hs hf.2.2.1⟩
      exact hc'.2 (hc u y hc'.1 hu (active_of_peel hp' hy'))

theorem twin_exists_of_edge {H : Graph V} (hs : Sym H) (hir : Irrefl H)
    (hw : WedgeTwin H) {u v : V} (huv : H u v) : ∃ a b, Twin H a b := by
  classical
  have hne : u ≠ v := fun e => hir u (e ▸ huv)
  by_cases hu : ∃ x, x ≠ v ∧ H u x
  · obtain ⟨x,hx,hux⟩ := hu
    exact ⟨v,x,hw u v x (Ne.symm hx) huv hux⟩
  by_cases hv : ∃ x, x ≠ u ∧ H v x
  · obtain ⟨x,hx,hvx⟩ := hv
    exact ⟨u,x,hw v u x (Ne.symm hx) (hs huv) hvx⟩
  refine ⟨u,v,hne,?_⟩
  intro x hxu hxv
  constructor
  · intro hxu'
    exact False.elim (hu ⟨x,hxv,hs hxu'⟩)
  · intro hxv'
    exact False.elim (hv ⟨x,hxu,hs hxv'⟩)

theorem at_two_iff {G : Graph V} (hs : Sym G) : At G 2 ↔ Gap2 G := by
  constructor
  · intro ha
    have hi := at_noiso hs (by decide : 2 ≤ 2) ha
    obtain ⟨W,hd,hl,hp⟩ := ha.2.2.1
    refine ⟨hi,deg_from_peel hd hp (by omega : W.length = 1+1),?_⟩
    intro u a b hab hua hub
    apply Classical.byContradiction
    intro hnt
    have hnf : ¬ Fort G [a,b] := fun hf => hnt (twin_compl.mpr ((pair_fort hab).mp hf))
    obtain ⟨w,z,hf⟩ := unique_witness (by simp : [a,b] ≠ []) hnf
    have hp' : Peel G [a,b] := by
      apply Peel.step hf
      have hlen := List.length_erase_of_mem hf.2.1
      exact peel_small (no_small2 hi) _ ((by simp [hab] : ([a,b] : List V).Nodup).erase z) (by simp at hlen; omega)
    obtain ⟨T,ht,htl,htp⟩ := extend_peel hs hi (u := u) (L := [a,b]) (by simp [hab]) hp' (by
      intro x hx
      rcases (show x = a ∨ x = b by simpa using hx) with e | e <;> subst x <;> assumption)
    have hh := ha.2.2.2 T ht htp
    simp at htl
    omega
  · rintro ⟨hi,⟨u,L,hL,hLl,hLh⟩,hw⟩
    obtain ⟨v,rfl⟩ := List.length_eq_one_iff.mp hLl
    have huv := hLh v (by simp)
    obtain ⟨a,b,ht⟩ := twin_exists_of_edge (compl_sym hs) (compl_irrefl G) hw huv
    obtain ⟨W,hW,hWl,hWp⟩ := extend_peel hs hi hL (singleton_peel (hi v)) hLh
    refine ⟨⟨[a,b],by simp [ht.1],by simp,(pair_fort ht.1).mpr (twin_compl.mp ht)⟩,no_small2 hi,⟨W,hW,by simpa using hWl,hWp⟩,?_⟩
    intro T hd hp
    apply Classical.byContradiction
    intro hn
    obtain ⟨x,y,hf,hp'⟩ := first_force (List.length_pos_iff.mp (by omega)) hp
    have hl := List.length_erase_of_mem hf.2.1
    let R := (T.erase y).take 2
    have hr := List.take_sublist 2 (T.erase y)
    have hrd := hr.nodup (hd.erase y)
    have hrl : R.length = 2 := by simp [R,List.length_take,Nat.min_eq_left (show 2 ≤ (T.erase y).length by omega)]
    obtain ⟨c,d,hR⟩ := length_two_list hrl
    have hcd : c ≠ d := by change R.Nodup at hrd; rw [hR] at hrd; simpa using hrd
    have hc : c ∈ T.erase y := hr.subset (by change c ∈ R; rw [hR]; simp)
    have hd' : d ∈ T.erase y := hr.subset (by change d ∈ R; rw [hR]; simp)
    have hf' := (pair_fort hcd).mpr (twin_compl.mp (hw x c d hcd (force_compl hf hd hc) (force_compl hf hd hd')))
    exact peel_no_fort hp' hf' (by intro z hz; apply hr.subset; change z ∈ R; rwa [hR])

theorem deg2_of_twinfree {H : Graph V} (hs : Sym H) (hir : Irrefl H)
    (ht : TwinFree H) {a b : V} (hab : a ≠ b) : Deg H 2 := by
  classical
  apply Classical.byContradiction
  intro hn
  have atMostOne : ∀ u v w, H u v → H u w → v = w := by
    intro u v w hv hw
    by_cases he : v = w
    · exact he
    · exfalso
      exact hn ⟨u,[v,w],by simp [he],by simp,by
        intro x hx
        rcases (show x = v ∨ x = w by simpa using hx) with e | e <;> subst x <;> assumption⟩
  by_cases h : ∃ u v, H u v
  · obtain ⟨u,v,huv⟩ := h
    have hne : u ≠ v := fun e => hir u (e ▸ huv)
    exact ht u v ⟨hne,by
      intro x hxu hxv
      constructor
      · intro hxu'
        exact False.elim (hxv (atMostOne u x v (hs hxu') huv))
      · intro hxv'
        exact False.elim (hxu (atMostOne v x u (hs hxv') (hs huv)))⟩
  · exact ht a b ⟨hab,by
      intro x _ _
      constructor
      · intro hx; exact False.elim (h ⟨x,a,hx⟩)
      · intro hx; exact False.elim (h ⟨x,b,hx⟩)⟩

theorem no_external_common {H : Graph V} (hb : Bound H 1) {u v w x : V}
    (huv : u ≠ v) (hwx : w ≠ x) (huw : H u w) (hvw : H v w) : ¬ (H u x ∧ H v x) := by
  intro h
  have hh := hb u v huv [w,x] (by simp [hwx]) (by
    intro y hy
    rcases (show y = w ∨ y = x by simpa using hy) with e | e
    · subst y; exact ⟨huw,hvw⟩
    · subst y; exact h)
  simp at hh

theorem length_three_list {W : List V} (h : W.length = 3) : ∃ a b c, W = [a,b,c] := by
  cases W with
  | nil => simp at h
  | cons a T =>
    have ht : T.length = 2 := by simp at h; omega
    obtain ⟨b,c,rfl⟩ := length_two_list ht
    exact ⟨a,b,c,rfl⟩

theorem fort_three_from_pairs {G : Graph V} {W : List V} (hd : W.Nodup) (hl : W.length = 3)
    (hc : ∀ u v x, u ∈ W → v ∈ W → u ≠ v → x ∉ W → ¬ (compl G x u ∧ compl G x v)) : Fort G W := by
  apply Classical.byContradiction
  intro hf
  obtain ⟨x,y,hforce⟩ := unique_witness (List.length_pos_iff.mp (by omega)) hf
  have hlen : (W.erase y).length = 2 := by have := List.length_erase_of_mem hforce.2.1; omega
  obtain ⟨u,v,he⟩ := length_two_list hlen
  have hd' := hd.erase y
  rw [he] at hd'
  have huv : u ≠ v := by simpa using hd'
  have hu : u ∈ W.erase y := by rw [he]; simp
  have hv : v ∈ W.erase y := by rw [he]; simp
  exact hc u v x (List.mem_of_mem_erase hu) (List.mem_of_mem_erase hv) huv hforce.1
    ⟨force_compl hforce hd hu,force_compl hforce hd hv⟩

theorem three_fort {G : Graph V} (hs : Sym G) (hb : Bound (compl G) 1)
    (hdg : Deg (compl G) 2) : ∃ W : List V, W.Nodup ∧ W.length = 3 ∧ Fort G W := by
  classical
  let H := compl G
  have hS : Sym H := compl_sym hs
  have hir : Irrefl H := compl_irrefl G
  by_cases htri : ∃ a b c, H a b ∧ H b c ∧ H c a
  · obtain ⟨a,b,c,hab,hbc,hca⟩ := htri
    have hne1 : a ≠ b := hab.1
    have hne2 : b ≠ c := hbc.1
    have hne3 : a ≠ c := Ne.symm hca.1
    have hd : ([a,b,c] : List V).Nodup := by simp [hne1,hne2,hne3]
    refine ⟨[a,b,c],hd,by simp,fort_three_from_pairs hd (by simp) ?_⟩
    intro u v x hu hv huv hx
    have hx' : x ≠ a ∧ x ≠ b ∧ x ≠ c := by simpa using hx
    have hu' : u = a ∨ u = b ∨ u = c := by simpa using hu
    have hv' : v = a ∨ v = b ∨ v = c := by simpa using hv
    rcases hu' with e|e|e <;> rcases hv' with f|f|f <;> subst u <;> subst v
    · exact False.elim (huv rfl)
    · intro h
      exact no_external_common hb hne1 (Ne.symm hx'.2.2) (hS hca) hbc ⟨hS h.1,hS h.2⟩
    · intro h
      exact no_external_common hb hne3 (Ne.symm hx'.2.1) hab (hS hbc) ⟨hS h.1,hS h.2⟩
    · intro h
      exact no_external_common hb (Ne.symm hne1) (Ne.symm hx'.2.2) hbc (hS hca) ⟨hS h.1,hS h.2⟩
    · exact False.elim (huv rfl)
    · intro h
      exact no_external_common hb hne2 (Ne.symm hx'.1) (hS hab) hca ⟨hS h.1,hS h.2⟩
    · intro h
      exact no_external_common hb (Ne.symm hne3) (Ne.symm hx'.2.1) (hS hbc) hab ⟨hS h.1,hS h.2⟩
    · intro h
      exact no_external_common hb (Ne.symm hne2) (Ne.symm hx'.1) hca (hS hab) ⟨hS h.1,hS h.2⟩
    · exact False.elim (huv rfl)
  · obtain ⟨b,L,hL,hLl,hLh⟩ := hdg
    obtain ⟨a,c,rfl⟩ := length_two_list hLl
    have hba := hLh a (by simp)
    have hbc := hLh c (by simp)
    have hac : a ≠ c := by simpa using hL
    have hab := Ne.symm hba.1
    have hcb := Ne.symm hbc.1
    have hd : ([a,b,c] : List V).Nodup := by simp [hab,hac,hbc.1]
    refine ⟨[a,b,c],hd,by simp,fort_three_from_pairs hd (by simp) ?_⟩
    intro u v x hu hv huv hx
    have hx' : x ≠ a ∧ x ≠ b ∧ x ≠ c := by simpa using hx
    have hu' : u = a ∨ u = b ∨ u = c := by simpa using hu
    have hv' : v = a ∨ v = b ∨ v = c := by simpa using hv
    rcases hu' with e|e|e <;> rcases hv' with f|f|f <;> subst u <;> subst v
    · exact False.elim (huv rfl)
    · intro h; exact htri ⟨b,a,x,hba,hS h.1,h.2⟩
    · intro h; exact no_external_common hb hac (Ne.symm hx'.2.1) (hS hba) (hS hbc) ⟨hS h.1,hS h.2⟩
    · intro h; exact htri ⟨b,a,x,hba,hS h.2,h.1⟩
    · exact False.elim (huv rfl)
    · intro h; exact htri ⟨b,c,x,hbc,hS h.2,h.1⟩
    · intro h; exact no_external_common hb (Ne.symm hac) (Ne.symm hx'.2.1) (hS hbc) (hS hba) ⟨hS h.1,hS h.2⟩
    · intro h; exact htri ⟨b,c,x,hbc,hS h.1,h.2⟩
    · exact False.elim (huv rfl)

theorem at_three_iff {G : Graph V} (hs : Sym G) (hir : Irrefl G) (a : V) : At G 3 ↔ Gap3 G := by
  constructor
  · intro h
    exact ⟨at_noiso hs (by decide : 2 ≤ 3) h,at_twinfree (by decide : 3 ≤ 3) h,at_codegree hs (by decide : 3 ≤ 3) h⟩
  · rintro ⟨hi,ht,hb⟩
    obtain ⟨b,hb',_⟩ := hi a
    have hdg := deg2_of_twinfree (compl_sym hs) (compl_irrefl G) ht hb'
    obtain ⟨W,hW,hWl,hWf⟩ := three_fort hs hb hdg
    obtain ⟨u,L,hL,hLl,hLh⟩ := hdg
    have hp := peel_small (no_small3 hi ht) L hL (by omega)
    obtain ⟨T,hT,hTl,hTp⟩ := extend_peel hs hi hL hp hLh
    exact ⟨⟨W,hW,hWl,hWf⟩,no_small3 hi ht,⟨T,hT,by omega,hTp⟩,fun W hd hp => peel_upper_codegree hb hd hp⟩

theorem common_two {H : Graph V} (hn : ¬ Bound H 1) :
    ∃ u v a b, u ≠ v ∧ a ≠ b ∧ H u a ∧ H u b ∧ H v a ∧ H v b := by
  classical
  apply Classical.byContradiction
  intro h
  apply hn
  intro u v huv L hd hc
  apply Classical.byContradiction
  intro hlen
  let R := L.take 2
  have hsub := List.take_sublist 2 L
  have hRd : R.Nodup := hsub.nodup hd
  have hRl : R.length = 2 := by simp [R,List.length_take,Nat.min_eq_left (show 2 ≤ L.length by omega)]
  obtain ⟨a,b,hR⟩ := length_two_list hRl
  have hab : a ≠ b := by rw [hR] at hRd; simpa using hRd
  have ha := hc a (hsub.subset (by change a ∈ R; rw [hR]; simp))
  have hb := hc b (hsub.subset (by change b ∈ R; rw [hR]; simp))
  exact h ⟨u,v,a,b,huv,hab,ha.1,hb.1,ha.2,hb.2⟩

theorem four_fort {G : Graph V} (hs : Sym G) (hb : Bound (compl G) 2)
    (hn : ¬ Bound (compl G) 1) : ∃ W : List V, W.Nodup ∧ W.length = 4 ∧ Fort G W := by
  classical
  obtain ⟨u,v,a,b,huv,hab,hua,hub,hva,hvb⟩ := common_two hn
  let W := [u,v,a,b]
  have hd : W.Nodup := by simp [W,huv,hab,hua.1,hub.1,hva.1,hvb.1]
  refine ⟨W,hd,by simp [W],?_⟩
  apply Classical.byContradiction
  intro hf
  obtain ⟨x,y,hforce⟩ := unique_witness (by simp [W]) hf
  have hH : ∀ z, z ∈ W → z ≠ y → compl G x z := by
    intro z hz hzy
    exact ⟨fun e => hforce.1 (e ▸ hz),fun e => hzy (hforce.2.2.2 z hz e)⟩
  have hsH := compl_sym hs
  have hnab : x ∉ [a,b] := by intro hx; apply hforce.1; simp [W] at *; exact Or.inr (Or.inr hx)
  have hnuv : x ∉ [u,v] := by intro hx; apply hforce.1; simp [W] at *; rcases hx with e|e; exact Or.inl e; exact Or.inr (Or.inl e)
  have hsat1 := saturated hb huv (L := [a,b]) (by simp [hab]) (by simp) (by
    intro z hz
    rcases (show z = a ∨ z = b by simpa using hz) with e | e <;> subst z <;> exact ⟨by assumption,by assumption⟩) hnab
  have hsat2 := saturated hb hab (L := [u,v]) (by simp [huv]) (by simp) (by
    intro z hz
    rcases (show z = u ∨ z = v by simpa using hz) with e | e <;> subst z
    · exact ⟨hsH hua,hsH hub⟩
    · exact ⟨hsH hva,hsH hvb⟩) hnuv
  rcases (show y = u ∨ y = v ∨ y = a ∨ y = b by simpa [W] using hforce.2.1) with e|e|e|e <;> subst y
  · exact hsat2 ⟨hsH (hH a (by simp [W]) (Ne.symm hua.1)),hsH (hH b (by simp [W]) (Ne.symm hub.1))⟩
  · exact hsat2 ⟨hsH (hH a (by simp [W]) (Ne.symm hva.1)),hsH (hH b (by simp [W]) (Ne.symm hvb.1))⟩
  · exact hsat1 ⟨hsH (hH u (by simp [W]) hua.1),hsH (hH v (by simp [W]) hva.1)⟩
  · exact hsat1 ⟨hsH (hH u (by simp [W]) hub.1),hsH (hH v (by simp [W]) hvb.1)⟩

theorem deg3_of_common_two {H : Graph V} (hs : Sym H) (ht : TwinFree H) (hn : ¬ Bound H 1) : Deg H 3 := by
  classical
  obtain ⟨u,v,a,b,huv,hab,hua,hub,hva,hvb⟩ := common_two hn
  apply Classical.byContradiction
  intro hnd
  have hmax : ∀ w x y z, x ≠ y → z ≠ x → z ≠ y → H w x → H w y → ¬ H w z := by
    intro w x y z hxy hzx hzy hx hy hz
    exact hnd ⟨w,[z,x,y],by simp [hxy,hzx,hzy],by simp,by
      intro q hq
      rcases (show q = z ∨ q = x ∨ q = y by simpa using hq) with e|e|e <;> subst q <;> assumption⟩
  apply ht u v
  refine ⟨huv,?_⟩
  intro x hxu hxv
  by_cases hxa : x = a
  · subst x; exact ⟨fun _ => hs hva,fun _ => hs hua⟩
  by_cases hxb : x = b
  · subst x; exact ⟨fun _ => hs hvb,fun _ => hs hub⟩
  constructor
  · intro hx; exact False.elim (hmax u a b x hab hxa hxb hua hub (hs hx))
  · intro hx; exact False.elim (hmax v a b x hab hxa hxb hva hvb (hs hx))

theorem at_four_iff {G : Graph V} (hs : Sym G) (hir : Irrefl G) : At G 4 ↔ Gap4 G := by
  constructor
  · intro h
    refine ⟨at_noiso hs (by decide : 2 ≤ 4) h,at_twinfree (by decide : 3 ≤ 4) h,at_codegree hs (by decide : 3 ≤ 4) h,?_,?_⟩
    · intro hb
      obtain ⟨W,hW,hWl,hWp⟩ := h.2.2.1
      have hh := peel_upper_codegree hb hW hWp
      omega
    · exact (triple_witness_iff hir).mpr (by intro W hd hl; exact h.2.1 W hd (by omega))
  · rintro ⟨hi,ht,hb,hn,hw⟩
    obtain ⟨W,hW,hWl,hWf⟩ := four_fort hs hb hn
    obtain ⟨u,L,hL,hLl,hLh⟩ := deg3_of_common_two (compl_sym hs) ht hn
    have hp := peel_small (no_small4 hir hi ht hw) L hL (by omega)
    obtain ⟨T,hT,hTl,hTp⟩ := extend_peel hs hi hL hp hLh
    exact ⟨⟨W,hW,hWl,hWf⟩,no_small4 hir hi ht hw,⟨T,hT,by omega,hTp⟩,fun W hd hp => peel_upper_codegree hb hd hp⟩

-- Complete exact recognition, with no connectedness assumption. All predicates
-- refer only to adjacency on at most five vertices (codegree caps, twins,
-- triple witness, and the clique of nonisolated vertices).
theorem classification {n k : Nat} (hn : 0 < n) {G : Graph (Fin n)} (hs : Sym G) (hir : Irrefl G) :
    EqualAt G k ↔ k ≤ n ∧
      ((n-k = 1 ∧ Gap1 G) ∨ (n-k = 2 ∧ Gap2 G) ∨
       (n-k = 3 ∧ Gap3 G) ∨ (n-k = 4 ∧ Gap4 G)) := by
  rw [equalAt_iff]
  constructor
  · rintro ⟨hk,ha⟩
    have hb := at_bounds hs hir ha
    have ht : n-k = 1 ∨ n-k = 2 ∨ n-k = 3 ∨ n-k = 4 := by omega
    refine ⟨hk,?_⟩
    rcases ht with e|e|e|e
    · exact Or.inl ⟨e,(at_one_iff hs).mp (e ▸ ha)⟩
    · exact Or.inr (Or.inl ⟨e,(at_two_iff hs).mp (e ▸ ha)⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨e,(at_three_iff hs hir ⟨0,hn⟩).mp (e ▸ ha)⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨e,(at_four_iff hs hir).mp (e ▸ ha)⟩))
  · rintro ⟨hk,h⟩
    refine ⟨hk,?_⟩
    rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
    · rw [e]; exact (at_one_iff hs).mpr h
    · rw [e]; exact (at_two_iff hs).mpr h
    · rw [e]; exact (at_three_iff hs hir ⟨0,hn⟩).mpr h
    · rw [e]; exact (at_four_iff hs hir).mpr h

#print axioms equalAt_iff
#print axioms at_bounds
#print axioms peel_upper_codegree
#print axioms at_one_iff
#print axioms at_two_iff
#print axioms at_three_iff
#print axioms at_four_iff
#print axioms classification
end Classification80
