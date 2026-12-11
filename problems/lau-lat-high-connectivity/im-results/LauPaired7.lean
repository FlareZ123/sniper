import Std

namespace LauPaired7

/-- Pairs of labels at corresponding positions of the two magic columns. -/
def magicPairs (S : Nat) : Nat → Nat → List (Nat × Nat)
  | _, 0 => []
  | x, m+1 => (x,S-x) :: (S-(x+1),x+1) :: (S-(x+2),x+2) ::
      (x+3,S-(x+3)) :: magicPairs S (x+4) m

def first (ps : List (Nat × Nat)) := ps.map Prod.fst

def second (ps : List (Nat × Nat)) := ps.map Prod.snd

def flatten (ps : List (Nat × Nat)) := ps.flatMap fun p => [p.1,p.2]

def paired (S : Nat) (ls : List Nat) := ls.flatMap fun l => [l,S-l]

theorem magic_length (S x m : Nat) : (magicPairs S x m).length=4*m := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih => simp only [magicPairs,List.length_cons,ih]; omega

theorem magic_sums (S x m : Nat) (h : x+4*m≤S) :
    (first (magicPairs S x m)).sum=2*S*m ∧ (second (magicPairs S x m)).sum=2*S*m := by
  induction m generalizing x with
  | zero => simp [magicPairs,first,second]
  | succ m ih =>
    have ht : x+4+4*m≤S := by omega
    obtain ⟨ha,hb⟩ := ih (x+4) ht
    simp only [magicPairs,first,second,List.map_cons,List.sum_cons]
    unfold first at ha
    unfold second at hb
    rw [ha,hb,Nat.mul_succ]
    constructor <;> omega

theorem magic_complement (S x m : Nat) (h : x+4*m≤S) :
    ∀ p ∈ magicPairs S x m, p.1+p.2=S := by
  induction m generalizing x with
  | zero => simp [magicPairs]
  | succ m ih =>
    intro p hp
    simp only [magicPairs,List.mem_cons] at hp
    rcases hp with rfl | rfl | rfl | rfl | hp
    · simp; omega
    · simp; omega
    · simp; omega
    · simp; omega
    · exact ih (x+4) (by omega) p hp

/-- Flattened magic columns consume precisely the complement pairs. -/
theorem magic_perm (S x m : Nat) :
    (flatten (magicPairs S x m)).Perm (paired S (List.range' x (4*m))) := by
  induction m generalizing x with
  | zero => simp [magicPairs,flatten,paired]
  | succ m ih =>
    have ht : 4*(m+1)=4+4*m := by omega
    have hr := List.range'_append (s:=x) (m:=4) (n:=4*m) (step:=1)
    simp only [Nat.one_mul] at hr
    rw [ht,← hr]
    change (x::(S-x)::(S-(x+1))::(x+1)::(S-(x+2))::(x+2)::(x+3)::(S-(x+3))::flatten (magicPairs S (x+4) m)).Perm _
    change List.Perm _ ((x::(S-x)::(x+1)::(S-(x+1))::(x+2)::(S-(x+2))::(x+3)::(S-(x+3))::[]) ++ paired S (List.range' (x+4) (4*m)))
    have p := ih (x+4)
    have p1 := p.cons (S-(x+3)) |>.cons (x+3)
    have p2 := p1.cons (S-(x+2)) |>.cons (x+2)
    have p3 := (List.Perm.swap (x+2) (S-(x+2)) _).trans p2
    have p4 := p3.cons (S-(x+1)) |>.cons (x+1)
    have p5 := (List.Perm.swap (x+1) (S-(x+1)) _).trans p4
    exact p5.cons (S-x) |>.cons x

/-- Q disjoint consecutive q=4m label blocks. -/
def allMagic (S m : Nat) : Nat → Nat → List (Nat × Nat)
  | _, 0 => []
  | x, Q+1 => magicPairs S x m ++ allMagic S m (x+4*m) Q

theorem all_magic_perm (S m x Q : Nat) :
    (flatten (allMagic S m x Q)).Perm (paired S (List.range' x (4*m*Q))) := by
  induction Q generalizing x with
  | zero => simp [allMagic,flatten,paired]
  | succ Q ih =>
    simp only [allMagic,flatten,List.flatMap_append]
    have hp := (magic_perm S x m).append (ih (x+4*m))
    have hr := List.range'_append (s:=x) (m:=4*m) (n:=4*m*Q) (step:=1)
    simp only [Nat.one_mul] at hr
    have he : 4*m+4*m*Q=4*m*(Q+1) := by rw [Nat.mul_succ]; omega
    rw [he] at hr
    rw [← hr]
    unfold paired at *
    rw [List.flatMap_append]
    exact hp

theorem paired_perm (S : Nat) (xs : List Nat) :
    (paired S xs).Perm (xs ++ xs.map (fun x => S-x)) := by
  induction xs with
  | nil => simp [paired]
  | cons x xs ih =>
    change (x :: (S-x) :: paired S xs).Perm (x :: (xs ++ ((S-x)::xs.map (fun y=>S-y))))
    have hp := ih.cons (S-x)
    have hm := (List.perm_append_singleton (S-x) xs).symm.append_right (xs.map (fun y=>S-y))
    simp only [List.append_assoc,List.cons_append] at hm
    exact (hp.trans hm).cons x

theorem reflected_interval (H M : Nat) :
    ((List.range' (H+1) M).map (fun x => 2*H+2*M+1-x)).Perm (List.range' (H+M+1) M) := by
  apply (List.perm_ext_iff_of_nodup _ _).2
  · intro x
    rw [List.mem_map]
    constructor
    · rintro ⟨z,hz,rfl⟩
      obtain ⟨i,hi,ez⟩ := List.mem_range'.mp hz
      simp only [Nat.one_mul] at ez
      apply List.mem_range'.mpr
      exact ⟨M-1-i,by omega,by omega⟩
    · intro hx
      obtain ⟨i,hi,ex⟩ := List.mem_range'.mp hx
      simp only [Nat.one_mul] at ex
      refine ⟨H+M-i,?_,by omega⟩
      apply List.mem_range'.mpr
      exact ⟨M-1-i,by omega,by omega⟩
  · apply List.pairwise_map.mpr
    have hn : (List.range' (H+1) M).Nodup := List.nodup_range'
    apply List.Pairwise.imp_of_mem (l:=List.range' (H+1) M) (R:=fun x y : Nat => x ≠ y) (S:=fun x y => 2*H+2*M+1-x ≠ 2*H+2*M+1-y) _ hn
    intro x y hx hy hne heq
    obtain ⟨i,hi,ex⟩ := List.mem_range'.mp hx
    obtain ⟨j,hj,ey⟩ := List.mem_range'.mp hy
    simp only [Nat.one_mul] at ex ey
    omega
  · exact List.nodup_range'

/-- All labels, including the reserved hub labels, form the exact total permutation. -/
theorem all_labels (H m Q : Nat) :
    (List.range' 1 H ++ flatten (allMagic (2*H+2*(4*m*Q)+1) m (H+1) Q)).Perm
      (List.range' 1 (H+2*(4*m*Q))) := by
  let M := 4*m*Q
  let S := 2*H+2*M+1
  have p := (all_magic_perm S m (H+1) Q).trans (paired_perm S (List.range' (H+1) M))
  have q := (reflected_interval H M).append_left (List.range' (H+1) M)
  have hr := List.range'_append (s:=H+1) (m:=M) (n:=M) (step:=1)
  simp only [Nat.one_mul] at hr
  have he : M+M=2*M := by omega
  have hstart : H+1+M=H+M+1 := by omega
  rw [he,hstart] at hr
  rw [hr] at q
  have u := (p.trans q).append_left (List.range' 1 H)
  have hs := List.range'_append (s:=1) (m:=H) (n:=2*M) (step:=1)
  simp only [Nat.one_mul] at hs
  have hh : 1+H=H+1 := by omega
  rw [hh] at hs
  rw [hs] at u
  exact u


/-- The two adjacent high labels differ by one, and their swap preserves the row sum. -/
theorem unit_swap (S x : Nat) (h : x+2≤S) :
    S-(x+1) = S-(x+2)+1 := by omega

theorem large_swap (H q Q b : Nat) (hq : 4≤q) (hb : b<Q) :
    let x := H+1+q*b
    let S := 2*H+2*q*Q+1
    S-(x+1)-x=2*q*(Q-b)-2 ∧ 0<2*q*(Q-b)-2 := by
  dsimp
  have hh : 1≤Q-b := by omega
  have h := Nat.mul_le_mul_left (2*q) hh
  have he : 2*q*(Q-b)=2*q*Q-2*q*b := Nat.mul_sub_left_distrib _ _ _
  have hs : 2*q*b=2*(q*b) := by rw [Nat.mul_assoc]
  rw [he,hs] at h
  rw [he,hs]
  omega

/-- The arithmetic grid has a close index before excluding already used ones. -/
theorem grid_initial (H q Q delta : Nat) (hq : 4≤q) (hQ : 0<Q)
    (hd : 1≤delta) (hmax : delta≤2*q*Q+4*H+1) :
    ∃ u, 1≤u ∧ u≤Q ∧
      2*q*u-2≤delta+(4*H+4+2*q) ∧ delta≤2*q*u-2+(4*H+4+2*q) := by
  let p:=2*q
  let f:=(delta+2)/p
  have hp : 0<p := by dsimp [p]; omega
  have hmod := Nat.mod_lt (delta+2) hp
  have hdiv := Nat.mod_add_div (delta+2) p
  change (delta+2)%p+p*f=delta+2 at hdiv
  have hfloor : p*f≤delta+2 := by omega
  have hceil : delta+2<p*f+p := by omega
  have hp2 : 2≤p := by dsimp [p]; omega
  change delta≤p*Q+4*H+1 at hmax
  change ∃ u, 1≤u ∧ u≤Q ∧ p*u-2≤delta+(4*H+4+p) ∧ delta≤p*u-2+(4*H+4+p)
  by_cases hz : f=0
  · rw [hz,Nat.mul_zero] at hceil
    refine ⟨1,by omega,by omega,?_,?_⟩ <;> simp only [Nat.mul_one] <;> omega
  · by_cases hf : Q<f
    · have hpQ : p*Q≤p*f := Nat.mul_le_mul_left p (by omega)
      have hpQ2 : 2≤p*Q := by
        have ht := Nat.mul_le_mul_left p (show 1≤Q by omega)
        simp only [Nat.mul_one] at ht
        omega
      exact ⟨Q,by omega,by omega,by omega,by omega⟩
    · have hpf2 : 2≤p*f := by
        have ht := Nat.mul_le_mul_left p (show 1≤f from Nat.pos_of_ne_zero hz)
        simp only [Nat.mul_one] at ht
        omega
      exact ⟨f,Nat.pos_of_ne_zero hz,Nat.le_of_not_gt hf,by omega,by omega⟩

/-- With at most H excluded indices, a nearby unused index always exists. -/
theorem nearby_unused (H Q u : Nat) (used : List Nat) (hQ : H+1≤Q)
    (hu : 1≤u ∧ u≤Q) (hlen : used.length≤H) :
    ∃ v, 1≤v ∧ v≤Q ∧ v∉used ∧ v≤u+H ∧ u≤v+H := by
  let s:=min (Q-H) u
  have hs : 1≤s ∧ s≤u ∧ u≤s+H ∧ s+H≤Q := by
    dsimp [s]
    rw [Nat.min_def]
    split <;> omega
  let ls:=List.range' s (H+1)
  have hnot : ∃ v ∈ ls, v∉used := by
    apply Classical.byContradiction
    intro h
    have hsub : ls⊆used := by
      intro v hv
      apply Classical.byContradiction
      intro hn
      exact h ⟨v,hv,hn⟩
    have hn : ls.Nodup := List.nodup_range'
    have hl := List.Nodup.length_le_of_subset hn hsub
    have he : ls.length=H+1 := by simp [ls]
    omega
  obtain ⟨v,hv,hnu⟩ := hnot
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hv
  simp only [Nat.one_mul] at he
  exact ⟨v,by omega,by omega,hnu,by omega,by omega⟩

/-- Quantified bounded-error large transfer with arbitrary finite exclusions. -/
theorem available_grid (H q Q delta : Nat) (used : List Nat)
    (hq : 4≤q) (hQ : H+1≤Q) (hd : 1≤delta)
    (hmax : delta≤2*q*Q+4*H+1) (hlen : used.length≤H) :
    ∃ u, 1≤u ∧ u≤Q ∧ u∉used ∧
      2*q*u-2≤delta+(4*H+4+2*q*(H+1)) ∧
      delta≤2*q*u-2+(4*H+4+2*q*(H+1)) := by
  obtain ⟨u,hu,hU,h1,h2⟩ := grid_initial H q Q delta hq (by omega) hd hmax
  obtain ⟨v,hv,hV,hnu,hvu,huv⟩ := nearby_unused H Q u used hQ ⟨hu,hU⟩ hlen
  let p:=2*q
  have hp : 2≤p := by dsimp [p]; omega
  have hmul1 := Nat.mul_le_mul_left p hvu
  have hmul2 := Nat.mul_le_mul_left p huv
  rw [Nat.mul_add] at hmul1 hmul2
  have hmul3 := Nat.mul_le_mul_left p hv
  have hmul4 := Nat.mul_le_mul_left p hu
  simp only [Nat.mul_one] at hmul3 hmul4
  have he : 4*H+4+p*(H+1)=4*H+4+p+p*H := by rw [Nat.mul_succ]; omega
  change p*u-2≤delta+(4*H+4+p) at h1
  change delta≤p*u-2+(4*H+4+p) at h2
  refine ⟨v,hv,hV,hnu,?_,?_⟩
  · change p*v-2≤delta+(4*H+4+p*(H+1))
    rw [he]; omega
  · change delta≤p*v-2+(4*H+4+p*(H+1))
    rw [he]; omega

/-- Adjust an integer class total using fewer than h unit additions. -/
theorem modular_adjust (T h : Nat) (hh : 0<h) : ∃ a<h, (T+a)%h=0 := by
  let r:=T%h
  have hr : r<h := Nat.mod_lt _ hh
  by_cases h0 : r=0
  · exact ⟨0,hh,by simpa [r] using h0⟩
  · refine ⟨h-r,by omega,?_⟩
    have hlt : h-r<h := by omega
    rw [Nat.add_mod, Nat.mod_eq_of_lt hlt]
    change (r+(h-r))%h=0
    have he : r+(h-r)=h := by omega
    rw [he,Nat.mod_self]

/-- A bounded number of hubs realizes every exact cycle-rank residue. -/
theorem cycle_rank_residue (mu B d : Nat) (hB : 0<B) (hd : 2≤d) :
    ∃ H, B≤H ∧ H<B+2*(d-1) ∧ (mu+H-1)%(2*(d-1))=0 := by
  obtain ⟨a,ha,hmod⟩ := modular_adjust (mu+B-1) (2*(d-1)) (by omega)
  refine ⟨B+a,by omega,by omega,?_⟩
  have he : mu+(B+a)-1=(mu+B-1)+a := by omega
  rw [he]
  exact hmod

end LauPaired7
