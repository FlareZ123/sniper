import Std
open Lean.Grind

namespace ElsholtzReview12

abbrev Lin := Int × Int
abbrev Vec (F : Type) := F × F × F × F
abbrev Coeff := Vec Lin

def lneg (a : Lin) : Lin := (-a.1, -a.2)
def lsub (a b : Lin) : Lin := (a.1-b.1,a.2-b.2)

def rep (i : Fin 5) : Coeff :=
  match i.val with
  | 0 => ((1,0),(0,0),(0,0),(0,0))
  | 1 => ((-1,1),(-1,0),(-1,0),(-1,0))
  | 2 => ((1,-1),(1,0),(0,0),(1,0))
  | 3 => ((1,-1),(0,0),(1,0),(1,0))
  | _ => ((0,1),(0,0),(0,0),(-1,0))

def leftA (v : Coeff) : Coeff :=
  let (c,d,e,f) := v
  (lneg d,lsub c d,lneg f,lsub e f)
def rightB (v : Coeff) : Coeff :=
  let (c,d,e,f) := v
  (lneg e,lneg f,lsub c e,lsub d f)
def applyPow (op : Coeff → Coeff) (r : Fin 3) (v : Coeff) : Coeff :=
  match r.val with
  | 0 => v
  | 1 => op v
  | _ => op (op v)
def shifted (j : Fin 5) (r s : Fin 3) : Coeff :=
  applyPow rightB s (applyPow leftA r (rep j))
def parts (v : Coeff) : List Lin := [v.1,v.2.1,v.2.2.1,v.2.2.2]
def diff (i j : Fin 5) (r s : Fin 3) (negate : Bool) : List Lin :=
  List.zipWith (fun a b => lsub a (if negate then lneg b else b))
    (parts (rep i)) (parts (shifted j r s))
-- All unit slopes/constants: a single witness works in every field.
def good (l : Lin) : Bool :=
  [(1,0),(-1,0),(1,1),(-1,-1),(0,1),(0,-1),(-1,1),(1,-1),(-2,1),(2,-1)].contains l

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem reduced_certificate : ∀ i j : Fin 5, ∀ r s : Fin 3, ∀ n : Bool,
    i ≠ j ∨ r ≠ 0 ∨ s ≠ 0 → (diff i j r s n).any good = true := by decide

-- Explicit collision words when t is forbidden. We record full coefficient rows.
theorem bad_minus_one : diff 1 4 2 2 false = [(0,0),(-1,-1),(-1,-1),(-1,-1)] := by decide
theorem bad_zero : diff 0 1 1 1 true = [(0,0),(0,0),(0,0),(0,1)] := by decide
theorem bad_one : diff 0 2 2 1 true = [(0,0),(0,0),(-1,1),(-1,1)] := by decide
theorem bad_two : diff 2 3 1 2 false = [(2,-1),(2,-1),(0,0),(2,-1)] := by decide

section Field
variable {F : Type} [Field F]
attribute [local instance] Ring.intCast

def ev (t : F) (l : Lin) : F := (l.1 : F) + (l.2 : F)*t

def evVec (t : F) (v : Coeff) : Vec F :=
  (ev t v.1,ev t v.2.1,ev t v.2.2.1,ev t v.2.2.2)

theorem ev_neg (t : F) (l : Lin) : ev t (lneg l) = -ev t l := by
  rcases l with ⟨a,b⟩
  simp [ev,lneg,Ring.intCast_neg]
  grind

theorem ev_sub (t : F) (a b : Lin) : ev t (lsub a b) = ev t a - ev t b := by
  rcases a with ⟨a0,a1⟩
  rcases b with ⟨b0,b1⟩
  simp [ev,lsub]
  grind

-- `good` evaluates nonzero in every field, including characteristics 2 and 3.
theorem good_nonzero (t : F) (h1 : t ≠ -1) (h0 : t ≠ 0) (hP : t ≠ 1) (h2 : t ≠ 2)
    (l : Lin) (h : good l = true) : ev t l ≠ 0 := by
  simp [good] at h
  rcases h with h|h|h|h|h|h|h|h|h|h <;> subst l <;>
    simp [ev,Ring.intCast_neg] <;> grind [Field.zero_ne_one]


def negV (v : Vec F) : Vec F := (-v.1,-v.2.1,-v.2.2.1,-v.2.2.2)

theorem diff_zero (t : F) (i j : Fin 5) (r s : Fin 3) (n : Bool)
    (h : evVec t (rep i) = if n then negV (evVec t (shifted j r s)) else evVec t (shifted j r s))
    (l : Lin) (hm : l ∈ diff i j r s n) : ev t l = 0 := by
  cases n <;>
    simp [evVec,negV,Prod.mk.injEq,diff,parts] at h hm <;>
    rcases hm with hm|hm|hm|hm <;> subst l <;>
    simp [ev_sub,ev_neg] <;> grind

theorem coeff_separation (t : F) (h1 : t ≠ -1) (h0 : t ≠ 0) (hP : t ≠ 1) (h2 : t ≠ 2)
    (i j : Fin 5) (r s : Fin 3) (n : Bool) (hn : i ≠ j ∨ r ≠ 0 ∨ s ≠ 0) :
    evVec t (rep i) ≠ if n then negV (evVec t (shifted j r s)) else evVec t (shifted j r s) := by
  intro h
  obtain ⟨l,hl,hg⟩ := List.any_eq_true.mp (reduced_certificate i j r s n hn)
  exact good_nonzero t h1 h0 hP h2 l hg (diff_zero t i j r s n h l hl)

-- Four-coordinate matrices over an arbitrary field, row-major.
abbrev Mat := Vec

def mid : Mat F := (1,0,0,1)
def mz : Mat F := (0,0,0,0)
def madd (A B : Mat F) : Mat F := (A.1+B.1,A.2.1+B.2.1,A.2.2.1+B.2.2.1,A.2.2.2+B.2.2.2)
def sm (a : F) (A : Mat F) : Mat F := (a*A.1,a*A.2.1,a*A.2.2.1,a*A.2.2.2)
def mm (A B : Mat F) : Mat F :=
  let (a,b,c,d) := A
  let (e,f,g,h) := B
  (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def tr (A : Mat F) : F := A.1 + A.2.2.2
def det (A : Mat F) : F := A.1*A.2.2.2 - A.2.1*A.2.2.1

def comb (A B : Mat F) (v : Vec F) : Mat F :=
  madd (madd (sm v.1 mid) (sm v.2.1 A)) (madd (sm v.2.2.1 B) (sm v.2.2.2 (mm A B)))

theorem mat_assoc (A B C : Mat F) : mm (mm A B) C = mm A (mm B C) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases C with ⟨i,j,k,l⟩
  simp [mm,Prod.mk.injEq]
  grind

theorem mat_id (A : Mat F) : mm A mid = A ∧ mm mid A = A := by
  rcases A with ⟨a,b,c,d⟩
  simp [mm,mid,Prod.mk.injEq]
  grind

theorem cayley (A : Mat F) (htr : tr A = -1) (hdet : det A = 1) :
    mm A A = negV (madd A mid) := by
  rcases A with ⟨a,b,c,d⟩
  simp [tr,det] at htr hdet
  simp [mm,negV,madd,mid,Prod.mk.injEq]
  grind

theorem polar (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) :
    mm B A = comb A B (tr (mm A B)-1,-1,-1,-1) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr] at ha hb
  simp [comb,mm,madd,sm,tr,mid,Prod.mk.injEq]
  grind

theorem comb_add (A B : Mat F) (u v : Vec F) :
    comb A B (u.1+v.1,u.2.1+v.2.1,u.2.2.1+v.2.2.1,u.2.2.2+v.2.2.2) = madd (comb A B u) (comb A B v) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases u with ⟨i,j,k,l⟩; rcases v with ⟨m,n,o,p⟩
  simp [comb,madd,sm,mm,mid,Prod.mk.injEq]
  grind

theorem comb_neg (A B : Mat F) (v : Vec F) : comb A B (negV v) = negV (comb A B v) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases v with ⟨i,j,k,l⟩
  simp [comb,madd,sm,mm,mid,negV,Prod.mk.injEq]
  grind

theorem coeff_zero_from_gram (t c d e f : F)
    (h1 : t ≠ -1) (h2 : t ≠ 2)
    (h0 : 2*c-d-e+t*f=0)
    (hA : -c-d+t*e+(1-t)*f=0)
    (hB : -c+t*d-e+(1-t)*f=0)
    (hAB : t*c+(1-t)*(d+e)+(t*t-2)*f=0) : c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  have hde : (t+1)*(e-d)=0 := by grind
  have hplus : t+1 ≠ 0 := by grind
  have heq : e=d := by
    rcases Field.of_mul_eq_zero hde with h|h <;> grind
  subst e
  have hc : c=(t-1)*(d-f) := by grind
  have hf : (t-2)*(2*d-f)=0 := by grind
  have hminus : t-2 ≠ 0 := by grind
  have hf' : f=2*d := by rcases Field.of_mul_eq_zero hf with h|h <;> grind
  subst f
  have hd : (t-2)*(t+1)*d=0 := by grind
  have hd' : d=0 := by
    rcases Field.of_mul_eq_zero hd with h|h
    · rcases Field.of_mul_eq_zero h with h|h <;> contradiction
    · exact h
  grind


theorem tr_madd (A B : Mat F) : tr (madd A B) = tr A + tr B := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr,madd]
  grind

theorem tr_sm (k : F) (A : Mat F) : tr (sm k A) = k * tr A := by
  rcases A with ⟨a,b,c,d⟩
  simp [tr,sm]
  grind

theorem tr_neg (A : Mat F) : tr (negV A) = -tr A := by
  rcases A with ⟨a,b,c,d⟩
  simp [tr,negV]
  grind

theorem tr_rotate (A B : Mat F) : tr (mm A B) = tr (mm B A) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr,mm]
  grind

theorem det_mul (A B : Mat F) : det (mm A B) = det A * det B := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [det,mm]
  grind

theorem tr_sq (A : Mat F) : tr (mm A A) = tr A * tr A - 2*det A := by
  rcases A with ⟨a,b,c,d⟩
  simp [tr,mm,det]
  grind

theorem tr_mul_add (A B C : Mat F) : tr (mm (madd A B) C) = tr (mm A C) + tr (mm B C) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases C with ⟨i,j,k,l⟩
  simp [tr,mm,madd]
  grind

theorem tr_mul_sm (k : F) (A B : Mat F) : tr (mm (sm k A) B) = k*tr (mm A B) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr,mm,sm]
  grind

theorem tr_mul_neg (A B : Mat F) : tr (mm (negV A) B) = -tr (mm A B) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr,mm,negV]
  grind

theorem tr_comb (A B : Mat F) (c d e f : F) :
  tr (comb A B (c,d,e,f)) = 2*c+d*tr A+e*tr B+f*tr (mm A B) := by
  simp only [comb,tr_madd,tr_sm]
  have hmid : tr (mid : Mat F) = 2 := by simp [tr,mid]; grind
  rw [hmid]
  grind

theorem tr_comb_mul (A B M : Mat F) (c d e f : F) :
  tr (mm (comb A B (c,d,e,f)) M) = c*tr M + d*tr (mm A M) + e*tr (mm B M) + f*tr (mm (mm A B) M) := by
  simp [comb,tr_mul_add,tr_mul_sm,(mat_id M).2]
  grind

theorem tr_AAB (A B : Mat F) (ha : tr A = -1) (da : det A = 1) (hb : tr B = -1) :
    tr (mm (mm A A) B) = 1-tr (mm A B) := by
  rw [cayley A ha da,tr_mul_neg,tr_mul_add,(mat_id B).2,hb]
  grind

theorem comb_zero (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (h1 : tr (mm A B) ≠ -1) (h2 : tr (mm A B) ≠ 2)
    (c d e f : F) (hz : comb A B (c,d,e,f) = mz) : c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  let t := tr (mm A B)
  have tAA : tr (mm A A) = -1 := by rw [tr_sq,ha,da]; grind
  have tBB : tr (mm B B) = -1 := by rw [tr_sq,hb,db]; grind
  have tABA : tr (mm (mm A B) A) = 1-t := by
    rw [tr_rotate (mm A B) A,← mat_assoc A A B,tr_AAB A B ha da hb]
  have tABB : tr (mm (mm A B) B) = 1-t := by
    rw [mat_assoc A B B,tr_rotate A (mm B B),tr_AAB B A hb db ha,tr_rotate B A]
  have tABAB : tr (mm (mm A B) (mm A B)) = t*t-2 := by rw [tr_sq,det_mul,da,db]; dsimp [t]; grind
  have tz (M : Mat F) : tr (mm mz M) = 0 := by
    rcases M with ⟨a,b,c,d⟩; simp [tr,mm,mz]; grind
  have e0 := tr_comb A B c d e f
  rw [hz] at e0
  have tzero : tr (mz : Mat F) = 0 := by simp [tr,mz]; grind
  rw [tzero,ha,hb] at e0
  have eA := tr_comb_mul A B A c d e f
  rw [hz,tz,ha,tAA,tr_rotate B A,tABA] at eA
  have eB := tr_comb_mul A B B c d e f
  rw [hz,tz,hb,tBB,tABB] at eB
  have eAB := tr_comb_mul A B (mm A B) c d e f
  rw [hz,tz,← mat_assoc A A B,tr_AAB A B ha da hb,tr_rotate B (mm A B),tABB,tABAB] at eAB
  have g0 : 2*c-d-e+t*f=0 := by dsimp [t]; grind
  have gA : -c-d+t*e+(1-t)*f=0 := by dsimp [t] at e0 eA eB eAB ⊢; grind
  have gB : -c+t*d-e+(1-t)*f=0 := by dsimp [t] at e0 eA eB eAB ⊢; grind
  have gAB : t*c+(1-t)*(d+e)+(t*t-2)*f=0 := by dsimp [t] at e0 eA eB eAB ⊢; grind
  exact coeff_zero_from_gram t c d e f h1 h2 g0 gA gB gAB

theorem comb_sub (A B : Mat F) (u v : Vec F) :
    comb A B (u.1-v.1,u.2.1-v.2.1,u.2.2.1-v.2.2.1,u.2.2.2-v.2.2.2) = madd (comb A B u) (negV (comb A B v)) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases u with ⟨i,j,k,l⟩; rcases v with ⟨m,n,o,p⟩
  simp [comb,madd,sm,mm,mid,negV,Prod.mk.injEq]
  grind

theorem comb_injective (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (h1 : tr (mm A B) ≠ -1) (h2 : tr (mm A B) ≠ 2) : Function.Injective (comb A B) := by
  intro u v huv
  have hz : comb A B (u.1-v.1,u.2.1-v.2.1,u.2.2.1-v.2.2.1,u.2.2.2-v.2.2.2)=mz := by
    rw [comb_sub,huv]
    rcases comb A B v with ⟨a,b,c,d⟩
    simp [madd,negV,mz,Prod.mk.injEq]
    grind
  obtain ⟨a,b,c,d⟩ := comb_zero A B ha hb da db h1 h2 _ _ _ _ hz
  rcases u with ⟨u0,u1,u2,u3⟩; rcases v with ⟨v0,v1,v2,v3⟩
  simp [Prod.mk.injEq] at *
  grind


theorem comb_left (A B : Mat F) (ha : tr A = -1) (da : det A = 1) (v : Vec F) :
  comb A B (-v.2.1,v.1-v.2.1,-v.2.2.2,v.2.2.1-v.2.2.2) = mm A (comb A B v) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases v with ⟨i,j,k,l⟩
  simp [tr,det] at ha da
  simp [comb,mm,madd,sm,mid,Prod.mk.injEq]
  grind

theorem comb_right (A B : Mat F) (hb : tr B = -1) (db : det B = 1) (v : Vec F) :
  comb A B (-v.2.2.1,-v.2.2.2,v.1-v.2.2.1,v.2.1-v.2.2.2) = mm (comb A B v) B := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩; rcases v with ⟨i,j,k,l⟩
  simp [tr,det] at hb db
  simp [comb,mm,madd,sm,mid,Prod.mk.injEq]
  grind

theorem left_bridge (A B : Mat F) (ha : tr A = -1) (da : det A = 1) (t : F) (v : Coeff) :
  comb A B (evVec t (leftA v)) = mm A (comb A B (evVec t v)) := by
  rcases v with ⟨c,d,e,f⟩
  simp only [leftA,evVec,ev_neg,ev_sub]
  exact comb_left A B ha da (ev t c,ev t d,ev t e,ev t f)

theorem right_bridge (A B : Mat F) (hb : tr B = -1) (db : det B = 1) (t : F) (v : Coeff) :
  comb A B (evVec t (rightB v)) = mm (comb A B (evVec t v)) B := by
  rcases v with ⟨c,d,e,f⟩
  simp only [rightB,evVec,ev_neg,ev_sub]
  exact comb_right A B hb db (ev t c,ev t d,ev t e,ev t f)

def power3 (A : Mat F) (r : Fin 3) : Mat F :=
  match r.val with
  | 0 => mid
  | 1 => A
  | _ => mm A A

def repM (A B : Mat F) (i : Fin 5) : Mat F :=
  match i.val with
  | 0 => mid
  | 1 => mm B A
  | 2 => mm B (mm A A)
  | 3 => mm (mm B B) A
  | _ => mm (mm B B) (mm A A)

def word (A B : Mat F) (i : Fin 5) (r s : Fin 3) : Mat F :=
  mm (mm (power3 A r) (repM A B i)) (power3 B s)

theorem rep_bridge (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1) (i : Fin 5) :
  comb A B (evVec (tr (mm A B)) (rep i)) = repM A B i := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have h3 : (3 : Fin 5).val = 3 := rfl
  have h4 : (4 : Fin 5).val = 4 := rfl
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
  simp [tr,det] at ha hb da db
  rcases hi with hi|hi|hi|hi|hi <;> subst i <;>
    simp [rep,repM,h3,h4,evVec,ev,comb,mm,madd,sm,mid,tr,Ring.intCast_neg,Prod.mk.injEq] <;> grind

theorem pow_left_bridge (A B : Mat F) (ha : tr A = -1) (da : det A = 1) (t : F) (v : Coeff) (r : Fin 3) :
  comb A B (evVec t (applyPow leftA r v)) = mm (power3 A r) (comb A B (evVec t v)) := by
  have hr : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hr with hr|hr|hr <;> subst r <;> simp [applyPow,power3,left_bridge A B ha da,mat_id,mat_assoc]

theorem pow_right_bridge (A B : Mat F) (hb : tr B = -1) (db : det B = 1) (t : F) (v : Coeff) (s : Fin 3) :
  comb A B (evVec t (applyPow rightB s v)) = mm (comb A B (evVec t v)) (power3 B s) := by
  have hs : s=0 ∨ s=1 ∨ s=2 := by omega
  rcases hs with hs|hs|hs <;> subst s <;> simp [applyPow,power3,right_bridge A B hb db,mat_id,mat_assoc]

theorem word_bridge (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1) (j : Fin 5) (r s : Fin 3) :
  comb A B (evVec (tr (mm A B)) (shifted j r s)) = word A B j r s := by
  rw [shifted,pow_right_bridge A B hb db,pow_left_bridge A B ha da,rep_bridge A B ha hb da db]
  rfl

def signed (n : Bool) (M : Mat F) : Mat F := if n then negV M else M

theorem normalized_separation (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (h1 : tr (mm A B) ≠ -1) (h0 : tr (mm A B) ≠ 0) (hP : tr (mm A B) ≠ 1) (h2 : tr (mm A B) ≠ 2)
    (i j : Fin 5) (r s : Fin 3) (n : Bool) (hn : i ≠ j ∨ r ≠ 0 ∨ s ≠ 0) :
    repM A B i ≠ signed n (word A B j r s) := by
  intro h
  rw [← rep_bridge A B ha hb da db,← word_bridge A B ha hb da db] at h
  have hh : comb A B (evVec (tr (mm A B)) (rep i)) = comb A B (if n then negV (evVec (tr (mm A B)) (shifted j r s)) else evVec (tr (mm A B)) (shifted j r s)) := by
    cases n <;> simpa [signed,comb_neg] using h
  exact coeff_separation _ h1 h0 hP h2 i j r s n hn (comb_injective A B ha hb da db h1 h2 hh)


theorem diff_zero_rev (t : F) (i j : Fin 5) (r s : Fin 3) (n : Bool)
    (h : ∀ l ∈ diff i j r s n, ev t l = 0) :
    evVec t (rep i) = if n then negV (evVec t (shifted j r s)) else evVec t (shifted j r s) := by
  cases n <;>
    simp [evVec,negV,Prod.mk.injEq,diff,parts,ev_sub,ev_neg] at h ⊢ <;> grind

theorem collide_of_diff (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (i j : Fin 5) (r s : Fin 3) (n : Bool)
    (h : ∀ l ∈ diff i j r s n, ev (tr (mm A B)) l = 0) : repM A B i = signed n (word A B j r s) := by
  have h' := congrArg (comb A B) (diff_zero_rev _ i j r s n h)
  cases n <;> simpa [signed,comb_neg,rep_bridge A B ha hb da db,word_bridge A B ha hb da db] using h'

theorem bad_trace_collision (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (h : tr (mm A B) = -1 ∨ tr (mm A B) = 0 ∨ tr (mm A B) = 1 ∨ tr (mm A B) = 2) :
    ∃ i j : Fin 5, ∃ r s : Fin 3, ∃ n : Bool, i ≠ j ∧ repM A B i = signed n (word A B j r s) := by
  rcases h with h|h|h|h
  · refine ⟨1,4,2,2,false,by decide,collide_of_diff A B ha hb da db _ _ _ _ _ ?_⟩
    rw [bad_minus_one,h]
    intro l hl
    simp at hl
    rcases hl with h|h <;> subst l <;> simp [ev,Ring.intCast_neg] <;> grind
  · refine ⟨0,1,1,1,true,by decide,collide_of_diff A B ha hb da db _ _ _ _ _ ?_⟩
    rw [bad_zero,h]
    intro l hl
    simp at hl
    rcases hl with h|h <;> subst l <;> simp [ev] <;> grind
  · refine ⟨0,2,2,1,true,by decide,collide_of_diff A B ha hb da db _ _ _ _ _ ?_⟩
    rw [bad_one,h]
    intro l hl
    simp at hl
    rcases hl with h|h <;> subst l <;> simp [ev,Ring.intCast_neg] <;> grind
  · refine ⟨2,3,1,2,false,by decide,collide_of_diff A B ha hb da db _ _ _ _ _ ?_⟩
    rw [bad_two,h]
    intro l hl
    simp at hl
    rcases hl with h|h|h <;> subst l <;> simp [ev,Ring.intCast_neg] <;> grind

theorem exact_trace_normalized (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1) :
    (∀ i j : Fin 5, ∀ r s : Fin 3, ∀ n : Bool, i ≠ j ∨ r ≠ 0 ∨ s ≠ 0 → repM A B i ≠ signed n (word A B j r s)) ↔
    (tr (mm A B) ≠ -1 ∧ tr (mm A B) ≠ 0 ∧ tr (mm A B) ≠ 1 ∧ tr (mm A B) ≠ 2) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have hb' : tr (mm A B) = -1 ∨ tr (mm A B) = 0 ∨ tr (mm A B) = 1 ∨ tr (mm A B) = 2 := by grind
    obtain ⟨i,j,r,s,n,hij,hc⟩ := bad_trace_collision A B ha hb da db hb'
    exact h i j r s n (Or.inl hij) hc
  · rintro ⟨h1,h0,hP,h2⟩
    exact normalized_separation A B ha hb da db h1 h0 hP h2

theorem cube (A : Mat F) (ha : tr A = -1) (da : det A = 1) : mm (mm A A) A = mid := by
  rcases A with ⟨a,b,c,d⟩
  simp [tr,det] at ha da
  simp [mm,mid,Prod.mk.injEq]
  grind

theorem pow3_mul (A : Mat F) (ha : tr A = -1) (da : det A = 1) (r s : Fin 3) :
    mm (power3 A r) (power3 A s) = power3 A (r+s) := by
  have hr : r=0 ∨ r=1 ∨ r=2 := by omega
  have hs : s=0 ∨ s=1 ∨ s=2 := by omega
  have h11 : (1:Fin 3)+1 = 2 := by decide
  have h12 : (1:Fin 3)+2 = 0 := by decide
  have h21 : (2:Fin 3)+1 = 0 := by decide
  have h22 : (2:Fin 3)+2 = 1 := by decide
  rcases hr with hr|hr|hr <;> subst r <;> rcases hs with hs|hs|hs <;> subst s <;>
    simp [power3,mat_id,h11,h12,h21,h22,← mat_assoc,cube A ha da]

theorem mul_signed_right (A B : Mat F) (n : Bool) : mm A (signed n B) = signed n (mm A B) := by
  cases n
  · rfl
  · rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
    simp [signed,mm,negV,Prod.mk.injEq]
    grind

theorem mul_signed_left (A B : Mat F) (n : Bool) : mm (signed n A) B = signed n (mm A B) := by
  cases n
  · rfl
  · rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,h⟩
    simp [signed,mm,negV,Prod.mk.injEq]
    grind

theorem sub3_cancel (r s : Fin 3) : (0-r)+r=0 ∧ r+(0-r)=0 ∧ ((0-r)+s=0 ↔ r=s) ∧ (s+(0-r)=0 ↔ r=s) := by decide +revert

theorem normalize_word (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (i j : Fin 5) (r s r' s' : Fin 3) (n : Bool)
    (h : word A B i r s = signed n (word A B j r' s')) :
    repM A B i = signed n (word A B j ((0-r)+r') (s'+(0-s))) := by
  have hh := congrArg (fun M => mm (mm (power3 A (0-r)) M) (power3 B (0-s))) h
  simp only [word,mul_signed_right,mul_signed_left] at hh
  -- Push the new outer factors to the powers on both sides.
  have merge (k : Fin 5) (u v : Fin 3) :
    mm (mm (power3 A (0-r)) (mm (mm (power3 A u) (repM A B k)) (power3 B v))) (power3 B (0-s)) =
      word A B k ((0-r)+u) (v+(0-s)) := by
    simp only [word,← mat_assoc,pow3_mul A ha da]
    rw [mat_assoc (mm (power3 A ((0-r)+u)) (repM A B k)) (power3 B v) (power3 B (0-s)), pow3_mul B hb db]
  -- Apply merge without depending on definitional reassociation.
  rw [merge i r s,merge j r' s'] at hh
  rw [(sub3_cancel r r).1,(sub3_cancel s s).2.1] at hh
  simpa [word,power3,mat_id] using hh

theorem all_words_separate (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1)
    (h1 : tr (mm A B) ≠ -1) (h0 : tr (mm A B) ≠ 0) (hP : tr (mm A B) ≠ 1) (h2 : tr (mm A B) ≠ 2)
    (i j : Fin 5) (r s r' s' : Fin 3) (n : Bool) (h : word A B i r s = signed n (word A B j r' s')) :
    i=j ∧ r=r' ∧ s=s' := by
  have hh := normalize_word A B ha hb da db i j r s r' s' n h
  apply Classical.byContradiction
  intro hn
  have hc : i≠j ∨ (0-r)+r'≠0 ∨ s'+(0-s)≠0 := by
    have hr := (sub3_cancel r r').2.2.1
    have hs := (sub3_cancel s s').2.2.2
    grind
  exact normalized_separation A B ha hb da db h1 h0 hP h2 i j _ _ n hc hh

-- Exact full 45-word criterion, modulo the scalar sign in SL(2,F).
theorem all_words_iff (A B : Mat F) (ha : tr A = -1) (hb : tr B = -1) (da : det A = 1) (db : det B = 1) :
    (∀ i j : Fin 5, ∀ r s r' s' : Fin 3, ∀ n : Bool,
      word A B i r s = signed n (word A B j r' s') → i=j ∧ r=r' ∧ s=s') ↔
    (tr (mm A B) ≠ -1 ∧ tr (mm A B) ≠ 0 ∧ tr (mm A B) ≠ 1 ∧ tr (mm A B) ≠ 2) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have hb' : tr (mm A B) = -1 ∨ tr (mm A B) = 0 ∨ tr (mm A B) = 1 ∨ tr (mm A B) = 2 := by grind
    obtain ⟨i,j,r,s,n,hij,hc⟩ := bad_trace_collision A B ha hb da db hb'
    have he : word A B i 0 0 = repM A B i := by simp [word,power3,mat_id]
    rw [← he] at hc
    exact hij (h i j 0 0 r s n hc).1
  · rintro ⟨h1,h0,hP,h2⟩
    exact all_words_separate A B ha hb da db h1 h0 hP h2

-- A concrete trace prescription by a unipotent shear.
def shearA : Mat F := (0,-1,1,-1)
def shearB (x : F) : Mat F := (x,-x*x-x-1,1,-x-1)
theorem shear_values (x : F) : tr (shearA : Mat F) = -1 ∧ det (shearA : Mat F) = 1 ∧
    tr (shearB x) = -1 ∧ det (shearB x) = 1 ∧ tr (mm shearA (shearB x)) = -x*x-1 := by
  simp [shearA,shearB,tr,det,mm]
  grind

-- A noncentral determinant-one matrix whose cube is I has trace -1.
theorem projective_order_three_lift (A : Mat F) (da : det A = 1) (hc : mm (mm A A) A = mid)
    (hn : A.2.1 ≠ 0 ∨ A.2.2.1 ≠ 0 ∨ A.1 ≠ A.2.2.2) : tr A = -1 := by
  rcases A with ⟨a,b,c,d⟩
  simp [det,mm,mid,Prod.mk.injEq,tr] at da hc hn ⊢
  have hbc : (a+d)*(a+d)-1 = 0 := by
    have hb : ((a+d)*(a+d)-1)*b = 0 := by grind
    have hc' : ((a+d)*(a+d)-1)*c = 0 := by grind
    have hd : ((a+d)*(a+d)-1)*(a-d) = 0 := by grind
    rcases hn with h|h|h
    · rcases Field.of_mul_eq_zero hb with h'|h' <;> grind
    · rcases Field.of_mul_eq_zero hc' with h'|h' <;> grind
    · rcases Field.of_mul_eq_zero hd with h'|h' <;> grind
  grind

end Field

#print axioms reduced_certificate
#print axioms bad_minus_one
#print axioms bad_zero
#print axioms bad_one
#print axioms bad_two
#print axioms good_nonzero
#print axioms coeff_separation
#print axioms mat_assoc
#print axioms mat_id
#print axioms cayley
#print axioms polar
#print axioms comb_add
#print axioms comb_neg
#print axioms coeff_zero_from_gram
#print axioms comb_zero
#print axioms comb_injective
#print axioms rep_bridge
#print axioms word_bridge
#print axioms normalized_separation
#print axioms bad_trace_collision
#print axioms exact_trace_normalized
#print axioms all_words_separate
#print axioms all_words_iff
#print axioms shear_values
#print axioms projective_order_three_lift

end ElsholtzReview12
