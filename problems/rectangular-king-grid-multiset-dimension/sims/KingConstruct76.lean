import KingUpper76

set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace KingUpper76

-- A finite subset can be isolated from a multiset profile by cancelling
-- the contributions of every other (row-blind) landmark.
theorem cancel_to_subset (s a : List Point) (p q : Point)
    (hn : s.Nodup) (ha : a.Nodup) (hsub : ∀ v ∈ a, v ∈ s)
    (hb : ∀ v ∈ s, v ∉ a → dist p.1 p.2 v.1 v.2 = dist q.1 q.2 v.1 v.2)
    (h : (profile s p).Perm (profile s q)) : (profile a p).Perm (profile a q) := by
  let active : Point → Bool := fun v => decide (v∈a)
  have hf := cancel_blind s p q active (by
    intro v hv hfalse; apply hb v hv; simpa [active] using hfalse) h
  have hfn : (s.filter active).Nodup := List.Pairwise.filter active hn
  have hs : (s.filter active).Perm a := (List.perm_ext_iff_of_nodup hfn ha).mpr (by
    intro v; simp only [List.mem_filter,active,decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨hsub v h,h⟩⟩)
  exact (hs.map (fun (v:Point) => dist p.1 p.2 v.1 v.2)).symm.trans
    (hf.trans (hs.map (fun (v:Point) => dist q.1 q.2 v.1 v.2)))

theorem dist_zero_iff (p q : Point) : dist p.1 p.2 q.1 q.2=0 ↔ p=q := by
  rcases p with ⟨x,y⟩; rcases q with ⟨a,b⟩
  simp only [dist,Prod.mk.injEq,Prod.fst,Prod.snd]; omega

theorem zero_mem_profile (s : List Point) (p : Point) : 0 ∈ profile s p ↔ p ∈ s := by
  simp only [profile,List.mem_map,dist_zero_iff]
  constructor
  · rintro ⟨a,ha,rfl⟩; exact ha
  · intro hp; exact ⟨p,hp,rfl⟩

theorem unique_column_zero (s : List Point) (x y z b : Int)
    (hm : (x,b)∈s) (hu : ∀ a ∈ s, a.1=x → a.2=b)
    (h : (profile s (x,y)).Perm (profile s (x,z))) (hy : y=b ∨ z=b) : y=z := by
  rcases hy with hy|hz
  · subst y
    have he := (zero_mem_profile s (x,z)).mp (h.mem_iff.mp ((zero_mem_profile s (x,b)).mpr hm))
    exact (hu (x,z) he rfl).symm
  · subst z
    have he := (zero_mem_profile s (x,y)).mp (h.mem_iff.mpr ((zero_mem_profile s (x,b)).mpr hm))
    exact hu (x,y) he rfl

-- Reversed prefix indexing keeps the last prefix mark at row zero.
def zigRow (L j : Int) : Int := if j%2=0 then 0 else L

def zigMark (C L g j : Int) : Point := (C-j*g,zigRow L j)

def zig (C L g : Int) (N : Nat) : List Point :=
  (List.range (N+1)).map (fun (j:Nat) => zigMark C L g (Int.ofNat j))

theorem zig_mem_iff (C L g : Int) (N : Nat) (p : Point) :
    p∈zig C L g N ↔ ∃ j:Int, 0≤j ∧ j≤(N:Int) ∧ p=zigMark C L g j := by
  constructor
  · intro hp
    obtain ⟨j,hj,he⟩ := List.mem_map.mp hp
    exact ⟨(j:Int),by omega,by have := List.mem_range.mp hj; omega,he.symm⟩
  · rintro ⟨j,h0,hN,rfl⟩
    have he := Int.toNat_of_nonneg h0
    apply List.mem_map.mpr
    refine ⟨j.toNat,List.mem_range.mpr (by omega),?_⟩
    exact congrArg (zigMark C L g) he

theorem zig_contains (C L g : Int) (N : Nat) (j : Int) (h0 : 0≤j) (hN : j≤(N:Int)) :
    zigMark C L g j ∈ zig C L g N :=
  (zig_mem_iff C L g N _).mpr ⟨j,h0,hN,rfl⟩

theorem zig_col_inj (C L g i j : Int) (hg : 0<g)
    (h : (zigMark C L g i).1=(zigMark C L g j).1) : i=j := by
  simp only [zigMark,Prod.fst] at h
  exact Int.eq_of_mul_eq_mul_right (by omega : g≠0) (by omega : i*g=j*g)

theorem zig_nodup (C L g : Int) (N:Nat) (hg:0<g) : (zig C L g N).Nodup := by
  unfold zig List.Nodup
  rw [List.pairwise_map]
  apply List.Pairwise.imp (l:=List.range (N+1)) (R:=fun a b : Nat => a≠b)
  · intro a b hab he
    have hi := zig_col_inj C L g (a:Int) (b:Int) hg (congrArg Prod.fst he)
    omega
  · exact List.nodup_range

theorem zig_box (C L g : Int) (N:Nat) (hg:0<g) (hL:0≤L) (hC:C=(N:Int)*g)
    (B:Int) (hB:C≤B) (p:Point) (hp:p∈zig C L g N) : box B L p := by
  obtain ⟨j,h0,hN,rfl⟩ := (zig_mem_iff C L g N p).mp hp
  have h1 := Int.mul_nonneg h0 (by omega : 0≤g)
  have h2 := Int.mul_le_mul_of_nonneg_right hN (by omega : 0≤g)
  simp only [box,zigMark,zigRow,Prod.fst,Prod.snd]
  split <;> omega

theorem zig_col_le (C L g : Int) (N:Nat) (hg:0<g) (p:Point) (hp:p∈zig C L g N) : p.1≤C := by
  obtain ⟨j,h0,hN,rfl⟩ := (zig_mem_iff C L g N p).mp hp
  have h1 := Int.mul_nonneg h0 (by omega : 0≤g)
  simp only [zigMark,Prod.fst]; omega

inductive EndKind where
  | odd | double | stair | zero
  deriving DecidableEq

def tail (C L t : Int) : EndKind → List Point
  | .odd => [(C+t,t)]
  | .double => [(C+t,L),(C+t,L-1)]
  | .stair => [(C+t,L),(C+t-1,L-1)]
  | .zero => [(C+t,L),(C+t-2,L-1)]

def goodEnd (L g t : Int) : EndKind → Prop
  | .odd => 1≤t ∧ t<g ∧ t%2=1
  | .double => L=g+1 ∧ 1≤t ∧ t≤g
  | .stair => L=g ∧ 5≤L ∧ 2≤t ∧ t<g
  | .zero => L=g ∧ 5≤L ∧ t=g

def landmarks (C L g t : Int) (N:Nat) (kind:EndKind) : List Point :=
  zig C L g N ++ tail C L t kind

theorem tail_positive (C L g t : Int) (kind:EndKind) (h:goodEnd L g t kind)
    (a:Point) (ha:a∈tail C L t kind) : C<a.1 ∧ a.1≤C+t := by
  cases kind <;> simp [tail,goodEnd] at h ha
  all_goals rcases ha with rfl|rfl <;> omega

theorem tail_positive' (C L g t : Int) (kind:EndKind) (h:goodEnd L g t kind)
    (a:Point) (ha:a∈tail C L t kind) : C<a.1 ∧ a.1≤C+t := by
  exact tail_positive C L g t kind h a ha

theorem tail_nodup (C L g t : Int) (kind:EndKind) (h:goodEnd L g t kind) :
    (tail C L t kind).Nodup := by
  cases kind <;> simp [tail,goodEnd] at h ⊢ <;> omega

theorem tail_box (C L g t : Int) (kind:EndKind) (h:goodEnd L g t kind)
    (hg:3≤g) (hL:g≤L) (hC:0≤C) (a:Point) (ha:a∈tail C L t kind) : box (C+t) L a := by
  cases kind <;> simp [tail,goodEnd] at h ha
  · subst a; simp [box]; omega
  all_goals rcases ha with rfl|rfl <;> simp [box] <;> omega

theorem goodEnd_pos (L g t : Int) (kind:EndKind) (h:goodEnd L g t kind) : 1≤t := by
  cases kind <;> simp [goodEnd] at h <;> omega

theorem landmarks_nodup (C L g t : Int) (N:Nat) (kind:EndKind) (hg:0<g)
    (h:goodEnd L g t kind) : (landmarks C L g t N kind).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨zig_nodup C L g N hg,tail_nodup C L g t kind h,?_⟩
  intro a ha b hb he
  have h1 := zig_col_le C L g N hg a ha
  have h2 := tail_positive C L g t kind h b hb
  rw [he] at h1; omega

theorem landmarks_box (C L g t : Int) (N:Nat) (kind:EndKind) (hg:3≤g)
    (hL:g≤L) (hC:C=(N:Int)*g) (h:goodEnd L g t kind) (a:Point)
    (ha:a∈landmarks C L g t N kind) : box (C+t) L a := by
  have hc : 0≤C := by rw [hC]; exact Int.mul_nonneg (by omega) (by omega)
  have ht := goodEnd_pos L g t kind h
  rcases List.mem_append.mp ha with ha|ha
  · exact zig_box C L g N (by omega) (by omega) hC (C+t) (by omega) a ha
  · exact tail_box C L g t kind h hg hL hc a ha

theorem prefix_contains (C L g t : Int) (N:Nat) (kind:EndKind) (j:Int)
    (h0:0≤j) (hN:j≤(N:Int)) : zigMark C L g j ∈ landmarks C L g t N kind :=
  List.mem_append.mpr (Or.inl (zig_contains C L g N j h0 hN))

theorem tail_contains (C L g t : Int) (N:Nat) (kind:EndKind) (a:Point)
    (ha:a∈tail C L t kind) : a∈landmarks C L g t N kind := List.mem_append.mpr (Or.inr ha)

theorem landmarks_left (C L g t : Int) (N:Nat) (kind:EndKind) (hC:C=(N:Int)*g) :
    ∃ a∈landmarks C L g t N kind, a.1=0 := by
  exact ⟨zigMark C L g (N:Int),prefix_contains C L g t N kind (N:Int) (by omega) (by omega),by simp [zigMark,hC]⟩

theorem landmarks_right (C L g t : Int) (N:Nat) (kind:EndKind) :
    ∃ a∈landmarks C L g t N kind, a.1=C+t := by
  cases kind
  · exact ⟨(C+t,t),by simp [landmarks,tail],rfl⟩
  · exact ⟨(C+t,L),by simp [landmarks,tail],rfl⟩
  · exact ⟨(C+t,L),by simp [landmarks,tail],rfl⟩
  · exact ⟨(C+t,L),by simp [landmarks,tail],rfl⟩

theorem prefix_column_unique (C L g t : Int) (N:Nat) (kind:EndKind) (hg:0<g)
    (he:goodEnd L g t kind) (j:Int) (hj:0≤j ∧ j≤(N:Int)) (a:Point)
    (ha:a∈landmarks C L g t N kind) (hc:a.1=(zigMark C L g j).1) : a.2=zigRow L j := by
  rcases List.mem_append.mp ha with ha|ha
  · obtain ⟨k,hk,hkn,rfl⟩ := (zig_mem_iff C L g N a).mp ha
    have he := zig_col_inj C L g k j hg hc
    subst k; rfl
  · have hpos := tail_positive C L g t kind he a ha
    have hnon := Int.mul_nonneg hj.1 (by omega : 0≤g)
    simp [zigMark] at hc; omega

theorem landmarks_length (C L g t : Int) (N:Nat) (kind:EndKind) :
    (landmarks C L g t N kind).length = N+1+(if kind=.odd then 1 else 2) := by
  cases kind <;> simp [landmarks,zig,tail]

#print axioms cancel_to_subset
#print axioms landmarks_nodup
#print axioms landmarks_box
#print axioms landmarks_length
end KingUpper76

set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace KingUpper76

theorem zigRow_bounds (L j:Int) (hL:0≤L) : 0≤zigRow L j ∧ zigRow L j≤L := by
  unfold zigRow; split <;> omega

theorem zigRow_next (L j:Int) : zigRow L (j+1)=L-zigRow L j := by
  unfold zigRow; split <;> split <;> omega

theorem zigRow_extreme (L j:Int) : zigRow L j=0 ∨ zigRow L j=L := by
  unfold zigRow; split <;> simp

theorem zigRow_prev (L j:Int) : zigRow L (j-1)=L-zigRow L j := by
  have h := zigRow_next L (j-1)
  have he : j-1+1=j := by omega
  rw [he] at h; omega

-- Multiplication by g is monotone. The difference bounds are explicit
-- hypotheses/conclusions, avoiding any nonlinear oracle.
theorem mul_gap (i j g:Int) (hg:0≤g) (h:i+1≤j) : i*g+g≤j*g := by
  have hh:=Int.mul_le_mul_of_nonneg_right h hg
  simpa only [Int.add_mul,Int.one_mul] using hh

theorem mul_gap_two (i j g:Int) (hg:0≤g) (h:i+2≤j) : i*g+2*g≤j*g := by
  have hh:=Int.mul_le_mul_of_nonneg_right h hg
  simpa only [Int.add_mul] using hh

theorem other_prefix_at_column (C L g u j y z:Int) (hg:3≤g) (hL:g≤L ∧ L≤g+1)
    (hne:j≠u) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L)
    (hy0:y≠zigRow L u) (hz0:z≠zigRow L u) :
    dist (C-u*g) y (C-j*g) (zigRow L j) = dist (C-u*g) z (C-j*g) (zigRow L j) := by
  by_cases hnear : j=u+1 ∨ j=u-1
  · have hrow : zigRow L j=L-zigRow L u := by
      rcases hnear with h|h
      · rw [h]; exact zigRow_next L u
      · rw [h]; exact zigRow_prev L u
    have hb : g≤max ((C-u*g)-(C-j*g)) ((C-j*g)-(C-u*g)) := by
      rcases hnear with h|h
      · have hm:=mul_gap u j g (by omega) (by omega); omega
      · have hm:=mul_gap j u g (by omega) (by omega); omega
    rcases zigRow_extreme L u with hr|hr <;> simp only [dist] <;> omega
  · have hb : L≤max ((C-u*g)-(C-j*g)) ((C-j*g)-(C-u*g)) := by
      by_cases hj:j<u
      · have hm:=mul_gap_two j u g (by omega) (by omega); omega
      · have hm:=mul_gap_two u j g (by omega) (by omega); omega
    exact blind_row L (C-u*g) y z (C-j*g) (zigRow L j) hy hz (zigRow_bounds L j (by omega)) hb

theorem other_prefix_between (C L g u j i y z:Int) (hg:3≤g) (hL:g≤L ∧ L≤g+1)
    (hi:1≤i ∧ i<g) (hj:j≠u ∧ j≠u+1) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L) :
    dist (C-u*g-i) y (C-j*g) (zigRow L j) = dist (C-u*g-i) z (C-j*g) (zigRow L j) := by
  have hb : L≤max ((C-u*g-i)-(C-j*g)) ((C-j*g)-(C-u*g-i)) := by
    by_cases hjl : j<u
    · have hm:=mul_gap j u g (by omega) (by omega); omega
    · have hm:=mul_gap_two u j g (by omega) (by omega); omega
  exact blind_row L (C-u*g-i) y z (C-j*g) (zigRow L j) hy hz (zigRow_bounds L j (by omega)) hb

theorem prefix_pair_local (C L g u i y z:Int) (hg:3≤g) (hL:g≤L ∧ L≤g+1)
    (hgo:g%2=1) (hi:0≤i ∧ i≤g) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L)
    (h:(profile [zigMark C L g u,zigMark C L g (u+1)] (C-u*g-i,y)).Perm
       (profile [zigMark C L g u,zigMark C L g (u+1)] (C-u*g-i,z))) : y=z := by
  have hrow := zigRow_next L u
  simp only [profile,List.map_cons,List.map_nil,zigMark,Prod.fst,Prod.snd] at h
  rw [hrow,Int.add_mul,Int.one_mul] at h
  have hgL : L=g ∨ L=g+1 := by omega
  rcases zigRow_extreme L u with hr|hr
  · rw [hr] at h
    have hf (w:Int) (hw:0≤w ∧ w≤L) :
        [dist (C-u*g-i) w (C-u*g) 0,dist (C-u*g-i) w (C-(u*g+g)) (L-0)] =
        [max i w,max (g-i) (L-w)] := by
      simp only [List.cons.injEq,and_true,dist]; constructor <;> omega
    rw [hf y hy,hf z hz] at h
    exact alternating_pair L g i (g-i) y z hgL hgo (by omega) (by omega) (by omega) hy hz h
  · rw [hr] at h
    have hf (w:Int) (hw:0≤w ∧ w≤L) :
        [dist (C-u*g-i) w (C-u*g) L,dist (C-u*g-i) w (C-(u*g+g)) (L-L)] =
        [max i (L-w),max (g-i) (L-(L-w))] := by
      simp only [List.cons.injEq,and_true,dist]; constructor <;> omega
    rw [hf y hy,hf z hz] at h
    have he := alternating_pair L g i (g-i) (L-y) (L-z) hgL hgo (by omega) (by omega) (by omega) (by omega) (by omega) h
    omega

theorem dist_shift (C x y a b:Int) : dist (C+x) y (C+a) b=dist x y a b := by
  simp only [dist]; omega

theorem dist_shift_general (C x y a b:Int) : dist x y a b=dist (x-C) y (a-C) b := by
  simp only [dist]; omega

theorem prefix0_eq (C L g:Int) : zigMark C L g 0=(C,0) := by simp [zigMark,zigRow]

theorem prefix1_eq (C L g:Int) : zigMark C L g 1=(C-g,L) := by simp [zigMark,zigRow]

-- Local terminal profile, translated to the exact small-list lemmas.
theorem end_local (C L g t x y z:Int) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L ∧ L≤g+1) (he:goodEnd L g t kind)
    (hx:C≤x ∧ x≤C+t) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L)
    (h:(profile (zigMark C L g 0 :: tail C L t kind) (x,y)).Perm
       (profile (zigMark C L g 0 :: tail C L t kind) (x,z))) : y=z := by
  have hgL : L=g ∨ L=g+1 := by omega
  rw [prefix0_eq] at h
  cases kind
  · simp only [tail,profile,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    have hf (w:Int) : [dist x w C 0,dist x w (C+t) t]=[dist (x-C) w 0 0,dist (x-C) w t t] := by
      simp only [List.cons.injEq,and_true,dist]; constructor <;> omega
    rw [hf y,hf z] at h
    simp only [goodEnd] at he
    exact odd_remainder_local L t (x-C) y z (by omega) (by omega) (by omega) (by omega) hy hz h
  · simp only [tail,profile,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    have hf (w:Int) : [dist x w C 0,dist x w (C+t) L,dist x w (C+t) (L-1)]=
      [dist (x-C) w 0 0,dist (x-C) w t L,dist (x-C) w t (L-1)] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    simp only [goodEnd] at he
    by_cases hlast:x=C+t
    · have hx':x-C=t := by omega
      rw [hx'] at h
      exact double_end_last L t y z (by omega) (by omega) hy hz h
    · exact double_end_local L t (x-C) y z (by omega) (by omega) (by omega) hy hz h
  · simp only [tail,profile,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    have hf (w:Int) : [dist x w C 0,dist x w (C+t) L,dist x w (C+t-1) (L-1)]=
      [dist (x-C) w 0 0,dist (x-C) w t L,dist (x-C) w (t-1) (L-1)] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    simp only [goodEnd] at he
    by_cases hlast:x=C+t
    · have hx':x-C=t := by omega
      rw [hx'] at h
      exact staircase_last L t y z (by omega) (by omega) (by omega) hy hz h
    · exact staircase_local L t (x-C) y z (by omega) (by omega) (by omega) (by omega) hy hz h
  · simp only [tail,profile,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    simp only [goodEnd] at he
    have hf (w:Int) : [dist x w C 0,dist x w (C+t) L,dist x w (C+t-2) (L-1)]=
      [dist (x-C) w 0 0,dist (x-C) w L L,dist (x-C) w (L-2) (L-1)] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    exact zero_remainder_local L (x-C) y z (by omega) (by omega) (by omega) hy hz h

-- Tail marks remain relevant in the preceding prefix interval except in
-- the odd-L zero-remainder case, where both are row-blind.
theorem end_prefix_local (C L g t i y z:Int) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L ∧ L≤g+1) (he:goodEnd L g t kind) (hn:kind≠.zero)
    (hi:1≤i ∧ i<g) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L)
    (h:(profile ([zigMark C L g 0,zigMark C L g 1]++tail C L t kind) (C-i,y)).Perm
       (profile ([zigMark C L g 0,zigMark C L g 1]++tail C L t kind) (C-i,z))) : y=z := by
  have hgL : L=g ∨ L=g+1 := by omega
  rw [prefix0_eq,prefix1_eq] at h
  cases kind
  · simp only [tail,profile,List.cons_append,List.nil_append,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    have hf (w:Int) : [dist (C-i) w C 0,dist (C-i) w (C-g) L,dist (C-i) w (C+t) t]=
      [dist (-i) w 0 0,dist (-i) w (-g) L,dist (-i) w t t] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    simp only [goodEnd] at he
    exact odd_remainder_prefix L g i t y z hgL hgo hi (by omega) (by omega) hy hz h
  · simp only [tail,profile,List.cons_append,List.nil_append,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    have hf (w:Int) : [dist (C-i) w C 0,dist (C-i) w (C-g) L,dist (C-i) w (C+t) L,dist (C-i) w (C+t) (L-1)]=
      [dist (-i) w 0 0,dist (-i) w (-g) L,dist (-i) w t L,dist (-i) w t (L-1)] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    simp only [goodEnd] at he
    exact double_end_prefix L g i t y z (by omega) hgo hi (by omega) hy hz h
  · simp only [tail,profile,List.cons_append,List.nil_append,List.map_cons,List.map_nil,Prod.fst,Prod.snd] at h
    simp only [goodEnd] at he
    have hf (w:Int) : [dist (C-i) w C 0,dist (C-i) w (C-g) L,dist (C-i) w (C+t) L,dist (C-i) w (C+t-1) (L-1)]=
      [dist (-i) w 0 0,dist (-i) w (-L) L,dist (-i) w t L,dist (-i) w (t-1) (L-1)] := by
      simp only [List.cons.injEq,and_true,dist]; exact ⟨by omega, by omega, by omega, by omega⟩
    rw [hf y,hf z] at h
    exact staircase_prefix L i t y z (by omega) (by omega) (by omega) (by omega) hy hz h
  · exact False.elim (hn rfl)

theorem zero_tail_blind (C L g t x y z:Int) (he:goodEnd L g t .zero)
    (hx:x<C) (hy:0≤y ∧ y≤L) (hz:0≤z ∧ z≤L)
    (a:Point) (ha:a∈tail C L t .zero) : dist x y a.1 a.2=dist x z a.1 a.2 := by
  simp only [tail,List.mem_cons,List.not_mem_nil,or_false] at ha
  simp only [goodEnd] at he
  rcases ha with rfl|rfl <;> simp only [dist,Prod.fst,Prod.snd] <;> omega

#print axioms other_prefix_at_column
#print axioms other_prefix_between
#print axioms prefix_pair_local
#print axioms end_local
#print axioms end_prefix_local
#print axioms zero_tail_blind
end KingUpper76

set_option maxHeartbeats 5000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace KingUpper76

theorem tail_blind_left (C L g t x y z:Int) (kind:EndKind) (hg:3≤g) (hL:g≤L∧L≤g+1)
    (hc:0≤C) (he:goodEnd L g t kind) (hx:x≤C-g) (hy:0≤y∧y≤L) (hz:0≤z∧z≤L)
    (a:Point) (ha:a∈tail C L t kind) : dist x y a.1 a.2=dist x z a.1 a.2 := by
  have hp := tail_positive C L g t kind he a ha
  have hb := tail_box C L g t kind he hg hL.1 hc a ha
  exact blind_row L x y z a.1 a.2 hy hz hb.2.2 (by omega)

theorem prefix_pair_nodup (C L g u:Int) (hg:0<g) :
    ([zigMark C L g u,zigMark C L g (u+1)] : List Point).Nodup := by
  simp [List.nodup_cons]
  intro h
  have := zig_col_inj C L g u (u+1) hg (congrArg Prod.fst h)
  omega

theorem prefix0_tail_nodup (C L g t:Int) (kind:EndKind) (he:goodEnd L g t kind) :
    (zigMark C L g 0 :: tail C L t kind).Nodup := by
  apply List.nodup_cons.mpr
  refine ⟨?_, tail_nodup C L g t kind he⟩
  intro h
  have hp := tail_positive C L g t kind he _ h
  simp [zigMark] at hp

theorem prefix01_tail_nodup (C L g t:Int) (kind:EndKind) (hg:0<g) (he:goodEnd L g t kind) :
    ([zigMark C L g 0,zigMark C L g 1]++tail C L t kind).Nodup := by
  simp only [List.cons_append,List.nil_append]
  apply List.nodup_cons.mpr
  constructor
  · intro hm
    rcases List.mem_cons.mp hm with hm|hm
    · have := zig_col_inj C L g 0 1 hg (congrArg Prod.fst hm); omega
    · have := tail_positive C L g t kind he _ hm; simp [zigMark] at this
  · apply List.nodup_cons.mpr
    refine ⟨?_,tail_nodup C L g t kind he⟩
    intro hm
    have := tail_positive C L g t kind he _ hm
    simp [zigMark] at this; omega

theorem single_prefix_local (C L g u y z:Int) (hy:0≤y∧y≤L) (hz:0≤z∧z≤L)
    (h:(profile [zigMark C L g u] (C-u*g,y)).Perm
       (profile [zigMark C L g u] (C-u*g,z))) : y=z := by
  simp only [profile,List.map_cons,List.map_nil,zigMark,Prod.fst,Prod.snd] at h
  have hm := h.mem_iff.mp (by simp : dist (C-u*g) y (C-u*g) (zigRow L u) ∈
      [dist (C-u*g) y (C-u*g) (zigRow L u)])
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases zigRow_extreme L u with hr|hr <;> simp only [dist,hr] at hm <;> omega

theorem prefix_column_resolves (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g)
    (hL:g≤L∧L≤g+1) (hC:C=(N:Int)*g) (he:goodEnd L g t kind)
    (u y z:Int) (hu:1≤u∧u≤(N:Int)) (hy:0≤y∧y≤L) (hz:0≤z∧z≤L)
    (h:(profile (landmarks C L g t N kind) (C-u*g,y)).Perm
       (profile (landmarks C L g t N kind) (C-u*g,z))) : y=z := by
  by_cases h0:y=zigRow L u ∨ z=zigRow L u
  · exact unique_column_zero _ _ _ _ _ (prefix_contains C L g t N kind u (by omega) hu.2)
      (fun a ha hcol => prefix_column_unique C L g t N kind (by omega) he u (by omega) a ha hcol) h h0
  · have hc:0≤C := by rw [hC]; exact Int.mul_nonneg (by omega) (by omega)
    have hb (a:Point) (ha:a∈landmarks C L g t N kind) (hna:a∉[zigMark C L g u]) :
        dist (C-u*g) y a.1 a.2=dist (C-u*g) z a.1 a.2 := by
      rcases List.mem_append.mp ha with ha|ha
      · obtain ⟨j,hj,hjN,rfl⟩ := (zig_mem_iff C L g N a).mp ha
        have hju:j≠u := by intro hju; subst j; simp at hna
        exact other_prefix_at_column C L g u j y z hg hL hju hy hz (by omega) (by omega)
      · have hm:=mul_gap 0 u g (by omega) hu.1
        exact tail_blind_left C L g t (C-u*g) y z kind hg hL hc he (by omega) hy hz a ha
    have hsub : ∀ a∈[zigMark C L g u],a∈landmarks C L g t N kind := by
      intro a ha; simp only [List.mem_cons,List.not_mem_nil,or_false] at ha
      subst a; exact prefix_contains C L g t N kind u (by omega) hu.2
    exact single_prefix_local C L g u y z hy hz
      (cancel_to_subset _ _ _ _ (landmarks_nodup C L g t N kind (by omega) he) (by simp) hsub hb h)

theorem terminal_resolves (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L∧L≤g+1) (he:goodEnd L g t kind)
    (x y z:Int) (hx:C≤x∧x≤C+t) (hy:0≤y∧y≤L) (hz:0≤z∧z≤L)
    (h:(profile (landmarks C L g t N kind) (x,y)).Perm
       (profile (landmarks C L g t N kind) (x,z))) : y=z := by
  by_cases h0:x=C ∧ (y=0 ∨ z=0)
  · have hrow := h0.2
    have heq := h0.1
    subst x
    have hm := prefix_contains C L g t N kind 0 (by omega) (by omega)
    rw [prefix0_eq] at hm
    apply unique_column_zero _ _ _ _ 0 hm ?_ h hrow
    intro a ha hcol
    have heq : a.1=(zigMark C L g 0).1 := by rw [prefix0_eq]; exact hcol
    simpa [zigRow] using prefix_column_unique C L g t N kind (by omega) he 0 (by omega) a ha heq
  · have hsub : ∀ a∈zigMark C L g 0 :: tail C L t kind,a∈landmarks C L g t N kind := by
      intro a ha
      rcases List.mem_cons.mp ha with ha|ha
      · subst a; exact prefix_contains C L g t N kind 0 (by omega) (by omega)
      · exact tail_contains C L g t N kind a ha
    have hb (a:Point) (ha:a∈landmarks C L g t N kind) (hna:a∉zigMark C L g 0 :: tail C L t kind) :
        dist x y a.1 a.2=dist x z a.1 a.2 := by
      rcases List.mem_append.mp ha with ha|ha
      · obtain ⟨j,hj,hjN,rfl⟩ := (zig_mem_iff C L g N a).mp ha
        have hne:j≠0 := by intro h; subst j; simp at hna
        by_cases hxc:x=C
        · subst x
          have heq := other_prefix_at_column C L g 0 j y z hg hL hne hy hz (by simp [zigRow]; omega) (by simp [zigRow]; omega)
          simpa [zigMark] using heq
        · have hm := mul_gap 0 j g (by omega) (by omega)
          exact blind_row L x y z _ _ hy hz (zigRow_bounds L j (by omega)) (by simp only [zigMark,Prod.fst]; omega)
      · exact False.elim (hna (List.mem_cons.mpr (Or.inr ha)))
    exact end_local C L g t x y z kind hg hgo hL he hx hy hz
      (cancel_to_subset _ _ _ _ (landmarks_nodup C L g t N kind (by omega) he)
        (prefix0_tail_nodup C L g t kind he) hsub hb h)

theorem prefix_interval_resolves (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L∧L≤g+1) (hC:C=(N:Int)*g) (he:goodEnd L g t kind)
    (u i y z:Int) (hu:0≤u∧u+1≤(N:Int)) (hi:1≤i∧i<g) (hy:0≤y∧y≤L) (hz:0≤z∧z≤L)
    (h:(profile (landmarks C L g t N kind) (C-u*g-i,y)).Perm
       (profile (landmarks C L g t N kind) (C-u*g-i,z))) : y=z := by
  by_cases hlast:u=0 ∧ kind≠.zero
  · obtain ⟨rfl,hkind⟩ := hlast
    simp only [Int.zero_mul,Int.sub_zero] at h
    have hsub : ∀ a∈[zigMark C L g 0,zigMark C L g 1]++tail C L t kind,a∈landmarks C L g t N kind := by
      intro a ha
      simp only [List.cons_append,List.nil_append,List.mem_cons] at ha
      rcases ha with rfl|rfl|ha
      · exact prefix_contains C L g t N kind 0 (by omega) (by omega)
      · exact prefix_contains C L g t N kind 1 (by omega) (by omega)
      · exact tail_contains C L g t N kind a ha
    have hb (a:Point) (ha:a∈landmarks C L g t N kind) (hna:a∉[zigMark C L g 0,zigMark C L g 1]++tail C L t kind) :
        dist (C-i) y a.1 a.2=dist (C-i) z a.1 a.2 := by
      rcases List.mem_append.mp ha with ha|ha
      · obtain ⟨j,hj,hjN,rfl⟩ := (zig_mem_iff C L g N a).mp ha
        have hne:j≠0∧j≠1 := by constructor <;> intro heq <;> subst j <;> simp at hna
        simpa [zigMark] using other_prefix_between C L g 0 j i y z hg hL hi (by omega) hy hz
      · exact False.elim (hna (List.mem_append.mpr (Or.inr ha)))
    exact end_prefix_local C L g t i y z kind hg hgo hL he hkind hi hy hz
      (cancel_to_subset _ _ _ _ (landmarks_nodup C L g t N kind (by omega) he)
        (prefix01_tail_nodup C L g t kind (by omega) he) hsub hb h)
  · have hsub : ∀ a∈[zigMark C L g u,zigMark C L g (u+1)],a∈landmarks C L g t N kind := by
      intro a ha
      simp only [List.mem_cons,List.not_mem_nil,or_false] at ha
      rcases ha with rfl|rfl <;> exact prefix_contains C L g t N kind _ (by omega) (by omega)
    have hb (a:Point) (ha:a∈landmarks C L g t N kind) (hna:a∉[zigMark C L g u,zigMark C L g (u+1)]) :
        dist (C-u*g-i) y a.1 a.2=dist (C-u*g-i) z a.1 a.2 := by
      rcases List.mem_append.mp ha with ha|ha
      · obtain ⟨j,hj,hjN,rfl⟩ := (zig_mem_iff C L g N a).mp ha
        have hne:j≠u∧j≠u+1 := by constructor <;> intro h <;> subst j <;> simp at hna
        exact other_prefix_between C L g u j i y z hg hL hi hne hy hz
      · by_cases h0:u=0
        · subst u
          have hk:kind=.zero := by
            by_cases hk:kind=.zero
            · exact hk
            · exact False.elim (hlast ⟨rfl,hk⟩)
          subst kind
          exact zero_tail_blind C L g t _ y z he (by omega) hy hz a ha
        · have hc:0≤C := by rw [hC]; exact Int.mul_nonneg (by omega) (by omega)
          have hm:=mul_gap 0 u g (by omega) (by omega)
          exact tail_blind_left C L g t _ y z kind hg hL hc he (by omega) hy hz a ha
    exact prefix_pair_local C L g u i y z hg hL hgo (by omega) hy hz
      (cancel_to_subset _ _ _ _ (landmarks_nodup C L g t N kind (by omega) he)
        (prefix_pair_nodup C L g u (by omega)) hsub hb h)

theorem landmarks_local (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L∧L≤g+1) (hC:C=(N:Int)*g) (he:goodEnd L g t kind) :
    locallyResolves (C+t) L (landmarks C L g t N kind) := by
  intro x y z hp hq hn h
  apply hn
  have hy:=hp.2.2; have hz:=hq.2.2
  by_cases hx:C≤x
  · exact terminal_resolves C L g t N kind hg hgo hL he x y z (by exact ⟨hx,hp.2.1⟩) hy hz h
  · let u := (C-x)/g
    let i := (C-x)%g
    have hu:0≤u := Int.ediv_nonneg (by omega) (by omega)
    have hi0:0≤i := Int.emod_nonneg _ (by omega)
    have hig:i<g := Int.emod_lt_of_pos _ (by omega)
    have hxform:x=C-u*g-i := by
      have heq := Int.ediv_mul_add_emod (C-x) g
      change u*g+i=C-x at heq
      omega
    have hun:u≤(N:Int) := by
      by_cases hn:u≤(N:Int)
      · exact hn
      · have hm := mul_gap (N:Int) u g (by omega) (by omega)
        have hx0:=hp.1
        omega
    by_cases hzero:i=0
    · have hu1:1≤u := by
        by_cases hneg:1≤u
        · exact hneg
        · have h0:u=0:=by omega
          simp [h0,hzero] at hxform
          omega
      have heq:x=C-u*g:=by omega
      rw [heq] at h
      exact prefix_column_resolves C L g t N kind hg hL hC he u y z ⟨hu1,hun⟩ hy hz h
    · have huN:u+1≤(N:Int) := by
        by_cases hneg:u+1≤(N:Int)
        · exact hneg
        · have heq:u=(N:Int):=by omega
          rw [heq] at hxform
          have := hp.1; omega
      rw [hxform] at h
      exact prefix_interval_resolves C L g t N kind hg hgo hL hC he u i y z ⟨hu,huN⟩ (by omega) hy hz h

#print axioms prefix_column_resolves
#print axioms terminal_resolves
#print axioms prefix_interval_resolves
#print axioms landmarks_local
end KingUpper76

set_option maxHeartbeats 5000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace KingUpper76

theorem columnCount_append (s a:List Point) (x:Int) :
    columnCount (s++a) x=columnCount s x+columnCount a x := by
  simp [columnCount,List.count_append]

theorem zig_cols_nodup (C L g:Int) (N:Nat) (hg:0<g) :
    ((zig C L g N).map Prod.fst).Nodup := by
  unfold zig List.Nodup
  rw [List.map_map,List.pairwise_map]
  apply List.Pairwise.imp (l:=List.range (N+1)) (R:=fun a b:Nat=>a≠b)
  · intro a b hab he
    have hi:=zig_col_inj C L g (a:Int) (b:Int) hg he
    omega
  · exact List.nodup_range

theorem zig_count_at (C L g:Int) (N:Nat) (hg:0<g) (j:Int) (hj:0≤j∧j≤(N:Int)) :
    columnCount (zig C L g N) (C-j*g)=1 := by
  apply (zig_cols_nodup C L g N hg).count_of_mem
  exact List.mem_map.mpr ⟨zigMark C L g j,zig_contains C L g N j hj.1 hj.2,rfl⟩

theorem zig_count_left (C L g:Int) (N:Nat) (hg:0<g) (hC:C=(N:Int)*g) :
    columnCount (zig C L g N) 0=1 := by
  have h := zig_count_at C L g N hg (N:Int) (by omega)
  rw [show C-(N:Int)*g=0 by omega] at h; exact h

theorem zig_count_right (C L g:Int) (N:Nat) (hg:0<g) : columnCount (zig C L g N) C=1 := by
  simpa using zig_count_at C L g N hg 0 (by omega)

theorem zig_count_after (C L g:Int) (N:Nat) (hg:0<g) (x:Int) (hx:C<x) :
    columnCount (zig C L g N) x=0 := by
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨a,ha,he⟩:=List.mem_map.mp hm
  have := zig_col_le C L g N hg a ha
  omega

theorem zig_count_small (C L g:Int) (N:Nat) (hg:0<g) (hC:C=(N:Int)*g) (x:Int) (hx:0<x∧x<g) :
    columnCount (zig C L g N) x=0 := by
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨a,ha,he⟩:=List.mem_map.mp hm
  obtain ⟨j,hj,hjn,rfl⟩:=(zig_mem_iff C L g N a).mp ha
  simp only [zigMark,Prod.fst] at he
  by_cases hje:j=(N:Int)
  · rw [hje] at he; omega
  · have hm:=mul_gap j (N:Int) g (by omega) (by omega)
    omega

theorem tail_count_before (C L g t:Int) (kind:EndKind) (he:goodEnd L g t kind) (x:Int) (hx:x≤C) :
    columnCount (tail C L t kind) x=0 := by
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨a,ha,heq⟩:=List.mem_map.mp hm
  have := tail_positive C L g t kind he a ha
  omega

theorem prefix_at_least_one (C g:Int) (N:Nat) (hg:0≤g) (hC:C=(N:Int)*g) (hN:1≤N) : g≤C := by
  have h:=Int.mul_le_mul_of_nonneg_right (show (1:Int)≤(N:Int) by omega) hg
  simpa [hC] using h

theorem landmarks_count_left (C L g t:Int) (N:Nat) (kind:EndKind) (hg:0<g)
    (hC:C=(N:Int)*g) (he:goodEnd L g t kind) : columnCount (landmarks C L g t N kind) 0=1 := by
  have hc:0≤C:=by rw [hC]; exact Int.mul_nonneg (by omega) (by omega)
  rw [landmarks,columnCount_append,zig_count_left C L g N hg hC,tail_count_before C L g t kind he 0 hc]

theorem landmarks_count_small (C L g t:Int) (N:Nat) (kind:EndKind) (hg:0<g)
    (hC:C=(N:Int)*g) (hN:1≤N) (he:goodEnd L g t kind) (x:Int) (hx:0<x∧x<g) :
    columnCount (landmarks C L g t N kind) x=0 := by
  have hc:=prefix_at_least_one C g N (by omega) hC hN
  rw [landmarks,columnCount_append,zig_count_small C L g N hg hC x hx,
    tail_count_before C L g t kind he x (by omega)]

theorem landmarks_count_C (C L g t:Int) (N:Nat) (kind:EndKind) (hg:0<g)
    (he:goodEnd L g t kind) : columnCount (landmarks C L g t N kind) C=1 := by
  rw [landmarks,columnCount_append,zig_count_right C L g N hg,tail_count_before C L g t kind he C (by omega)]

theorem landmarks_count_after (C L g t:Int) (N:Nat) (kind:EndKind) (hg:0<g) (x:Int) (hx:C<x) :
    columnCount (landmarks C L g t N kind) x=columnCount (tail C L t kind) x := by
  rw [landmarks,columnCount_append,zig_count_after C L g N hg x hx]; simp

def firstAsym (t:Int) : EndKind→Int
  | .odd => t
  | .double => 0
  | .stair => 1
  | .zero => 2

theorem landmarks_count_right (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (he:goodEnd L g t kind) :
    columnCount (landmarks C L g t N kind) (C+t)=(if kind=.double then 2 else 1) := by
  rw [landmarks_count_after C L g t N kind (by omega) (C+t) (by have := goodEnd_pos L g t kind he; omega)]
  cases kind <;> simp [columnCount,tail,List.count_cons] <;> omega

theorem landmarks_first_asym (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (hL:g≤L)
    (hC:C=(N:Int)*g) (hN:1≤N) (he:goodEnd L g t kind) :
    (∀ a<firstAsym t kind,columnCount (landmarks C L g t N kind) a=
      columnCount (landmarks C L g t N kind) (C+t-a)) ∧
    columnCount (landmarks C L g t N kind) (firstAsym t kind) ≠
      columnCount (landmarks C L g t N kind) (C+t-firstAsym t kind) := by
  have hb:=landmarks_box C L g t N kind hg hL hC he
  have hleft:=landmarks_count_left C L g t N kind (by omega) hC he
  have hright:=landmarks_count_right C L g t N kind hg he
  have hsmall:=landmarks_count_small C L g t N kind (by omega) hC hN he
  have hCcount:=landmarks_count_C C L g t N kind (by omega) he
  have hafter:=landmarks_count_after C L g t N kind (by omega)
  have hneg (a:Int) (ha:a<0) : columnCount (landmarks C L g t N kind) a=
      columnCount (landmarks C L g t N kind) (C+t-a) := by
    rw [columnCount_outside _ (C+t) L a hb (Or.inl ha),columnCount_outside _ (C+t) L (C+t-a) hb (Or.inr (by omega))]
  cases kind
  · simp only [goodEnd] at he
    simp only [firstAsym,reduceCtorEq,ite_false] at hright ⊢
    constructor
    · intro a ha
      by_cases hn:a<0
      · exact hneg a hn
      · by_cases hz:a=0
        · subst a; simpa using hleft.trans hright.symm
        · rw [hsmall a (by omega),hafter (C+t-a) (by omega)]
          simp [columnCount,tail,List.count_cons,show C+t≠C+t-a by omega]
    · rw [hsmall t (by omega),show C+t-t=C by omega,hCcount]; decide
  · simp only [firstAsym,ite_true] at hright ⊢
    constructor
    · exact hneg
    · simp [hleft,hright]
  · simp only [goodEnd] at he
    simp only [firstAsym,reduceCtorEq,ite_false] at hright ⊢
    constructor
    · intro a ha
      by_cases hn:a<0
      · exact hneg a hn
      · have hz:a=0:=by omega
        subst a; simpa using hleft.trans hright.symm
    · rw [hsmall 1 (by omega),hafter (C+t-1) (by omega)]
      simp [columnCount,tail,List.count_cons,show C+t≠C+t-1 by omega,show C+t≠C+t-2 by omega]
  · simp only [goodEnd] at he
    simp only [firstAsym,reduceCtorEq,ite_false] at hright ⊢
    constructor
    · intro a ha
      by_cases hn:a<0
      · exact hneg a hn
      · by_cases hz:a=0
        · subst a; simpa using hleft.trans hright.symm
        · have ho:a=1:=by omega
          subst a
          rw [hsmall 1 (by omega),hafter (C+t-1) (by omega)]
          simp [columnCount,tail,List.count_cons,show C+t-2≠C+t-1 by omega,show C+t≠C+t-1 by omega]
    · rw [hsmall 2 (by omega),hafter (C+t-2) (by omega)]
      simp [columnCount,tail,List.count_cons,show C+t≠C+t-1 by omega,show C+t≠C+t-2 by omega]

-- Fully concrete arbitrary-length lists, now using the generic shell lemma.
theorem constructed_resolves (C L g t:Int) (N:Nat) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L∧L≤g+1) (hC:C=(N:Int)*g) (hN:1≤N) (he:goodEnd L g t kind)
    (hfar:2*(L+firstAsym t kind)≤C+t) : resolves (C+t) L (landmarks C L g t N kind) := by
  have h0:0≤firstAsym t kind:=by cases kind <;> simp [firstAsym,goodEnd] at he ⊢ <;> omega
  have ⟨hs,ha⟩:=landmarks_first_asym C L g t N kind hg hL.1 hC hN he
  apply global_from_local (landmarks C L g t N kind) (C+t) L (firstAsym t kind)
    (by omega) (by omega) (landmarks_box C L g t N kind hg hL.1 hC he)
    (landmarks_left C L g t N kind hC) (landmarks_right C L g t N kind)
    (landmarks_local C L g t N kind hg hgo hL hC he) hs ha
  intro x hx hlt; omega

#print axioms landmarks_first_asym
#print axioms constructed_resolves
end KingUpper76

set_option maxHeartbeats 5000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace KingUpper76

def stripFormula (B g:Int) : Int := max 5 (B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0))

theorem realize_pattern (B L g q t:Int) (kind:EndKind) (hg:3≤g) (hgo:g%2=1)
    (hL:g≤L∧L≤g+1) (hq:1≤q) (hB:B=q*g+t) (he:goodEnd L g t kind)
    (hfar:2*(L+firstAsym t kind)≤B) :
    ∃ s:List Point,s.Nodup ∧ (∀ a∈s,box B L a) ∧ resolves B L s ∧
      (s.length:Int)=q+1+(if kind=.odd then 1 else 2) := by
  let N:=q.toNat
  have hN:(N:Int)=q:=Int.toNat_of_nonneg (by omega)
  have hC:q*g=(N:Int)*g:=by rw [hN]
  refine ⟨landmarks (q*g) L g t N kind,landmarks_nodup (q*g) L g t N kind (by omega) he,?_,?_,?_⟩
  · rw [hB]; exact landmarks_box _ _ _ _ _ _ hg hL.1 hC he
  · rw [hB]; exact constructed_resolves _ _ _ _ _ _ hg hgo hL hC (by omega) he (by omega)
  · rw [landmarks_length]
    by_cases hkind:kind=.odd <;> simp [hkind] <;> omega

-- The exact upper bound throughout the long and intermediate regime.
-- Every list is literal, distinct and lies inside the complete rectangle.
-- No parameter cutoff, solver oracle, or unformalized gluing step.
theorem long_strip_upper (B L g:Int) (hg:3≤g) (hgo:g%2=1) (hL:g≤L∧L≤g+1)
    (hheight:4≤L) (hB:2*g+2≤B) :
    ∃ s:List Point,s.Nodup ∧ (∀ a∈s,box B L a) ∧ resolves B L s ∧
      (s.length:Int)=stripFormula B g := by
  let k := B/g
  let t := B%g
  have hk:2≤k:=(Int.le_ediv_iff_mul_le (by omega : 0<g)).mpr (by omega)
  have ht:0≤t∧t<g:=⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ (by omega)⟩
  have hdiv:B=k*g+t:=(Int.ediv_mul_add_emod B g).symm
  have hL0:L=g ∨ L=g+1:=by omega
  have h5:L=g→5≤L:=by intro he; omega
  have h2g:2*g≤k*g:=Int.mul_le_mul_of_nonneg_right hk (by omega)
  have hcalc:stripFormula B g=max 5 (k+2+(if t>0∧t%2=0 then 1 else 0)):=rfl
  by_cases hzero:t=0
  · have hk3:3≤k:=by
      by_cases h:3≤k
      · exact h
      · have he:k=2:=by omega
        rw [he,hzero] at hdiv
        omega
    have hb3:=Int.mul_le_mul_of_nonneg_right hk3 (by omega:0≤g)
    have hb':B=(k-1)*g+g:=by rw [Int.sub_mul,Int.one_mul]; omega
    have hf:stripFormula B g=k+2:=by rw [hcalc,hzero]; simp; omega
    rcases hL0 with h|h
    · have hpat:goodEnd L g g .zero:=by simp only [goodEnd]; exact ⟨h,h5 h,True.intro⟩
      obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g (k-1) g .zero hg hgo hL (by omega) hb' hpat (by simp [firstAsym]; omega)
      exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
    · have hpat:goodEnd L g g .double:=by simp [goodEnd,h]; omega
      obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g (k-1) g .double hg hgo hL (by omega) hb' hpat (by simp [firstAsym]; omega)
      exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
  · by_cases hk2:k=2
    · have ht2:2≤t:=by rw [hk2] at hdiv; omega
      have hf:stripFormula B g=5:=by rw [hcalc,hk2]; split <;> omega
      rcases hL0 with h|h
      · have hpat:goodEnd L g t .stair:=by simp only [goodEnd]; exact ⟨h,h5 h,by omega,by omega⟩
        obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g k t .stair hg hgo hL (by omega) hdiv hpat (by simp [firstAsym]; omega)
        exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
      · have hpat:goodEnd L g t .double:=by simp [goodEnd,h]; omega
        obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g k t .double hg hgo hL (by omega) hdiv hpat (by simp [firstAsym]; omega)
        exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
    · have hk3:3≤k:=by omega
      have hb3:=Int.mul_le_mul_of_nonneg_right hk3 (by omega:0≤g)
      by_cases hodd:t%2=1
      · have hpat:goodEnd L g t .odd:=by simp [goodEnd]; omega
        have hf:stripFormula B g=k+2:=by rw [hcalc]; split <;> omega
        obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g k t .odd hg hgo hL (by omega) hdiv hpat (by simp [firstAsym]; omega)
        exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
      · have heven:t%2=0:=by omega
        have ht2:2≤t:=by omega
        have hf:stripFormula B g=k+3:=by rw [hcalc]; split <;> omega
        rcases hL0 with h|h
        · have hpat:goodEnd L g t .stair:=by simp only [goodEnd]; exact ⟨h,h5 h,by omega,by omega⟩
          obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g k t .stair hg hgo hL (by omega) hdiv hpat (by simp [firstAsym]; omega)
          exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩
        · have hpat:goodEnd L g t .double:=by simp [goodEnd,h]; omega
          obtain ⟨s,hn,hbox,hres,hlen⟩:=realize_pattern B L g k t .double hg hgo hL (by omega) hdiv hpat (by simp [firstAsym]; omega)
          exact ⟨s,hn,hbox,hres,by rw [hf]; simp at hlen; omega⟩

#print axioms realize_pattern
#print axioms long_strip_upper
end KingUpper76
