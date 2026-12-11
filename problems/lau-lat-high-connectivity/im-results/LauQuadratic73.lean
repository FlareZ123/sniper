import Std

namespace LauQuadratic73

-- The available high--low offsets for independently oriented magic quartets.
def Offset (q o : Nat) : Prop :=
  o=2 ∨ o=3 ∨ (5≤o ∧ o≤2*q-5) ∨ o=2*q-3 ∨ o=2*q-2

def baseHigh (i : Nat) : Bool := i%4==1 || i%4==2

theorem offset_bounds {q o : Nat} (hq : 4≤q) (ho : Offset q o) :
    2≤o ∧ o≤2*q-2 := by
  unfold Offset at ho; omega

theorem offset_reflect {q o : Nat} (hq : 4≤q) (ho : Offset q o) :
    Offset q (2*q-o) := by
  unfold Offset at *; omega

theorem offset_positions {q o : Nat} (hq : 4≤q) (hq4 : q%4=0)
    (ho : Offset q o) :
    ∃ i j : Nat, i<q ∧ j<q ∧ i≠j ∧ i+j+1=o ∧
      (i/4≠j/4 ∨ baseHigh i≠baseHigh j) := by
  rcases ho with h|h|h|h|h
  · subst o
    exact ⟨0,1,by omega,by omega,by decide,by decide,Or.inr (by decide)⟩
  · subst o
    exact ⟨0,2,by omega,by omega,by decide,by decide,Or.inr (by decide)⟩
  · have hq8 : 8≤q := by omega
    by_cases hz : o≤q
    · refine ⟨0,o-1,by omega,by omega,by omega,by omega,Or.inl ?_⟩
      omega
    · refine ⟨q-1,o-q,by omega,by omega,by omega,by omega,Or.inl ?_⟩
      omega
  · refine ⟨q-3,q-1,by omega,by omega,by omega,by omega,Or.inr ?_⟩
    have h1 : (q-3)%4=1 := by omega
    have h3 : (q-1)%4=3 := by omega
    simp [baseHigh,h1,h3]
  · refine ⟨q-2,q-1,by omega,by omega,by omega,by omega,Or.inr ?_⟩
    have h2 : (q-2)%4=2 := by omega
    have h3 : (q-1)%4=3 := by omega
    simp [baseHigh,h2,h3]

def orientedHigh (flip : Nat → Bool) (i : Nat) (col : Bool) : Bool :=
  (baseHigh i ^^ flip (i/4)) ^^ col

theorem orient_pair (i j : Nat) (h : i/4≠j/4 ∨ baseHigh i≠baseHigh j) :
    ∃ flip : Nat → Bool, orientedHigh flip i false=true ∧
      orientedHigh flip j false=false := by
  let flip := fun a : Nat => if a=i/4 then !baseHigh i else baseHigh j
  refine ⟨flip,?_,?_⟩
  · cases hbi : baseHigh i <;> simp [orientedHigh,flip,hbi]
  · by_cases he : j/4=i/4
    · have hne : baseHigh i≠baseHigh j := by
        rcases h with hn|hn
        · exact False.elim (hn he.symm)
        · exact hn
      cases hi : baseHigh i <;> cases hj : baseHigh j <;>
        simp_all [orientedHigh,flip]
    · cases hj : baseHigh j <;> simp [orientedHigh,flip,he,hj]

def value (S X : Int) (flip : Nat → Bool) (col : Bool) (i : Nat) : Int :=
  if orientedHigh flip i col then S-X-(i:Int) else X+(i:Int)

theorem complement_sum (S X : Int) (flip : Nat → Bool) (i : Nat) :
    value S X flip false i + value S X flip true i = S := by
  cases h1 : baseHigh i <;> cases h2 : flip (i/4) <;>
    simp [value,orientedHigh,h1,h2] <;> omega

theorem quartet_sum (S X : Int) (flip : Nat → Bool) (col : Bool) (a : Nat) :
    value S X flip col (4*a) + value S X flip col (4*a+1) +
      value S X flip col (4*a+2) + value S X flip col (4*a+3) = 2*S := by
  have h0 : (4*a)%4=0 := by omega
  have h1 : (4*a+1)%4=1 := by omega
  have h2 : (4*a+2)%4=2 := by omega
  have h3 : (4*a+3)%4=3 := by omega
  have d0 : (4*a)/4=a := by omega
  have d1 : (4*a+1)/4=a := by omega
  have d2 : (4*a+2)/4=a := by omega
  have d3 : (4*a+3)/4=a := by omega
  cases col <;> cases hf : flip a <;>
    simp [value,orientedHigh,baseHigh,h0,h1,h2,h3,d0,d1,d2,d3,hf] <;> omega

def columnSum (S X : Int) (flip : Nat → Bool) (col : Bool) : Nat → Int
  | 0 => 0
  | a+1 => columnSum S X flip col a + value S X flip col (4*a) +
      value S X flip col (4*a+1) + value S X flip col (4*a+2) +
      value S X flip col (4*a+3)

theorem column_sum (S X : Int) (flip : Nat → Bool) (col : Bool) (m : Nat) :
    columnSum S X flip col m = (m:Int)*(2*S) := by
  induction m with
  | zero => simp [columnSum]
  | succ m ih =>
    have h := quartet_sum S X flip col m
    simp only [columnSum,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

-- A literal positive swap with any offset; the reverse yields the negative.
theorem exact_large_swap (q o : Nat) (S X : Int) (hq : 4≤q) (hq4 : q%4=0)
    (ho : Offset q o) :
    ∃ i j : Nat, i<q ∧ j<q ∧ i≠j ∧ ∃ flip : Nat → Bool,
      value S X flip false i-value S X flip false j = S-2*X+1-(o:Int) := by
  obtain ⟨i,j,hi,hj,hij,hs,hori⟩ := offset_positions hq hq4 ho
  obtain ⟨flip,hfi,hfj⟩ := orient_pair i j hori
  refine ⟨i,j,hi,hj,hij,flip,?_⟩
  simp [value,hfi,hfj]
  omega

theorem small_swap_sizes (q : Nat) (S X : Int) (hq : 4≤q) :
    (∃ i j : Nat, i<q ∧ j<q ∧ i≠j ∧
      value S X (fun _=>false) false i-value S X (fun _=>false) false j=1) ∧
    (∃ i j : Nat, i<q ∧ j<q ∧ i≠j ∧
      value S X (fun _=>false) false i-value S X (fun _=>false) false j=3) := by
  constructor
  · exact ⟨1,2,by omega,by omega,by decide,by simp [value,orientedHigh,baseHigh]; omega⟩
  · exact ⟨3,0,by omega,by omega,by decide,by simp [value,orientedHigh,baseHigh]; omega⟩

-- The set of offsets is symmetric and its two-fold sum is the entire interval.
theorem offset_sum_small (q z : Nat) (hq : 4≤q) (hq4 : q%4=0)
    (hz : 4≤z) (hz' : z≤2*q) :
    ∃ a b : Nat, Offset q a ∧ Offset q b ∧ a+b=z := by
  by_cases h4 : q=4
  · subst q
    have h : z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 := by omega
    rcases h with h|h|h|h|h <;> subst z
    · exact ⟨2,2,by unfold Offset; decide,by unfold Offset; decide,by decide⟩
    · exact ⟨2,3,by unfold Offset; decide,by unfold Offset; decide,by decide⟩
    · exact ⟨3,3,by unfold Offset; decide,by unfold Offset; decide,by decide⟩
    · exact ⟨2,5,by unfold Offset; decide,by unfold Offset; decide,by decide⟩
    · exact ⟨2,6,by unfold Offset; decide,by unfold Offset; decide,by decide⟩
  · have h8 : 8≤q := by omega
    by_cases h : z≤6
    · have hh : z=4 ∨ z=5 ∨ z=6 := by omega
      rcases hh with hh|hh|hh <;> subst z
      · exact ⟨2,2,Or.inl rfl,Or.inl rfl,by decide⟩
      · exact ⟨2,3,Or.inl rfl,Or.inr (Or.inl rfl),by decide⟩
      · exact ⟨3,3,Or.inr (Or.inl rfl),Or.inr (Or.inl rfl),by decide⟩
    · by_cases h' : z≤2*q-3
      · exact ⟨2,z-2,Or.inl rfl,by unfold Offset; omega,by omega⟩
      · have hh : z=2*q-2 ∨ z=2*q-1 ∨ z=2*q := by omega
        rcases hh with hh|hh|hh
        · exact ⟨3,2*q-5,Or.inr (Or.inl rfl),by unfold Offset; omega,by omega⟩
        · exact ⟨2,2*q-3,Or.inl rfl,by unfold Offset; omega,by omega⟩
        · exact ⟨2,2*q-2,Or.inl rfl,by unfold Offset; omega,by omega⟩

theorem offset_sum (q z : Nat) (hq : 4≤q) (hq4 : q%4=0)
    (hz : 4≤z) (hz' : z≤4*q-4) :
    ∃ a b : Nat, Offset q a ∧ Offset q b ∧ a+b=z := by
  by_cases h : z≤2*q
  · exact offset_sum_small q z hq hq4 hz h
  · obtain ⟨a,b,ha,hb,hs⟩ := offset_sum_small q (4*q-z) hq hq4 (by omega) (by omega)
    have ha' := offset_bounds hq ha
    have hb' := offset_bounds hq hb
    exact ⟨2*q-a,2*q-b,offset_reflect hq ha,offset_reflect hq hb,by omega⟩

theorem offset_difference (q : Nat) (z : Int) (hq : 4≤q) (hq4 : q%4=0)
    (hlo : 4-2*(q:Int)≤z) (hhi : z≤2*(q:Int)-4) :
    ∃ a b : Nat, Offset q a ∧ Offset q b ∧ (b:Int)-(a:Int)=z := by
  let w := (z+2*(q:Int)).toNat
  have hw : (w:Int)=z+2*(q:Int) := by dsimp [w]; omega
  obtain ⟨a,b,ha,hb,hs⟩ := offset_sum q w hq hq4 (by omega) (by omega)
  have ha' := offset_bounds hq ha
  exact ⟨2*q-a,b,offset_reflect hq ha,hb,by omega⟩

-- Two distinct low-index labels can realize every moderate positive difference.
theorem high_plan (q delta : Nat) (hq : 4≤q) (hq4 : q%4=0) (hd : 4≤delta) :
    ∃ m a b : Nat, 0<m ∧ m≤(delta+q)/(2*q)+1 ∧
      Offset q a ∧ Offset q b ∧ delta+a=2*q*m+b := by
  let p := (delta+q)/(2*q)
  let r := (delta+q)%(2*q)
  have hr : r<2*q := Nat.mod_lt _ (by omega)
  have hp : (2*q)*p + r=delta+q := Nat.div_add_mod (delta+q) (2*q)
  by_cases h : p=0
  · rw [h,Nat.mul_zero,Nat.zero_add] at hp
    have hd' : delta<q := by omega
    obtain ⟨a,b,ha,hb,he⟩ := offset_difference q ((delta:Int)-2*(q:Int)) hq hq4 (by omega) (by omega)
    refine ⟨1,a,b,by decide,Nat.succ_le_succ (Nat.zero_le _),ha,hb,?_⟩
    simp; omega
  · obtain ⟨a,b,ha,hb,he⟩ := offset_difference q ((r:Int)-(q:Int)) hq hq4 (by omega) (by omega)
    refine ⟨p,a,b,Nat.pos_of_ne_zero h,?_ ,ha,hb,?_⟩
    · change p≤p+1; exact Nat.le_succ p
    · omega

-- For a hub deficient by one incidence, choose the sum of the two indices.
-- X=2*M+1+B-b, c=ceil((X+4)/(2q)); all remainders are available exactly.
theorem low_plan (q X : Nat) (hq : 4≤q) (hq4 : q%4=0) :
    ∃ c a b : Nat, 0<c ∧ c=(X+3)/(2*q)+1 ∧
      Offset q a ∧ Offset q b ∧ 2*q*c=X+a+b := by
  let p := (X+3)/(2*q)
  let r := (X+3)%(2*q)
  have hdiv : (2*q)*p+r=X+3 := Nat.div_add_mod (X+3) (2*q)
  have hr : r<2*q := Nat.mod_lt _ (by omega)
  obtain ⟨a,b,ha,hb,he⟩ := offset_sum q (2*q+3-r) hq hq4 (by omega) (by omega)
  refine ⟨p+1,a,b,Nat.zero_lt_succ _,rfl,ha,hb,?_⟩
  rw [Nat.mul_succ]
  omega

-- Greedy allocation of distinct block indices: sum pairs are disjoint;
-- a forbidden index can eliminate at most two difference pairs.
theorem unused_sum_pair (Q s : Nat) (used : List Nat) (hs : s<Q)
    (hcount : used.length < (s+1)/2) :
    ∃ a b : Nat, a<b ∧ b<Q ∧ a+b=s ∧ a∉used ∧ b∉used := by
  classical
  apply Classical.byContradiction
  intro hn
  let canon := fun x : Nat => min x (s-x)
  have sub : List.range ((s+1)/2) ⊆ used.map canon := by
    intro a ha
    have ha' := List.mem_range.mp ha
    let b := s-a
    have hab : a<b := by dsimp [b]; omega
    have hbs : a+b=s := by dsimp [b]; omega
    have hbQ : b<Q := by dsimp [b]; omega
    by_cases hau : a∈used
    · exact List.mem_map.mpr ⟨a,hau,by dsimp [canon]; omega⟩
    · have hbu : b∈used := by
        apply Classical.byContradiction
        intro hbu
        exact hn ⟨a,b,hab,hbQ,hbs,hau,hbu⟩
      exact List.mem_map.mpr ⟨b,hbu,by dsimp [canon]; omega⟩
  have h := List.Nodup.length_le_of_subset List.nodup_range sub
  simp at h
  omega

theorem unused_difference_pair (Q m : Nat) (used : List Nat) (hm : 0<m)
    (hcount : 2*used.length < Q-m) :
    ∃ a b : Nat, a<b ∧ b<Q ∧ b=a+m ∧ a∉used ∧ b∉used := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range (Q-m) ⊆ used ++ used.map (fun x=>x-m) := by
    intro a ha
    have ha' := List.mem_range.mp ha
    let b := a+m
    have hab : a<b := by dsimp [b]; omega
    have hbQ : b<Q := by dsimp [b]; omega
    by_cases hau : a∈used
    · exact List.mem_append_left _ hau
    · have hbu : b∈used := by
        apply Classical.byContradiction
        intro hbu
        exact hn ⟨a,b,hab,hbQ,rfl,hau,hbu⟩
      exact List.mem_append_right _ (List.mem_map.mpr ⟨b,hbu,by dsimp [b]; omega⟩)
  have h := List.Nodup.length_le_of_subset List.nodup_range sub
  simp at h
  omega

inductive Request where
  | sum (s : Nat)
  | diff (m : Nat)

def eligible (Q h : Nat) : Request → Prop
  | .sum s => s<Q ∧ 4*h≤s+1
  | .diff m => 0<m ∧ 4*h≤Q-m

def meets (r : Request) (a b : Nat) : Prop :=
  match r with
  | .sum s => a+b=s
  | .diff m => b=a+m

inductive Plan (Q : Nat) : List Nat → List Request → Prop
  | nil (used) : Plan Q used []
  | cons {used rs r a b} : a<b → b<Q → a∉used → b∉used → meets r a b →
      Plan Q (a::b::used) rs → Plan Q used (r::rs)

theorem greedy_plan (Q h : Nat) (rs : List Request) (used : List Nat)
    (hsize : used.length+2*rs.length≤2*h)
    (he : ∀ r∈rs, eligible Q h r) : Plan Q used rs := by
  induction rs generalizing used with
  | nil => exact .nil used
  | cons r rs ih =>
    have hel := he r (by simp)
    have ht : ∀ x∈rs, eligible Q h x := fun x hx => he x (by simp [hx])
    have sz : used.length+2≤2*h := by simp at hsize; omega
    cases r with
    | sum s =>
      have hh : s<Q ∧ 4*h≤s+1 := hel
      obtain ⟨a,b,hab,hb,ha,hau,hbu⟩ := unused_sum_pair Q s used hh.1 (by omega)
      exact .cons hab hb hau hbu ha (ih (a::b::used) (by simp at *; omega) ht)
    | diff m =>
      have hh : 0<m ∧ 4*h≤Q-m := hel
      obtain ⟨a,b,hab,hb,ha,hau,hbu⟩ := unused_difference_pair Q m used hh.1 (by omega)
      exact .cons hab hb hau hbu ha (ih (a::b::used) (by simp at *; omega) ht)

#print axioms offset_positions
#print axioms orient_pair
#print axioms complement_sum
#print axioms column_sum
#print axioms exact_large_swap
#print axioms small_swap_sizes
#print axioms offset_sum
#print axioms offset_difference
#print axioms high_plan
#print axioms low_plan
#print axioms greedy_plan

end LauQuadratic73
