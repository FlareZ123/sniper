import R32Agent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- The four projective directions of the affine plane over F3.
def lin3 (d x y : Nat) : Nat :=
  if d=0 then x%3 else if d=1 then y%3 else if d=2 then (x+y)%3 else (x+2*y)%3

def sameLine (d x y u v : Nat) : Int := if lin3 d x y=lin3 d u v then 1 else 0

def lineSum (c : Nat → Nat → Nat → Int) (d t z : Nat) : Int :=
  sumN 3 (fun x => sumN 3 (fun y => if lin3 d x y=t then c x y z else 0))

def colSum (c : Nat → Nat → Nat → Int) (z : Nat) : Int := sumN 3 (fun x => sumN 3 (fun y => c x y z))

theorem lin3_lt (d x y : Nat) : lin3 d x y<3 := by
  unfold lin3
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem fourLines_coeff : ∀ x y u v : Fin 3,
    sumN 4 (fun d => sameLine d x.val y.val u.val v.val)=1+3*(if x=u ∧ y=v then 1 else 0) := by decide +kernel

theorem lineSum_coeff (d x y u v : Nat) (a : Int) :
    (if lin3 d u v=lin3 d x y then a else 0) = sameLine d x y u v*a := by
  unfold sameLine
  by_cases h : lin3 d x y=lin3 d u v
  · simp [h]
  · simp [h, Ne.symm h]

theorem sumN_point (n i : Nat) (hi : i<n) (a : Int) :
    sumN n (fun j => if j=i then a else 0)=a := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=i
    · subst n
      simp only [sumN]
      have hz : sumN i (fun j => if j=i then a else 0)=0 := by
        rw [sumN_congr _ _ (fun _=>0) (fun j hj => by simp [show j≠i by omega]),sumN_zero]
      rw [hz]; simp
    · simp [sumN,h,ih (by omega)]

theorem sumN_point2 (x y : Nat) (hx : x<3) (hy : y<3) (a : Int) :
    sumN 3 (fun u => sumN 3 (fun v => if u=x ∧ v=y then a else 0))=a := by
  have he : ∀ u<3, sumN 3 (fun v => if u=x ∧ v=y then a else 0) = if u=x then a else 0 := by
    intro u _
    by_cases h : u=x
    · simpa [h] using sumN_point 3 y hy a
    · simp [h,sumN_zero]
  rw [sumN_congr _ _ _ he,sumN_point _ _ hx]

theorem fourLines_identity (c : Nat → Nat → Nat → Int) (x y z : Nat) (hx:x<3) (hy:y<3) :
    sumN 4 (fun d => lineSum c d (lin3 d x y) z) = colSum c z+3*c x y z := by
  calc
    _ = sumN 4 (fun d => sumN 3 (fun u => sumN 3 (fun v => sameLine d x y u v*c u v z))) := by
      apply sumN_congr; intro d _; unfold lineSum
      apply sumN_congr; intro u _; apply sumN_congr; intro v _
      exact lineSum_coeff d x y u v (c u v z)
    _ = sumN 3 (fun u => sumN 3 (fun v => sumN 4 (fun d => sameLine d x y u v*c u v z))) := by
      rw [sumN_swap]; apply sumN_congr; intro u _; rw [sumN_swap]
    _ = sumN 3 (fun u => sumN 3 (fun v => (1+3*(if x=u ∧ y=v then 1 else 0))*c u v z)) := by
      apply sumN_congr; intro u hu; apply sumN_congr; intro v hv
      have h := fourLines_coeff ⟨x,hx⟩ ⟨y,hy⟩ ⟨u,hu⟩ ⟨v,hv⟩
      have h' : sumN 4 (fun d => sameLine d x y u v)=1+3*(if x=u ∧ y=v then 1 else 0) := by simpa [Fin.ext_iff] using h
      calc
        _ = sumN 4 (fun d => c u v z*sameLine d x y u v) := by
          apply sumN_congr; intro d _; ac_rfl
        _ = _ := by rw [sumN_mul,h']; ac_rfl
    _ = _ := by
      have he : ∀ u v, (1+3*(if x=u ∧ y=v then 1 else 0))*c u v z = c u v z+3*(if u=x ∧ v=y then c x y z else 0) := by
        intro u v
        by_cases h : x=u ∧ y=v
        · obtain ⟨rfl,rfl⟩ := h; simp; omega
        · have hn : ¬ (u=x ∧ v=y) := by intro h'; exact h ⟨h'.1.symm,h'.2.symm⟩
          simp [h,hn]
      calc
        _ = sumN 3 (fun u => sumN 3 (fun v => c u v z+3*(if u=x ∧ v=y then c x y z else 0))) := by
          apply sumN_congr; intro u _; apply sumN_congr; intro v _; exact he u v
        _ = _ := by
          simp only [sumN_add,sumN_mul,colSum]
          rw [sumN_point2 _ _ hx hy]

theorem line_partition (c : Nat → Nat → Nat → Int) (d z : Nat) :
    sumN 3 (fun t => lineSum c d t z)=colSum c z := by
  unfold lineSum colSum
  rw [sumN_swap]; apply sumN_congr; intro u _
  rw [sumN_swap]; apply sumN_congr; intro v _
  have he : ∀ t<3,(if lin3 d u v=t then c u v z else 0)=(if t=lin3 d u v then c u v z else 0) := by intro t _; simp [eq_comm]
  rw [sumN_congr _ _ _ he,sumN_point _ _ (lin3_lt d u v)]

-- CRT-labelled unsigned exceptional profile, and induced point capacities.
def crt21 (u z : Nat) : Nat := (7*u+3*z)%21

def unsignedEx : List Int := [7,3,3,2,3,3,2,3,3,3,3,3,2,3,3,3,3,3,3,3,3]

def unsignedCol (z : Nat) : Int := sumN 3 (fun u => unsignedEx.getD (crt21 u z) 0)

def exCap (x y z : Nat) : Int := if x=0 ∧ y=0 then ([5,0,0,1,0,1,1]:List Int).getD z 0 else 1

theorem exCap_check : ∀ x y : Fin 3, ∀ z : Fin 7,
    sumN 4 (fun d => unsignedEx.getD (crt21 (lin3 d x.val y.val) z.val) 0)-unsignedCol z.val=3*exCap x.val y.val z.val := by decide +kernel

theorem exceptional_capacity (c : Nat → Nat → Nat → Int)
    (hc : ∀ d<4,∀ t<3,∀ z<7,lineSum c d t z=unsignedEx.getD (crt21 t z) 0) :
    ∀ x<3,∀ y<3,∀ z<7,c x y z=exCap x y z := by
  intro x hx y hy z hz
  have hcol : colSum c z=unsignedCol z := by
    rw [← line_partition c 0 z]; exact sumN_congr _ _ _ (fun t ht => hc 0 (by decide) t ht z hz)
  have he := fourLines_identity c x y z hx hy
  rw [sumN_congr _ _ _ (fun d hd => hc d hd _ (lin3_lt _ _ _) z hz),hcol] at he
  have h := exCap_check ⟨x,hx⟩ ⟨y,hy⟩ ⟨z,hz⟩
  change sumN 4 (fun d => unsignedEx.getD (crt21 (lin3 d x y) z) 0)-unsignedCol z=3*exCap x y z at h
  omega

def liftedProfiles : List (List Int) := [[0,0,0,1,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[2,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[0,1,1,1,1,1,1,1,1,0,1,1,1,1,1,0,1,1,0,1,1],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[4,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[4,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[0,2,2,1,2,2,1,2,2,0,2,2,1,2,2,0,2,2,0,2,2],
[5,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[1,1,1,1,1,1,1,2,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,1,1,1,1,1,1,1,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,1,1,1,1,1,1,2,1,1,1,1,1,1,1,1,1,1,1,1,1],
[3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[6,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[6,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[2,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[4,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1],
[7,0,0,1,0,0,1,0,0,3,0,0,1,0,0,3,0,0,3,0,0],
[4,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[6,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1]]

def expandedProfiles : List (List Int) := [[0,0,0,1,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0],
[0,1,1,1,1,1,1,1,1,0,1,1,1,1,1,0,1,1,0,1,1],
[0,2,2,1,2,2,1,2,2,0,2,2,1,2,2,0,2,2,0,2,2],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[1,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,2,0,0],
[1,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,1,0,0],
[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[1,1,1,1,1,1,1,2,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[2,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,1,0,0],
[2,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,1,0,0],
[2,1,1,1,1,1,1,1,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,1,1,1,1,1,1,2,1,1,1,1,1,1,1,1,1,1,1,1,1],
[2,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[3,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,2,0,0],
[3,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,1,0,0],
[3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[4,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[4,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,1,0,0],
[4,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,1,0,0],
[4,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[4,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1],
[4,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[5,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[5,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,2,0,0],
[5,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,1,0,0],
[6,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[6,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,1,0,0],
[6,0,0,1,0,0,1,0,0,2,0,0,1,0,0,1,0,0,1,0,0],
[6,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[6,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1],
[7,0,0,1,0,0,1,0,0,3,0,0,1,0,0,3,0,0,3,0,0]]

-- Checking every compatible ordered quadruple, not merely distinct directions
-- or unordered choices.  For each first profile, take its full column bucket.
def profileCol (p : List Int) : List Int := (List.range 7).map (fun z => sumN 3 (fun u => p.getD (crt21 u z) 0))
def bucket3 (p : List Int) : List (List Int) := expandedProfiles.filter (fun q => profileCol q==profileCol p)

def tomoValue (p0 p1 p2 p3 : List Int) (x y z : Nat) : Int :=
    p0.getD (crt21 (lin3 0 x y) z) 0+p1.getD (crt21 (lin3 1 x y) z) 0+
    p2.getD (crt21 (lin3 2 x y) z) 0+p3.getD (crt21 (lin3 3 x y) z) 0-(profileCol p0).getD z 0

def tomoGood (p0 p1 p2 p3 : List Int) : Bool :=
  (List.range 3).all (fun x => (List.range 3).all (fun y => (List.range 7).all (fun z =>
    let v := tomoValue p0 p1 p2 p3 x y z
    decide (0≤v ∧ v≤3*exCap x y z ∧ v%3=0))))

def tomoTest : Bool := expandedProfiles.all (fun p0 =>
  let bs := bucket3 p0
  bs.all (fun p1 => bs.all (fun p2 => bs.all (fun p3 => !tomoGood p0 p1 p2 p3))))

def tomoCount : Nat := (expandedProfiles.map (fun p => (bucket3 p).length^3)).sum

theorem profileCol_get (p : List Int) (z : Nat) (hz : z<7) :
    (profileCol p).getD z 0 = sumN 3 (fun u => p.getD (crt21 u z) 0) := by
  unfold profileCol; rw [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_range hz]; rfl

theorem line_profile_col (c : Nat → Nat → Nat → Int) (d : Nat) (p : List Int)
    (hp : ∀ t<3,∀ z<7,lineSum c d t z=p.getD (crt21 t z) 0) (z : Nat) (hz : z<7) :
    (profileCol p).getD z 0=colSum c z := by
  rw [profileCol_get p z hz, ← line_partition c d z]
  exact sumN_congr _ _ _ (fun t ht => (hp t ht z hz).symm)

theorem profileCols_equal (c : Nat → Nat → Nat → Int) (d e : Nat) (p q : List Int)
    (hp : ∀ t<3,∀ z<7,lineSum c d t z=p.getD (crt21 t z) 0)
    (hq : ∀ t<3,∀ z<7,lineSum c e t z=q.getD (crt21 t z) 0) : profileCol p=profileCol q := by
  unfold profileCol
  apply List.map_congr_left
  intro z hz
  have hz' := List.mem_range.mp hz
  exact ((profileCol_get p z hz').symm.trans (line_profile_col c d p hp z hz')).trans ((line_profile_col c e q hq z hz').symm.trans (profileCol_get q z hz'))

theorem tomo_hypothesis_good (neg : Nat → Nat → Nat → Int) (p0 p1 p2 p3 : List Int)
    (h0 : ∀ t<3,∀ z<7,lineSum neg 0 t z=p0.getD (crt21 t z) 0)
    (h1 : ∀ t<3,∀ z<7,lineSum neg 1 t z=p1.getD (crt21 t z) 0)
    (h2 : ∀ t<3,∀ z<7,lineSum neg 2 t z=p2.getD (crt21 t z) 0)
    (h3 : ∀ t<3,∀ z<7,lineSum neg 3 t z=p3.getD (crt21 t z) 0)
    (hcap : ∀ x<3,∀ y<3,∀ z<7,0≤neg x y z ∧ neg x y z≤exCap x y z) :
    tomoGood p0 p1 p2 p3=true := by
  unfold tomoGood
  apply List.all_eq_true.mpr; intro x hx
  apply List.all_eq_true.mpr; intro y hy
  apply List.all_eq_true.mpr; intro z hz
  have hx' := List.mem_range.mp hx; have hy' := List.mem_range.mp hy; have hz' := List.mem_range.mp hz
  have he := fourLines_identity neg x y z hx' hy'
  simp only [sumN] at he
  rw [h0 _ (lin3_lt _ _ _) z hz',h1 _ (lin3_lt _ _ _) z hz',h2 _ (lin3_lt _ _ _) z hz',h3 _ (lin3_lt _ _ _) z hz',← line_profile_col neg 0 p0 h0 z hz'] at he
  have hv : tomoValue p0 p1 p2 p3 x y z=3*neg x y z := by unfold tomoValue; omega
  rw [hv]
  have hh := hcap x hx' y hy' z hz'
  simp only [decide_eq_true_eq]
  omega

-- The hypotheses describe exactly the projected count information after
-- the finite signed C42 / C49 lift classification and common normalization.
theorem elementary_exceptional_impossible (total neg : Nat → Nat → Nat → Int)
    (hc : tomoTest=true)
    (htotal : ∀ d<4,∀ t<3,∀ z<7,lineSum total d t z=unsignedEx.getD (crt21 t z) 0)
    (hneg : ∀ x<3,∀ y<3,∀ z<7,0≤neg x y z ∧ neg x y z≤total x y z)
    (hprofiles : ∀ d<4, ∃ p ∈ expandedProfiles, ∀ t<3,∀ z<7,lineSum neg d t z=p.getD (crt21 t z) 0) : False := by
  obtain ⟨p0,hm0,h0⟩ := hprofiles 0 (by decide)
  obtain ⟨p1,hm1,h1⟩ := hprofiles 1 (by decide)
  obtain ⟨p2,hm2,h2⟩ := hprofiles 2 (by decide)
  obtain ⟨p3,hm3,h3⟩ := hprofiles 3 (by decide)
  have hb : ∀ p∈expandedProfiles, profileCol p=profileCol p0 → p∈bucket3 p0 := by
    intro p hm he; simp [bucket3,hm,he]
  have hb1 := hb p1 hm1 (profileCols_equal neg 1 0 p1 p0 h1 h0)
  have hb2 := hb p2 hm2 (profileCols_equal neg 2 0 p2 p0 h2 h0)
  have hb3 := hb p3 hm3 (profileCols_equal neg 3 0 p3 p0 h3 h0)
  have hgood := tomo_hypothesis_good neg p0 p1 p2 p3 h0 h1 h2 h3 (fun x hx y hy z hz => by
    have h := hneg x hx y hy z hz; rwa [exceptional_capacity total htotal x hx y hy z hz] at h)
  unfold tomoTest at hc
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp hc p0 hm0) p1 hb1) p2 hb2) p3 hb3
  simp [hgood] at h

#print axioms elementary_exceptional_impossible
end R32Agent49
