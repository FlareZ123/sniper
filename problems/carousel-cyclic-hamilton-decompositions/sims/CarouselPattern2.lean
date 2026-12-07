import Std
import CarouselStarter33

namespace CarouselPattern2

/-- The alternating list 0,L-1,1,L-2,..., expressed by its index. -/
def zig (L i : Nat) : Nat := if i%2=0 then i/2 else L-1-i/2

/-- The vertex ordering used in all carousel quotient patterns. -/
def vertex (H i : Nat) : Nat :=
  if i≤H then zig (H+1) i else 2*H-zig H (2*H-i)

def modulus (H : Nat) : Nat := 2*H+1

theorem zig_range {L i : Nat} (hi : i<L) : zig L i<L := by
  unfold zig
  split <;> omega

theorem zig_inj {L i j : Nat} (hi : i<L) (hj : j<L)
    (he : zig L i=zig L j) : i=j := by
  unfold zig at he
  split at he <;> split at he <;> omega

theorem zig_surj {L y : Nat} (hy : y<L) : ∃ i, i<L ∧ zig L i=y := by
  by_cases h : 2*y<L
  · exact ⟨2*y,h,by unfold zig; split <;> omega⟩
  · exact ⟨2*(L-1-y)+1,by omega,by unfold zig; split <;> omega⟩

theorem vertex_range {H i : Nat} (hi : i<modulus H) : vertex H i<modulus H := by
  unfold vertex modulus at *
  split
  · have := zig_range (L := H+1) (i := i) (by omega)
    omega
  · omega

theorem vertex_inj {H i j : Nat} (hi : i<modulus H) (hj : j<modulus H)
    (he : vertex H i=vertex H j) : i=j := by
  unfold vertex at he
  unfold modulus at hi hj
  split at he
  · rename_i hil
    split at he
    · rename_i hjl
      exact zig_inj (by omega) (by omega) he
    · have h1 := zig_range (L := H+1) (i := i) (by omega)
      have h2 := zig_range (L := H) (i := 2*H-j) (by omega)
      omega
  · rename_i hih
    split at he
    · have h1 := zig_range (L := H) (i := 2*H-i) (by omega)
      have h2 := zig_range (L := H+1) (i := j) (by omega)
      omega
    · have h1 := zig_range (L := H) (i := 2*H-i) (by omega)
      have h2 := zig_range (L := H) (i := 2*H-j) (by omega)
      have hh := zig_inj (L := H) (i := 2*H-i) (j := 2*H-j) (by omega) (by omega) (by omega)
      omega

theorem vertex_surj {H y : Nat} (hy : y<modulus H) : ∃ i, i<modulus H ∧ vertex H i=y := by
  unfold modulus at *
  by_cases h : y≤H
  · obtain ⟨i,hi,he⟩ := zig_surj (L := H+1) (y := y) (by omega)
    exact ⟨i,by omega,by simpa [vertex, show i≤H by omega] using he⟩
  · obtain ⟨j,hj,he⟩ := zig_surj (L := H) (y := 2*H-y) (by omega)
    refine ⟨2*H-j,by omega,?_⟩
    unfold vertex
    rw [ite_eq_right (by omega : ¬2*H-j≤H), show 2*H-(2*H-j)=j by omega, he]
    omega

theorem vertex_zero (H : Nat) : vertex H 0=0 := by simp [vertex,zig]

def baseDiff (H i : Nat) : Nat :=
  (vertex H ((i+1)%modulus H)+modulus H-vertex H i)%modulus H

theorem residue_forward {M a b : Nat} (_ha : a<M) (hb : b<M) (hab : a≤b) :
    (b+M-a)%M=b-a := by
  rw [show b+M-a=(b-a)+M by omega]
  simp [Nat.mod_eq_of_lt (by omega : b-a<M)]

theorem residue_backward {M a b : Nat} (ha : a<M) (hba : b<a) :
    (b+M-a)%M=M-(a-b) := by
  rw [show b+M-a=M-(a-b) by omega, Nat.mod_eq_of_lt (by omega)]

theorem zig_step {L i : Nat} (hi : i+1<L) :
    (i%2=0 → zig L (i+1)=zig L i+(L-1-i)) ∧
    (i%2≠0 → zig L i=zig L (i+1)+(L-1-i)) := by
  constructor
  · intro h
    unfold zig
    rw [ite_eq_right (by omega : (i+1)%2≠0),ite_eq_left h]
    omega
  · intro h
    unfold zig
    rw [ite_eq_left (by omega : (i+1)%2=0),ite_eq_right h]
    omega

theorem base_first {H i : Nat} (hi : i<H) :
    baseDiff H i = if i%2=0 then H-i else modulus H-(H-i) := by
  have h1 : vertex H i=zig (H+1) i := ite_eq_left (by omega)
  have h2 : vertex H (i+1)=zig (H+1) (i+1) := ite_eq_left (by omega)
  have hm : i+1<modulus H := by unfold modulus; omega
  have hm0 : i<modulus H := by omega
  have hr1 := vertex_range hm0
  have hr2 := vertex_range hm
  have hs := zig_step (L := H+1) (i := i) (by omega)
  unfold baseDiff
  rw [Nat.mod_eq_of_lt hm]
  split
  · rename_i he
    have h := hs.1 he
    rw [residue_forward hr1 hr2 (by omega)]
    omega
  · rename_i he
    have h := hs.2 he
    rw [residue_backward hr1 (by omega)]
    omega

theorem base_second {H i : Nat} (hi : H<i) (hj : i<2*H) :
    baseDiff H i = if (2*H-i)%2=1 then i-H else modulus H-(i-H) := by
  let j := 2*H-i
  have hj0 : 0<j := by omega
  have hjH : j<H := by omega
  have hm : i+1<modulus H := by unfold modulus; omega
  have hm0 : i<modulus H := by omega
  have h1 : vertex H i=2*H-zig H j := ite_eq_right (by omega)
  have h2 : vertex H (i+1)=2*H-zig H (j-1) := by
    unfold vertex
    rw [ite_eq_right (by omega : ¬i+1≤H), show 2*H-(i+1)=j-1 by omega]
  have hs := zig_step (L := H) (i := j-1) (by omega)
  have h3 := zig_range (L := H) (i := j) hjH
  have h4 := zig_range (L := H) (i := j-1) (by omega)
  have hr1 := vertex_range hm0
  have hr2 := vertex_range hm
  unfold baseDiff
  rw [Nat.mod_eq_of_lt hm]
  split
  · rename_i he
    have h := hs.1 (by omega : (j-1)%2=0)
    have heq : j-1+1=j := by omega
    rw [heq] at h
    rw [residue_forward hr1 hr2 (by omega)]
    omega
  · rename_i he
    have h := hs.2 (by omega : (j-1)%2≠0)
    have heq : j-1+1=j := by omega
    rw [heq] at h
    rw [residue_backward hr1 (by omega)]
    omega

theorem base_join {H : Nat} (hH : 0<H) : baseDiff H H=H := by
  have hm : H+1<modulus H := by unfold modulus; omega
  have hm0 : H<modulus H := by omega
  have h1 : vertex H H=zig (H+1) H := ite_eq_left (by omega)
  have h2 : vertex H (H+1)=2*H-zig H (H-1) := by
    unfold vertex
    rw [ite_eq_right (by omega : ¬H+1≤H),show 2*H-(H+1)=H-1 by omega]
  have hsum : zig (H+1) H+zig H (H-1)=H := by
    unfold zig
    split <;> split <;> omega
  have hr1 := vertex_range hm0
  have hr2 := vertex_range hm
  unfold baseDiff
  rw [Nat.mod_eq_of_lt hm, residue_forward hr1 hr2 (by omega)]
  omega

theorem base_close {H : Nat} (hH : 0<H) : baseDiff H (2*H)=1 := by
  have h1 : vertex H (2*H)=2*H := by
    unfold vertex
    rw [ite_eq_right (by omega : ¬2*H≤H)]
    simp [zig]
  unfold baseDiff modulus
  rw [Nat.mod_self, vertex_zero, h1]
  rw [show 0+(2*H+1)-2*H=1 by omega, Nat.mod_eq_of_lt (by omega)]


theorem pair_diff_perm {H a : Nat} (ha : 0<a) (hh : a<H) :
    [baseDiff H (H-a),baseDiff H (H+a)].Perm [a,modulus H-a] := by
  rw [base_first (by omega : H-a<H),base_second (by omega : H<H+a) (by omega : H+a<2*H)]
  rw [show H-(H-a)=a by omega,show H+a-H=a by omega,show 2*H-(H+a)=H-a by omega]
  by_cases h : (H-a)%2=0
  · simp [h]
  · have h1 : (H-a)%2=1 := by omega
    simp only [h1, ite_true]
    exact List.Perm.swap _ _ []

theorem flatMap_nodup_of_disjoint {α β : Type} {xs : List α} {f : α → List β}
    (hn : xs.Nodup) (he : ∀ a ∈ xs, (f a).Nodup)
    (hd : ∀ a ∈ xs, ∀ b ∈ xs, a≠b → ∀ x ∈ f a, ∀ y ∈ f b, x≠y) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨ha,hxs⟩ := List.nodup_cons.mp hn
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨he a (by simp),ih hxs (fun b hb => he b (by simp [hb])) (fun b hb c hc hne => hd b (by simp [hb]) c (by simp [hc]) hne),?_⟩
    intro x hx y hy
    obtain ⟨b,hb,hby⟩ := List.mem_flatMap.mp hy
    exact hd a (by simp) b (by simp [hb]) (fun h => ha (h ▸ hb)) x hx y hby

theorem flatMap_perm_of_each {α β : Type} {xs : List α} {f g : α → List β}
    (h : ∀ a ∈ xs, (f a).Perm (g a)) : (xs.flatMap f).Perm (xs.flatMap g) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.flatMap_cons,List.flatMap_cons]
    exact (h a (by simp)).append (ih (fun b hb => h b (by simp [hb])))

def pairedIndices (H : Nat) : List Nat :=
  (List.range' 1 (H-1)).flatMap (fun a => [H-a,H+a])

def allIndices (H : Nat) : List Nat := [0,H,2*H] ++ pairedIndices H

theorem pairedIndices_mem {H i : Nat} :
    i ∈ pairedIndices H ↔ ∃ a, 0<a ∧ a<H ∧ (i=H-a ∨ i=H+a) := by
  unfold pairedIndices
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨a,ha,hi⟩
    have hb := List.mem_range'_1.mp ha
    exact ⟨a,by omega,by omega,by simpa using hi⟩
  · rintro ⟨a,ha,hH,hi⟩
    exact ⟨a,List.mem_range'_1.mpr ⟨by omega,by omega⟩,by simpa using hi⟩

theorem pairedIndices_nodup (H : Nat) : (pairedIndices H).Nodup := by
  unfold pairedIndices
  apply flatMap_nodup_of_disjoint (List.nodup_range' 1)
  · intro a ha
    have hb := List.mem_range'_1.mp ha
    simp
    omega
  · intro a ha b hb hn x hx y hy he
    have h1 := List.mem_range'_1.mp ha
    have h2 := List.mem_range'_1.mp hb
    simp at hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> omega

theorem allIndices_perm {H : Nat} (hH : 0<H) :
    (allIndices H).Perm (List.range (modulus H)) := by
  have hn : (allIndices H).Nodup := by
    unfold allIndices
    rw [List.nodup_append]
    refine ⟨by simp; omega,pairedIndices_nodup H,?_⟩
    intro a ha b hb he
    simp at ha
    obtain ⟨c,hc,hcH,hb⟩ := pairedIndices_mem.mp hb
    rcases ha with ha|ha|ha <;> rcases hb with hb|hb <;> omega
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro i
  unfold allIndices modulus
  rw [List.mem_append, List.mem_range, pairedIndices_mem]
  constructor
  · intro h
    rcases h with h|⟨a,ha,hah,hi⟩
    · simp at h
      rcases h with h|h|h <;> omega
    · rcases hi with hi|hi <;> omega
  · intro hi
    by_cases h0 : i=0
    · exact Or.inl (by simp [h0])
    by_cases hm : i=H
    · exact Or.inl (by simp [hm])
    by_cases hh : i=2*H
    · exact Or.inl (by simp [hh])
    by_cases hl : i<H
    · exact Or.inr ⟨H-i,by omega,by omega,Or.inl (by omega)⟩
    · exact Or.inr ⟨i-H,by omega,by omega,Or.inr (by omega)⟩

def basePattern (H : Nat) : List Nat := (List.range (modulus H)).map (baseDiff H)

def pairedResidues (H : Nat) : List Nat :=
  (List.range' 1 (H-1)).flatMap (fun a => [a,modulus H-a])

/-- Exact multiplicities, as a multiset equality, for the unscaled quotient cycle.
Every positive magnitude 1,...,H-1 occurs with both signs, plus H,H,1. -/
theorem basePattern_perm {H : Nat} (hH : 0<H) :
    (basePattern H).Perm ([H,H,1] ++ pairedResidues H) := by
  have hp := (allIndices_perm hH).symm.map (baseDiff H)
  apply hp.trans
  unfold allIndices pairedIndices pairedResidues
  rw [List.map_append, List.map_flatMap]
  have h0 : baseDiff H 0=H := by rw [base_first hH]; simp
  simp only [List.map_cons,List.map_nil,h0,base_join hH,base_close hH]
  apply List.Perm.append_left
  apply flatMap_perm_of_each
  intro a ha
  have hh := List.mem_range'_1.mp ha
  exact pair_diff_perm (by omega) (by omega)


theorem pairedResidues_mem {H d : Nat} :
    d ∈ pairedResidues H ↔ 0<d ∧ d<modulus H ∧ d≠H ∧ d≠H+1 := by
  unfold pairedResidues modulus
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨a,ha,hd⟩
    have hb := List.mem_range'_1.mp ha
    simp at hd
    rcases hd with hd|hd <;> omega
  · rintro ⟨hd,hM,hH,hH1⟩
    by_cases h : d<H
    · exact ⟨d,List.mem_range'_1.mpr ⟨by omega,by omega⟩,by simp⟩
    · refine ⟨2*H+1-d,List.mem_range'_1.mpr ⟨by omega,by omega⟩,?_⟩
      simp
      omega

theorem pairedResidues_nodup (H : Nat) : (pairedResidues H).Nodup := by
  unfold pairedResidues
  apply flatMap_nodup_of_disjoint (List.nodup_range' 1)
  · intro a ha
    have hb := List.mem_range'_1.mp ha
    unfold modulus
    simp
    omega
  · intro a ha b hb hn x hx y hy he
    have h1 := List.mem_range'_1.mp ha
    have h2 := List.mem_range'_1.mp hb
    simp [modulus] at hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> omega

theorem basePattern_count {H d : Nat} (hH : 2≤H) (hd : 0<d) (hM : d<modulus H) :
    (basePattern H).count d = if d=H ∨ d=1 then 2 else if d=H+1 then 0 else 1 := by
  rw [(basePattern_perm (by omega : 0<H)).count_eq, List.count_append, (pairedResidues_nodup H).count]
  simp only [pairedResidues_mem,List.count_cons,List.count_nil,beq_iff_eq]
  by_cases h1 : d=1 <;> by_cases h2 : d=H <;> by_cases h3 : d=H+1 <;>
    simp_all [eq_comm] <;> omega

theorem baseDiff_range {H i : Nat} (hH : 0<H) (hi : i<modulus H) :
    0<baseDiff H i ∧ baseDiff H i<modulus H := by
  by_cases h : i<H
  · rw [base_first h]
    unfold modulus
    split <;> omega
  · by_cases he : i=H
    · rw [he,base_join hH]
      unfold modulus
      omega
    · by_cases he' : i<2*H
      · rw [base_second (by omega) he']
        unfold modulus
        split <;> omega
      · have heq : i=2*H := by unfold modulus at hi; omega
        rw [heq,base_close hH]
        unfold modulus
        omega

theorem basePattern_range {H d : Nat} (hH : 0<H) (hd : d ∈ basePattern H) :
    0<d ∧ d<modulus H := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hd
  exact he ▸ baseDiff_range hH (List.mem_range.mp hi)

theorem add_mod_cancel {a b c n : Nat} (h : (c+a)%n = (c+b)%n) :
    a%n = b%n := by
  obtain ⟨u,v,hh⟩ := Nat.mod_eq_mod_iff.mp h
  apply Nat.mod_eq_mod_iff.mpr
  exact ⟨u,v, by omega⟩

theorem mul_mod_injective {n s : Nat} (hg : n.gcd s = 1) {i j : Nat}
    (hi : i < n) (hj : j < n) (he : (i*s)%n = (j*s)%n) : i = j := by
  suffices hh : ∀ a b, a ≤ b → b < n → (a*s)%n = (b*s)%n → a=b by
    rcases Nat.le_total i j with hij | hji
    · exact hh i j hij hj he
    · exact (hh j i hji hi he.symm).symm
  intro a b hab hbn hh
  have heq : b*s = a*s+(b-a)*s := by
    rw [← Nat.add_mul, Nat.add_sub_of_le hab]
  rw [heq] at hh
  have hz : ((b-a)*s)%n = 0 := by
    have h := add_mod_cancel (a := 0) (b := (b-a)*s) (c := a*s) (n := n) (by simpa using hh)
    simpa using h.symm
  have hd : n ∣ (b-a)*s := Nat.dvd_of_mod_eq_zero hz
  have hsub : n ∣ b-a := by
    have h := Nat.dvd_mul_gcd_iff_dvd_mul.mpr hd
    rwa [hg, Nat.mul_one] at h
  have hzero : b-a = 0 := Nat.eq_zero_of_dvd_of_lt hsub (by omega)
  omega

theorem unit_mul_surj {n s : Nat} (hg : n.gcd s=1) {y : Nat} (hy : y<n) :
    ∃ i, i<n ∧ s*i%n=y := by
  classical
  by_cases hn : ∃ i, i<n ∧ s*i%n=y
  · exact hn
  · exfalso
    let f := fun i : Nat => s*i%n
    let l := (List.range n).map f
    have hnd : l.Nodup := by
      change ((List.range n).map f).Pairwise (· ≠ ·)
      rw [List.pairwise_map]
      apply List.Pairwise.imp_mem.mpr
      apply (List.Pairwise.imp_mem.mp (List.nodup_range (n := n))).imp
      intro a b hab ha hb he
      exact hab ha hb (mul_mod_injective hg (List.mem_range.mp ha) (List.mem_range.mp hb) (by simpa [f,Nat.mul_comm] using he))
    have hs : l ⊆ (List.range n).erase y := by
      intro a ha
      obtain ⟨i,hm,he⟩ := List.mem_map.mp ha
      have hin := List.mem_range.mp hm
      have hne : a≠y := fun h => hn ⟨i,hin,he.trans h⟩
      exact (List.mem_erase_of_ne hne).mpr (List.mem_range.mpr (he ▸ Nat.mod_lt _ (by omega)))
    have hh := hnd.length_le_of_subset hs
    simp [l,List.mem_range.mpr hy] at hh
    omega

theorem count_scaled {n c d : Nat} {xs : List Nat} (hg : n.gcd c=1) (hd : d<n)
    (hr : ∀ x∈xs,x<n) :
    (xs.map (fun x => c*x%n)).count (c*d%n)=xs.count d := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hr x (by simp)
    have hi := ih (fun y hy => hr y (by simp [hy]))
    have he : c*x%n=c*d%n ↔ x=d :=
      ⟨fun h => mul_mod_injective hg hx hd (by simpa [Nat.mul_comm] using h),fun h => by rw [h]⟩
    simp [List.count_cons,hi,he]

def scaledDiff (H c i : Nat) : Nat := c*baseDiff H i % modulus H

def pattern (H c : Nat) : List Nat := (List.range (modulus H)).map (scaledDiff H c)

theorem pattern_scaled (H c : Nat) :
    pattern H c = (basePattern H).map (fun d => c*d%modulus H) := by
  simp [pattern,basePattern,List.map_map,Function.comp_def,scaledDiff]

theorem pattern_length (H c : Nat) : (pattern H c).length=modulus H := by
  simp [pattern]

/-- Exact scaled row multiplicity. For y=c*d mod M, the extra rows are c and c*H=-c/2,
and the omitted row is c*(H+1)=c/2. Unit multiplication permutes every residue. -/
theorem pattern_count_scaled {H c d : Nat} (hH : 2≤H) (hg : (modulus H).gcd c=1)
    (hd : 0<d) (hM : d<modulus H) :
    (pattern H c).count (c*d%modulus H) = if d=H ∨ d=1 then 2 else if d=H+1 then 0 else 1 := by
  rw [pattern_scaled,count_scaled hg hM (fun x hx => (basePattern_range (by omega) hx).2),
    basePattern_count hH hd hM]

theorem add_residue {M a b : Nat} (ha : a<M) (hb : b<M) :
    (a+(b+M-a)%M)%M=b := by
  rw [Nat.add_mod_mod, show a+(b+M-a)=b+M by omega]
  simp [Nat.mod_eq_of_lt hb]

def sumTo (f : Nat → Nat) (i : Nat) : Nat := ((List.range i).map f).sum

theorem sumTo_succ (f : Nat → Nat) (i : Nat) : sumTo f (i+1)=sumTo f i+f i := by
  simp [sumTo,List.range_succ,List.map_append,List.sum_append]

theorem pattern_sumTo {H c i : Nat} (hi : i≤modulus H) :
    sumTo (scaledDiff H c) i % modulus H = c*vertex H (i%modulus H)%modulus H := by
  induction i with
  | zero => simp [sumTo,vertex_zero]
  | succ i ih =>
    have him : i<modulus H := by omega
    have hmod : 0<modulus H := by unfold modulus; omega
    have hr := vertex_range him
    have hr' := vertex_range (H := H) (i := (i+1)%modulus H) (Nat.mod_lt _ hmod)
    have hstep : (vertex H i+baseDiff H i)%modulus H=vertex H ((i+1)%modulus H) :=
      add_residue hr hr'
    rw [sumTo_succ, ←Nat.mod_add_mod, ih (by omega), Nat.mod_eq_of_lt him, scaledDiff,
      Nat.mod_add_mod, Nat.add_mod_mod, ←Nat.mul_add, ←Nat.mul_mod_mod, hstep]

theorem pattern_prefix {H c i : Nat} (hi : i≤modulus H) :
    ((pattern H c).take i).sum%modulus H=c*vertex H (i%modulus H)%modulus H := by
  unfold pattern
  rw [←List.map_take,List.take_range,Nat.min_eq_left hi]
  exact pattern_sumTo hi

/-- The ordered quotient word has distinct proper prefix residues and zero total residue. -/
theorem quotient_word {H c : Nat} (hg : (modulus H).gcd c=1) :
    (pattern H c).length=modulus H ∧ (pattern H c).sum%modulus H=0 ∧
    ∀ i j, i<modulus H → j<modulus H →
      ((pattern H c).take i).sum%modulus H=((pattern H c).take j).sum%modulus H → i=j := by
  refine ⟨pattern_length H c,?_,?_⟩
  · have hs := pattern_prefix (H := H) (c := c) (i := modulus H) (by omega)
    simpa [←pattern_length H c,vertex_zero] using hs
  · intro i j hi hj he
    rw [pattern_prefix (by omega),pattern_prefix (by omega),Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at he
    exact vertex_inj hi hj (mul_mod_injective hg (vertex_range hi) (vertex_range hj) (by simpa [Nat.mul_comm] using he))

/-- The opposite scale realizes negation of the original residue. -/
theorem opposite_residue {M c d : Nat} (hM : 0<M) (hd : d≤M) :
    ((M-1)*c)*(M-d)%M = c*d%M := by
  have h1 : M-1+1=M := by omega
  have h2 : M-d+d=M := by omega
  have h3 : ((M-1)*c)*(M-d)+c*(M-d)=M*(c*(M-d)) := by
    calc
      ((M-1)*c)*(M-d)+c*(M-d) = (((M-1)*c)+1*c)*(M-d) := by rw [Nat.one_mul,Nat.add_mul]
      _ = M*(c*(M-d)) := by rw [←Nat.add_mul,h1,Nat.mul_assoc]
  have h4 : c*d+c*(M-d)=M*c := by
    rw [←Nat.mul_add,Nat.add_comm d,h2,Nat.mul_comm]
  apply add_mod_cancel (c := c*(M-d))
  rw [Nat.add_comm _ (((M-1)*c)*(M-d)),h3,Nat.mul_mod_right,
    Nat.add_comm _ (c*d),h4,Nat.mul_mod_right]

/-- The opposite pair of patterns has multiplicity two at every nonzero
residue and one additional slot at each of the two opposite scale residues. -/
theorem opposite_pair_count {H c d : Nat} (hH : 2≤H)
    (hg : (modulus H).gcd c=1) (hd : 0<d) (hm : d<modulus H) :
    (pattern H c).count (c*d%modulus H) +
      (pattern H ((modulus H-1)*c)).count (c*d%modulus H) =
      if d=1 ∨ d=modulus H-1 then 3 else 2 := by
  have hM : 0<modulus H := by unfold modulus; omega
  have hgc : (modulus H).gcd ((modulus H-1)*c)=1 := by
    rw [Nat.gcd_mul_left_right_of_gcd_eq_one hg,Nat.gcd_self_sub_right (by omega : 1≤modulus H),Nat.gcd_one_right]
  have hd' : 0<modulus H-d := by omega
  have hm' : modulus H-d<modulus H := by omega
  have he := opposite_residue (c := c) hM (Nat.le_of_lt hm)
  have hc := pattern_count_scaled hH hgc hd' hm'
  rw [he] at hc
  rw [pattern_count_scaled hH hg hd hm,hc]
  unfold modulus at *
  have he1 : (2*H+1-d=H ∨ 2*H+1-d=1) ↔ (d=H+1 ∨ d=2*H) := by omega
  have he2 : (2*H+1-d=H+1) ↔ d=H := by omega
  have he3 : 2*H+1-1=2*H := by omega
  rw [he3]
  repeat first | split | omega

/-- Every step of a unit-scaled quotient pattern is a nonzero residue. -/
theorem pattern_range {H c d : Nat} (hH : 0<H) (hg : (modulus H).gcd c=1)
    (hd : d∈pattern H c) : 0<d ∧ d<modulus H := by
  rw [pattern_scaled] at hd
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hd
  have hr := basePattern_range hH hx
  have hm : 0<modulus H := by unfold modulus; omega
  refine ⟨?_,Nat.mod_lt _ hm⟩
  by_cases he : c*x%modulus H=0
  · exfalso
    have hz : c*x%modulus H=0 := he
    have hx0 : x=0 := mul_mod_injective hg hr.2 hm (by simpa [Nat.mul_comm] using hz)
    omega
  · omega

/-- Equal ordered residues preserve the total residue and all proper prefix residues. -/
theorem sum_mod_map (M : Nat) (xs : List Nat) :
    xs.sum%M=(xs.map (fun d => d%M)).sum%M := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.sum_cons,List.map_cons]
    calc
      (x+xs.sum)%M = (x%M+xs.sum%M)%M := Nat.add_mod _ _ _
      _ = (x%M+(xs.map (fun d => d%M)).sum%M)%M := by rw [ih]
      _ = (x%M+(xs.map (fun d => d%M)).sum)%M := by rw [Nat.add_mod_mod]

theorem prefix_mod_of_residues {M : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%M)=ys.map (fun d => d%M)) (i : Nat) :
    (xs.take i).sum%M=(ys.take i).sum%M := by
  have ht := congrArg (List.take i) he
  rw [←List.map_take,←List.map_take] at ht
  rw [sum_mod_map M (xs.take i),sum_mod_map M (ys.take i),ht]

theorem length_of_residues {M : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%M)=ys.map (fun d => d%M)) : xs.length=ys.length := by
  simpa only [List.length_map] using congrArg List.length he

theorem sum_mod_of_residues {M : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%M)=ys.map (fun d => d%M)) : xs.sum%M=ys.sum%M := by
  rw [sum_mod_map M xs,sum_mod_map M ys,he]

theorem gcd_of_residues {M : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%M)=ys.map (fun d => d%M)) : xs.sum.gcd M=ys.sum.gcd M := by
  rw [Nat.gcd_comm xs.sum,Nat.gcd_comm ys.sum,Nat.gcd_rec M xs.sum,Nat.gcd_rec M ys.sum,
    sum_mod_of_residues he]

/-- The allocated lifts of a quotient word form an actual starter, if the
allocation is disjoint, in the half-interval, and the sum is coprime to the
other factor. The theorem uses A33's exact graph-bridge starter predicate. -/
theorem quotient_lift_starter {H c b : Nat} {xs : List Nat}
    (hg : (modulus H).gcd c=1)
    (he : xs.map (fun d => d%modulus H)=pattern H c)
    (hn : xs.Nodup) (hr : ∀ d∈xs,1≤d ∧ d≤(modulus H*b-1)/2)
    (hb : xs.sum.gcd b=1) : CarouselStarter33.Starter (modulus H*b) xs := by
  have hw := quotient_word hg
  have hlen : xs.length=modulus H := by
    have hh := congrArg List.length he
    simpa [List.length_map,hw.1] using hh
  have hmod : 0<modulus H := by unfold modulus; omega
  have hp : (pattern H c).map (fun d => d%modulus H)=pattern H c := by
    calc
      (pattern H c).map (fun d => d%modulus H) = (pattern H c).map id := by
        apply List.map_congr_left
        intro d hd
        unfold pattern at hd
        obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hd
        simp [scaledDiff]
      _ = pattern H c := List.map_id _
  have he' : xs.map (fun d => d%modulus H)=(pattern H c).map (fun d => d%modulus H) := he.trans hp.symm
  refine ⟨by omega,hn,hr,?_,?_⟩
  · rw [Nat.gcd_mul_left_right_of_gcd_eq_one hb,hlen,gcd_of_residues he',
      Nat.gcd_eq_right (Nat.dvd_of_mod_eq_zero hw.2.1)]
  · intro i j hi hj hij
    rw [hlen,prefix_mod_of_residues he' i,prefix_mod_of_residues he' j] at hij
    exact hw.2.2 i j (by omega) (by omega) hij

/-- Replication of an old starter in its positive signed rows. The ordered
residues mod the old order are unchanged, and the adjustment avoids a new
common divisor in the added coprime prime-power factor. -/
theorem replicate_starter {m b : Nat} {xs ys : List Nat}
    (hs : CarouselStarter33.Starter m ys)
    (he : xs.map (fun d => d%m)=ys.map (fun d => d%m))
    (hn : xs.Nodup) (hr : ∀ d∈xs,1≤d ∧ d≤(m*b-1)/2)
    (hb : xs.sum.gcd b=1) : CarouselStarter33.Starter (m*b) xs := by
  have hlen := length_of_residues he
  have hdvd : ys.length∣m := hs.2.2.2.1 ▸ Nat.gcd_dvd_right ys.sum m
  refine ⟨by rw [hlen]; exact hs.1,hn,hr,?_,?_⟩
  · rw [Nat.gcd_mul_left_right_of_gcd_eq_one hb,gcd_of_residues he,hs.2.2.2.1,hlen]
  · intro i j hi hj hij
    rw [hlen] at hij hi hj
    have e1 := congrArg (fun x => x%ys.length) (prefix_mod_of_residues he i)
    have e2 := congrArg (fun x => x%ys.length) (prefix_mod_of_residues he j)
    simp only [Nat.mod_mod_of_dvd _ hdvd] at e1 e2
    exact hs.2.2.2.2 i j hi hj (e1.symm.trans (hij.trans e2))

theorem sum_map_mul (c : Nat) (xs : List Nat) :
    (xs.map (fun d => c*d)).sum=c*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

/-- Replication in arbitrary unit-scaled signed rows, including the negative
copy with scale m-1. Thus the original and reflected allocations need no
separate unformalized prefix argument. -/
theorem replicate_starter_scaled {m b c : Nat} {xs ys : List Nat}
    (hs : CarouselStarter33.Starter m ys) (hc : m.gcd c=1)
    (he : xs.map (fun d => d%m)=ys.map (fun d => c*d%m))
    (hn : xs.Nodup) (hr : ∀ d∈xs,1≤d ∧ d≤(m*b-1)/2)
    (hb : xs.sum.gcd b=1) : CarouselStarter33.Starter (m*b) xs := by
  let zs := ys.map (fun d => c*d)
  have he' : xs.map (fun d => d%m)=zs.map (fun d => d%m) := by
    simpa [zs,List.map_map,Function.comp_def] using he
  have hlen : xs.length=ys.length := by simpa [zs] using length_of_residues he'
  have hdvd : ys.length∣m := hs.2.2.2.1 ▸ Nat.gcd_dvd_right ys.sum m
  have hck : ys.length.gcd c=1 := Nat.Coprime.coprime_dvd_left hdvd hc
  refine ⟨by rw [hlen]; exact hs.1,hn,hr,?_,?_⟩
  · rw [Nat.gcd_mul_left_right_of_gcd_eq_one hb,gcd_of_residues he',hlen]
    dsimp [zs]
    rw [sum_map_mul,Nat.gcd_mul_right_left_of_gcd_eq_one (by simpa [Nat.gcd_comm] using hc),hs.2.2.2.1]
  · intro i j hi hj hij
    rw [hlen] at hij hi hj
    have e1 := congrArg (fun x => x%ys.length) (prefix_mod_of_residues he' i)
    have e2 := congrArg (fun x => x%ys.length) (prefix_mod_of_residues he' j)
    simp only [Nat.mod_mod_of_dvd _ hdvd] at e1 e2
    have ee := e1.symm.trans (hij.trans e2)
    dsimp [zs] at ee
    rw [←List.map_take,←List.map_take,sum_map_mul,sum_map_mul] at ee
    rw [Nat.mul_mod c (ys.take i).sum, Nat.mul_mod c (ys.take j).sum] at ee
    have ei : (ys.take i).sum%ys.length<ys.length := Nat.mod_lt _ hs.1
    have ej : (ys.take j).sum%ys.length<ys.length := Nat.mod_lt _ hs.1
    have e : (ys.take i).sum%ys.length=(ys.take j).sum%ys.length := by
      apply mul_mod_injective hck ei ej
      simpa [Nat.mul_comm,Nat.mul_mod_mod] using ee
    exact hs.2.2.2.2 i j hi hj e

#print axioms basePattern_perm
#print axioms basePattern_count
#print axioms unit_mul_surj
#print axioms pattern_count_scaled
#print axioms quotient_word
#print axioms opposite_pair_count
#print axioms pattern_range
#print axioms quotient_lift_starter
#print axioms replicate_starter
#print axioms replicate_starter_scaled

end CarouselPattern2
