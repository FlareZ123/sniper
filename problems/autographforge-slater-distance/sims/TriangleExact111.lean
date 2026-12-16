import SlaterExact111

namespace TriangleExact111
open SlaterExact111

/-- The extra-page count N is arbitrary. Satellite 0 is a distinguished
book page. Satellite i>0 is the off-spine vertex of triangle i. -/
inductive TV (m N : Nat)
| spine : Fin (m+1) → TV m N
| sat : Fin (m+1) → TV m N
| hub : TV m N
| page : Fin N → TV m N

def adj {m N : Nat} : TV m N → TV m N → Prop
| .spine i, .spine j => i.val+1=j.val ∨ j.val+1=i.val
| .spine i, .sat j => i.val=j.val ∨ i.val+1=j.val
| .sat j, .spine i => i.val=j.val ∨ i.val+1=j.val
| .spine i, .hub => i.val=0
| .hub, .spine i => i.val=0
| .spine i, .page _ => i.val=0
| .page _, .spine i => i.val=0
| .sat j, .hub => j.val=0
| .hub, .sat j => j.val=0
| .hub, .page _ => True
| .page _, .hub => True
| _, _ => False

def lev {m N : Nat} : TV m N → Nat
| .spine i => 2*i.val+1
| .sat i => 2*i.val
| _ => 0

theorem adj_symm {m N : Nat} (u v : TV m N) : adj u v → adj v u := by
  cases u <;> cases v <;> simp [adj] <;> omega

theorem adj_irrefl {m N : Nat} (u : TV m N) : ¬ adj u u := by
  cases u <;> simp [adj]

theorem lev_two {m N : Nat} (u v : TV m N) (h : adj u v) :
    lev u ≤ lev v+2 ∧ lev v ≤ lev u+2 := by
  cases u <;> cases v <;> simp only [adj,lev] at * <;> omega

theorem lev_sat {m N : Nat} (u : TV m N) (j : Fin (m+1)) (h : adj u (.sat j)) :
    lev u ≤ 2*j.val+1 ∧ 2*j.val ≤ lev u+1 := by
  cases u <;> simp only [adj,lev] at * <;> omega

theorem reach_two {m N : Nat} {u v : TV m N} {r : Nat} (h : Reach adj r u v) :
    lev u ≤ lev v+2*r ∧ lev v ≤ lev u+2*r := by
  induction h with
  | refl _ => omega
  | step h ha ih => have := lev_two _ _ ha; omega
  | wait h ih => omega

theorem reach_sat {m N : Nat} {u : TV m N} {j : Fin (m+1)} {r : Nat}
    (hr : 0<r) (h : Reach adj r u (.sat j)) :
    lev u ≤ 2*j.val+(2*r-1) ∧ 2*j.val ≤ lev u+(2*r-1) := by
  cases h with
  | refl _ => omega
  | step h ha =>
    have h1 := reach_two h
    have h2 := lev_sat _ _ ha
    omega
  | wait h =>
    have h1 := reach_two h
    simp only [lev] at h1 ⊢
    omega

def triLabels (a r : Nat) : List Nat :=
  if r=0 then [a/2] else (List.range (2*r)).map (fun i => (a+1)/2-r+i)

def triCap (r : Nat) : Nat := if r=0 then 1 else 2*r

theorem triLabels_len (a r : Nat) : (triLabels a r).length = triCap r := by
  by_cases h : r=0 <;> simp [triLabels,triCap,h]

theorem triLabels_mem (a r j : Nat) (hr : 0<r)
    (h1 : a ≤ 2*j+(2*r-1)) (h2 : 2*j ≤ a+(2*r-1)) : j ∈ triLabels a r := by
  unfold triLabels
  rw [ite_eq_right (by omega)]
  apply List.mem_map.mpr
  refine ⟨j-((a+1)/2-r),List.mem_range.mpr (by omega),?_⟩
  omega

theorem reach_zero {V : Type} {a : V → V → Prop} {u v : V} (h : Reach a 0 u v) : u=v := by
  cases h
  rfl

theorem covered_mark {m N : Nat} (u : TV m N) (j : Fin (m+1)) (r : Nat)
    (h : Reach adj r u (.sat j)) : j.val ∈ triLabels (lev u) r := by
  by_cases hr : r=0
  · subst r
    have he := reach_zero h
    subst u
    simp [triLabels,lev]
  · obtain ⟨h1,h2⟩ := reach_sat (by omega) h
    exact triLabels_mem _ _ _ (by omega) h1 h2

theorem triCap_sum (k : Nat) (hk : k>0) :
    ((List.finRange k).map (fun i => triCap i.val)).sum = k*(k-1)+1 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=0
    · subst k; decide
    · rw [List.finRange_succ_last,List.map_append,List.map_singleton,List.sum_append,List.sum_singleton,List.map_map]
      simp only [Function.comp_def,Fin.val_castSucc,Fin.val_last]
      rw [ih (by omega)]
      have hk1 : k-1+1=k := by omega
      have he := congrArg (fun z => k*z) hk1
      simp [Nat.mul_add] at he
      simp [triCap,h,Nat.succ_mul]
      omega

theorem tri_lower (m N k : Nat) (hb : BurnsIn (@adj m N) k) : m≤k*(k-1) := by
  obtain ⟨ign,hi⟩ := hb
  have hk : k>0 := by obtain ⟨i,_⟩ := hi (.hub); exact Nat.zero_lt_of_lt i.isLt
  let C := fun i : Fin k => triLabels (lev (ign i)) i.val
  have hc : ∀ j < m+1, ∃ i, j ∈ C i := by
    intro j hj
    obtain ⟨i,hr⟩ := hi (.sat ⟨j,hj⟩)
    exact ⟨i,covered_mark _ _ _ hr⟩
  have h := list_cover_bound C hc
  simp only [C,triLabels_len,triCap_sum k hk] at h
  omega

/-- Spines are a path. -/
theorem spine_up {m N : Nat} (u v : Fin (m+1)) (r : Nat) (h : u.val+r=v.val) :
    Reach (@adj m N) r (.spine u) (.spine v) := by
  induction r generalizing v with
  | zero => have he : u=v := Fin.ext (by omega); subst v; exact .refl _
  | succ r ih =>
    let w : Fin (m+1) := ⟨u.val+r,by have := v.isLt; omega⟩
    exact .step (ih w rfl) (Or.inl (by dsimp [w]; omega))

theorem spine_down {m N : Nat} (u v : Fin (m+1)) (r : Nat) (h : v.val+r=u.val) :
    Reach (@adj m N) r (.spine u) (.spine v) := by
  induction r generalizing v with
  | zero => have he : u=v := Fin.ext (by omega); subst v; exact .refl _
  | succ r ih =>
    let w : Fin (m+1) := ⟨v.val+1,by have := u.isLt; omega⟩
    exact .step (ih w (by dsimp [w]; omega)) (Or.inr rfl)

theorem spine_interval {m N : Nat} (u v : Fin (m+1)) (r : Nat)
    (h1 : u.val≤v.val+r) (h2 : v.val≤u.val+r) :
    Reach (@adj m N) r (.spine u) (.spine v) := by
  by_cases h : u.val≤v.val
  · exact reach_mono (spine_up u v (v.val-u.val) (by omega)) (by omega)
  · exact reach_mono (spine_down u v (u.val-v.val) (by omega)) (by omega)

theorem sat_interval {m N : Nat} (u v : Fin (m+1)) (r : Nat)
    (h1 : u.val+1≤v.val+r) (h2 : v.val≤u.val+r) :
    Reach (@adj m N) r (.spine u) (.sat v) := by
  by_cases h : v.val≤u.val
  · have hs : u.val-v.val+1≤r := by omega
    exact reach_mono (.step (spine_down u v (u.val-v.val) (by omega)) (Or.inl rfl)) hs
  · let w : Fin (m+1) := ⟨v.val-1,by have := v.isLt; omega⟩
    have hs : w.val-u.val+1≤r := by dsimp [w]; omega
    exact reach_mono (.step (spine_up u w (w.val-u.val) (by dsimp [w]; omega)) (Or.inr (by dsimp [w]; omega))) hs

theorem core_reach {m N : Nat} (u : Fin (m+1)) (r : Nat) (hr : u.val+1≤r) :
    Reach (@adj m N) r (.spine u) .hub ∧
    (∀ p : Fin N, Reach (@adj m N) r (.spine u) (.page p)) ∧
    Reach (@adj m N) r (.spine u) (.sat ⟨0,by omega⟩) := by
  let z : Fin (m+1) := ⟨0,by omega⟩
  have hz : Reach (@adj m N) u.val (.spine u) (.spine z) := spine_down u z u.val (by dsimp [z]; omega)
  exact ⟨reach_mono (.step hz rfl) hr,fun p => reach_mono (.step hz rfl) hr,reach_mono (.step hz (Or.inl rfl)) hr⟩

/-- Consecutive positive-radius blocks, after the initial special block. -/
theorem triangle_tiling (k j : Nat) (hj : 0<j) (h : j≤k*(k+1)) :
    ∃ r : Nat, 1≤r ∧ r≤k ∧ r*(r-1)<j ∧ j≤r*(r+1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hk : j≤k*(k+1)
    · obtain ⟨r,h1,h2,h3,h4⟩ := ih hk
      exact ⟨r,h1,by omega,h3,h4⟩
    · exact ⟨k+1,by omega,by omega,by simpa [Nat.mul_comm] using Nat.lt_of_not_ge hk,h⟩

theorem block_interval (a r j m : Nat) (hr : r>0) (hj : j≤m)
    (h1 : a+r*(r-1)<j) (h2 : j≤a+r*(r+1)) :
    min (a+r*r) m+1≤j+r ∧ j≤min (a+r*r) m+r := by
  have he := congrArg (fun z => r*z) (show r-1+1=r by omega)
  simp [Nat.mul_add] at he
  simp [Nat.mul_add] at h2
  omega

/-- The exact construction uses radius k-1 for the book and first tail
block, radius zero for the next satellite, then radii 1,...,k-2. -/
theorem tri_upper (m N k : Nat) (hk : 3≤k) (hm : m≤k*(k-1)) :
    BurnsIn (@adj m N) k := by
  let a := 2*(k-1)
  let first : Fin (m+1) := ⟨min (k-2) m,by omega⟩
  let center : Fin k → TV m N := fun i =>
    if i.val=k-1 then .spine first
    else if i.val=0 then .sat ⟨min a m,by omega⟩
    else .spine ⟨min (a+i.val*i.val) m,by omega⟩
  let last : Fin k := ⟨k-1,by omega⟩
  let zero : Fin k := ⟨0,by omega⟩
  have hl : center last=.spine first := by simp [center,last]
  have hz : center zero=.sat ⟨min a m,by omega⟩ := by simp [center,zero]; omega
  have hc : first.val+1≤k-1 := by dsimp [first]; omega
  have hcore := core_reach (N:=N) first (k-1) hc
  have hdecomp : k*(k-1)=a+(k-2)*(k-1) := by
    calc
      k*(k-1) = ((k-2)+2)*(k-1) := congrArg (fun z => z*(k-1)) (by omega)
      _ = a+(k-2)*(k-1) := by rw [Nat.add_mul]; simp [a,Nat.add_comm]
  refine ⟨center,?_⟩
  intro v
  cases v with
  | hub => exact ⟨last,by rw [hl]; exact hcore.1⟩
  | page p => exact ⟨last,by rw [hl]; exact hcore.2.1 p⟩
  | spine j =>
    by_cases h : j.val<a
    · refine ⟨last,?_⟩
      rw [hl]
      apply spine_interval
      · dsimp [first,last]; omega
      · dsimp [first,last,a] at *; omega
    · by_cases he : j.val=a
      · let one : Fin k := ⟨1,by omega⟩
        refine ⟨one,?_⟩
        have hcenter : center one=.spine ⟨min (a+1) m,by omega⟩ := by
          simp [center,one]; omega
        rw [hcenter]
        apply spine_interval <;> dsimp [one] <;> omega
      · have hb : j.val-a≤(k-2)*((k-2)+1) := by
          have he : (k-2)+1=k-1 := by omega
          rw [he]
          have := j.isLt
          omega
        obtain ⟨r,hr1,hr2,hr3,hr4⟩ := triangle_tiling (k-2) (j.val-a) (by omega) hb
        let rr : Fin k := ⟨r,by omega⟩
        have hcenter : center rr=.spine ⟨min (a+r*r) m,by omega⟩ := by
          have hne : r≠k-1 := by omega
          have hn0 : r≠0 := by omega
          simp [center,rr,hne,hn0]
        have hd := block_interval a r j.val m (by omega) (by have := j.isLt; omega) (by omega) (by omega)
        refine ⟨rr,?_⟩
        rw [hcenter]
        apply spine_interval <;> dsimp [rr] <;> omega
  | sat j =>
    by_cases h : j.val<a
    · refine ⟨last,?_⟩
      rw [hl]
      apply sat_interval
      · dsimp [first,last]; omega
      · dsimp [first,last,a] at *; omega
    · by_cases he : j.val=a
      · refine ⟨zero,?_⟩
        rw [hz]
        have hf : (⟨min a m,by omega⟩ : Fin (m+1))=j := Fin.ext (by change min a m=j.val; have := j.isLt; omega)
        rw [hf]
        exact .refl _
      · have hb : j.val-a≤(k-2)*((k-2)+1) := by
          have he : (k-2)+1=k-1 := by omega
          rw [he]
          have := j.isLt
          omega
        obtain ⟨r,hr1,hr2,hr3,hr4⟩ := triangle_tiling (k-2) (j.val-a) (by omega) hb
        let rr : Fin k := ⟨r,by omega⟩
        have hcenter : center rr=.spine ⟨min (a+r*r) m,by omega⟩ := by
          have hne : r≠k-1 := by omega
          have hn0 : r≠0 := by omega
          simp [center,rr,hne,hn0]
        have hd := block_interval a r j.val m (by omega) (by have := j.isLt; omega) (by omega) (by omega)
        refine ⟨rr,?_⟩
        rw [hcenter]
        apply sat_interval <;> dsimp [rr] <;> omega

/-- The two-round exception: no radius-one ball misses only one vertex
    when the tail contains at least two triangles. -/
theorem reach_one {V : Type} {a : V → V → Prop} {u v : V} (h : Reach a 1 u v) : u=v ∨ a u v := by
  cases h with
  | step h ha =>
    have he := reach_zero h
    subst_vars
    exact Or.inr ha
  | wait h => exact Or.inl (reach_zero h)

theorem two_missed {m N : Nat} (hm : 2≤m) (u : TV m N) :
    ∃ v w : TV m N, v≠w ∧ u≠v ∧ u≠w ∧ ¬adj u v ∧ ¬adj u w := by
  let z : Fin (m+1) := ⟨0,by omega⟩
  let o : Fin (m+1) := ⟨1,by omega⟩
  let t : Fin (m+1) := ⟨2,by omega⟩
  cases u with
  | spine i =>
    by_cases h : i.val=0
    · refine ⟨.spine t,.sat t,by simp,?_,by simp,?_,?_⟩
      · intro he
        have hi : i.val=t.val := congrArg Fin.val (TV.spine.inj he)
        dsimp [t] at hi
        omega
      · simp only [adj,not_or]; dsimp [t]; omega
      · simp only [adj,not_or]; dsimp [t]; omega
    · exact ⟨.hub,.sat z,by simp,by simp,by simp,by simpa only [adj] using h,by simp only [adj,not_or]; dsimp [z]; omega⟩
  | sat i =>
    by_cases h : i.val=0
    · refine ⟨.spine o,.sat o,by simp,by simp,?_,?_,by simp [adj]⟩
      · intro he
        have hi : i.val=o.val := congrArg Fin.val (TV.sat.inj he)
        dsimp [o] at hi
        omega
      · simp only [adj,not_or]; dsimp [o]; omega
    · refine ⟨.hub,.sat z,by simp,by simp,?_,by simpa only [adj] using h,by simp [adj]⟩
      intro he
      have hi : i.val=z.val := congrArg Fin.val (TV.sat.inj he)
      exact h hi
  | hub => exact ⟨.spine o,.sat o,by simp,by simp,by simp,by simp [adj,o],by simp [adj,o]⟩
  | page p => exact ⟨.spine o,.sat o,by simp,by simp,by simp,by simp [adj,o],by simp [adj]⟩

theorem not_two (m N : Nat) (hm : 2≤m) : ¬ BurnsIn (@adj m N) 2 := by
  rintro ⟨ign,hi⟩
  obtain ⟨v,w,hvw,hv,hw,hav,haw⟩ := two_missed hm (ign 1)
  obtain ⟨iv,hrv⟩ := hi v
  obtain ⟨iw,hrw⟩ := hi w
  have hiv : iv=0 := by
    by_cases h : iv=0
    · exact h
    exfalso
    have he : iv=1 := by
      apply Fin.ext
      change iv.val=1
      have hb := iv.isLt
      have hn : iv.val≠0 := fun hz => h (Fin.ext hz)
      omega
    subst iv
    exact (reach_one hrv).elim hv hav
  have hiw : iw=0 := by
    by_cases h : iw=0
    · exact h
    exfalso
    have he : iw=1 := by
      apply Fin.ext
      change iw.val=1
      have hb := iw.isLt
      have hn : iw.val≠0 := fun hz => h (Fin.ext hz)
      omega
    subst iw
    exact (reach_one hrw).elim hw haw
  subst iv
  subst iw
  exact hvw ((reach_zero hrv).symm.trans (reach_zero hrw))

theorem triangle_exact (m N k : Nat) (hm : 2≤m) :
    BurnsIn (@adj m N) k ↔ 3≤k ∧ m≤k*(k-1) := by
  constructor
  · intro hb
    have hl := tri_lower m N k hb
    refine ⟨?_,hl⟩
    by_cases hk : 3≤k
    · exact hk
    exfalso
    have he : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases he with h|h|h
    · subst k; omega
    · subst k; omega
    · subst k; exact not_two m N hm hb
  · intro h; exact tri_upper m N k h.1 h.2

#print axioms two_missed
#print axioms not_two
#print axioms triangle_exact

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms reach_sat
#print axioms covered_mark
#print axioms triCap_sum
#print axioms tri_lower
#print axioms spine_interval
#print axioms sat_interval
#print axioms core_reach
#print axioms triangle_tiling
#print axioms block_interval
#print axioms tri_upper

end TriangleExact111
