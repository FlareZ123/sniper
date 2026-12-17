import PunctureLinear132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! A proof-carrying affine description of the base interpolation system.
Only the stated row identities are trusted after checking; no assertion of
rank, echelon form, nullity, or Gaussian-elimination completeness is used. -/
namespace DavenportPunctureAffine132
open DavenportPunctureDual132 DavenportPunctureLinear132

def sumVecOn {α : Type} {n : Nat} (xs : List α) (f : α→Vec n) : Vec n :=
  fun i=>sumOn xs (fun x=>f x i)
def sumVecFin {n k : Nat} (f : Fin k→Vec n) : Vec n := sumVecOn (List.finRange k) f

theorem dot_sumVecOn {α : Type} {n : Nat} (xs : List α) (f : α→Vec n) (b : Vec n) :
    dot (sumVecOn xs f) b=sumOn xs (fun x=>dot (f x) b) := by
  induction xs with
  | nil => exact dot_zero _
  | cons a xs ih =>
    change dot (add (f a) (sumVecOn xs f)) b=dot (f a) b+sumOn xs (fun x=>dot (f x) b)
    rw [dot_add,ih]

theorem dot_sumVecFin {n k : Nat} (f : Fin k→Vec n) (b : Vec n) :
    dot (sumVecFin f) b=sumFin (fun x=>dot (f x) b) := dot_sumVecOn _ _ _

theorem dot_sumVecFin_right {n k : Nat} (b : Vec n) (f : Fin k→Vec n) :
    dot b (sumVecFin f)=sumFin (fun x=>dot b (f x)) := by
  rw [dot_comm b (sumVecFin f),dot_sumVecFin]
  congr 1; funext i; exact dot_comm _ _

def zeroLin (n : Nat) : LinRow n := ⟨zero n,0⟩
def addLin {n : Nat} (r s : LinRow n) : LinRow n := ⟨add r.coeff s.coeff,r.rhs+s.rhs⟩
def scaleLin {n : Nat} (a : F) (r : LinRow n) : LinRow n := ⟨scale a r.coeff,a*r.rhs⟩

theorem zeroLin_holds {n : Nat} (c : Vec n) : Satisfies (zeroLin n) c := dot_zero _
theorem addLin_holds {n : Nat} (r s : LinRow n) (c : Vec n)
    (hr : Satisfies r c) (hs : Satisfies s c) : Satisfies (addLin r s) c := by
  unfold Satisfies at *; change dot (add r.coeff s.coeff) c=r.rhs+s.rhs
  rw [dot_add,hr,hs]
theorem scaleLin_holds {n : Nat} (a : F) (r : LinRow n) (c : Vec n)
    (hr : Satisfies r c) : Satisfies (scaleLin a r) c := by
  unfold Satisfies at *; change dot (scale a r.coeff) c=a*r.rhs
  rw [dot_scale,hr]

def linAt {n : Nat} (rs : List (LinRow n)) (i : Nat) : LinRow n := rs[i]?.getD (zeroLin n)

theorem linAt_holds {n : Nat} (rs : List (LinRow n)) (c : Vec n)
    (h : ∀ r∈rs,Satisfies r c) (i : Nat) : Satisfies (linAt rs i) c := by
  unfold linAt
  cases he : rs[i]? with
  | none => exact zeroLin_holds _
  | some r => exact h r (List.mem_of_getElem? he)

def combineLin {n : Nat} (rs : List (LinRow n)) (es : List Entry) : LinRow n :=
  match es with
  | [] => zeroLin n
  | (i,a)::es => addLin (scaleLin a (linAt rs i)) (combineLin rs es)

theorem combineLin_holds {n : Nat} (rs : List (LinRow n)) (es : List Entry) (c : Vec n)
    (h : ∀ r∈rs,Satisfies r c) : Satisfies (combineLin rs es) c := by
  induction es with
  | nil => exact zeroLin_holds _
  | cons e es ih =>
    rcases e with ⟨i,a⟩
    exact addLin_holds _ _ _ (scaleLin_holds _ _ _ (linAt_holds rs c h i)) ih

def eqCheck {n : Nat} (r s : LinRow n) : Bool :=
  ((List.finRange n).all (fun i=>r.coeff i==s.coeff i)) && (r.rhs==s.rhs)

theorem eqCheck_eq {n : Nat} (r s : LinRow n) (h : eqCheck r s=true) : r=s := by
  simp only [eqCheck,Bool.and_eq_true,List.all_eq_true,beq_iff_eq] at h
  have hc : r.coeff=s.coeff := funext (fun i=>h.1 i (List.mem_finRange i))
  cases r; cases s; simp_all

structure AffineCert (n k : Nat) where
  free : Fin k→Fin n
  offset : Vec n
  dirs : Fin k→Vec n
  weights : Fin n→List Entry

-- The certified row is c_i - sum_j dirs[j][i] * c[free[j]] = offset_i.
def target {n k : Nat} (a : AffineCert n k) (i : Fin n) : LinRow n :=
  ⟨add (delta i 1) (scale (-1) (sumVecFin (fun j=>delta (a.free j) (a.dirs j i)))),a.offset i⟩

def checkAffine {n k : Nat} (rs : List (LinRow n)) (a : AffineCert n k) : Bool :=
  (List.finRange n).all (fun i=>eqCheck (combineLin rs (a.weights i)) (target a i))

def affine {n k : Nat} (a : AffineCert n k) (v : Vec k) : Vec n :=
  add a.offset (sumVecFin (fun j=>scale (v j) (a.dirs j)))

theorem target_holds_eq {n k : Nat} (a : AffineCert n k) (i : Fin n) (c : Vec n)
    (h : Satisfies (target a i) c) : c i=affine a (fun j=>c (a.free j)) i := by
  unfold Satisfies at h
  change dot (add (delta i 1) (scale (-1) (sumVecFin (fun j=>delta (a.free j) (a.dirs j i))))) c=a.offset i at h
  rw [dot_add,dot_delta,dot_scale,dot_sumVecFin] at h
  have he : (fun j=>dot (delta (a.free j) (a.dirs j i)) c) =
      (fun j=>c (a.free j)*a.dirs j i) := by
    funext j; rw [dot_delta,Fin.mul_comm]
  rw [he] at h
  change c i=a.offset i+sumFin (fun j=>c (a.free j)*a.dirs j i)
  grind

theorem affine_sound {n k : Nat} (rs : List (LinRow n)) (a : AffineCert n k) (c : Vec n)
    (h : checkAffine rs a=true) (hp : ∀ r∈rs,Satisfies r c) :
    c=affine a (fun j=>c (a.free j)) := by
  funext i
  have hcheck := List.all_eq_true.mp h i (List.mem_finRange i)
  have he := eqCheck_eq _ _ hcheck
  have hh := combineLin_holds rs (a.weights i) c hp
  rw [he] at hh
  exact target_holds_eq _ _ _ hh

def project {n k : Nat} (a : AffineCert n k) (r : LinRow n) : LinRow k :=
  ⟨fun j=>dot r.coeff (a.dirs j),r.rhs-dot r.coeff a.offset⟩

theorem project_holds {n k : Nat} (a : AffineCert n k) (r : LinRow n) (v : Vec k)
    (h : Satisfies r (affine a v)) : Satisfies (project a r) v := by
  unfold Satisfies at *
  change dot r.coeff (add a.offset (sumVecFin (fun j=>scale (v j) (a.dirs j))))=r.rhs at h
  rw [dot_add_right,dot_sumVecFin_right] at h
  have he : (fun j=>dot r.coeff (scale (v j) (a.dirs j))) = (fun j=>dot r.coeff (a.dirs j)*v j) := by
    funext j; rw [dot_scale_right,Fin.mul_comm]
  rw [he] at h
  change sumFin (fun j=>dot r.coeff (a.dirs j)*v j)=r.rhs-dot r.coeff a.offset
  grind

def residualCheck {k : Nat} (rs : List (LinRow k)) (es : List Entry) : Bool :=
  let r := combineLin rs es
  ((List.finRange k).all (fun i=>r.coeff i==0)) && (r.rhs != 0)

theorem residualCheck_sound {k : Nat} (rs : List (LinRow k)) (es : List Entry) (v : Vec k)
    (h : residualCheck rs es=true) (hp : ∀ r∈rs,Satisfies r v) : False := by
  simp only [residualCheck,Bool.and_eq_true,List.all_eq_true,beq_iff_eq,bne_iff_ne] at h
  have hc : (combineLin rs es).coeff=zero k := funext (fun i=>h.1 i (List.mem_finRange i))
  have hh := combineLin_holds rs es v hp
  unfold Satisfies at hh
  rw [hc,dot_zero] at hh
  exact h.2 hh.symm

/-- The two-stage certificate reuses the expensive base elimination across
all tested centers. The residual dual is checked in k variables only. -/
theorem affine_residual_sound {n k : Nat} (base more : List (LinRow n))
    (a : AffineCert n k) (es : List Entry) (c : Vec n)
    (ha : checkAffine base a=true) (he : residualCheck (more.map (project a)) es=true)
    (hp : ∀ r∈base,Satisfies r c) (hm : ∀ r∈more,Satisfies r c) : False := by
  have hc := affine_sound base a c ha hp
  apply residualCheck_sound _ es (fun j=>c (a.free j)) he
  intro r hr
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
  apply project_holds
  have h := hm s hs
  rw [hc] at h
  exact h

#print axioms affine_sound
#print axioms project_holds
#print axioms residualCheck_sound
#print axioms affine_residual_sound
end DavenportPunctureAffine132
