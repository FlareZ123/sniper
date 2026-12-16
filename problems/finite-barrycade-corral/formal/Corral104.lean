import Graceful104

namespace Corral104

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

/-- The actual starting joints of a row; the terminal return is excluded. -/
def joints (s : Int) : List Int → List Int
  | [] => []
  | w :: ws => s :: joints (s+w) ws

def modJoints (m s : Int) (ws : List Int) : List Int := (joints s ws).map (· % m)

/-- Literal breakfree corral: the h integer-indexed rows each enumerate 1..n,
    and the modular partial sums are all distinct, within and between rows. -/
def CorralAt (h n W : Int) : Prop :=
  0<h ∧ 0<n ∧ 0<W ∧ ∃ offset : Int → Int, ∃ widths : Int → List Int,
    (∀ i, 0≤i → i<h → Exact (widths i) (Icc 1 n)) ∧
    (∀ i, 0≤i → i<h → (modJoints W (offset i) (widths i)).Nodup) ∧
    (∀ i j, 0≤i → i<h → 0≤j → j<h → i≠j →
       ∀ x, x ∈ modJoints W (offset i) (widths i) → x ∈ modJoints W (offset j) (widths j) → False)

def BreakfreeCorral (h n : Int) : Prop := CorralAt h n (n*(n+1)/2)

theorem joints_shift (s t : Int) (ws : List Int) :
    joints (s+t) ws = (joints s ws).map (·+t) := by
  induction ws generalizing s with
  | nil => rfl
  | cons w ws ih =>
    simp only [joints,List.map_cons,List.cons.injEq,true_and]
    rw [show s+t+w=(s+w)+t by omega,ih]

theorem joints_append (s : Int) (ws us : List Int) :
    joints s (ws++us) = joints s ws ++ joints (s+ws.sum) us := by
  induction ws generalizing s with
  | nil => simp [joints]
  | cons w ws ih =>
    simp only [List.cons_append,joints,List.sum_cons,List.cons.injEq,true_and]
    rw [ih,show s+w+ws.sum=s+(w+ws.sum) by omega]

theorem exact_drop {a : Int} {xs : List Int} {P : Int→Prop} (h : Exact (a::xs) P) :
    P a ∧ Exact xs (fun x => P x ∧ x≠a) := by
  have hn := List.nodup_cons.mp h.1
  refine ⟨(h.2 a).mp (by simp),hn.2,?_⟩
  intro x; constructor
  · intro hx; refine ⟨(h.2 x).mp (by simp [hx]),?_⟩
    intro he; subst x; exact hn.1 hx
  · rintro ⟨hp,hne⟩
    have hx := (h.2 x).mpr hp
    simpa [hne] using hx

theorem map_nodup_on {α β : Type} {xs : List α} (f : α→β) (hn : xs.Nodup)
    (inj : ∀ x y, x∈xs → y∈xs → f x=f y → x=y) : (xs.map f).Nodup := by
  change List.Pairwise (· ≠ ·) (xs.map f)
  rw [List.pairwise_map]
  exact List.Pairwise.imp_of_mem (by intro x y hx hy hne he; exact hne (inj x y hx hy he)) hn

theorem map_nodup_inj {α β : Type} {xs : List α} {f : α→β} (hn : (xs.map f).Nodup)
    {x y : α} (hx : x∈xs) (hy : y∈xs) (he : f x=f y) : x=y := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    rw [List.map_cons,List.nodup_cons] at hn
    rcases List.mem_cons.mp hx with hx|hx <;> rcases List.mem_cons.mp hy with hy|hy
    · exact hx.trans hy.symm
    · subst x; exact False.elim (hn.1 (List.mem_map.mpr ⟨y,hy,he.symm⟩))
    · subst y; exact False.elim (hn.1 (List.mem_map.mpr ⟨x,hx,he⟩))
    · exact ih hn.2 hx hy

theorem residue_reduce {h n a b : Int} (he : a%(h*n)=b%(h*n)) : a%n=b%n := by
  have hd : n ∣ h*n := ⟨h,Int.mul_comm h n⟩
  have H := congrArg (·%n) he
  simpa only [Int.emod_emod_of_dvd _ hd] using H

theorem lift_level {h n a i j : Int} (hn : 0<n)
    (he : (a+i*n)%(h*n)=(a+j*n)%(h*n)) : i%h=j%h := by
  have H := Int.emod_add_cancel_left.mp he
  rw [Int.mul_comm i n,Int.mul_comm j n,Int.mul_comm h n,
    Int.mul_emod_mul_of_pos _ _ hn,Int.mul_emod_mul_of_pos _ _ hn] at H
  exact Int.eq_of_mul_eq_mul_left (by omega) H

theorem lift_inj {h n a b i j : Int} (hn : 0<n) (ha : 0≤a) (ha' : a<n)
    (hb : 0≤b) (hb' : b<n) (hi : 0≤i) (hi' : i<h) (hj : 0≤j) (hj' : j<h)
    (he : (a+i*n)%(h*n)=(b+j*n)%(h*n)) : a=b ∧ i=j := by
  have H := residue_reduce he
  rw [Int.add_mul_emod_self_right,Int.add_mul_emod_self_right,Int.emod_eq_of_lt ha ha',Int.emod_eq_of_lt hb hb'] at H
  subst b
  have H := lift_level hn he
  rw [Int.emod_eq_of_lt hi hi',Int.emod_eq_of_lt hj hj'] at H
  exact ⟨rfl,H⟩

def patchWord (n q p i : Int) : List Int :=
  let A:=n-p; let B:=q; let C:=n-2*q; let D:=n-q
  if i=0 then [A,n,D,B,C]
  else if i=1 then [B,A,n,C,D]
  else if i=2 then [B,n,A,C,D]
  else if i%2=1 then [A,n,B,C,D]
  else [B,n,A,C,D]

def patchCode (i : Int) : List (Int×Int) :=
  if i=0 then [(0,0),(1,0),(1,1),(3,0),(1,2)]
  else if i=1 then [(0,1),(4,0),(2,0),(2,1),(3,1)]
  else if i=2 then [(0,2),(4,1),(4,2),(2,2),(3,2)]
  else if i%2=1 then [(0,i),(1,i),(1,i+1),(2,i),(3,i)]
  else [(0,i),(4,i-1),(4,i),(2,i),(3,i)]

def codeOwner (c : Int×Int) : Int :=
  let (t,k):=c
  if t=0 then k
  else if k<3 then
    if t=1 then 0 else if t=2 then if k<2 then 1 else 2
    else if t=4 then if k=0 then 1 else 2 else k
  else if t=1 then if k%2=1 then k else k-1
  else if t=4 then if k%2=1 then k+1 else k else k

theorem patchCode_nodup (i : Int) : (patchCode i).Nodup := by
  unfold patchCode; split <;> (try split) <;> (try split) <;> (try split) <;>
    simp [List.nodup_cons] <;> omega

theorem patchCode_info {q i : Int} (hq : 1≤q) (hi : 0≤i) (hi' : i<2*q+1)
    {c : Int×Int} (hc : c∈patchCode i) :
    0≤c.1 ∧ c.1≤4 ∧ 0≤c.2 ∧ c.2<2*q+1 ∧ codeOwner c=i := by
  unfold patchCode at hc
  split at hc <;> (try split at hc) <;> (try split at hc) <;> (try split at hc)
  all_goals
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    rcases hc with h|h|h|h|h <;> subst c <;> simp [codeOwner] <;> omega

def codeResidue (n q p t : Int) : Int :=
  if t=0 then n-q else if t=1 then n-p-q else if t=2 then n-p
  else if t=3 then n-p-2*q else 0

def codeShift (t : Int) : Int :=
  if t=0 then -1 else if t=1 then 0 else if t=2 then 1 else if t=3 then 2 else 1

def codeValue (n q p : Int) (c : Int×Int) : Int :=
  codeResidue n q p c.1 + (c.2+codeShift c.1)*n

theorem codeResidue_range {q p t : Int} (hq : 1<q) (hp : 1≤p) (hp' : p<q) :
    0≤codeResidue (4*q+1) q p t ∧ codeResidue (4*q+1) q p t < 4*q+1 := by
  unfold codeResidue; split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem codeResidue_inj {q p t u : Int} (hq : 1<q) (hp : 1≤p) (hp' : p<q)
    (ht : 0≤t) (ht' : t≤4) (hu : 0≤u) (hu' : u≤4)
    (he : codeResidue (4*q+1) q p t=codeResidue (4*q+1) q p u) : t=u := by
  unfold codeResidue at he
  split at he <;> (try split at he) <;> (try split at he) <;> (try split at he) <;>
    (try split at he) <;> (try split at he) <;> (try split at he) <;> (try split at he) <;> omega

theorem codeValue_inj {q p : Int} (hq : 1<q) (hp : 1≤p) (hp' : p<q)
    {c d : Int×Int} (hc : 0≤c.1 ∧ c.1≤4 ∧ 0≤c.2 ∧ c.2<2*q+1)
    (hd : 0≤d.1 ∧ d.1≤4 ∧ 0≤d.2 ∧ d.2<2*q+1)
    (he : codeValue (4*q+1) q p c % ((2*q+1)*(4*q+1)) = codeValue (4*q+1) q p d % ((2*q+1)*(4*q+1))) : c=d := by
  have Hr := residue_reduce he
  unfold codeValue at Hr he
  simp only [Int.add_mul_emod_self_right] at Hr
  have hr₁ := codeResidue_range (t:=c.1) hq hp hp'
  have hr₂ := codeResidue_range (t:=d.1) hq hp hp'
  rw [Int.emod_eq_of_lt hr₁.1 hr₁.2,Int.emod_eq_of_lt hr₂.1 hr₂.2] at Hr
  have ht := codeResidue_inj hq hp hp' hc.1 hc.2.1 hd.1 hd.2.1 Hr
  rw [←ht] at he
  have hh := lift_level (by omega) he
  have hk := Int.emod_add_cancel_right (codeShift c.1) |>.mp hh
  rw [Int.emod_eq_of_lt hc.2.2.1 hc.2.2.2,Int.emod_eq_of_lt hd.2.2.1 hd.2.2.2] at hk
  exact Prod.ext ht hk

theorem patch_joints (n q p i : Int) :
    joints (-q+i*n) (patchWord n q p i) = (patchCode i).map (codeValue n q p) := by
  unfold patchWord patchCode
  split <;> (try split) <;> (try split) <;> (try split)
  all_goals simp [*,joints,codeValue,codeResidue,codeShift,Int.add_mul,Int.sub_mul] <;> omega

theorem patch_sum (n q p i : Int) : (patchWord n q p i).sum=4*n-p-2*q := by
  unfold patchWord; split <;> (try split) <;> (try split) <;> (try split) <;>
    simp [List.sum_cons] <;> omega

theorem patch_widths (q p i : Int) (hq : 1<q) (hp : 1≤p) (hp' : p<q) :
    Exact (patchWord (4*q+1) q p i) (fun w => w=4*q+1-p ∨ w=q ∨ w=2*q+1 ∨ w=3*q+1 ∨ w=4*q+1) := by
  unfold patchWord; split <;> (try split) <;> (try split) <;> (try split)
  all_goals constructor
  all_goals first | (simp [List.nodup_cons] <;> omega) | (intro x; simp <;> omega)


def tailStart (q p : Int) : Int := -p-3*q+4*(4*q+1)

def TailWidths (q p : Int) : Int → Prop := fun w =>
  1≤w ∧ w<4*q+1 ∧ w≠4*q+1-p ∧ w≠q ∧ w≠2*q+1 ∧ w≠3*q+1

/-- The lift construction proves actual joint uniqueness from an exact directed
    terrace tail. The five removed residue classes are supplied by the patch. -/
theorem patch_corral (q p : Int) (hq : 1<q) (hp : 1≤p) (hp' : p<q) (tail : List Int)
    (htw : Exact tail (TailWidths q p))
    (htn : (modJoints (4*q+1) (tailStart q p) tail).Nodup)
    (htsep : ∀ a, a∈modJoints (4*q+1) (tailStart q p) tail →
      ∀ t, 0≤t → t≤4 → a≠codeResidue (4*q+1) q p t) :
    CorralAt (2*q+1) (4*q+1) ((2*q+1)*(4*q+1)) := by
  let h:=2*q+1
  let n:=4*q+1
  let W:=h*n
  let off := fun i : Int => -q+i*n
  let row := fun i : Int => patchWord n q p i ++ tail
  let P := fun i : Int => (patchCode i).map (fun c => codeValue n q p c % W)
  let T := fun i : Int => (joints (tailStart q p) tail).map (fun a => (a+i*n)%W)
  have splitRow (i : Int) : modJoints W (off i) (row i) = P i ++ T i := by
    unfold modJoints off row P T
    rw [joints_append,patch_sum,patch_joints,List.map_append,List.map_map]
    have he : -q+i*n+(4*n-p-2*q) = tailStart q p+i*n := by unfold tailStart n; omega
    rw [he,joints_shift,List.map_map]
    rfl
  have patchSame {i j : Int} (hi : 0≤i) (hi' : i<h) (hj : 0≤j) (hj' : j<h)
      {c d : Int×Int} (hc : c∈patchCode i) (hd : d∈patchCode j)
      (he : codeValue n q p c % W=codeValue n q p d % W) : c=d ∧ i=j := by
    have Hc := patchCode_info (by omega : 1≤q) hi hi' hc
    have Hd := patchCode_info (by omega : 1≤q) hj hj' hd
    have e := codeValue_inj hq hp hp' ⟨Hc.1,Hc.2.1,Hc.2.2.1,Hc.2.2.2.1⟩
      ⟨Hd.1,Hd.2.1,Hd.2.2.1,Hd.2.2.2.1⟩ he
    exact ⟨e,by rw [←Hc.2.2.2.2,←Hd.2.2.2.2,e]⟩
  have tailSame {i j a b : Int} (hi : 0≤i) (hi' : i<h) (hj : 0≤j) (hj' : j<h)
      (ha : a∈joints (tailStart q p) tail) (hb : b∈joints (tailStart q p) tail)
      (he : (a+i*n)%W=(b+j*n)%W) : a=b ∧ i=j := by
    have hr := residue_reduce he
    simp only [Int.add_mul_emod_self_right] at hr
    have e := map_nodup_inj htn ha hb hr
    subst b
    have hk := lift_level (by unfold n; omega : 0<n) he
    rw [Int.emod_eq_of_lt hi hi',Int.emod_eq_of_lt hj hj'] at hk
    exact ⟨rfl,hk⟩
  have patchTail {i j : Int} (hi : 0≤i) (hi' : i<h) {c : Int×Int} {a : Int}
      (hc : c∈patchCode i) (ha : a∈joints (tailStart q p) tail)
      (he : codeValue n q p c % W=(a+j*n)%W) : False := by
    have Hc := patchCode_info (by omega : 1≤q) hi hi' hc
    have hr := residue_reduce he
    unfold codeValue at hr
    simp only [Int.add_mul_emod_self_right] at hr
    have hb := codeResidue_range (t:=c.1) hq hp hp'
    rw [Int.emod_eq_of_lt hb.1 hb.2] at hr
    exact htsep (a%n) (List.mem_map.mpr ⟨a,ha,rfl⟩) c.1 Hc.1 Hc.2.1 hr.symm
  have hpos : 0<h := by unfold h; omega
  have npos : 0<n := by unfold n; omega
  refine ⟨hpos,npos,Int.mul_pos hpos npos,off,row,?_,?_,?_⟩
  · intro i hi hi'
    apply exact_congr (exact_append (patch_widths q p i hq hp hp') htw (by intro w hw ht; unfold TailWidths at ht; omega))
    intro w; unfold Icc TailWidths; omega
  · intro i hi hi'
    rw [splitRow]
    apply List.nodup_append.mpr
    refine ⟨?_,?_,?_⟩
    · apply map_nodup_on _ (patchCode_nodup i)
      intro c d hc hd he; exact (patchSame hi hi' hi hi' hc hd he).1
    · apply map_nodup_on
      · exact List.Pairwise.of_map (·%(4*q+1)) (by intro a b hab he; exact hab (congrArg (fun x : Int => x%(4*q+1)) he)) htn
      · intro a b ha hb he; exact (tailSame hi hi' hi hi' ha hb he).1
    · intro a ha b hb he
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ha
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hb
      exact patchTail hi hi' hc hx he
  · intro i j hi hi' hj hj' hij x hx hy
    rw [splitRow,List.mem_append] at hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp hx
      obtain ⟨d,hd,hf⟩ := List.mem_map.mp hy
      exact hij (patchSame hi hi' hj hj' hc hd (he.trans hf.symm)).2
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp hx
      obtain ⟨a,ha,hf⟩ := List.mem_map.mp hy
      exact patchTail hi hi' hc ha (he.trans hf.symm)
    · obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
      obtain ⟨c,hc,hf⟩ := List.mem_map.mp hy
      exact patchTail hj hj' hc ha (hf.trans he.symm)
    · obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
      obtain ⟨b,hb,hf⟩ := List.mem_map.mp hy
      exact hij (tailSame hi hi' hj hj' ha hb (he.trans hf.symm)).2


def absI (d : Int) : Int := if 0≤d then d else -d

def signed (s : Int) : List Int → List Int
  | [] => []
  | x::xs => (x-s)::signed x xs

theorem ad_eq_absI (a b : Int) : ad a b=absI (b-a) := by
  unfold ad absI; split <;> split <;> omega

theorem signed_abs (s : Int) (xs : List Int) : (signed s xs).map absI=differences s xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [signed,differences,ad_eq_absI,ih]

theorem neg_mod {a n : Int} (ha : 0<a) (han : a<n) : (-a)%n=n-a := by
  have h : (-a+1*n)%n=(-a)%n := Int.add_mul_emod_self_right _ _ _
  rw [Int.one_mul,Int.emod_eq_of_lt (by omega : 0≤ -a+n) (by omega : -a+n<n)] at h
  omega

theorem signed_pair {d n : Int} (h : 0<absI d) (hn : 2*absI d<n) :
    (d%n=absI d ∧ (-d)%n=n-absI d) ∨
    (d%n=n-absI d ∧ (-d)%n=absI d) := by
  by_cases hd : 0≤d
  · simp only [absI,if_pos hd] at h hn ⊢
    left; exact ⟨Int.emod_eq_of_lt hd (by omega),neg_mod h (by omega)⟩
  · simp only [absI,if_neg hd] at h hn ⊢
    right
    refine ⟨?_,Int.emod_eq_of_lt (by omega : 0≤ -d) (by omega)⟩
    have he := neg_mod (a:= -d) (n:=n) h (by omega)
    simpa using he

def PairPred (n : Int) (P : Int→Prop) : Int→Prop := fun w => P w ∨ P (n-w)

theorem pair_remove_left {n a : Int} {P : Int→Prop} (ha : P a)
    (hb : ∀ d, P d → 0<d ∧ 2*d<n) : ¬ PairPred n (fun d=>P d ∧ d≠a) a := by
  intro h; rcases h with h|h
  · exact h.2 rfl
  · have h₁:=hb a ha; have h₂:=hb (n-a) h.1; omega

theorem pair_remove_right {n a : Int} {P : Int→Prop} (ha : P a)
    (hb : ∀ d, P d → 0<d ∧ 2*d<n) : ¬ PairPred n (fun d=>P d ∧ d≠a) (n-a) := by
  intro h; rcases h with h|h
  · have h₁:=hb a ha; have h₂:=hb (n-a) h.1; omega
  · exact h.2 (by omega)

theorem pair_extend {n a l r : Int} {P : Int→Prop} {xs : List Int}
    (ha : P a) (hb : ∀ d, P d → 0<d ∧ 2*d<n)
    (hends : (l=a ∧ r=n-a) ∨ (l=n-a ∧ r=a))
    (hx : Exact xs (PairPred n (fun d=>P d ∧ d≠a))) :
    Exact (l::xs++[r]) (PairPred n P) := by
  have hleft := pair_remove_left ha hb
  have hright := pair_remove_right ha hb
  have hln : ¬ PairPred n (fun d=>P d ∧ d≠a) l := by
    rcases hends with h|h <;> rw [h.1] <;> assumption
  have hrn : ¬ PairPred n (fun d=>P d ∧ d≠a) r := by
    rcases hends with h|h <;> rw [h.2] <;> assumption
  have hne : l≠r := by have H:=hb a ha; omega
  have h₁ := exact_append (exact_single l) hx (by intro x h hx; exact hln (h ▸ hx))
  have h₂ := exact_append h₁ (exact_single r) (by
    intro x h hx; rcases h with h|h
    · exact hne (h.symm.trans hx)
    · exact hrn (hx ▸ h))
  apply exact_congr h₂
  intro w
  unfold PairPred
  constructor
  · intro h; rcases h with (h|h)|h
    · subst w; rcases hends with h|h
      · left; rwa [h.1]
      · right
        have e : n-l=a := by omega
        rw [e]; exact ha
    · rcases h with h|h
      · exact Or.inl h.1
      · exact Or.inr h.1
    · subst w; rcases hends with h|h
      · right
        have e : n-r=a := by omega
        rw [e]; exact ha
      · left; rwa [h.2]
  · intro h
    by_cases hw : w=a
    · rcases hends with he|he
      · exact Or.inl (Or.inl (hw.trans he.1.symm))
      · exact Or.inr (hw.trans he.2.symm)
    by_cases hw' : w=n-a
    · rcases hends with he|he
      · exact Or.inr (hw'.trans he.2.symm)
      · exact Or.inl (Or.inl (hw'.trans he.1.symm))
    rcases h with h|h
    · exact Or.inl (Or.inr (Or.inl ⟨h,hw⟩))
    · exact Or.inl (Or.inr (Or.inr ⟨h,by omega⟩))

theorem paired_exact (n : Int) (ds : List Int) (P : Int→Prop)
    (hd : Exact (ds.map absI) P) (hb : ∀ d,P d → 0<d ∧ 2*d<n) :
    Exact (ds.map (·%n) ++ ds.reverse.map (fun d=>(-d)%n)) (PairPred n P) := by
  induction ds generalizing P with
  | nil =>
    apply exact_congr exact_nil
    intro w; unfold PairPred
    have H₁ := hd.2 w; have H₂ := hd.2 (n-w)
    simp at H₁ H₂
    simp [H₁,H₂]
  | cons d ds ih =>
    have ⟨ha,ht⟩ := exact_drop hd
    have H := ih (fun x=>P x ∧ x≠absI d) ht (fun x hx=>hb x hx.1)
    have ba:=hb _ ha
    have e := signed_pair ba.1 ba.2
    have HH := pair_extend ha hb e H
    simpa only [List.map_cons,List.reverse_cons,List.map_append,List.map_cons,List.map_nil,
      List.cons_append,List.append_assoc] using HH


theorem exact_perm {xs ys : List Int} {P : Int→Prop} (h : Exact xs P) (p : ys.Perm xs) : Exact ys P :=
  ⟨p.nodup_iff.mpr h.1,fun x=>p.mem_iff.trans (h.2 x)⟩

def palWidths (n q s : Int) (xs : List Int) : List Int :=
  (signed s xs).map (·%n) ++ [2*q] ++ (signed s xs).reverse.map (fun d=>(-d)%n)

theorem pal_cons (n q s x : Int) (xs : List Int) :
    palWidths n q s (x::xs) = ((x-s)%n :: palWidths n q x xs) ++ [(s-x)%n] := by
  simp only [palWidths,signed,List.map_cons,List.reverse_cons,List.map_append,List.map_nil,
    List.cons_append,List.append_assoc,Int.neg_sub]

theorem advance_mod (n start s x : Int) (hstart : start%n=s%n) :
    (start+(x-s)%n)%n=x%n := by
  rw [Int.add_emod_emod, ←Int.emod_add_emod start n (x-s),hstart,Int.emod_add_emod]
  congr 1; omega

theorem pal_joints (n q s start : Int) (xs : List Int) (hstart : start%n=s%n) :
    modJoints n start (palWidths n q s xs) =
      ((s::xs) ++ (xs.reverse.map (·+2*q))).map (·%n) ∧
    (start+(palWidths n q s xs).sum)%n=(s+2*q)%n := by
  induction xs generalizing s start with
  | nil =>
    simp [palWidths,signed,modJoints,joints,hstart]
    rw [←Int.emod_add_emod start n (2*q),hstart,Int.emod_add_emod]
  | cons x xs ih =>
    have hx := advance_mod n start s x hstart
    have H := ih x (start+(x-s)%n) hx
    rw [pal_cons]
    constructor
    · simp only [List.cons_append,modJoints,joints,List.map_cons,joints_append,List.map_append,
        List.reverse_cons,List.map_nil,List.append_assoc]
      change start%n :: ((modJoints n (start+(x-s)%n) (palWidths n q x xs)) ++
        [(start+(x-s)%n+(palWidths n q x xs).sum)%n]) = _
      rw [H.1,H.2,hstart]
      simp [List.map_append,List.append_assoc]
    · simp only [List.sum_append,List.sum_cons,List.sum_nil,Int.add_zero]
      rw [show start+((x-s)%n+(palWidths n q x xs).sum+(s-x)%n) =
          (start+(x-s)%n+(palWidths n q x xs).sum)+(s-x)%n by omega]
      have H' := advance_mod n (start+(x-s)%n+(palWidths n q x xs).sum) (x+2*q) (s+2*q) H.2
      simpa only [show s+2*q-(x+2*q)=s-x by omega] using H'

/-- The actual palindrome tail uses precisely the missing widths. -/
theorem tail_width_exact (q B : Int) (xs : List Int) (hq : 1<q) (hB : 1<B) (hB' : B<q)
    (hd : Exact (differences (q+B) (B::(q+1)::xs)) (Icc 1 (2*q-1))) :
    Exact ((q+1-B)::palWidths (4*q+1) q (q+1) xs) (TailWidths q (q+1-B)) := by
  let p:=q+1-B
  have h₁ : ad (q+B) B=q := by unfold ad; split <;> omega
  have h₂ : ad B (q+1)=p := by unfold ad p; split <;> omega
  change Exact (ad (q+B) B::ad B (q+1)::differences (q+1) xs) _ at hd
  rw [h₁,h₂] at hd
  have hh := (exact_drop (exact_drop hd).2).2
  let P : Int→Prop := fun d=> (Icc 1 (2*q-1) d ∧ d≠q) ∧ d≠p
  have he : Exact ((signed (q+1) xs).map absI) P := by
    rw [signed_abs]; exact hh
  have hp := paired_exact (4*q+1) (signed (q+1) xs) P he (by intro d h; unfold P Icc at h; omega)
  have htwo : Exact (2*q::((signed (q+1) xs).map (·%(4*q+1)) ++
      (signed (q+1) xs).reverse.map (fun d=>(-d)%(4*q+1))))
      (fun w=>w=2*q ∨ PairPred (4*q+1) P w) :=
    exact_append (exact_single _) hp (by intro w h hh; unfold PairPred P Icc at hh; omega)
  have hpal : Exact (palWidths (4*q+1) q (q+1) xs)
      (fun w=>w=2*q ∨ PairPred (4*q+1) P w) := by
    apply exact_perm htwo
    unfold palWidths
    rw [List.append_assoc]
    exact List.perm_middle
  have hfull := exact_append (exact_single p) hpal (by
    intro w h hh; unfold PairPred P Icc p at *; omega)
  apply exact_congr hfull
  intro w
  unfold TailWidths PairPred P Icc p
  omega

theorem tail_vertices (q B : Int) (xs : List Int) (hq : 1<q) (hB : 1<B) (hB' : B<q)
    (hv : Exact ((q+B)::B::(q+1)::xs) (Icc 1 (2*q))) :
    Exact ((B::(q+1)::xs) ++ xs.reverse.map (·+2*q))
      (fun w => (Icc 1 (2*q) w ∧ w≠q+B) ∨
        (Icc (2*q+1) (4*q) w ∧ w≠3*q+B ∧ w≠2*q+B ∧ w≠3*q+1)) := by
  have hl := (exact_drop hv).2
  have hr := (exact_drop (exact_drop hl).2).2
  have hrev := exact_perm hr (List.reverse_perm xs)
  have hm := exact_map hrev (·+2*q) (by intro a b ha hb he; omega)
    (Q:=fun w=>Icc (2*q+1) (4*q) w ∧ w≠3*q+B ∧ w≠2*q+B ∧ w≠3*q+1)
    (by intro w; unfold Icc; constructor
        · rintro ⟨d,h,e⟩; omega
        · intro h; exact ⟨w-2*q,by omega,by omega⟩)
  exact exact_append hl hm (by intro w h h'; unfold Icc at *; omega)

theorem tail_joints_exact (q B : Int) (xs : List Int) (hq : 1<q) (hB : 1<B) (hB' : B<q)
    (hv : Exact ((q+B)::B::(q+1)::xs) (Icc 1 (2*q))) :
    Exact (modJoints (4*q+1) (tailStart q (q+1-B)) ((q+1-B)::palWidths (4*q+1) q (q+1) xs))
      (fun w => (Icc 1 (2*q) w ∧ w≠q+B) ∨
        (Icc (2*q+1) (4*q) w ∧ w≠3*q+B ∧ w≠2*q+B ∧ w≠3*q+1)) := by
  have ht := tail_vertices q B xs hq hB hB' hv
  have h₁ : tailStart q (q+1-B)=B+3*(4*q+1) := by unfold tailStart; omega
  have h₂ : tailStart q (q+1-B)+(q+1-B)=q+1+3*(4*q+1) := by omega
  have h₃ : (tailStart q (q+1-B)+(q+1-B))%(4*q+1)=(q+1)%(4*q+1) := by
    rw [h₂,Int.add_mul_emod_self_right]
  have H := (pal_joints (4*q+1) q (q+1) _ xs h₃).1
  have he : modJoints (4*q+1) (tailStart q (q+1-B)) ((q+1-B)::palWidths (4*q+1) q (q+1) xs) =
      (((B::(q+1)::xs) ++ xs.reverse.map (·+2*q)).map (·%(4*q+1))) := by
    simp only [modJoints,joints,List.map_cons,List.cons_append] at *
    rw [H,h₁,Int.add_mul_emod_self_right]
  rw [he]
  have he' : (((B::(q+1)::xs) ++ xs.reverse.map (·+2*q)).map (·%(4*q+1))) =
      (B::(q+1)::xs) ++ xs.reverse.map (·+2*q) := by
    calc
      _ = (((B::(q+1)::xs) ++ xs.reverse.map (·+2*q)).map id) := by
        apply List.map_congr_left
        intro w hw
        have hh := (ht.2 w).mp hw
        unfold Icc at hh
        exact Int.emod_eq_of_lt (by omega) (by omega)
      _ = _ := List.map_id _
  rw [he']; exact ht

/-- The literal corral theorem for every q admitting the exact graceful prefix. -/
theorem prefix_corral (q B : Int) (H : Prefix q B) : BreakfreeCorral (2*q+1) (4*q+1) := by
  obtain ⟨hB,hB',xs,hv,hd⟩ := H
  have hq : 1<q := by omega
  have htw := tail_width_exact q B xs hq hB hB' hd
  have htj := tail_joints_exact q B xs hq hB hB' hv
  have hcor := patch_corral q (q+1-B) hq (by omega) (by omega) _ htw htj.1 (by
    intro a ha t ht ht' he
    have H := (htj.2 a).mp ha
    unfold Icc at H
    unfold codeResidue at he
    split at he <;> (try split at he) <;> (try split at he) <;> (try split at he) <;> omega)
  unfold BreakfreeCorral
  rw [show 4*q+1+1=2*(2*q+1) by omega,
    show (4*q+1)*(2*(2*q+1))=((2*q+1)*(4*q+1))*2 by
      rw [Int.mul_comm 2 (2*q+1),←Int.mul_assoc,Int.mul_comm (4*q+1) (2*q+1)],Int.mul_ediv_cancel _ (by decide : (2:Int)≠0)]
  exact hcor

theorem odd_optimal_q (q : Int) (hq : q=9 ∨ q=10 ∨ 12≤q) : BreakfreeCorral (2*q+1) (4*q+1) := by
  obtain ⟨B,h⟩ := prefix_all q hq
  exact prefix_corral q B h

#print axioms odd_optimal_q
#print axioms prefix_corral
#print axioms patch_corral
end Corral104
