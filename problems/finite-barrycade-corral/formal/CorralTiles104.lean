import CorralFinite104

namespace Corral104
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

theorem exact_by_size {xs : List Int} {l : Int} {n : Nat}
    (hn : xs.Nodup) (hlen : xs.length=n) (hb : ∀ x,x∈xs→Icc l (l+(n:Int)-1) x) :
    Exact xs (Icc l (l+(n:Int)-1)) := by
  refine ⟨hn,?_⟩
  intro x; constructor
  · exact hb x
  · intro hx
    by_cases h : x∈xs
    · exact h
    exfalso
    have H : (x::xs).Nodup := List.nodup_cons.mpr ⟨h,hn⟩
    have HS : (x::xs) ⊆ intRange l n := by
      intro y hy
      apply ((intRange_exact l n).2 y).mpr
      rcases List.mem_cons.mp hy with he|hy
      · simpa [he] using hx
      · exact hb y hy
    have hc:=H.length_le_of_subset HS
    simp [intRange,hlen] at hc
    omega

theorem exacts_perm {xs ys : List Int} {P : Int→Prop} (hx : Exact xs P) (hy : Exact ys P) : xs.Perm ys :=
  (List.perm_ext_iff_of_nodup hx.1 hy.1).mpr (fun x=>(hx.2 x).trans (hy.2 x).symm)

theorem flat_nodup {α β : Type} (ks : List α) (P : α→List β)
    (hn : ks.Nodup) (hp : ∀ k,k∈ks→(P k).Nodup)
    (hd : ∀ i j,i∈ks→j∈ks→i≠j→∀ x,x∈P i→x∈P j→False) : (ks.flatMap P).Nodup := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨hp k (by simp),ih hn.2 (by intro i hi; exact hp i (by simp [hi]))
      (by intro i j hi hj hne x hx hy; exact hd i j (by simp [hi]) (by simp [hj]) hne x hx hy),?_⟩
    intro a ha b hb he
    subst b
    obtain ⟨j,hj,hx⟩:=List.mem_flatMap.mp hb
    exact hd k j (by simp) (by simp [hj]) (by intro e; subst j; exact hn.1 hj) a ha hx

theorem flat_perm_of_pointwise {α β : Type} (ks : List α) (P Q : α→List β)
    (H : ∀ k,k∈ks→(P k).Perm (Q k)) : (ks.flatMap P).Perm (ks.flatMap Q) := by
  induction ks with
  | nil => exact List.Perm.refl _
  | cons k ks ih =>
    simp only [List.flatMap_cons]
    exact List.Perm.append (H k (by simp)) (ih (by intro j hj; exact H j (by simp [hj])))

theorem blocks_joints (t : Nat) (start : Nat→Int) (P : Nat→List Int)
    (H : ∀ k,k<t→start (k+1)=start k+(P k).sum) :
    joints (start 0) ((List.range t).flatMap P) =
      (List.range t).flatMap (fun k=>joints (start k) (P k)) ∧
    start 0+((List.range t).flatMap P).sum=start t := by
  induction t with
  | zero => simp [joints]
  | succ t ih =>
    have he := ih (fun k hk=>H k (by omega))
    simp only [List.range_succ,List.flatMap_append,List.flatMap_cons,List.flatMap_nil,List.append_nil,
      joints_append,List.sum_append]
    constructor
    · rw [he.1,he.2]
    · rw [←Int.add_assoc,he.2,H t (by omega)]

theorem modJoints_eq_raw (W s : Int) (ws : List Int)
    (hb : ∀ x,x∈joints s ws→0≤x ∧ x<W) : modJoints W s ws = joints s ws := by
  unfold modJoints
  calc
    _ = (joints s ws).map id := List.map_congr_left (by
      intro x hx; exact Int.emod_eq_of_lt (hb x hx).1 (hb x hx).2)
    _ = _ := List.map_id _

/-- An unwrapped arrangement with common circumference. Its first joints are
    consecutive slots; no nonterminal joint lies beyond the common boundary. -/
structure LinearCorral (h n W : Int) where
  hpos : 0<h
  npos : 0<n
  Wpos : 0<W
  widths : Int→List Int
  exact : ∀ i,0≤i→i<h→Exact (widths i) (Icc 1 n)
  total : ∀ i,0≤i→i<h→(widths i).sum=W
  bounds : ∀ i,0≤i→i<h→∀ x,x∈joints i (widths i)→0≤x ∧ x<W
  nodup : ∀ i,0≤i→i<h→(joints i (widths i)).Nodup
  disjoint : ∀ i j,0≤i→i<h→0≤j→j<h→i≠j→∀ x,x∈joints i (widths i)→x∈joints j (widths j)→False

theorem LinearCorral.toCorralAt {h n W : Int} (C : LinearCorral h n W) : CorralAt h n W := by
  refine ⟨C.hpos,C.npos,C.Wpos,id,C.widths,C.exact,?_,?_⟩
  · intro i hi hi'; dsimp
    rw [modJoints_eq_raw W i _ (C.bounds i hi hi')]; exact C.nodup i hi hi'
  · intro i j hi hi' hj hj' hne x hx hy
    try dsimp at hx hy
    rw [modJoints_eq_raw W i _ (C.bounds i hi hi')] at hx
    rw [modJoints_eq_raw W j _ (C.bounds j hj hj')] at hy
    exact C.disjoint i j hi hi' hj hj' hne x hx hy

def LinearCorral.extend {h n W : Int} (C : LinearCorral h n W) (hn : h≤n+1) : LinearCorral h (n+1) (W+n+1) where
  hpos := C.hpos
  npos := by have H:=C.npos; omega
  Wpos := by have H:=C.npos; have H':=C.Wpos; omega
  widths i := C.widths i ++ [n+1]
  exact i hi hi' := by
    apply exact_congr (exact_append (C.exact i hi hi') (exact_single _) (by intro x hx he; unfold Icc at hx; omega))
    intro x; unfold Icc; omega
  total i hi hi' := by simp [List.sum_append,C.total i hi hi']; omega
  bounds i hi hi' x hx := by
    rw [joints_append,C.total i hi hi',List.mem_append] at hx
    rcases hx with hx|hx
    · have h:=C.bounds i hi hi' x hx; have hn:=C.npos; omega
    · simp [joints] at hx; have hW:=C.Wpos; omega
  nodup i hi hi' := by
    rw [joints_append,C.total i hi hi',List.nodup_append]
    refine ⟨C.nodup i hi hi',by simp [joints],?_⟩
    intro a ha b hb; have H:=C.bounds i hi hi' a ha; simp [joints] at hb; omega
  disjoint i j hi hi' hj hj' hne x hx hy := by
    rw [joints_append,C.total i hi hi',List.mem_append] at hx
    rw [joints_append,C.total j hj hj',List.mem_append] at hy
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact C.disjoint i j hi hi' hj hj' hne x hx hy
    · have H:=C.bounds i hi hi' x hx; simp [joints] at hy; omega
    · have H:=C.bounds j hj hj' x hy; simp [joints] at hx; omega
    · simp [joints] at hx hy; omega

/-- Assemble t tiles of equal positive span L. Each row starts and returns at
    its own slot; all joints within a tile are checked in that tile's interval. -/
def assembleLinear (h n L : Int) (t : Nat) (hh : 0<h) (hn : 0<n) (hL : 0<L) (ht : 0<t)
    (S : Int→Nat→Int) (P : Int→Nat→List Int)
    (hs : ∀ i,0≤i→i<h→S i 0=i)
    (he : ∀ i,0≤i→i<h→S i t=i+(t:Int)*L)
    (hstep : ∀ i,0≤i→i<h→∀ k,k<t→S i (k+1)=S i k+(P i k).sum)
    (hwidths : ∀ i,0≤i→i<h→Exact ((List.range t).flatMap (P i)) (Icc 1 n))
    (hb : ∀ i,0≤i→i<h→∀ k,k<t→∀ x,x∈joints (S i k) (P i k)→(k:Int)*L≤x ∧ x<(k+1:Int)*L)
    (hnd : ∀ i,0≤i→i<h→∀ k,k<t→(joints (S i k) (P i k)).Nodup)
    (hdisj : ∀ i j,0≤i→i<h→0≤j→j<h→i≠j→∀ k,k<t→∀ x,
      x∈joints (S i k) (P i k)→x∈joints (S j k) (P j k)→False) : LinearCorral h n ((t:Int)*L) := by
  have Wpos : 0<(t:Int)*L := Int.mul_pos (by omega) hL
  have eqJ : ∀ i,0≤i→i<h→joints i ((List.range t).flatMap (P i)) =
      (List.range t).flatMap (fun k=>joints (S i k) (P i k)) := by
    intro i hi hi'
    have H:=(blocks_joints t (S i) (P i) (hstep i hi hi')).1
    rwa [hs i hi hi'] at H
  have sep : ∀ {k j : Nat} {x : Int}, k≠j → (k:Int)*L≤x → x<(k+1:Int)*L →
      (j:Int)*L≤x → x<(j+1:Int)*L → False := by
    intro k j x hne hk hk' hj hj'
    rcases Nat.lt_or_gt_of_ne hne with H|H
    · have H': (k+1:Int)*L≤(j:Int)*L := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
    · have H': (j+1:Int)*L≤(k:Int)*L := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
  refine ⟨hh,hn,Wpos,fun i=>(List.range t).flatMap (P i),hwidths,?_,?_,?_,?_⟩
  · intro i hi hi'
    have H:=(blocks_joints t (S i) (P i) (hstep i hi hi')).2
    rw [hs i hi hi',he i hi hi'] at H; omega
  · intro i hi hi' x hx
    rw [eqJ i hi hi'] at hx
    obtain ⟨k,hk,hx⟩:=List.mem_flatMap.mp hx
    have hk':=List.mem_range.mp hk
    have H:=hb i hi hi' k hk' x hx
    have H₁ : 0≤(k:Int)*L := Int.mul_nonneg (by omega) (by omega)
    have H₂ : (k+1:Int)*L≤(t:Int)*L := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  · intro i hi hi'
    rw [eqJ i hi hi']
    apply flat_nodup _ _ List.nodup_range (by intro k hk; exact hnd i hi hi' k (List.mem_range.mp hk))
    intro k j hk hj hne x hx hy
    have H:=hb i hi hi' k (List.mem_range.mp hk) x hx
    have H':=hb i hi hi' j (List.mem_range.mp hj) x hy
    exact sep hne H.1 H.2 H'.1 H'.2
  · intro i j hi hi' hj hj' hne x hx hy
    rw [eqJ i hi hi'] at hx; rw [eqJ j hj hj'] at hy
    obtain ⟨k,hk,hx⟩:=List.mem_flatMap.mp hx
    obtain ⟨l,hl,hy⟩:=List.mem_flatMap.mp hy
    have hk':=List.mem_range.mp hk; have hl':=List.mem_range.mp hl
    by_cases H : k=l
    · subst l; exact hdisj i j hi hi' hj hj' hne k hk' x hx hy
    · have H₁:=hb i hi hi' k hk' x hx
      have H₂:=hb j hj hj' l hl' x hy
      exact sep H H₁.1 H₁.2 H₂.1 H₂.2

/-- Flat mapping lists of constant length doubles (or generally scales) the
    number of positions. -/
theorem flat_length_const {α β : Type} (ks : List α) (P : α→List β) (c : Nat)
    (H : ∀ k,k∈ks→(P k).length=c) : (ks.flatMap P).length=ks.length*c := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    simp only [List.flatMap_cons,List.length_append,List.length_cons]
    rw [H k (by simp),ih (by intro j hj; exact H j (by simp [hj])),Nat.add_mul]
    omega

theorem slots_exact (h : Int) (hh : 0<h) : Exact (intRange 0 h.toNat) (Icc 0 (h-1)) :=
  exact_congr (intRange_exact 0 h.toNat) (by intro x; unfold Icc; omega)

def rotateSlot (h i : Int) (k : Nat) := (i+(k:Int))%h

theorem rotate_range {h i : Int} (hh : 0<h) (k : Nat) : Icc 0 (h-1) (rotateSlot h i k) :=
  ⟨Int.emod_nonneg _ (by omega),by have H:=Int.emod_lt_of_pos (i+(k:Int)) hh; unfold rotateSlot; omega⟩

theorem rotate_inj_row {h i j : Int} {k : Nat} (hi : 0≤i) (hi' : i<h) (hj : 0≤j) (hj' : j<h)
    (he : rotateSlot h i k=rotateSlot h j k) : i=j := by
  unfold rotateSlot at he
  have H := (Int.emod_add_cancel_right (k:Int)).mp he
  simpa only [Int.emod_eq_of_lt hi hi',Int.emod_eq_of_lt hj hj'] using H

theorem rotate_inj_time {h i : Int} {k l : Nat} (hk : k<h.toNat) (hl : l<h.toNat)
    (he : rotateSlot h i k=rotateSlot h i l) : k=l := by
  unfold rotateSlot at he
  have H := Int.emod_add_cancel_left.mp he
  rw [Int.emod_eq_of_lt (by omega : 0≤(k:Int)) (by omega : (k:Int)<h),
    Int.emod_eq_of_lt (by omega : 0≤(l:Int)) (by omega : (l:Int)<h)] at H
  omega

theorem rotate_next (h i : Int) (k : Nat) : (rotateSlot h i k+1)%h=rotateSlot h i (k+1) := by
  unfold rotateSlot
  rw [Int.emod_add_emod]
  congr 1; omega

theorem rotate_slots_exact (h i : Int) (hh : 0<h) :
    Exact ((List.range h.toNat).map (rotateSlot h i)) (Icc 0 (h-1)) := by
  have H:=exact_by_size (l:=0) (n:=h.toNat)
    (map_nodup_on (rotateSlot h i) List.nodup_range (by
      intro k l hk hl e; exact rotate_inj_time (List.mem_range.mp hk) (List.mem_range.mp hl) e))
    (by simp) (by
      intro x hx; obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hx
      have H:=rotate_range (i:=i) hh k
      unfold Icc at *; omega)
  exact exact_congr H (by intro x; unfold Icc; omega)

def highA (h s : Int) : Int := if 2*(s+1)<h then 2*(s+1) else 2*(s+1)+1

def highWord (h s : Int) : List Int :=
  if s=h-1 then [h+1,1] else [2*h-highA h s+1,highA h s+1]

def highMid (h s : Int) : Int := if s=h-1 then 2*h else s+2*h-highA h s+1

theorem high_local (h s : Int) (hh : 2≤h) (hs : 0≤s) (hs' : s<h) :
    joints s (highWord h s)=[s,highMid h s] ∧
    s+(highWord h s).sum=2*h+1+(s+1)%h := by
  unfold highWord highMid
  by_cases H : s=h-1
  · simp [H,joints,Int.emod_self]; constructor <;> omega
  · simp [H,joints,Int.emod_eq_of_lt (by omega : 0≤s+1) (by omega : s+1<h)] <;> omega

theorem high_mid_bounds {h s : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) :
    h≤highMid h s ∧ highMid h s<2*h+1 := by
  unfold highMid highA; split <;> (try split) <;> omega

theorem high_mid_inj {h s t : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) (ht : 0≤t) (ht' : t<h)
    (he : highMid h s=highMid h t) : s=t := by
  unfold highMid highA at he
  split at he <;> (try split at he) <;> (try split at he) <;> (try split at he) <;> omega

theorem high_word_length (h s : Int) : (highWord h s).length=2 := by
  unfold highWord; split <;> rfl

theorem high_word_nodup {h s : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) : (highWord h s).Nodup := by
  unfold highWord highA; split <;> (try split) <;> simp [List.nodup_cons] <;> omega

theorem high_word_bounds {h s w : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) (hw : w∈highWord h s) : Icc 1 (2*h) w := by
  unfold highWord highA at hw
  unfold Icc
  split at hw <;> (try split at hw) <;> simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw <;> omega

theorem high_word_disj {h s t w : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) (ht : 0≤t) (ht' : t<h)
    (hw : w∈highWord h s) (hw' : w∈highWord h t) : s=t := by
  unfold highWord highA at hw hw'
  split at hw <;> (try split at hw) <;> split at hw' <;> (try split at hw') <;>
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw hw' <;> omega

theorem high_tile_exact (h : Int) (hh : 2≤h) : Exact ((intRange 0 h.toNat).flatMap (highWord h)) (Icc 1 (2*h)) := by
  have hs:=slots_exact h (by omega)
  have Hn := flat_nodup _ _ hs.1 (by
    intro s hm; have H:=(hs.2 s).mp hm; exact high_word_nodup hh H.1 (by unfold Icc at H; omega)) (by
    intro s t hm hm' hne w hw hw'
    have H:=(hs.2 s).mp hm; have H':=(hs.2 t).mp hm'
    exact hne (high_word_disj hh H.1 (by unfold Icc at H; omega) H'.1 (by unfold Icc at H'; omega) hw hw'))
  have Hl := flat_length_const (intRange 0 h.toNat) (highWord h) 2 (by intro s hs; exact high_word_length h s)
  rw [show (intRange 0 h.toNat).length=h.toNat by simp [intRange]] at Hl
  have H := exact_by_size (l:=1) (n:=h.toNat*2) Hn Hl (by
    intro w hw; obtain ⟨s,hm,hw⟩:=List.mem_flatMap.mp hw
    have H:=(hs.2 s).mp hm
    have H':=high_word_bounds hh H.1 (by unfold Icc at H; omega) hw
    unfold Icc at *; omega)
  exact exact_congr H (by intro x; unfold Icc; omega)

theorem high_local_nodup {h s : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) :
    (joints s (highWord h s)).Nodup := by
  rw [(high_local h s hh hs hs').1]
  have H:=high_mid_bounds hh hs hs'
  simp [List.nodup_cons]; omega

theorem high_local_bounds {h s x : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h)
    (hx : x∈joints s (highWord h s)) : 0≤x ∧ x<2*h+1 := by
  rw [(high_local h s hh hs hs').1] at hx
  have H:=high_mid_bounds hh hs hs'
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx; omega

theorem high_local_disj {h s t x : Int} (hh : 2≤h) (hs : 0≤s) (hs' : s<h) (ht : 0≤t) (ht' : t<h)
    (hx : x∈joints s (highWord h s)) (hy : x∈joints t (highWord h t)) : s=t := by
  rw [(high_local h s hh hs hs').1] at hx; rw [(high_local h t hh ht ht').1] at hy
  have H:=high_mid_bounds hh hs hs'; have H':=high_mid_bounds hh ht ht'
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx hy
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · omega
  · omega
  · omega
  · exact high_mid_inj hh hs hs' ht ht' (by omega)

theorem shifted_joints (base s : Int) (ws : List Int) :
    joints (base+s) ws=(joints s ws).map (·+base) := by rw [Int.add_comm,joints_shift]

def highLinear (h : Int) (hh : 2≤h) : LinearCorral h (2*h) (h*(2*h+1)) := by
  have hp : 0<h := by omega
  have he : ((h.toNat:Int)*(2*h+1))=h*(2*h+1) := by rw [Int.toNat_of_nonneg (by omega : 0≤h)]
  rw [←he]
  apply assembleLinear h (2*h) (2*h+1) h.toNat hp (by omega) (by omega) (by omega)
    (fun i k=>(k:Int)*(2*h+1)+rotateSlot h i k) (fun i k=>highWord h (rotateSlot h i k))
  · intro i hi hi'; simp [rotateSlot,Int.emod_eq_of_lt hi hi']
  · intro i hi hi'
    unfold rotateSlot
    rw [Int.toNat_of_nonneg (by omega : 0≤h),show i+h=i+1*h by omega,Int.add_mul_emod_self_right,
      Int.emod_eq_of_lt hi hi']; omega
  · intro i hi hi' k hk
    try dsimp
    have H:=rotate_range (i:=i) hp k
    have H':=(high_local h (rotateSlot h i k) hh H.1 (by unfold Icc at H; omega)).2
    rw [rotate_next] at H'
    rw [Int.add_mul,Int.one_mul]
    omega
  · intro i hi hi'
    have H:=exacts_perm (rotate_slots_exact h i hp) (slots_exact h hp)
    have H':=H.flatMap_right (highWord h)
    rw [List.flatMap_map] at H'
    exact exact_perm (high_tile_exact h hh) H'
  · intro i hi hi' k hk x hx
    try dsimp at hx
    rw [shifted_joints] at hx
    obtain ⟨y,hy,he⟩:=List.mem_map.mp hx
    have H:=rotate_range (i:=i) hp k
    have H':=high_local_bounds hh H.1 (by unfold Icc at H; omega) hy
    rw [Int.add_mul,Int.one_mul]
    omega
  · intro i hi hi' k hk
    try dsimp
    rw [shifted_joints]
    have H:=rotate_range (i:=i) hp k
    exact map_nodup_on _ (high_local_nodup hh H.1 (by unfold Icc at H; omega)) (by intro a b ha hb he; omega)
  · intro i j hi hi' hj hj' hne k hk x hx hy
    try dsimp at hx hy
    rw [shifted_joints] at hx hy
    obtain ⟨a,ha,he⟩:=List.mem_map.mp hx; obtain ⟨b,hb,hf⟩:=List.mem_map.mp hy
    have H:=rotate_range (i:=i) hp k; have H':=rotate_range (i:=j) hp k
    have e : a=b := by omega
    subst b
    exact hne (rotate_inj_row hi hi' hj hj' (high_local_disj hh H.1 (by unfold Icc at H; omega)
      H'.1 (by unfold Icc at H'; omega) ha hb))

def tri (n : Int) := n*(n+1)/2

theorem tri_succ (n : Int) : tri (n+1)=tri n+n+1 := by
  unfold tri
  rw [show (n+1)*(n+1+1)=n*(n+1)+(n+1)*2 by
    rw [Int.mul_add (n+1) (n+1) 1,Int.add_mul n 1 (n+1),Int.one_mul,Int.mul_one,show (n+1)*2=(n+1)+(n+1) by omega]; omega,
    Int.add_mul_ediv_right _ _ (by decide : (2:Int)≠0)]
  omega

theorem tri_even (h : Int) : tri (2*h)=h*(2*h+1) := by
  unfold tri
  rw [Int.mul_comm 2 h,Int.mul_comm (h*2) (h*2+1),←Int.mul_assoc,Int.mul_ediv_cancel _ (by decide : (2:Int)≠0),
    Int.mul_comm h 2,Int.mul_comm (2*h+1) h]

def higherLinear (h : Int) (hh : 2≤h) (t : Nat) : LinearCorral h (2*h+(t:Int)) (tri (2*h+(t:Int))) := by
  induction t with
  | zero => simpa [tri_even] using highLinear h hh
  | succ t ih =>
    have H:=ih.extend (by omega)
    have he : 2*h+(t+1:Int)=(2*h+(t:Int))+1 := by omega
    change LinearCorral h (2*h+((t+1:Nat):Int)) (tri (2*h+((t+1:Nat):Int)))
    rw [Int.natCast_succ,he,tri_succ]
    exact H

theorem higher_corral (h n : Int) (hh : 2≤h) (hn : 2*h≤n) : BreakfreeCorral h n := by
  let t:=(n-2*h).toNat
  have H:=(higherLinear h hh t).toCorralAt
  have he : 2*h+(t:Int)=n := by unfold t; omega
  rw [he] at H; exact H

#print axioms higher_corral

/-- The first tile of the even-height reflected construction. Height=2m,
    optimal order=4m-1. -/
def evenWord (m s : Int) : List Int :=
  if s=0 then [2*m,4*m-2]
  else if s<m then [4*m-2-(2*s-1),2*s-1]
  else if s=m then [4*m-1]
  else if s=m+1 then [2*m-2,2*m-1]
  else [2*(2*m-s),4*m-2-2*(2*m-s)]

def evenMid (m s : Int) : Int :=
  if s=0 then 2*m else if s<m then 4*m-1-s else if s=m+1 then 3*m-1 else 4*m-s

def evenPi (m s : Int) : Int :=
  if s=0 then 2*m-1 else if s=m then m else if s=m+1 then m-1 else s-1

def evenNext (m s : Int) : Int := (s-2)%(2*m)

def evenR (m s : Int) : Int := 2*m-1-s

def evenU (m s : Int) : Int := evenR m (evenNext m s)

theorem even_pi_range {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    0≤evenPi m s ∧ evenPi m s<2*m := by
  unfold evenPi; split <;> (try split) <;> (try split) <;> omega

theorem even_pi_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (he : evenPi m s=evenPi m t) : s=t := by
  unfold evenPi at he
  split at he <;> (try split at he) <;> (try split at he) <;> (try split at he) <;>
    (try split at he) <;> (try split at he) <;> omega

theorem even_next_range {m s : Int} (hm : 2≤m) : 0≤evenNext m s ∧ evenNext m s<2*m :=
  ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ (by omega)⟩

theorem even_u_range {m s : Int} (hm : 2≤m) : 0≤evenU m s ∧ evenU m s<2*m := by
  have H:=even_next_range (s:=s) hm; unfold evenU evenR; omega

theorem even_next_cases {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    evenNext m s=if s=0 then 2*m-2 else if s=1 then 2*m-1 else s-2 := by
  unfold evenNext
  by_cases h : s=0
  · subst s; simp; exact neg_mod (a:=2) (n:=2*m) (by omega) (by omega)
  · by_cases h' : s=1
    · subst s; simp; exact neg_mod (a:=1) (n:=2*m) (by omega) (by omega)
    · simp [h,h']; exact Int.emod_eq_of_lt (by omega) (by omega)

theorem even_reflect_identity {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    evenPi m (evenU m s)=evenR m (evenPi m s) := by
  unfold evenU evenR
  rw [even_next_cases hm hs hs']
  unfold evenPi
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> omega

theorem even_step {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    s+(evenWord m s).sum=4*m-1+evenPi m s := by
  unfold evenWord evenPi
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    simp [List.sum_cons] <;> omega

theorem even_joints {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    joints s (evenWord m s)=if s=m then [s] else [s,evenMid m s] := by
  unfold evenWord evenMid
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> simp [joints] <;> omega

theorem even_mid_bounds {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (hsne : s≠m) :
    2*m≤evenMid m s ∧ evenMid m s<4*m-1 := by
  unfold evenMid; split <;> (try split) <;> (try split) <;> omega

theorem even_mid_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hsne : s≠m) (htne : t≠m) (he : evenMid m s=evenMid m t) : s=t := by
  unfold evenMid at he
  split at he <;> (try split at he) <;> (try split at he) <;> (try split at he) <;>
    (try split at he) <;> (try split at he) <;> omega

theorem even_word_nodup {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) : (evenWord m s).Nodup := by
  unfold evenWord; split <;> (try split) <;> (try split) <;> (try split) <;>
    simp [List.nodup_cons] <;> omega

theorem even_word_bounds {m s w : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (hw : w∈evenWord m s) :
    Icc 1 (4*m-1) w := by
  unfold evenWord at hw; unfold Icc
  split at hw <;> (try split at hw) <;> (try split at hw) <;> (try split at hw) <;>
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw <;> omega

theorem even_word_disj {m s t w : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hw : w∈evenWord m s) (hw' : w∈evenWord m t) : s=t := by
  unfold evenWord at hw hw'
  split at hw <;> (try split at hw) <;> (try split at hw) <;> (try split at hw) <;>
    split at hw' <;> (try split at hw') <;> (try split at hw') <;> (try split at hw') <;>
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw hw' <;> omega

theorem even_word_length {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    (evenWord m s).length=if s=m then 1 else 2 := by
  unfold evenWord; split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> simp <;> omega

theorem even_tile_exact (m : Int) (hm : 2≤m) :
    Exact ((intRange 0 (2*m).toNat).flatMap (evenWord m)) (Icc 1 (4*m-1)) := by
  let ks:=intRange 0 (2*m).toNat
  have hs : Exact ks (Icc 0 (2*m-1)) := slots_exact (2*m) (by omega)
  have Hn := flat_nodup ks (evenWord m) hs.1 (by
    intro s h; have H:=(hs.2 s).mp h
    exact even_word_nodup hm H.1 (by unfold Icc at H; omega)) (by
      intro s t h h' hne w hw hw'
      have H:=(hs.2 s).mp h; have H':=(hs.2 t).mp h'
      exact hne (even_word_disj hm H.1 (by unfold Icc at H; omega) H'.1 (by unfold Icc at H'; omega) hw hw'))
  have hmem : m∈ks := (hs.2 m).mpr (by unfold Icc; omega)
  have perm := (List.perm_cons_erase hmem).flatMap_right (evenWord m)
  have len := perm.length_eq
  rw [List.flatMap_cons,List.length_append,even_word_length hm (by omega) (by omega)] at len
  simp only [if_true] at len
  have len2:=flat_length_const (ks.erase m) (evenWord m) 2 (by
    intro s h; have H:=(hs.2 s).mp (List.mem_of_mem_erase h)
    have he : s≠m := by intro e; subst s; exact hs.1.not_mem_erase h
    rw [even_word_length hm H.1 (by unfold Icc at H; omega),if_neg he])
  have lenks : ks.length=(2*m).toNat := by simp [ks,intRange]
  rw [len2,List.length_erase_of_mem hmem,lenks] at len
  have hlen : (ks.flatMap (evenWord m)).length=(4*m-1).toNat := by omega
  have H:=exact_by_size (l:=1) Hn hlen (by
    intro w hw; obtain ⟨s,h,hw⟩:=List.mem_flatMap.mp hw
    have H:=(hs.2 s).mp h
    have H':=even_word_bounds hm H.1 (by unfold Icc at H; omega) hw
    unfold Icc at *; omega)
  exact exact_congr H (by intro x; unfold Icc; omega)

theorem even_local_nodup {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    (joints s (evenWord m s)).Nodup := by
  rw [even_joints hm hs hs']; split
  · simp
  · rename_i hne; have H:=even_mid_bounds hm hs hs' hne; simp [List.nodup_cons]; omega

theorem even_local_bounds {m s x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m)
    (hx : x∈joints s (evenWord m s)) : 0≤x ∧ x<4*m-1 := by
  rw [even_joints hm hs hs'] at hx
  split at hx
  · simp at hx; omega
  · rename_i hne; have H:=even_mid_bounds hm hs hs' hne
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx; omega

theorem even_local_disj {m s t x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hx : x∈joints s (evenWord m s)) (hy : x∈joints t (evenWord m t)) : s=t := by
  rw [even_joints hm hs hs'] at hx; rw [even_joints hm ht ht'] at hy
  by_cases hsm : s=m
  · simp [hsm] at hx; subst s
    by_cases htm : t=m
    · omega
    · have H:=even_mid_bounds hm ht ht' htm
      simp [htm] at hy; omega
  · have H:=even_mid_bounds hm hs hs' hsm
    by_cases htm : t=m
    · simp [hsm] at hx; simp [htm] at hy; omega
    · have H':=even_mid_bounds hm ht ht' htm
      simp [hsm] at hx; simp [htm] at hy
      rcases hx with hx|hx <;> rcases hy with hy|hy
      · omega
      · omega
      · omega
      · exact even_mid_inj hm hs hs' ht ht' hsm htm (by omega)

def reflectStart (m s : Int) := evenR m (evenPi m s)

def reflectMid (m s : Int) := 6*m-2-evenMid m s

theorem reflect_start_range {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    0≤reflectStart m s ∧ reflectStart m s<2*m := by
  have H:=even_pi_range hm hs hs'; unfold reflectStart evenR; omega

theorem reflect_start_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (he : reflectStart m s=reflectStart m t) : s=t := by
  apply even_pi_inj hm hs hs' ht ht'
  unfold reflectStart evenR at he; omega

theorem reflect_mid_range {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (hsne : s≠m) :
    2*m≤reflectMid m s ∧ reflectMid m s<4*m-1 := by
  have H:=even_mid_bounds hm hs hs' hsne; unfold reflectMid; omega

theorem reflect_mid_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hsne : s≠m) (htne : t≠m) (he : reflectMid m s=reflectMid m t) : s=t := by
  apply even_mid_inj hm hs hs' ht ht' hsne htne
  unfold reflectMid at he; omega

theorem reflect_joints {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    joints (reflectStart m s) (evenWord m s).reverse =
      if s=m then [reflectStart m s] else [reflectStart m s,reflectMid m s] := by
  unfold reflectStart reflectMid evenR evenPi evenWord evenMid
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> simp [joints] <;> omega

theorem reflect_nodup {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    (joints (reflectStart m s) (evenWord m s).reverse).Nodup := by
  rw [reflect_joints hm hs hs']; split
  · simp
  · rename_i hne; have H:=reflect_mid_range hm hs hs' hne
    have H':=reflect_start_range hm hs hs'
    simp [List.nodup_cons]; omega

theorem reflect_bounds {m s x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m)
    (hx : x∈joints (reflectStart m s) (evenWord m s).reverse) : 0≤x ∧ x<4*m-1 := by
  rw [reflect_joints hm hs hs'] at hx
  have H:=reflect_start_range hm hs hs'
  split at hx
  · simp at hx; omega
  · rename_i hne; have H':=reflect_mid_range hm hs hs' hne
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx; omega

theorem reflect_disj {m s t x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hx : x∈joints (reflectStart m s) (evenWord m s).reverse)
    (hy : x∈joints (reflectStart m t) (evenWord m t).reverse) : s=t := by
  rw [reflect_joints hm hs hs'] at hx; rw [reflect_joints hm ht ht'] at hy
  have H:=reflect_start_range hm hs hs'; have H':=reflect_start_range hm ht ht'
  by_cases hsm : s=m
  · subst s; simp at hx
    by_cases htm : t=m
    · omega
    · have Ht:=reflect_mid_range hm ht ht' htm
      simp [htm] at hy
      rcases hy with hy|hy
      · exact reflect_start_inj hm hs hs' ht ht' (by omega)
      · omega
  · have Hs:=reflect_mid_range hm hs hs' hsm
    by_cases htm : t=m
    · subst t; simp [hsm] at hx; simp at hy
      rcases hx with hx|hx
      · exact reflect_start_inj hm hs hs' ht ht' (by omega)
      · omega
    · have Ht:=reflect_mid_range hm ht ht' htm
      simp [hsm] at hx; simp [htm] at hy
      rcases hx with hx|hx <;> rcases hy with hy|hy
      · exact reflect_start_inj hm hs hs' ht ht' (by omega)
      · omega
      · omega
      · exact reflect_mid_inj hm hs hs' ht ht' hsm htm (by omega)

def evenPairWord (m s : Int) : List Int := evenWord m s ++ (evenWord m (evenU m s)).reverse

theorem reflect_u_start {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    reflectStart m (evenU m s)=evenPi m s := by
  unfold reflectStart; rw [even_reflect_identity hm hs hs']; unfold evenR; omega

theorem even_pair_joints {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    joints s (evenPairWord m s) = joints s (evenWord m s) ++
      (joints (reflectStart m (evenU m s)) (evenWord m (evenU m s)).reverse).map (·+(4*m-1)) := by
  unfold evenPairWord
  rw [joints_append,even_step hm hs hs',reflect_u_start hm hs hs',shifted_joints]

theorem even_pair_step {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    s+(evenPairWord m s).sum=2*(4*m-1)+evenNext m s := by
  have H:=even_u_range (s:=s) hm
  have H₁:=even_step hm hs hs'; have H₂:=even_step hm H.1 H.2
  have H₃:=even_reflect_identity hm hs hs'
  unfold evenR at H₃
  have H₄ : evenU m s=2*m-1-evenNext m s := rfl
  simp only [evenPairWord,List.sum_append,List.sum_reverse]
  omega

theorem even_pair_bounds {m s x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m)
    (hx : x∈joints s (evenPairWord m s)) : 0≤x ∧ x<2*(4*m-1) := by
  rw [even_pair_joints hm hs hs',List.mem_append] at hx
  rcases hx with hx|hx
  · have H:=even_local_bounds hm hs hs' hx; omega
  · obtain ⟨y,hy,he⟩:=List.mem_map.mp hx
    have H:=even_u_range (s:=s) hm
    have H':=reflect_bounds hm H.1 H.2 hy; omega

theorem even_pair_nodup {m s : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) :
    (joints s (evenPairWord m s)).Nodup := by
  rw [even_pair_joints hm hs hs',List.nodup_append]
  have H:=even_u_range (s:=s) hm
  refine ⟨even_local_nodup hm hs hs',map_nodup_on _ (reflect_nodup hm H.1 H.2) (by intro a b ha hb he; omega),?_⟩
  intro x hx y hy he
  obtain ⟨z,hz,hf⟩:=List.mem_map.mp hy
  have H₁:=even_local_bounds hm hs hs' hx
  have H₂:=reflect_bounds hm H.1 H.2 hz
  omega

theorem even_next_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (he : evenNext m s=evenNext m t) : s=t := by
  unfold evenNext at he
  have H : (s+(-2))%(2*m)=(t+(-2))%(2*m) := by simpa [Int.sub_eq_add_neg] using he
  have H':=(Int.emod_add_cancel_right (-2:Int)).mp H
  rw [Int.emod_eq_of_lt hs hs',Int.emod_eq_of_lt ht ht'] at H'; exact H'

theorem even_u_inj {m s t : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (he : evenU m s=evenU m t) : s=t := by
  apply even_next_inj hm hs hs' ht ht'
  unfold evenU evenR at he; omega

theorem even_pair_disj {m s t x : Int} (hm : 2≤m) (hs : 0≤s) (hs' : s<2*m) (ht : 0≤t) (ht' : t<2*m)
    (hx : x∈joints s (evenPairWord m s)) (hy : x∈joints t (evenPairWord m t)) : s=t := by
  rw [even_pair_joints hm hs hs',List.mem_append] at hx
  rw [even_pair_joints hm ht ht',List.mem_append] at hy
  have Hs:=even_u_range (s:=s) hm; have Ht:=even_u_range (s:=t) hm
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · exact even_local_disj hm hs hs' ht ht' hx hy
  · obtain ⟨b,hb,he⟩:=List.mem_map.mp hy
    have H₁:=even_local_bounds hm hs hs' hx
    have H₂:=reflect_bounds hm Ht.1 Ht.2 hb
    omega
  · obtain ⟨a,ha,he⟩:=List.mem_map.mp hx
    have H₁:=even_local_bounds hm ht ht' hy
    have H₂:=reflect_bounds hm Hs.1 Hs.2 ha
    omega
  · obtain ⟨a,ha,he⟩:=List.mem_map.mp hx; obtain ⟨b,hb,hf⟩:=List.mem_map.mp hy
    have e : a=b := by omega
    subst b
    exact even_u_inj hm hs hs' ht ht' (reflect_disj hm Hs.1 Hs.2 Ht.1 Ht.2 ha hb)

def evenSlot (m i : Int) (k : Nat) := (i-2*(k:Int))%(2*m)

theorem even_slot_range {m i : Int} (hm : 2≤m) (k : Nat) : Icc 0 (2*m-1) (evenSlot m i k) :=
  ⟨Int.emod_nonneg _ (by omega),by have H:=Int.emod_lt_of_pos (i-2*(k:Int)) (by omega : 0<2*m); unfold evenSlot; omega⟩

theorem even_slot_next (m i : Int) (k : Nat) : evenNext m (evenSlot m i k)=evenSlot m i (k+1) := by
  unfold evenNext evenSlot
  rw [Int.sub_eq_add_neg,Int.emod_add_emod]
  congr 1; omega

theorem even_slot_inj_row {m i j : Int} {k : Nat} (hi : 0≤i) (hi' : i<2*m) (hj : 0≤j) (hj' : j<2*m)
    (he : evenSlot m i k=evenSlot m j k) : i=j := by
  unfold evenSlot at he
  have H := (Int.emod_add_cancel_right (-2*(k:Int))).mp (by simpa [Int.sub_eq_add_neg,Int.neg_mul] using he)
  simpa only [Int.emod_eq_of_lt hi hi',Int.emod_eq_of_lt hj hj'] using H

theorem neg_residue_inj {m a b : Int} (hm : 0<m) (ha : 0≤a) (ha' : a<m) (hb : 0≤b) (hb' : b<m)
    (he : (-a)%m=(-b)%m) : a=b := by
  by_cases ha0 : a=0
  · subst a; simp at he
    by_cases hb0 : b=0
    · omega
    · rw [neg_mod (by omega : 0<b) hb'] at he; omega
  · rw [neg_mod (by omega : 0<a) ha'] at he
    by_cases hb0 : b=0
    · subst b; simp at he; omega
    · rw [neg_mod (by omega : 0<b) hb'] at he; omega

theorem even_slot_inj_time {m i : Int} {k l : Nat} (hm : 2≤m) (hk : k<m.toNat) (hl : l<m.toNat)
    (he : evenSlot m i k=evenSlot m i l) : k=l := by
  unfold evenSlot at he
  have H : (i+2*(-(k:Int)))%(2*m)=(i+2*(-(l:Int)))%(2*m) := by
    simpa [Int.sub_eq_add_neg,Int.mul_neg] using he
  have H' := Int.emod_add_cancel_left.mp H
  rw [Int.mul_emod_mul_of_pos _ _ (by decide : 0<(2:Int)),Int.mul_emod_mul_of_pos _ _ (by decide : 0<(2:Int))] at H'
  have H'' := Int.eq_of_mul_eq_mul_left (by decide : (2:Int)≠0) H'
  have He := neg_residue_inj (by omega : 0<m) (by omega : 0≤(k:Int)) (by omega : (k:Int)<m)
    (by omega : 0≤(l:Int)) (by omega : (l:Int)<m) H''
  omega

theorem even_slot_parity (m i : Int) (k : Nat) : evenSlot m i k%2=i%2 := by
  unfold evenSlot
  rw [Int.emod_emod_of_dvd _ (show (2:Int)∣2*m from ⟨m,rfl⟩)]
  omega

theorem even_u_parity (m s : Int) : evenU m s%2=1-s%2 := by
  unfold evenU evenR evenNext
  have H := Int.emod_emod_of_dvd (s-2) (show (2:Int)∣2*m from ⟨m,rfl⟩)
  omega

theorem even_slots_exact (m i : Int) (hm : 2≤m) :
    Exact ((List.range m.toNat).flatMap (fun k=>[evenSlot m i k,evenU m (evenSlot m i k)])) (Icc 0 (2*m-1)) := by
  let P := fun k:Nat=>[evenSlot m i k,evenU m (evenSlot m i k)]
  have hp : ∀ k,k∈List.range m.toNat→(P k).Nodup := by
    intro k hk; unfold P
    have H:=even_slot_parity m i k
    have H':=even_u_parity m (evenSlot m i k)
    simp [List.nodup_cons]
    intro he
    have HE:=congrArg (·%2) he
    omega
  have hd : ∀ k l,k∈List.range m.toNat→l∈List.range m.toNat→k≠l→∀ x,x∈P k→x∈P l→False := by
    intro k l hk hl hne x hx hy
    have Hk:=even_slot_parity m i k; have Hl:=even_slot_parity m i l
    have Hku:=even_u_parity m (evenSlot m i k); have Hlu:=even_u_parity m (evenSlot m i l)
    have Rk:=even_slot_range (i:=i) hm k; have Rl:=even_slot_range (i:=i) hm l
    unfold P at hx hy; simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact hne (even_slot_inj_time hm (List.mem_range.mp hk) (List.mem_range.mp hl) (hx.symm.trans hy))
    · have HE:=congrArg (·%2) (hx.symm.trans hy); omega
    · have HE:=congrArg (·%2) (hx.symm.trans hy); omega
    · have he:=even_u_inj hm Rk.1 (by unfold Icc at Rk; omega) Rl.1 (by unfold Icc at Rl; omega) (hx.symm.trans hy)
      exact hne (even_slot_inj_time hm (List.mem_range.mp hk) (List.mem_range.mp hl) he)
  have Hn := flat_nodup _ P List.nodup_range hp hd
  have Hl := flat_length_const (List.range m.toNat) P 2 (by intro k hk; rfl)
  rw [List.length_range] at Hl
  have H := exact_by_size (l:=0) Hn Hl (by
    intro x hx
    obtain ⟨k,hk,hx⟩:=List.mem_flatMap.mp hx
    unfold P at hx; simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    have R:=even_slot_range (i:=i) hm k
    have R':=even_u_range (s:=evenSlot m i k) hm
    unfold Icc at *; omega)
  exact exact_congr H (by intro x; unfold Icc; omega)

theorem flatten_comp {α β γ : Type} (ks : List α) (P : α→List β) (Q : β→List γ) :
    (ks.flatMap P).flatMap Q=ks.flatMap (fun k=>(P k).flatMap Q) := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp only [List.flatMap_cons,List.flatMap_append,ih]

theorem even_widths (m i : Int) (hm : 2≤m) :
    Exact ((List.range m.toNat).flatMap (fun k=>evenPairWord m (evenSlot m i k))) (Icc 1 (4*m-1)) := by
  let slots:=(List.range m.toNat).flatMap (fun k=>[evenSlot m i k,evenU m (evenSlot m i k)])
  have H:=exacts_perm (even_slots_exact m i hm) (slots_exact (2*m) (by omega))
  have Hp := H.flatMap_right (evenWord m)
  have Hwidth := exact_perm (even_tile_exact m hm) Hp
  apply exact_perm Hwidth
  rw [flatten_comp]
  apply flat_perm_of_pointwise
  intro k hk
  simp only [evenPairWord,List.flatMap_cons,List.flatMap_nil,List.append_nil]
  exact List.Perm.append (List.Perm.refl _) (List.reverse_perm _)

def evenLinear (m : Int) (hm : 2≤m) : LinearCorral (2*m) (4*m-1) ((2*m)*(4*m-1)) := by
  have he : ((m.toNat:Int)*(2*(4*m-1)))=(2*m)*(4*m-1) := by
    rw [Int.toNat_of_nonneg (by omega : 0≤m),←Int.mul_assoc,Int.mul_comm m 2]
  rw [←he]
  apply assembleLinear (2*m) (4*m-1) (2*(4*m-1)) m.toNat (by omega) (by omega) (by omega) (by omega)
    (fun i k=>(k:Int)*(2*(4*m-1))+evenSlot m i k) (fun i k=>evenPairWord m (evenSlot m i k))
  · intro i hi hi'; simp [evenSlot,Int.emod_eq_of_lt hi hi']
  · intro i hi hi'
    unfold evenSlot
    rw [Int.toNat_of_nonneg (by omega : 0≤m),show i-2*m=i+(-1)*(2*m) by omega,
      Int.add_mul_emod_self_right,Int.emod_eq_of_lt hi hi']; omega
  · intro i hi hi' k hk
    try dsimp
    have H:=even_slot_range (i:=i) hm k
    have H':=even_pair_step hm H.1 (by unfold Icc at H; omega)
    rw [even_slot_next] at H'
    rw [Int.add_mul,Int.one_mul]
    omega
  · intro i hi hi'; exact even_widths m i hm
  · intro i hi hi' k hk x hx
    try dsimp at hx
    rw [shifted_joints] at hx
    obtain ⟨y,hy,he⟩:=List.mem_map.mp hx
    have H:=even_slot_range (i:=i) hm k
    have H':=even_pair_bounds hm H.1 (by unfold Icc at H; omega) hy
    rw [Int.add_mul,Int.one_mul]
    omega
  · intro i hi hi' k hk
    try dsimp
    rw [shifted_joints]
    have H:=even_slot_range (i:=i) hm k
    exact map_nodup_on _ (even_pair_nodup hm H.1 (by unfold Icc at H; omega)) (by intro a b ha hb he; omega)
  · intro i j hi hi' hj hj' hne k hk x hx hy
    try dsimp at hx hy
    rw [shifted_joints] at hx hy
    obtain ⟨a,ha,he⟩:=List.mem_map.mp hx; obtain ⟨b,hb,hf⟩:=List.mem_map.mp hy
    have H:=even_slot_range (i:=i) hm k; have H':=even_slot_range (i:=j) hm k
    have e : a=b := by omega
    subst b
    exact hne (even_slot_inj_row hi hi' hj hj' (even_pair_disj hm H.1 (by unfold Icc at H; omega)
      H'.1 (by unfold Icc at H'; omega) ha hb))

theorem tri_optimal (h : Int) : tri (2*h-1)=h*(2*h-1) := by
  unfold tri
  rw [show 2*h-1+1=2*h by omega,Int.mul_comm 2 h,←Int.mul_assoc,Int.mul_ediv_cancel _ (by decide : (2:Int)≠0),Int.mul_comm]

theorem even_optimal (h : Int) (hh : 0<h) (hev : h%2=0) : BreakfreeCorral h (2*h-1) := by
  by_cases H : h=2
  · subst h; exact corral2
  · let m:=h/2
    have hm : 2≤m := by unfold m; omega
    have he : h=2*m := by unfold m; omega
    rw [he,show 2*(2*m)-1=4*m-1 by omega]
    have HC:=(evenLinear m hm).toCorralAt
    have hW : tri (4*m-1)=(2*m)*(4*m-1) := by
      rw [show 4*m-1=2*(2*m)-1 by omega,tri_optimal]
    unfold BreakfreeCorral
    change CorralAt (2*m) (4*m-1) (tri (4*m-1))
    rw [hW]; exact HC

#print axioms even_optimal

def oneLinear : LinearCorral 1 1 1 where
  hpos := by decide
  npos := by decide
  Wpos := by decide
  widths := fun _=>[1]
  exact i hi hi' := exact_congr (exact_single 1) (by intro x; unfold Icc; omega)
  total i hi hi' := by decide
  bounds i hi hi' x hx := by simp [joints] at hx; omega
  nodup i hi hi' := by simp [joints]
  disjoint i j hi hi' hj hj' hne := by omega

def oneHigher (t : Nat) : LinearCorral 1 (1+(t:Int)) (tri (1+(t:Int))) := by
  induction t with
  | zero => exact oneLinear
  | succ t ih =>
    have H:=ih.extend (by omega)
    have he : 1+(t+1:Int)=1+(t:Int)+1 := by omega
    change LinearCorral 1 (1+((t+1:Nat):Int)) (tri (1+((t+1:Nat):Int)))
    rw [Int.natCast_succ,he,tri_succ]
    exact H

theorem one_corral (n : Int) (hn : 1≤n) : BreakfreeCorral 1 n := by
  let t:=(n-1).toNat
  have H:=(oneHigher t).toCorralAt
  have he : 1+(t:Int)=n := by unfold t; omega
  rw [he] at H; exact H

theorem optimal_corral (h : Int) (hh : 0<h) : BreakfreeCorral h (2*h-1) := by
  by_cases hev : h%2=0
  · exact even_optimal h hh hev
  · exact odd_optimal h hh (by omega)

/-- Conjecture 1 of Binieda, Debski, Gutowski and Milewski, How to Construct
    High Barrycades (arXiv:2609.24373v2): every positive height h and every
    integer order n >= 2h-1 admits a breakfree corral. All rows are literal
    permutations of 1..n; all their cyclic starting joints are disjoint. -/
theorem conjecture1 (h n : Int) (hh : 0<h) (hn : 2*h-1≤n) : BreakfreeCorral h n := by
  by_cases H : n=2*h-1
  · rw [H]; exact optimal_corral h hh
  · by_cases Hh : h=1
    · subst h; exact one_corral n (by omega)
    · exact higher_corral h n (by omega) (by omega)

#print axioms conjecture1

theorem intRange_sum (t : Nat) : (intRange 1 t).sum=tri (t:Int) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    unfold intRange at *
    rw [List.range_succ,List.map_append,List.map_cons,List.map_nil,List.sum_append,ih,Int.natCast_succ,tri_succ]
    simp; omega

theorem exact_width_sum {ws : List Int} {n : Int} (hn : 0<n) (he : Exact ws (Icc 1 n)) :
    ws.sum=tri n := by
  have HR : Exact (intRange 1 n.toNat) (Icc 1 n) :=
    exact_congr (intRange_exact 1 n.toNat) (by intro x; unfold Icc; omega)
  have HP:=exacts_perm he HR
  have H := HP.foldl_eq' (f:=fun a b : Int=>a+b) (by intro x hx y hy z; omega) 0
  rw [←List.sum_eq_foldl,←List.sum_eq_foldl,intRange_sum,Int.toNat_of_nonneg (by omega : 0≤n)] at H
  exact H

theorem joints_length (s : Int) (ws : List Int) : (joints s ws).length=ws.length := by
  induction ws generalizing s with
  | nil => rfl
  | cons w ws ih => simp [joints,ih]

theorem exact_width_length {ws : List Int} {n : Int} (hn : 0<n) (he : Exact ws (Icc 1 n)) :
    ws.length=n.toNat := by
  have HR : Exact (intRange 1 n.toNat) (Icc 1 n) :=
    exact_congr (intRange_exact 1 n.toNat) (by intro x; unfold Icc; omega)
  have HP:=(exacts_perm he HR).length_eq
  simpa [intRange] using HP

/-- The excluded terminal joint is indeed the initial joint modulo the
    circumference, since literal row widths sum to n(n+1)/2. -/
theorem exact_row_closes {ws : List Int} {n : Int} (hn : 0<n) (he : Exact ws (Icc 1 n)) (s : Int) :
    (s+ws.sum)%(tri n)=s%(tri n) := by
  rw [exact_width_sum hn he,show s+tri n=s+1*tri n by omega,Int.add_mul_emod_self_right]

/-- Counting bound from the actual literal modular joints of all rows. -/
theorem corral_count {h n W : Int} (C : CorralAt h n W) : h*n≤W := by
  obtain ⟨hh,hn,hW,S,P,hwidth,hnd,hd⟩:=C
  let ks:=intRange 0 h.toNat
  let J:=fun i=>modJoints W (S i) (P i)
  have HS : Exact ks (Icc 0 (h-1)) := slots_exact h hh
  have Hn := flat_nodup ks J HS.1 (by
    intro i hi; have H:=(HS.2 i).mp hi; exact hnd i H.1 (by unfold Icc at H; omega)) (by
      intro i j hi hj hne x hx hy
      have H:=(HS.2 i).mp hi; have H':=(HS.2 j).mp hj
      exact hd i j H.1 (by unfold Icc at H; omega) H'.1 (by unfold Icc at H'; omega) hne x hx hy)
  have Hlen := flat_length_const ks J n.toNat (by
    intro i hi
    have H:=(HS.2 i).mp hi
    unfold J modJoints
    rw [List.length_map,joints_length]
    exact exact_width_length hn (hwidth i H.1 (by unfold Icc at H; omega)))
  have HS' : ks.flatMap J ⊆ intRange 0 W.toNat := by
    intro x hx
    obtain ⟨i,hi,hx⟩:=List.mem_flatMap.mp hx
    unfold J modJoints at hx
    obtain ⟨y,hy,rfl⟩:=List.mem_map.mp hx
    have H₁ := Int.emod_nonneg y (by omega : W≠0)
    have H₂ := Int.emod_lt_of_pos y hW
    apply ((intRange_exact 0 W.toNat).2 _).mpr
    unfold Icc; omega
  have Hle:=Hn.length_le_of_subset HS'
  rw [Hlen,show ks.length=h.toNat by simp [ks,intRange],show (intRange 0 W.toNat).length=W.toNat by simp [intRange]] at Hle
  have he : ((h.toNat*n.toNat:Nat):Int)≤(W.toNat:Int) := by omega
  rw [Int.natCast_mul,Int.toNat_of_nonneg (by omega : 0≤h),Int.toNat_of_nonneg (by omega : 0≤n),Int.toNat_of_nonneg (by omega : 0≤W)] at he
  exact he

theorem corral_necessary {h n : Int} (C : BreakfreeCorral h n) : 0<h ∧ 2*h-1≤n := by
  have hh:=C.1; have hn:=C.2.1
  have H:=corral_count C
  have H₂:=Int.ediv_mul_le (n*(n+1)) (by decide : (2:Int)≠0)
  have H₃ : (2*h)*n≤(n+1)*n := by
    rw [Int.mul_assoc,Int.mul_comm 2 (h*n),Int.mul_comm (n+1) n]
    omega
  exact ⟨hh,by have H₄:=Int.le_of_mul_le_mul_right H₃ hn; omega⟩

/-- Sharp characterization, including the converse. No assumed existence
    oracle, cardinality abstraction, native_decide, or sorry is used. -/
theorem conjecture1_iff (h n : Int) : BreakfreeCorral h n ↔ 0<h ∧ 2*h-1≤n :=
  ⟨corral_necessary,fun h=>conjecture1 _ _ h.1 h.2⟩

#print axioms conjecture1_iff
#print axioms exact_row_closes
end Corral104
