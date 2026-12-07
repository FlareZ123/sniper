import SimisFlatten9

/-! A degreewise criterion: squarefree threshold truncations plus local
alignment of arbitrary monotone capacity profiles. -/
namespace SimisCriterion9
open SimisFlatten9

set_option maxHeartbeats 1500000

abbrev Cap := Nat → Nat → Nat

def Good (C : Cap) : Prop :=
  (∀ i, C i 0 = 0) ∧ (∀ i u v, 0 < u → u ≤ v → C i v ≤ C i u)

def profCut (cs : List Nat) (C : Cap) (r : Vec) : Nat := sm cs (fun i => C i (r i))

def profCuts (cs : List Nat) (rs : List Vec) (C : Cap) (k : Nat) : Prop :=
  ∀ r ∈ rs, k ≤ profCut cs C r

def floorProfile (a : Vec) : Cap := fun i w => a i / w

theorem floor_good (a : Vec) : Good (floorProfile a) := by
  refine ⟨?_, ?_⟩
  · intro i; simp [floorProfile]
  · intro i u v hu huv; exact Nat.div_le_div_left huv hu

theorem prof_split {cs : List Nat} {p : Nat} (hp : p ∈ cs) (C : Cap) (r : Vec) :
    profCut cs C r = C p (r p) + profCut (cs.erase p) C r := by
  unfold profCut
  rw [sm_perm (List.perm_cons_erase hp)]; rfl

-- A common row simultaneously realizes the largest threshold and the
-- largest deficit among the positive-deficit rows. Absence is explicit.
def Aligned (cs : List Nat) (rs : List Vec) (k p : Nat) (C : Cap) : Prop :=
  (∀ r ∈ rs, k ≤ profCut (cs.erase p) C r) ∨
    ∃ r ∈ rs, 0 < r p ∧ profCut (cs.erase p) C r < k ∧
      ∀ s ∈ rs, profCut (cs.erase p) C s < k →
        s p ≤ r p ∧ profCut (cs.erase p) C r ≤ profCut (cs.erase p) C s

def AlignAt (cs : List Nat) (rs : List Vec) (k : Nat) : Prop :=
  ∀ p ∈ cs, ∀ C : Cap, Good C →
    (∀ r ∈ rs, r p = 0 → k ≤ profCut (cs.erase p) C r) → Aligned cs rs k p C

-- First prove alignment for literal integer floor profiles, by saturation.
theorem floor_alignment {cs : List Nat} {rs : List Vec} {k p : Nat}
    (hn : cs.Nodup) (hp : p ∈ cs) (h : EqualAt cs rs k) (a : Vec)
    (habs : ∀ r ∈ rs, r p = 0 → k ≤ cut (cs.erase p) r a) :
    Aligned cs rs k p (floorProfile a) := by
  let rest := cs.erase p
  let M := maxNeed rest p a k rs
  have hrest : p ∉ rest := hn.not_mem_erase
  let b := put p a M
  have hc : cuts cs rs b k := by
    intro r hr
    rw [cut_split hp, cut_put_rest hrest]
    simp only [b, put_here]
    by_cases hw : r p=0
    · simpa [hw] using habs r hr hw
    · have hneed := need_le_max (rest:=rest) (p:=p) (a:=a) (k:=k) hr
      change r p * (k-cut rest r a) ≤ M at hneed
      have hd : k-cut rest r a ≤ M/r p :=
        (Nat.le_div_iff_mul_le (by omega : 0 < r p)).2 (by simpa [Nat.mul_comm] using hneed)
      omega
  by_cases hm : M=0
  · left
    intro r hr
    change k ≤ cut rest r a
    by_cases hw : r p=0
    · exact habs r hr hw
    · have hh := need_le_max (rest:=rest) (p:=p) (a:=a) (k:=k) hr
      change r p * (k-cut rest r a) ≤ M at hh
      rw [hm] at hh
      have hz : r p * (k-cut rest r a)=0 := by omega
      have hz' := Nat.mul_eq_zero.mp hz
      omega
  · obtain ⟨r, hr, he⟩ := maxNeed_attained (rest:=rest) (p:=p) (a:=a) (k:=k) (rs:=rs) (by omega : 0 < M)
    let w := r p
    let d := k-cut rest r a
    have hwd : w*d=M := he
    have hw : 0 < w := by
      by_cases hw : w=0
      · simp [hw] at hwd; omega
      · omega
    have hdpos : 0 < d := by
      by_cases hd : d=0
      · simp [hd] at hwd; omega
      · omega
    obtain ⟨xs, hk, hh, hf⟩ := h b hc
    have hfrest : ∀ i ∈ rest, coordSum xs i ≤ a i := by
      intro i hi
      have hi' := List.mem_of_mem_erase hi
      have hne : i ≠ p := fun e => hrest (e ▸ hi)
      simpa [b, put, hne] using hf i hi'
    have hfp : coordSum xs p ≤ M := by simpa [b] using hf p hp
    have hd := deficit_le_highCount hp (fun x hx => hh x hx r hr) hfrest
    rw [hk] at hd
    have hs := saturation (p:=p) (w:=w) (d:=d) hw hd (by simpa [hwd] using hfp)
    right
    refine ⟨r, hr, hw, ?_, ?_⟩
    · change cut rest r a < k
      dsimp [d] at hdpos; omega
    · intro s hsr hact
      change cut rest s a < k at hact
      change s p ≤ w ∧ cut rest r a ≤ cut rest s a
      have hpos : 0 < s p := by
        by_cases he : s p=0
        · have hz := habs s hsr he
          change k ≤ cut rest s a at hz
          omega
        · omega
      have hds := deficit_le_highCount hp (fun x hx => hh x hx s hsr) hfrest
      rw [hk] at hds
      change k-cut rest s a ≤ highCount xs p (s p) at hds
      have hle : s p ≤ w := by
        by_cases hnle : s p ≤ w
        · exact hnle
        · have hz : highCount xs p (s p)=0 := by
            unfold highCount
            rw [← sm_zero xs]
            apply sm_congr
            intro x hx
            rcases hs.2 x hx with hxz|hxe
            · simp [hxz, high, show ¬ s p ≤ 0 by omega]
            · simp [hxe, high, hnle]
          omega
      have hcount : highCount xs p (s p) = highCount xs p w := by
        unfold highCount
        apply sm_congr
        intro x hx
        rcases hs.2 x hx with hz|he
        · simp [hz, high, show ¬ s p ≤ 0 by omega, show ¬ w ≤ 0 by omega]
        · simp [he, high, hle]
      rw [hcount, hs.1] at hds
      dsimp [d] at hds
      exact ⟨hle, by omega⟩

-- Any monotone integer profile can be realized on the finite row weights
-- as literal floor quotients after a positive monotone reparameterization.
def maxWeight (rs : List Vec) (i : Nat) : Nat :=
  rs.foldr (fun r b => max (r i) b) 0

theorem maxWeight_ge {rs : List Vec} {i : Nat} {r : Vec} (hr : r ∈ rs) :
    r i ≤ maxWeight rs i := by
  induction rs with
  | nil => simp at hr
  | cons s rs ih =>
    rw [List.mem_cons] at hr
    simp only [maxWeight, List.foldr_cons]
    rcases hr with rfl|hr
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hr) (Nat.le_max_right _ _)

def repScale (rs : List Vec) (C : Cap) (i : Nat) : Nat :=
  (maxWeight rs i + 1)*(C i 1 + 1)*(C i 1 + 1)

def repWeight (N : Nat) (c : Nat → Nat) (t : Nat) : Nat :=
  if t=0 then 0 else N/(c t+1)+t

@[simp] theorem rep_zero (N : Nat) (c : Nat → Nat) : repWeight N c 0=0 := by simp [repWeight]

theorem rep_pos (N : Nat) (c : Nat → Nat) (t : Nat) (ht : 0<t) : 0<repWeight N c t := by
  simp only [repWeight, show t≠0 by omega, ite_false]
  exact Nat.lt_of_lt_of_le ht (Nat.le_add_left _ _)

theorem rep_mono (N : Nat) (c : Nat → Nat)
    (hm : ∀ u v, 0<u → u≤v → c v≤c u) (u v : Nat) (huv : u≤v) :
    repWeight N c u≤repWeight N c v := by
  by_cases hu : u=0
  · simp [hu]
  · have hv : v≠0 := by omega
    simp only [repWeight, hu, hv, ite_false]
    have hc := hm u v (by omega) huv
    have hd : N/(c u+1)≤N/(c v+1) := Nat.div_le_div_left (by omega) (by omega)
    omega

theorem rep_floor {N t c : Nat} (ht : 0<t) (hbig : c*t*(c+1)≤N) :
    N/(N/(c+1)+t)=c := by
  let q := N/(c+1)
  change N/(q+t)=c
  have hq : c*t≤q := (Nat.le_div_iff_mul_le (by omega : 0<c+1)).2 hbig
  have hqt : 0<q+t := by omega
  have hlow : c*(q+t)≤N := by
    have h1 := Nat.add_le_add_left hq (c*q)
    have h2 := Nat.div_mul_le_self N (c+1)
    change q*(c+1)≤N at h2
    rw [Nat.mul_add, Nat.mul_one] at h2
    rw [Nat.mul_comm q c] at h2
    rw [Nat.mul_add]
    omega
  have hhigh : N<(c+1)*(q+t) := by
    have h1 := Nat.div_add_mod N (c+1)
    have h2 := Nat.mod_lt N (by omega : 0<c+1)
    have h3 := Nat.mul_le_mul_left (c+1) (show 1≤t by omega)
    simp only [Nat.mul_one] at h3
    rw [Nat.mul_add]
    change (c+1)*q+N%(c+1)=N at h1
    omega
  apply Nat.le_antisymm
  · have h := (Nat.div_lt_iff_lt_mul hqt).2 hhigh
    omega
  · exact (Nat.le_div_iff_mul_le hqt).2 hlow

theorem rep_at_row {rs : List Vec} {C : Cap} (hC : Good C) (i : Nat) {r : Vec} (hr : r ∈ rs) :
    repScale rs C i / repWeight (repScale rs C i) (C i) (r i)=C i (r i) := by
  by_cases hw : r i=0
  · simp [hw, hC.1 i]
  · simp only [repWeight, hw, ite_false]
    apply rep_floor (by omega)
    have hc : C i (r i)≤C i 1 := hC.2 i 1 (r i) (by decide) (by omega)
    have ht := maxWeight_ge (i:=i) hr
    unfold repScale
    have h1 : C i (r i)*r i ≤ (C i 1+1)*(maxWeight rs i+1) := Nat.mul_le_mul (by omega) (by omega)
    have h2 := Nat.mul_le_mul h1 (show C i (r i)+1≤C i 1+1 by omega)
    rw [Nat.mul_comm (C i 1+1) (maxWeight rs i+1)] at h2
    exact h2

-- Transform only the other columns: the chosen column's thresholds are
-- unchanged, so the common-row alignment transfers literally.
theorem equality_align {cs : List Nat} {rs : List Vec} {k : Nat}
    (hn : cs.Nodup) (h : EqualAt cs rs k) : AlignAt cs rs k := by
  intro p hp C hC habs
  let rest := cs.erase p
  let N := repScale rs C
  let f := fun i => repWeight (N i) (C i)
  let rs' := rs.map (transform rest f)
  have he : EqualAt cs rs' k := monotone_many hn rest (hn.erase p)
    (fun _ hi => List.mem_of_mem_erase hi) f
    (fun _ _ => rep_zero _ _) (fun _ _ => rep_pos _ _)
    (fun i _ => rep_mono _ _ (hC.2 i)) h
  have hpval (r : Vec) : transform rest f r p = r p := by
    simp [transform, rest, hn.not_mem_erase]
  have hcut (r : Vec) (hr : r ∈ rs) :
      cut rest (transform rest f r) N = profCut rest C r := by
    apply sm_congr
    intro i hi
    simpa [transform, hi, f, N] using rep_at_row hC i hr
  have hh : ∀ r ∈ rs', r p=0 → k≤cut rest r N := by
    intro r hr hz
    obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hr
    rw [hpval] at hz
    rw [hcut s hs]
    exact habs s hs hz
  rcases floor_alignment hn hp he N hh with h0|⟨r, hr, hpos, hd, hall⟩
  · left
    intro r hr
    have hv := h0 (transform rest f r) (List.mem_map.mpr ⟨r,hr,rfl⟩)
    change k≤cut rest (transform rest f r) N at hv
    rwa [hcut r hr] at hv
  · obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hr
    right
    rw [hpval] at hpos
    change cut rest (transform rest f s) N < k at hd
    rw [hcut s hs] at hd
    refine ⟨s, hs, hpos, hd, ?_⟩
    intro u hu hdu
    have hdu' : profCut rest (floorProfile N) (transform rest f u) < k := by
      change cut rest (transform rest f u) N < k
      rwa [hcut u hu]
    have hout := hall (transform rest f u) (List.mem_map.mpr ⟨u,hu,rfl⟩) hdu'
    rw [hpval, hpval] at hout
    change u p≤s p ∧ cut rest (transform rest f s) N≤cut rest (transform rest f u) N at hout
    rwa [hcut s hs, hcut u hu] at hout

-- Step profiles correspond to selecting a single threshold for a variable.
def step (t d : Nat) (w : Nat) : Nat := if 0<w ∧ w≤t then d else 0

def updateCap (p : Nat) (C : Cap) (t d : Nat) : Cap :=
  fun i => if i=p then step t d else C i

theorem step_zero (t d : Nat) : step t d 0=0 := by simp [step]

theorem step_mono (t d u v : Nat) (hu : 0<u) (huv : u≤v) : step t d v≤step t d u := by
  by_cases hv : v≤t
  · have hut : u≤t := Nat.le_trans huv hv
    simp [step, hu, hut, hv, show 0<v by omega]
  · simp [step, hv]

theorem update_good {p t d : Nat} {C : Cap} (hC : Good C) : Good (updateCap p C t d) := by
  refine ⟨?_, ?_⟩
  · intro i; by_cases hi : i=p <;> simp [updateCap, hi, step, hC.1]
  · intro i u v hu huv
    by_cases hi : i=p
    · simpa [updateCap, hi] using step_mono t d u v hu huv
    · simpa [updateCap, hi] using hC.2 i u v hu huv

theorem update_rest {cs : List Nat} {p t d : Nat} {C : Cap} (hn : cs.Nodup) (r : Vec) :
    profCut (cs.erase p) (updateCap p C t d) r=profCut (cs.erase p) C r := by
  apply sm_congr
  intro i hi
  have hne : i≠p := fun h => hn.not_mem_erase (h ▸ hi)
  simp [updateCap, hne]

theorem apply_step {cs : List Nat} {rs : List Vec} {p t d k : Nat} {C : Cap}
    (hn : cs.Nodup) (hp : p∈cs) (hC : Good C)
    (hle : ∀ w, step t d w≤C p w)
    (hcut : ∀ r∈rs, k≤step t d (r p)+profCut (cs.erase p) C r) :
    Good (updateCap p C t d) ∧ profCuts cs rs (updateCap p C t d) k ∧
      (∀ i w, updateCap p C t d i w≤C i w) := by
  refine ⟨update_good hC, ?_, ?_⟩
  · intro r hr
    rw [prof_split hp, update_rest hn]
    simpa [updateCap] using hcut r hr
  · intro i w
    by_cases hi : i=p
    · subst i; simpa [updateCap] using hle w
    · simp [updateCap, hi]

-- A single aligned column can be rounded to a dominated step profile
-- without losing any of the row cut inequalities.
theorem round_one {cs : List Nat} {rs : List Vec} {k p : Nat} {C : Cap}
    (hn : cs.Nodup) (hp : p∈cs) (hC : Good C) (hc : profCuts cs rs C k)
    (ha : AlignAt cs rs k) :
    ∃ t d, Good (updateCap p C t d) ∧ profCuts cs rs (updateCap p C t d) k ∧
      (∀ i w, updateCap p C t d i w≤C i w) := by
  have habs : ∀ r∈rs, r p=0 → k≤profCut (cs.erase p) C r := by
    intro r hr hz
    have h := hc r hr
    rw [prof_split hp, hz, hC.1, Nat.zero_add] at h
    exact h
  rcases ha p hp C hC habs with h0|⟨r, hr, hw, hact, hall⟩
  · refine ⟨0, 0, apply_step hn hp hC ?_ ?_⟩
    · intro w; simp [step]
    · intro s hs; simpa [step] using h0 s hs
  · let d := k-profCut (cs.erase p) C r
    have h := hc r hr
    rw [prof_split hp] at h
    have hd : d≤C p (r p) := by dsimp [d]; omega
    refine ⟨r p, d, apply_step hn hp hC ?_ ?_⟩
    · intro w
      by_cases hw' : 0<w ∧ w≤r p
      · have hm := hC.2 p w (r p) hw'.1 hw'.2
        simpa [step, hw'] using Nat.le_trans hd hm
      · simp [step, hw']
    · intro s hs
      by_cases hsact : profCut (cs.erase p) C s < k
      · have hspos : 0<s p := by
          by_cases hsz : s p=0
          · have hh := habs s hs hsz; omega
          · omega
        obtain ⟨hst, hsd⟩ := hall s hs hsact
        simp [step, hspos, hst]
        dsimp [d]; omega
      · omega

-- Rounding finitely many distinct columns preserves previous step choices.
theorem round_many {cs : List Nat} {rs : List Vec} {k : Nat} (hn : cs.Nodup)
    (ha : AlignAt cs rs k) (ps : List Nat) (hps : ps.Nodup)
    (hsub : ∀ p∈ps, p∈cs) (C : Cap) (hC : Good C) (hc : profCuts cs rs C k) :
    ∃ C' : Cap, Good C' ∧ profCuts cs rs C' k ∧ (∀ i w, C' i w≤C i w) ∧
      (∀ i, i∉ps → C' i=C i) ∧ (∀ i∈ps, ∃ t d, C' i=step t d) := by
  induction ps generalizing C with
  | nil => exact ⟨C, hC, hc, fun _ _ => Nat.le_refl _, fun _ _ => rfl, by simp⟩
  | cons p ps ih =>
    have hp : p∈cs := hsub p (by simp)
    have hps' := List.nodup_cons.mp hps
    obtain ⟨t,d,hC1,hc1,h1⟩ := round_one hn hp hC hc ha
    obtain ⟨D,hD,hd,h2,hsame,hsteps⟩ := ih hps'.2
      (fun q hq => hsub q (by simp [hq])) (updateCap p C t d) hC1 hc1
    refine ⟨D,hD,hd,fun i w => Nat.le_trans (h2 i w) (h1 i w), ?_, ?_⟩
    · intro i hi
      have hin : i∉ps := fun h => hi (by simp [h])
      have hne : i≠p := fun e => hi (by simp [e])
      rw [hsame i hin]
      simp [updateCap, hne]
    · intro i hi
      rw [List.mem_cons] at hi
      rcases hi with rfl|hi
      · exact ⟨t,d,by rw [hsame i hps'.1]; simp [updateCap]⟩
      · exact hsteps i hi

-- The squarefree threshold truncation keeps a row's variable exactly when
-- its positive weight is no larger than that variable's selected threshold.
def truncRow (T r : Vec) : Vec := fun i => if 0<r i ∧ r i≤T i then 1 else 0

def TruncAt (cs : List Nat) (rs : List Vec) (k : Nat) : Prop :=
  ∀ T : Vec, EqualAt cs (rs.map (truncRow T)) k

-- All cutoff systems inherit equality by making every higher threshold
-- larger than the tested capacity; lower positive weights are set to one.
def truncWeight (T a : Vec) (i w : Nat) : Nat :=
  if w=0 then 0 else if w≤T i then 1 else a i+1

theorem trunc_weight_mono (T a : Vec) (i u v : Nat) (h : u≤v) :
    truncWeight T a i u≤truncWeight T a i v := by
  by_cases hu : u=0
  · simp [truncWeight, hu]
  · have hv : v≠0 := by omega
    by_cases hvt : v≤T i
    · have hut := Nat.le_trans h hvt
      simp [truncWeight, hu, hv, hut, hvt]
    · by_cases hut : u≤T i <;> simp [truncWeight, hu, hv, hut, hvt]

theorem equality_trunc {cs : List Nat} {rs : List Vec} {k : Nat}
    (hn : cs.Nodup) (h : EqualAt cs rs k) : TruncAt cs rs k := by
  intro T a ha
  let f := truncWeight T a
  let rs' := rs.map (transform cs f)
  have he : EqualAt cs rs' k := monotone_many hn cs hn (fun _ hi => hi) f
    (fun i _ => by simp [f,truncWeight])
    (fun i _ w hw => by
      have hnz : w≠0 := by omega
      by_cases hwt : w≤T i <;> simp [f,truncWeight,hnz,hwt])
    (fun i _ => trunc_weight_mono T a i) h
  have hcuts : cuts cs rs' a k := by
    intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    have hcut : cut cs (transform cs f s) a=cut cs (truncRow T s) a := by
      apply sm_congr
      intro i hi
      by_cases hw : s i=0
      · simp [transform, hi, f, truncWeight, hw, truncRow]
      · have hp : 0<s i := by omega
        by_cases ht : s i≤T i
        · simp [transform, hi, f, truncWeight, hw, ht, truncRow, hp]
        · simp [transform, hi, f, truncWeight, hw, ht, truncRow, Nat.div_eq_of_lt (show a i<a i+1 by omega)]
    rw [hcut]
    exact ha _ (List.mem_map.mpr ⟨s,hs,rfl⟩)
  obtain ⟨xs,hk,hh,hf⟩ := he a hcuts
  refine ⟨xs,hk,?_,hf⟩
  intro x hx r hr
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
  obtain ⟨i,hi,hw,hix⟩ := hh x hx (transform cs f s) (List.mem_map.mpr ⟨s,hs,rfl⟩)
  have hxi : x i≤a i := Nat.le_trans (le_sm_of_mem xs (fun x => x i) x hx) (hf i hi)
  have hsp : 0<s i := by
    by_cases hsz : s i=0
    · simp [transform, hi, f, truncWeight, hsz] at hw
    · omega
  have hst : s i≤T i := by
    by_cases hst : s i≤T i
    · exact hst
    · have h' : a i+1≤x i := by simpa [transform, hi, f, truncWeight, show s i≠0 by omega, hst] using hix
      omega
  exact ⟨i,hi,by simp [truncRow,hsp,hst], by simpa [truncRow,hsp,hst,transform,hi,f,truncWeight,show s i≠0 by omega] using hix⟩

-- Conversely, round all profiles, then pack in a squarefree cutoff system
-- and multiply the chosen coordinate levels back into each packed factor.
theorem align_trunc_equality {cs : List Nat} {rs : List Vec} {k : Nat}
    (hn : cs.Nodup) (ha : AlignAt cs rs k) (ht : TruncAt cs rs k) : EqualAt cs rs k := by
  classical
  intro a hac
  obtain ⟨C,hC,hc,hdom,_,hsteps⟩ := round_many hn ha cs hn (fun _ hi => hi)
    (floorProfile a) (floor_good a) hac
  have hs : ∀ i, ∃ t d, i∈cs → C i=step t d := by
    intro i
    by_cases hi : i∈cs
    · obtain ⟨t,d,h⟩ := hsteps i hi
      exact ⟨t,d,fun _ => h⟩
    · exact ⟨0,0,fun h => False.elim (hi h)⟩
  let T : Vec := fun i => Classical.choose (hs i)
  let D : Vec := fun i => Classical.choose (Classical.choose_spec (hs i))
  have hstep (i : Nat) (hi : i∈cs) : C i=step (T i) (D i) :=
    Classical.choose_spec (Classical.choose_spec (hs i)) hi
  have hD : cuts cs (rs.map (truncRow T)) D k := by
    intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    have hh : cut cs (truncRow T s) D=profCut cs C s := by
      apply sm_congr
      intro i hi
      rw [hstep i hi]
      by_cases h : 0<s i ∧ s i≤T i <;> simp [truncRow,step,h]
    rw [hh]
    exact hc s hs
  obtain ⟨xs,hk,hh,hf⟩ := ht T D hD
  let scale : Vec → Vec := fun x i => T i*x i
  refine ⟨xs.map scale, by simp [hk], ?_, ?_⟩
  · intro x hx r hr
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    obtain ⟨i,hi,hw,hiy⟩ := hh y hy (truncRow T r) (List.mem_map.mpr ⟨r,hr,rfl⟩)
    have hrt : 0<r i ∧ r i≤T i := by
      by_cases h : 0<r i ∧ r i≤T i
      · exact h
      · simp [truncRow,h] at hw
    have h1 : 1≤y i := by simpa [truncRow,hrt] using hiy
    have hm : T i≤T i*y i := by simpa using Nat.mul_le_mul_left (T i) h1
    exact ⟨i,hi,hrt.1,Nat.le_trans hrt.2 hm⟩
  · intro i hi
    have hs : coordSum (xs.map scale) i=T i*coordSum xs i := by
      unfold coordSum
      rw [sm_map, ← sm_mul]
    rw [hs]
    have hfit : T i*D i≤a i := by
      by_cases ht0 : T i=0
      · simp [ht0]
      · have htpos : 0<T i := by omega
        have hd := hdom i (T i)
        rw [hstep i hi] at hd
        have hquot : D i≤a i/T i := by simpa [step,htpos,floorProfile] using hd
        simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le htpos).1 hquot
    exact Nat.le_trans (Nat.mul_le_mul_left _ (hf i hi)) hfit

-- Exact degreewise characterization, and hence an all-powers one.
theorem criterion_at {cs : List Nat} {rs : List Vec} {k : Nat} (hn : cs.Nodup) :
    EqualAt cs rs k ↔ AlignAt cs rs k ∧ TruncAt cs rs k :=
  ⟨fun h => ⟨equality_align hn h,equality_trunc hn h⟩,
    fun h => align_trunc_equality hn h.1 h.2⟩

theorem criterion_all {cs : List Nat} {rs : List Vec} (hn : cs.Nodup) :
    (∀ k, 0<k → EqualAt cs rs k) ↔
    (∀ k, 0<k → AlignAt cs rs k) ∧ (∀ k, 0<k → TruncAt cs rs k) := by
  constructor
  · intro h
    exact ⟨fun k hk => (criterion_at hn).1 (h k hk) |>.1,
      fun k hk => (criterion_at hn).1 (h k hk) |>.2⟩
  · intro h k hk
    exact (criterion_at hn).2 ⟨h.1 k hk,h.2 k hk⟩

end SimisCriterion9
#print axioms SimisCriterion9.floor_alignment
#print axioms SimisCriterion9.rep_at_row
#print axioms SimisCriterion9.equality_align
#print axioms SimisCriterion9.round_one
#print axioms SimisCriterion9.round_many
#print axioms SimisCriterion9.equality_trunc
#print axioms SimisCriterion9.align_trunc_equality
#print axioms SimisCriterion9.criterion_at
#print axioms SimisCriterion9.criterion_all
