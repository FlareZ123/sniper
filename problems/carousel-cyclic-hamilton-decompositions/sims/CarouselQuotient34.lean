import Std

namespace CarouselQuotient34

def zig (l i : Nat) : Nat := if i%2=0 then i/2 else l-1-i/2

def vertex (h i : Nat) : Nat :=
  if i≤h then zig (h+1) i else if i≤2*h then 2*h-zig h (2*h-i) else 0

def signedStep (h k i : Nat) : Nat := if i%2=0 then k else 2*h+1-k

def step (h i : Nat) : Nat :=
  if i<h then signedStep h (h-i) i else
  if i=h then h else if i<2*h then signedStep h (i-h) (2*h-i-1) else 1

theorem zig_bound {l i : Nat} (hi : i<l) : zig l i < l := by
  unfold zig
  split <;> omega

theorem zig_inj {l i j : Nat} (hi : i<l) (hj : j<l) (he : zig l i = zig l j) : i=j := by
  unfold zig at he
  split at he <;> split at he <;> omega

theorem vertex_bound {h i : Nat} (hi : i<2*h+1) : vertex h i < 2*h+1 := by
  unfold vertex
  split
  · have := zig_bound (l := h+1) (i := i) (by omega)
    omega
  · split <;> omega

theorem vertex_inj {h i j : Nat} (hi : i<2*h+1) (hj : j<2*h+1)
    (he : vertex h i = vertex h j) : i=j := by
  unfold vertex at he
  split at he
  · rename_i hi0
    split at he
    · exact zig_inj (by omega) (by omega) he
    · rename_i hj0
      split at he
      · have hb := zig_bound (l:=h) (i:=2*h-j) (by omega)
        have ha := zig_bound (l:=h+1) (i:=i) (by omega)
        omega
      · omega
  · rename_i hi0
    split at he
    · split at he
      · have hb := zig_bound (l:=h) (i:=2*h-i) (by omega)
        have ha := zig_bound (l:=h+1) (i:=j) (by omega)
        omega
      · split at he
        · have hb := zig_bound (l:=h) (i:=2*h-i) (by omega)
          have ha := zig_bound (l:=h) (i:=2*h-j) (by omega)
          have eq : zig h (2*h-i) = zig h (2*h-j) := by omega
          have := zig_inj (by omega) (by omega) eq
          omega
        · omega
    · omega

theorem vertex_zero (h : Nat) : vertex h 0 = 0 := by simp [vertex,zig]

theorem vertex_end (h : Nat) : vertex h (2*h+1) = 0 := by
  unfold vertex
  split <;> try omega
  split <;> omega

theorem step_bound {h i : Nat} (hh : 2≤h) (hi : i<2*h+1) :
    0 < step h i ∧ step h i < 2*h+1 := by
  unfold step signedStep
  split
  · split <;> omega
  · split
    · omega
    · split
      · split <;> omega
      · omega

theorem edge_eq {h i : Nat} (hh : 2≤h) (hi : i<2*h+1) :
    vertex h i + step h i = vertex h (i+1) ∨
    vertex h i + step h i = vertex h (i+1) + (2*h+1) := by
  by_cases hp : i<h
  · have hi0 : i≤h := by omega
    have hi1 : i+1≤h := by omega
    simp only [vertex, ite_eq_left hi0, ite_eq_left hi1, step, ite_eq_left hp, signedStep, zig]
    split <;> split <;> (try split) <;> omega
  · by_cases he : i=h
    · subst i
      have hs : step h h = h := by simp [step]
      rw [hs]
      simp only [vertex, ite_eq_left (by omega : h≤h), ite_eq_right (by omega : ¬ h+1≤h),
        ite_eq_left (by omega : h+1≤2*h), zig]
      split <;> split <;> omega
    · by_cases hp2 : i<2*h
      · have hnot : ¬ i≤h := by omega
        have hnot1 : ¬ i+1≤h := by omega
        have hle : i≤2*h := by omega
        have hle1 : i+1≤2*h := by omega
        simp only [vertex, ite_eq_right hnot, ite_eq_right hnot1, ite_eq_left hle, ite_eq_left hle1,
          step, ite_eq_right hp, ite_eq_right he, ite_eq_left hp2, signedStep, zig]
        split <;> split <;> (try split) <;> omega
      · have ie : i=2*h := by omega
        subst i
        simp [vertex, step, zig, show ¬ 2*h≤h by omega, show ¬ 2*h<h by omega,
          show 2*h≠h by omega, show ¬ 2*h+1≤h by omega, show ¬ 2*h+1≤2*h by omega]

theorem edge_mod {h i : Nat} (hh : 2≤h) (hi : i<2*h+1) :
    (vertex h i + step h i)%(2*h+1)=vertex h (i+1) := by
  have hv : vertex h (i+1)<2*h+1 := by
    by_cases hn : i+1<2*h+1
    · exact vertex_bound hn
    · have he : i+1=2*h+1 := by omega
      rw [he,vertex_end]
      omega
  rcases edge_eq hh hi with he | he
  · rw [he,Nat.mod_eq_of_lt hv]
  · rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt hv]

def psum (h : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => psum h i + step h i

theorem prefix_vertex {h : Nat} (hh : 2≤h) (i : Nat) (hi : i≤2*h+1) :
    psum h i % (2*h+1) = vertex h i := by
  induction i with
  | zero => simp [psum,vertex_zero]
  | succ i ih =>
    rw [psum,← Nat.mod_add_mod,ih (by omega)]
    exact edge_mod hh (by omega)

theorem quotientHamilton {h : Nat} (hh : 2≤h) :
    psum h (2*h+1) % (2*h+1)=0 ∧
    (∀ i j, i<2*h+1 → j<2*h+1 → psum h i%(2*h+1)=psum h j%(2*h+1) → i=j) := by
  constructor
  · rw [prefix_vertex hh _ (by omega),vertex_end]
  · intro i j hi hj he
    rw [prefix_vertex hh i (by omega),prefix_vertex hh j (by omega)] at he
    exact vertex_inj hi hj he

/-- Internal edges other than the two h-edges and the closing edge. -/
def coreIndices (h : Nat) : List Nat :=
  List.range' 1 (h-1) ++ List.range' (h+1) (h-1)

theorem mem_range_one (s n d : Nat) : d ∈ List.range' s n ↔ s≤d ∧ d<s+n := by
  rw [List.mem_range']
  constructor
  · rintro ⟨i,hi,he⟩
    omega
  · rintro ⟨ha,hb⟩
    refine ⟨d-s,by omega,by omega⟩

theorem mem_coreIndices (h i : Nat) : i ∈ coreIndices h ↔ 0<i ∧ i<2*h ∧ i≠h := by
  simp only [coreIndices,List.mem_append,mem_range_one]
  omega

theorem coreIndices_nodup (h : Nat) : (coreIndices h).Nodup := by
  rw [coreIndices,List.nodup_append]
  refine ⟨List.nodup_range',List.nodup_range',?_⟩
  intro a ha b hb
  rw [mem_range_one] at ha hb
  omega

theorem core_step_inj {h i j : Nat} (hi : i ∈ coreIndices h) (hj : j ∈ coreIndices h)
    (he : step h i = step h j) : i=j := by
  rw [mem_coreIndices] at hi hj
  simp only [step,ite_eq_right hi.2.2,ite_eq_right hj.2.2,ite_eq_left hi.2.1,ite_eq_left hj.2.1,signedStep] at he
  split at he <;> split at he <;> split at he <;> split at he <;> omega

theorem core_steps_nodup (h : Nat) : ((coreIndices h).map (step h)).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  have hi' : i<(coreIndices h).length := by simpa using hi
  have hj' : j<(coreIndices h).length := by simpa using hj
  rw [List.getElem_map,List.getElem_map] at he
  exact List.nodup_iff_eq_of_getElem_eq.mp (coreIndices_nodup h) i j hi' hj'
    (core_step_inj (List.getElem_mem hi') (List.getElem_mem hj') he)

theorem step_pair {h k : Nat} (hk : 0<k) (hh : k<h) :
    (step h (h-k)=k ∧ step h (h+k)=2*h+1-k) ∨
    (step h (h-k)=2*h+1-k ∧ step h (h+k)=k) := by
  have hl : h-k<h := by omega
  have hr : ¬ h+k<h := by omega
  have he : h+k≠h := by omega
  have hn : h+k<2*h := by omega
  simp only [step,ite_eq_left hl,ite_eq_right hr,ite_eq_right he,ite_eq_left hn,signedStep]
  split <;> split <;> omega

theorem core_step_mem {h d : Nat} : d ∈ (coreIndices h).map (step h) ↔
    (0<d ∧ d<h) ∨ (h+1<d ∧ d<2*h+1) := by
  rw [List.mem_map]
  constructor
  · rintro ⟨i,hi,he⟩
    rw [mem_coreIndices] at hi
    subst d
    simp only [step,ite_eq_right hi.2.2,ite_eq_left hi.2.1,signedStep]
    split <;> split <;> omega
  · rintro (hd | hd)
    · have hp := step_pair hd.1 hd.2
      rcases hp with ⟨he,_⟩ | ⟨_,he⟩
      · exact ⟨h-d,(mem_coreIndices _ _).mpr (by omega),he⟩
      · exact ⟨h+d,(mem_coreIndices _ _).mpr (by omega),he⟩
    · let k := 2*h+1-d
      have hk : 0<k := by omega
      have hh : k<h := by omega
      have heq : 2*h+1-k=d := by omega
      rcases step_pair hk hh with ⟨_,he⟩ | ⟨he,_⟩
      · exact ⟨h+k,(mem_coreIndices _ _).mpr (by omega),he.trans heq⟩
      · exact ⟨h-k,(mem_coreIndices _ _).mpr (by omega),he.trans heq⟩

theorem indices_perm {h : Nat} (hh : 2≤h) :
    (List.range (2*h+1)).Perm ([0,h,2*h] ++ coreIndices h) := by
  have hn : ([0,h,2*h] ++ coreIndices h).Nodup := by
    rw [List.nodup_append]
    refine ⟨?_,coreIndices_nodup h,?_⟩
    · simp [List.nodup_cons]
      omega
    · intro a ha b hb
      simp at ha
      rw [mem_coreIndices] at hb
      omega
  apply (List.perm_ext_iff_of_nodup List.nodup_range hn).mpr
  intro i
  simp only [List.mem_range,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false,mem_coreIndices]
  omega

def pattern (h : Nat) : List Nat := (List.range (2*h+1)).map (step h)

theorem pattern_perm {h : Nat} (hh : 2≤h) :
    (pattern h).Perm ([h,h,1] ++ (coreIndices h).map (step h)) := by
  have hp := (indices_perm hh).map (step h)
  have hz : step h 0=h := by simp [step,signedStep,show 0<h by omega]
  have hm : step h h=h := by simp [step]
  have he : step h (2*h)=1 := by
    simp [step,show ¬ 2*h<h by omega,show 2*h≠h by omega]
  simpa [pattern,hz,hm,he] using hp

/-- Exact, universal multiplicities of the ordered quotient word W(1). -/
theorem pattern_count {h d : Nat} (hh : 2≤h) (hd : 0<d) (hm : d<2*h+1) :
    (pattern h).count d = if d=h+1 then 0 else if d=h ∨ d=1 then 2 else 1 := by
  rw [(pattern_perm hh).count_eq,List.count_append,(core_steps_nodup h).count]
  simp only [List.count_cons,List.count_nil,Nat.beq_eq_true_eq,core_step_mem]
  split <;> split <;> split <;> split <;> (try split) <;> omega

theorem pattern_length (h : Nat) : (pattern h).length = 2*h+1 := by simp [pattern]

theorem pattern_mem_bounds {h d : Nat} (hh : 2≤h) (hd : d ∈ pattern h) :
    0<d ∧ d<2*h+1 := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hd
  rw [← he]
  exact step_bound hh (List.mem_range.mp hi)

theorem pattern_take_sum (h i : Nat) (hi : i≤2*h+1) :
    ((pattern h).take i).sum = psum h i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have hb : i<(pattern h).length := by rw [pattern_length]; omega
    rw [List.take_succ_eq_append_getElem hb,List.sum_append,List.sum_singleton,ih (by omega),psum]
    simp [pattern]

theorem mul_mod_inj {n c a b : Nat} (hn : 0<n) (hc : Nat.Coprime n c)
    (ha : a<n) (hb : b<n) (he : (c*a)%n=(c*b)%n) : a=b := by
  suffices H : ∀ a b, a≤b → b<n → (c*a)%n=(c*b)%n → a=b by
    rcases Nat.le_total a b with hab | hba
    · exact H a b hab hb he
    · exact (H b a hba ha he.symm).symm
  intro a b hab hb he
  have h1 := Nat.mod_add_div (c*a) n
  have h2 := Nat.mod_add_div (c*b) n
  have hl := Nat.mul_le_mul_left c hab
  have hq := Nat.div_le_div_right (c := n) hl
  have hd : n∣c*b-c*a := by
    refine ⟨c*b/n-c*a/n,?_⟩
    rw [Nat.mul_sub_left_distrib]
    omega
  rw [← Nat.mul_sub_left_distrib] at hd
  have he' := hc.dvd_of_dvd_mul_left hd
  have hz := Nat.mod_eq_zero_of_dvd he'
  rw [Nat.mod_eq_of_lt (by omega : b-a<n)] at hz
  omega

/-- Finite injectivity of unit multiplication is enough for exact multiset counts. -/
theorem count_image (f : Nat → Nat) (d : Nat) (xs : List Nat)
    (hf : ∀ x∈xs, f x=f d ↔ x=d) : (xs.map f).count (f d)=xs.count d := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := ih (fun y hy => hf y (by simp [hy]))
    simp only [List.map_cons,List.count_cons,Nat.beq_eq_true_eq,hx,ht]

theorem sum_mod_map (n c : Nat) (xs : List Nat) :
    (xs.map (fun d => (c*d)%n)).sum%n=(c*xs.sum)%n := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    calc
      _ = ((c*x)%n+(xs.map (fun d => c*d%n)).sum%n)%n := by
        rw [← Nat.add_mod_mod]
      _ = ((c*x)%n+(c*xs.sum)%n)%n := by rw [ih]
      _ = _ := (Nat.add_mod _ _ _).symm

def scaledPattern (h c : Nat) : List Nat :=
  (pattern h).map (fun d => (c*d)%(2*h+1))

theorem scaled_length (h c : Nat) : (scaledPattern h c).length=2*h+1 := by
  simp [scaledPattern,pattern_length]

theorem scaled_mem_bounds {h c d : Nat} (hh : 2≤h) (hc : Nat.Coprime (2*h+1) c)
    (hd : d∈scaledPattern h c) : 0<d ∧ d<2*h+1 := by
  obtain ⟨x,hx,he⟩ := List.mem_map.mp hd
  have hxb := pattern_mem_bounds hh hx
  rw [← he]
  refine ⟨?_,Nat.mod_lt _ (by omega)⟩
  by_cases hz : (c*x)%(2*h+1)=0
  · have heq : (c*x)%(2*h+1)=(c*0)%(2*h+1) := by simpa using hz
    have := mul_mod_inj (by omega) hc hxb.2 (by omega) heq
    omega
  · omega

theorem scaled_take_mod {h c i : Nat} (hi : i≤2*h+1) :
    ((scaledPattern h c).take i).sum%(2*h+1)=(c*psum h i)%(2*h+1) := by
  rw [scaledPattern,← List.map_take,sum_mod_map,pattern_take_sum h i hi]

theorem scaled_quotient {h c : Nat} (hh : 2≤h) (hc : Nat.Coprime (2*h+1) c) :
    (scaledPattern h c).length=2*h+1 ∧
    (∀ d∈scaledPattern h c, 0<d ∧ d<2*h+1) ∧
    (scaledPattern h c).sum%(2*h+1)=0 ∧
    (∀ i j, i<2*h+1 → j<2*h+1 →
       ((scaledPattern h c).take i).sum%(2*h+1)=((scaledPattern h c).take j).sum%(2*h+1) → i=j) := by
  refine ⟨scaled_length h c,fun d hd => scaled_mem_bounds hh hc hd,?_,?_⟩
  · have hs := scaled_take_mod (h:=h) (c:=c) (i:=2*h+1) (by omega)
    have ht : (scaledPattern h c).take (2*h+1)=scaledPattern h c := by
      rw [← scaled_length h c,List.take_length]
    rw [ht] at hs
    rw [hs,Nat.mul_mod, (quotientHamilton hh).1,Nat.mul_zero,Nat.zero_mod]
  · intro i j hi hj he
    rw [scaled_take_mod (by omega),scaled_take_mod (by omega)] at he
    rw [Nat.mul_mod c (psum h i),Nat.mul_mod c (psum h j),
      prefix_vertex hh i (by omega),prefix_vertex hh j (by omega),Nat.mod_mul_mod,Nat.mod_mul_mod] at he
    -- Use the reduced prefixes directly; multiplication by a unit is injective.
    have hi' := vertex_bound hi
    have hj' := vertex_bound hj
    exact vertex_inj hi hj (mul_mod_inj (by omega) hc hi' hj' he)

theorem scaled_count {h c d : Nat} (hh : 2≤h) (hc : Nat.Coprime (2*h+1) c)
    (hd : 0<d) (hm : d<2*h+1) :
    (scaledPattern h c).count ((c*d)%(2*h+1)) =
      if d=h+1 then 0 else if d=h ∨ d=1 then 2 else 1 := by
  rw [scaledPattern,count_image (fun x => c*x%(2*h+1)) d (pattern h)]
  · exact pattern_count hh hd hm
  · intro x hx
    constructor
    · exact mul_mod_inj (by omega) hc (pattern_mem_bounds hh hx).2 hm
    · intro he; rw [he]

def negativePattern (h : Nat) : List Nat :=
  (pattern h).map (fun d => 2*h+1-d)

theorem negative_count {h d : Nat} (hh : 2≤h) (hd : 0<d) (hm : d<2*h+1) :
    (negativePattern h).count d=(pattern h).count (2*h+1-d) := by
  have he : 2*h+1-(2*h+1-d)=d := by omega
  conv => lhs; rw [← he]
  rw [negativePattern,count_image]
  intro x hx
  have hb := pattern_mem_bounds hh hx
  omega

theorem paired_count {h d : Nat} (hh : 2≤h) (hd : 0<d) (hm : d<2*h+1) :
    (pattern h ++ negativePattern h).count d = if d=1 ∨ d=2*h then 3 else 2 := by
  rw [List.count_append,negative_count hh hd hm,pattern_count hh hd hm,
    pattern_count hh (by omega : 0<2*h+1-d) (by omega : 2*h+1-d<2*h+1)]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem mod_cancel {n a b c : Nat} (hn : 0<n) (he : (a+b)%n=(a+c)%n) : b%n=c%n := by
  have ha := Nat.mod_lt a hn
  have hb := Nat.mod_lt b hn
  have hc := Nat.mod_lt c hn
  rw [Nat.add_mod_eq_ite,Nat.add_mod_eq_ite] at he
  split at he <;> split at he <;> omega

theorem opposite_scale {n c d : Nat} (hn : 0<n) (hc : c≤n) (hd : d≤n) :
    ((n-c)*d)%n=(c*(n-d))%n := by
  have h1 : (c*d+(n-c)*d)%n=0 := by
    rw [← Nat.add_mul,Nat.add_sub_of_le hc,Nat.mul_mod_right]
  have h2 : (c*d+c*(n-d))%n=0 := by
    rw [← Nat.mul_add,Nat.add_sub_of_le hd,Nat.mul_mod_left]
  exact mod_cancel hn (h1.trans h2.symm)

theorem opposite_pattern {h c : Nat} (hh : 2≤h) (hc : c≤2*h+1) :
    scaledPattern h (2*h+1-c)=(negativePattern h).map (fun d => c*d%(2*h+1)) := by
  rw [scaledPattern,negativePattern,List.map_map]
  apply List.map_congr_left
  intro d hd
  exact opposite_scale (by omega) hc (by have := pattern_mem_bounds hh hd; omega)

theorem scaled_paired_count {h c d : Nat} (hh : 2≤h) (hc : Nat.Coprime (2*h+1) c)
    (hcb : c≤2*h+1) (hd : 0<d) (hm : d<2*h+1) :
    (scaledPattern h c ++ scaledPattern h (2*h+1-c)).count ((c*d)%(2*h+1)) =
      if d=1 ∨ d=2*h then 3 else 2 := by
  rw [opposite_pattern hh hcb,scaledPattern,← List.map_append,count_image (fun x => c*x%(2*h+1)) d (pattern h ++ negativePattern h)]
  · exact paired_count hh hd hm
  · intro x hx
    have hb : x<2*h+1 := by
      rcases List.mem_append.mp hx with hx | hx
      · exact (pattern_mem_bounds hh hx).2
      · obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
        have hy' := pattern_mem_bounds hh hy
        omega
    constructor
    · exact mul_mod_inj (by omega) hc hb hm
    · intro he; rw [he]

/-- The arithmetic of arbitrary lifts depends only on their ordered residue word. -/
theorem residue_take_sum {m : Nat} {xs ys : List Nat}
    (he : xs.map (· % m) = ys) (i : Nat) :
    (xs.take i).sum % m = (ys.take i).sum % m := by
  have hh : (xs.take i).map (fun d => (1*d)%m) = ys.take i := by
    simpa [List.map_take] using congrArg (List.take i) he
  have hs := sum_mod_map m 1 (xs.take i)
  rw [hh,Nat.one_mul] at hs
  exact hs.symm

theorem residue_sum {m : Nat} {xs ys : List Nat}
    (he : xs.map (· % m) = ys) : xs.sum % m = ys.sum % m := by
  have hh : xs.map (fun d => (1*d)%m) = ys := by simpa using he
  have hs := sum_mod_map m 1 xs
  rw [hh,Nat.one_mul] at hs
  exact hs.symm

/-- Lifting a quotient word gives exactly the starter arithmetic, including
    the gcd in the full order m*b, once the total is coprime to b. -/
theorem quotient_lift_starter {h c b : Nat} {xs : List Nat}
    (hh : 2≤h) (hc : Nat.Coprime (2*h+1) c)
    (he : xs.map (· % (2*h+1)) = scaledPattern h c)
    (hn : xs.Nodup) (hr : ∀ d ∈ xs, 0<d ∧ 2*d<(2*h+1)*b)
    (hg : xs.sum.gcd b=1) :
    0 < xs.length ∧ xs.Nodup ∧
    (∀ d∈xs, 1≤d ∧ d≤((2*h+1)*b-1)/2) ∧
    xs.sum.gcd ((2*h+1)*b)=xs.length ∧
    (∀ i j, i<xs.length → j<xs.length →
       (xs.take i).sum%xs.length=(xs.take j).sum%xs.length → i=j) := by
  obtain ⟨hl,_,hzero,hinj⟩ := scaled_quotient hh hc
  have hlen : xs.length=2*h+1 := by
    rw [← hl,← he,List.length_map]
  have hs : xs.sum%(2*h+1)=0 := (residue_sum he).trans hzero
  have hgm : xs.sum.gcd (2*h+1)=2*h+1 := Nat.gcd_eq_right (Nat.dvd_of_mod_eq_zero hs)
  have hdiv := Nat.gcd_mul_right_dvd_mul_gcd xs.sum (2*h+1) b
  rw [hgm,hg,Nat.mul_one] at hdiv
  have hback := Nat.gcd_dvd_gcd_of_dvd_right xs.sum (Nat.dvd_mul_right (2*h+1) b)
  rw [hgm] at hback
  refine ⟨by omega,hn,?_,?_,?_⟩
  · intro d hd
    have := hr d hd
    omega
  · rw [hlen]
    exact Nat.dvd_antisymm hdiv hback
  · intro i j hi hj hij
    rw [hlen] at hi hj hij
    rw [residue_take_sum he i,residue_take_sum he j] at hij
    exact hinj i j hi hj hij

#print axioms quotientHamilton
#print axioms pattern_count
#print axioms scaled_quotient
#print axioms scaled_count
#print axioms scaled_paired_count
#print axioms quotient_lift_starter

end CarouselQuotient34
