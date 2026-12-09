import Std

/- Kernel proof of the F7 low-degree separator principle. No Mathlib,
   no native_decide, no external linear algebra trusted. -/
namespace Affine57Hole21
abbrev F := Fin 7
abbrev Point := F × F
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem fa : ∀ a b c : F, a+b+c=a+(b+c) := by decide
theorem fc : ∀ a b : F, a+b=b+a := by decide
theorem faz : ∀ a : F, a+0=a := by decide
theorem fza : ∀ a : F, 0+a=a := by decide
theorem fm : ∀ a b c : F, a*b*c=a*(b*c) := by decide
theorem fmc : ∀ a b : F, a*b=b*a := by decide
theorem fmo : ∀ a : F, a*1=a := by decide
theorem fom : ∀ a : F, 1*a=a := by decide
theorem fmz : ∀ a : F, a*0=0 := by decide
theorem fzm : ∀ a : F, 0*a=0 := by decide
theorem fd : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem fdr : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem fnz : ∀ a b : F, a≠0 → b≠0 → a*b≠0 := by decide

theorem fadd_shuffle (a b c d : F) : (a+b)+(c+d)=(a+c)+(b+d) := by
  rw [fa a b (c+d), ←fa b c d, fc b c, fa c b d, ←fa a c (b+d)]

theorem fmul_shuffle (a b c d : F) : (a*b)*(c*d)=(a*c)*(b*d) := by
  rw [fm a b (c*d), ←fm b c d, fmc b c, fm c b d, ←fm a c (b*d)]

def sf (xs : List A) (f : A → F) : F := (xs.map f).sum

theorem sf_nil (f : A → F) : sf [] f = 0 := rfl

theorem sf_cons (x : A) (xs : List A) (f : A → F) :
    sf (x::xs) f = f x + sf xs f := rfl

theorem sf_congr {xs : List A} {f g : A → F}
    (h : ∀ x ∈ xs, f x = g x) : sf xs f = sf xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sf_cons, sf_cons, h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem sf_zero (xs : List A) : sf xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [sf_cons, ih, fza]

theorem sf_add (xs : List A) (f g : A → F) :
    sf xs (fun x => f x + g x) = sf xs f + sf xs g := by
  induction xs with
  | nil => exact (fza 0).symm
  | cons a xs ih =>
    rw [sf_cons, sf_cons, sf_cons, ih, fadd_shuffle]

theorem sf_mul (xs : List A) (c : F) (f : A → F) :
    sf xs (fun x => c * f x) = c * sf xs f := by
  induction xs with
  | nil => exact (fmz c).symm
  | cons a xs ih => rw [sf_cons, sf_cons, ih, fd]

theorem sf_swap (xs : List A) (ys : List B) (f : A → B → F) :
    sf xs (fun x => sf ys (f x)) = sf ys (fun y => sf xs (fun x => f x y)) := by
  induction xs with
  | nil => exact (sf_zero ys).symm
  | cons a xs ih =>
    rw [sf_cons, ih, ←sf_add]
    apply sf_congr
    intro y _
    rw [sf_cons]

theorem sf_single [DecidableEq A] (xs : List A) (hn : xs.Nodup)
    (a : A) (ha : a ∈ xs) (c : F) :
    sf xs (fun x => if x = a then c else 0) = c := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.nodup_cons] at hn
    by_cases h : b = a
    · subst b
      have hz : sf xs (fun x => if x = a then c else 0) = 0 := by
        calc
          _ = sf xs (fun _ => 0) := by
            apply sf_congr
            intro x hx
            have he : x ≠ a := fun e => hn.1 (e ▸ hx)
            simp [he]
          _ = 0 := sf_zero xs
      rw [sf_cons, if_pos rfl, hz, faz]
    · have hax : a ∈ xs := by simpa [List.mem_cons, Ne.symm h] using ha
      rw [sf_cons, if_neg h, ih hn.2 hax, fza]

def fs : List F := List.finRange 7

def pts : List Point := fs.flatMap (fun x => fs.map (fun y => (x,y)))

theorem fs_nodup : fs.Nodup := by decide
theorem pts_nodup : pts.Nodup := by decide
theorem mem_fs : ∀ a : F, a ∈ fs := by decide
theorem mem_pts (p : Point) : p ∈ pts := by
  rcases p with ⟨x,y⟩
  simp [pts, mem_fs]

def pow (x : F) : Nat → F
  | 0 => 1
  | n+1 => x * pow x n

def mon (i j : Nat) (p : Point) : F := pow p.1 i * pow p.2 j

def lin (t : F) (p : Point) : F := p.1 + t*p.2

def mom (f g : Point → F) : F := sf pts (fun p => f p * g p)

def lineSum (f : Point → F) (t a : F) : F :=
  sf pts (fun p => if lin t p = a then f p else 0)

def regular (f : Point → F) : Prop := ∀ t a : F, lineSum f t a = lineSum f t 0

theorem mom_congr (f : Point → F) {g h : Point → F} (he : ∀ p, g p = h p) :
    mom f g = mom f h := by
  unfold mom
  apply sf_congr
  intro p _
  rw [he p]

theorem mom_add (f g h : Point → F) :
    mom f (fun p => g p + h p) = mom f g + mom f h := by
  unfold mom
  rw [←sf_add]
  apply sf_congr
  intro p _
  rw [fd]

theorem mom_scale (f g : Point → F) (c : F) :
    mom f (fun p => c*g p) = c*mom f g := by
  unfold mom
  rw [←sf_mul]
  apply sf_congr
  intro p _
  rw [←fm, fmc (f p) c, fm]

theorem mom_sum (f : Point → F) (xs : List A) (g : A → Point → F) :
    mom f (fun p => sf xs (fun a => g a p)) = sf xs (fun a => mom f (g a)) := by
  unfold mom
  have h : sf pts (fun p => f p * sf xs (fun a => g a p)) =
      sf pts (fun p => sf xs (fun a => f p * g a p)) := by
    apply sf_congr
    intro p _
    rw [sf_mul]
  rw [h, sf_swap]

theorem power_sums : ∀ n : Fin 6, sf fs (fun a => pow a n.val) = 0 := by decide

theorem direction_mom (f : Point → F) (hr : regular f) (t : F) (n : Nat)
    (hn : n ≤ 5) : mom f (fun p => pow (lin t p) n) = 0 := by
  have h : ∀ p : Point, pow (lin t p) n =
      sf fs (fun a => if a = lin t p then pow a n else 0) := by
    intro p
    symm
    calc
      _ = sf fs (fun a => if a = lin t p then pow (lin t p) n else 0) := by
        apply sf_congr
        intro a _
        by_cases he : a = lin t p <;> simp [he]
      _ = pow (lin t p) n := sf_single fs fs_nodup (lin t p) (mem_fs _) _
  rw [mom_congr f h, mom_sum]
  -- Replace every line sum by the common residue before summing.
  have he' : ∀ a : F, mom f (fun p => if a = lin t p then pow a n else 0) = lineSum f t 0 * pow a n := by
    intro a
    calc
      _ = pow a n * lineSum f t a := by
        unfold mom lineSum
        rw [←sf_mul]
        apply sf_congr
        intro p _
        change f p * (if a = lin t p then pow a n else 0) = pow a n * (if lin t p = a then f p else 0)
        by_cases e : a = lin t p
        · rw [if_pos e, if_pos e.symm, fmc]
        · rw [if_neg e, if_neg (Ne.symm e), fmz, fmz]
      _ = _ := by rw [hr t a, fmc]
  rw [sf_congr (fun a _ => he' a), sf_mul]
  have hp := power_sums ⟨n, by omega⟩
  change sf fs (fun a => pow a n) = 0 at hp
  rw [hp, fmz]
def vandCoeff (i j : Nat) : List F :=
  match i, j with
  | 0, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 1, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 0, 1 => [6, 1, 0, 0, 0, 0, 0]
  | 2, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 1, 1 => [1, 1, 5, 0, 0, 0, 0]
  | 0, 2 => [4, 6, 4, 0, 0, 0, 0]
  | 3, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 2, 1 => [6, 1, 3, 4, 0, 0, 0]
  | 1, 2 => [5, 5, 3, 1, 0, 0, 0]
  | 0, 3 => [1, 4, 3, 6, 0, 0, 0]
  | 4, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 3, 1 => [4, 1, 1, 5, 3, 0, 0]
  | 2, 2 => [0, 2, 4, 0, 1, 0, 0]
  | 1, 3 => [5, 3, 3, 0, 3, 0, 0]
  | 0, 4 => [5, 1, 2, 1, 5, 0, 0]
  | 5, 0 => [1, 0, 0, 0, 0, 0, 0]
  | 4, 1 => [4, 1, 6, 3, 5, 2, 0]
  | 3, 2 => [5, 0, 2, 6, 6, 2, 0]
  | 2, 3 => [2, 4, 4, 0, 4, 0, 0]
  | 1, 4 => [3, 0, 5, 4, 4, 5, 0]
  | 0, 5 => [6, 5, 4, 3, 2, 1, 0]
  | _, _ => [0,0,0,0,0,0,0]

def coeff (i j : Nat) (t : F) : F := (vandCoeff i j)[t.val]!

theorem vand_identity : ∀ i j : Fin 6, i.val+j.val ≤ 5 → ∀ x y : F,
    mon i.val j.val (x,y) = sf fs (fun t => coeff i.val j.val t * pow (lin t (x,y)) (i.val+j.val)) := by decide

theorem mon_mom (f : Point → F) (hr : regular f) (i j : Nat) (hij : i+j ≤ 5) :
    mom f (mon i j) = 0 := by
  have h : ∀ p : Point, mon i j p = sf fs (fun t => coeff i j t * pow (lin t p) (i+j)) := by
    intro p
    exact vand_identity ⟨i, by omega⟩ ⟨j, by omega⟩ hij p.1 p.2
  rw [mom_congr f h, mom_sum]
  calc
    _ = sf fs (fun _ => 0) := by
      apply sf_congr
      intro t _
      rw [mom_scale, direction_mom f hr t (i+j) hij, fmz]
    _ = 0 := sf_zero fs

abbrev Form := F × F × F

def evalForm (l : Form) (p : Point) : F := l.1*p.1 + l.2.1*p.2 + l.2.2

def evalProd : List Form → Point → F
  | [], _ => 1
  | l::ls, p => evalForm l p * evalProd ls p

theorem mon_succ_left (i j : Nat) (p : Point) : mon (i+1) j p = p.1 * mon i j p := by
  change (p.1 * pow p.1 i) * pow p.2 j = p.1 * (pow p.1 i * pow p.2 j)
  exact fm _ _ _

theorem mon_succ_right (i j : Nat) (p : Point) : mon i (j+1) p = p.2 * mon i j p := by
  change pow p.1 i * (p.2 * pow p.2 j) = p.2 * (pow p.1 i * pow p.2 j)
  rw [←fm, fmc (pow p.1 i) p.2, fm]

theorem prod_mom_shift (f : Point → F) (hr : regular f) (ls : List Form)
    (i j : Nat) (hij : i+j+ls.length ≤ 5) :
    mom f (fun p => mon i j p * evalProd ls p) = 0 := by
  induction ls generalizing i j with
  | nil =>
    have he : ∀ p : Point, mon i j p * evalProd [] p = mon i j p := fun p => fmo _
    rw [mom_congr f he]
    exact mon_mom f hr i j (by simpa using hij)
  | cons l ls ih =>
    have hlen : i+j+ls.length+1 ≤ 5 := by simpa [Nat.add_assoc] using hij
    have he : ∀ p : Point, mon i j p * evalProd (l::ls) p =
        (l.1 * (mon (i+1) j p * evalProd ls p) + l.2.1 * (mon i (j+1) p * evalProd ls p)) + l.2.2 * (mon i j p * evalProd ls p) := by
      intro p
      rw [evalProd, evalForm, ←fm, fd, fd, fdr, fdr, mon_succ_left, mon_succ_right]
      have ha (a b c d : F) : (a*(b*c))*d = b*((c*a)*d) := by
        rw [←fm a b c, fmc a b, fm b a c, fmc a c, fm]
      rw [ha (mon i j p) l.1 p.1, ha (mon i j p) l.2.1 p.2]
      rw [fmc (mon i j p) l.2.2, fm l.2.2 (mon i j p) (evalProd ls p)]
    rw [mom_congr f he, mom_add, mom_add, mom_scale, mom_scale, mom_scale]
    rw [ih (i+1) j (by omega), ih i (j+1) (by omega), ih i j (by omega)]
    simp [fmz, fza]

theorem prod_mom (f : Point → F) (hr : regular f) (ls : List Form) (hlen : ls.length ≤ 5) :
    mom f (evalProd ls) = 0 := by
  have h : ∀ p : Point, mon 0 0 p * evalProd ls p = evalProd ls p := by
    intro p
    simp [mon, pow, fom]
  rw [←mom_congr f h]
  exact prod_mom_shift f hr ls 0 0 (by simpa using hlen)

theorem prod_nonzero (ls : List Form) (p : Point) (h : ∀ l ∈ ls, evalForm l p ≠ 0) :
    evalProd ls p ≠ 0 := by
  induction ls with
  | nil => change (1 : F) ≠ 0; decide
  | cons l ls ih => exact fnz _ _ (h l (by simp)) (ih (fun l hl => h l (by simp [hl])))

theorem separator (f : Point → F) (hr : regular f) (ls : List Form) (hlen : ls.length ≤ 5)
    (p : Point) (hnz : f p ≠ 0)
    (havoid : ∀ l ∈ ls, evalForm l p ≠ 0)
    (hcover : ∀ q : Point, q ≠ p → f q ≠ 0 → evalProd ls q = 0) : False := by
  have hp := prod_mom f hr ls hlen
  have he : mom f (evalProd ls) = f p * evalProd ls p := by
    unfold mom
    calc
      _ = sf pts (fun q => if q = p then f p * evalProd ls p else 0) := by
        apply sf_congr
        intro q _
        by_cases h : q = p
        · subst q; simp
        · simp only [h, if_false]
          by_cases hf : f q = 0
          · rw [hf, fzm]
          · rw [hcover q h hf, fmz]
      _ = _ := sf_single pts pts_nodup p (mem_pts p) _
  rw [he] at hp
  exact fnz _ _ hnz (prod_nonzero ls p havoid) hp


-- Affine first row moments follow from the five-degree moment conditions.
def delta (a b : F) : F := if a = b then 1 else 0

def affCoeff (y : F) (k : Fin 5) : F :=
  if k.val = 0 then delta y 0 - (1-y) else y - pow y (6-k.val)

theorem affine_delta_identity : ∀ y z : F,
    delta y z = (1-y)*delta 0 z + y*delta 1 z +
      sf (List.finRange 5) (fun k => affCoeff y k * pow z k.val) := by decide

def rowMoment (f : Point → F) (y : F) : F :=
  mom f (fun p => delta y p.2 * p.1)

theorem rowMoment_affine (f : Point → F) (hr : regular f) (y : F) :
    rowMoment f y = (1-y)*rowMoment f 0 + y*rowMoment f 1 := by
  have he : ∀ p : Point, delta y p.2 * p.1 =
      ((1-y)*(delta 0 p.2*p.1) + y*(delta 1 p.2*p.1)) +
        sf (List.finRange 5) (fun k => affCoeff y k * mon 1 k.val p) := by
    intro p
    rw [affine_delta_identity y p.2, fdr, fdr, fm, fm]
    have h : sf (List.finRange 5) (fun k => affCoeff y k * pow p.2 k.val) * p.1 =
        sf (List.finRange 5) (fun k => affCoeff y k * mon 1 k.val p) := by
      rw [fmc _ p.1, ←sf_mul]
      apply sf_congr
      intro k _
      change p.1 * (affCoeff y k * pow p.2 k.val) = affCoeff y k * ((p.1*1)*pow p.2 k.val)
      rw [←fm, fmc p.1 (affCoeff y k), fm, fmo]
    rw [h]
  unfold rowMoment
  rw [mom_congr f he, mom_add, mom_add, mom_scale, mom_scale, mom_sum]
  have hz : sf (List.finRange 5) (fun a => mom f (fun p => affCoeff y a * mon 1 a.val p)) = 0 := by
    calc
      _ = sf (List.finRange 5) (fun _ => 0) := by
        apply sf_congr
        intro k _
        rw [mom_scale, mon_mom f hr 1 k.val (by have h := k.isLt; omega), fmz]
      _ = 0 := sf_zero _
  rw [hz, faz]

theorem affine_eval : ∀ a b y : F, (1-y)*b+y*a=(a-b)*y+b := by decide

def rowForm (y : F) : Form := (0,1,0-y)
def colForm (x : F) : Form := (1,0,0-x)
def lightForm (a b : F) : Form := (1,0-a,0-b)

theorem rowForm_zero : ∀ y x z : F, evalForm (rowForm y) (x,z) = 0 ↔ z=y := by decide
theorem colForm_zero : ∀ x y z : F, evalForm (colForm x) (y,z) = 0 ↔ y=x := by decide
theorem lightForm_zero : ∀ a b x y : F, evalForm (lightForm a b) (x,y) = 0 ↔ x=a*y+b := by decide

theorem prod_zero_of_mem (ls : List Form) (p : Point) (l : Form) (hl : l ∈ ls)
    (hz : evalForm l p = 0) : evalProd ls p = 0 := by
  induction ls with
  | nil => simp at hl
  | cons a xs ih =>
    simp only [List.mem_cons] at hl
    rcases hl with h | h
    · subst a; rw [evalProd, hz, fzm]
    · rw [evalProd, ih h, fmz]

-- Natural multiplicities and exact row budgets.
def sn (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

theorem sn_cons (a : A) (xs : List A) (f : A → Nat) : sn (a::xs) f = f a + sn xs f := rfl

theorem sn_mono {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x ≤ g x) : sn xs f ≤ sn xs g := by
  induction xs with
  | nil => simp [sn]
  | cons a xs ih =>
    simp only [sn,List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem sn_congr {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x = g x) : sn xs f = sn xs g :=
  Nat.le_antisymm (sn_mono (fun x hx => Nat.le_of_eq (h x hx)))
    (sn_mono (fun x hx => Nat.le_of_eq (h x hx).symm))

theorem sn_add (xs : List A) (f g : A → Nat) :
    sn xs (fun x => f x + g x) = sn xs f + sn xs g := by
  induction xs with
  | nil => simp [sn]
  | cons a xs ih => simp only [sn,List.map_cons,List.sum_cons] at *; omega

theorem sn_mul (xs : List A) (f : A → Nat) (k : Nat) :
    sn xs (fun x => k*f x) = k*sn xs f := by
  induction xs with
  | nil => simp [sn]
  | cons a xs ih => rw [sn_cons,sn_cons,ih,Nat.mul_add]

theorem sn_const (xs : List A) (k : Nat) : sn xs (fun _ => k) = k*xs.length := by
  induction xs with
  | nil => simp [sn]
  | cons a xs ih => rw [sn_cons,ih,List.length_cons,Nat.mul_succ,Nat.add_comm]

theorem sn_single [DecidableEq A] (xs : List A) (hn : xs.Nodup) (a : A) (ha : a ∈ xs) (c : Nat) :
    sn xs (fun x => if x=a then c else 0) = c := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.nodup_cons] at hn
    by_cases h : b=a
    · subst b
      have hz : sn xs (fun x => if x=a then c else 0) = 0 := by
        calc
          _ = sn xs (fun _ => 0) := by
            apply sn_congr
            intro x hx
            have he : x ≠ a := fun e => hn.1 (e ▸ hx)
            simp [he]
          _ = 0 := by rw [sn_const]; simp
      rw [sn_cons,if_pos rfl,hz,Nat.add_zero]
    · have hax : a ∈ xs := by simpa [List.mem_cons,Ne.symm h] using ha
      have hh := ih hn.2 hax
      rw [sn_cons,if_neg h,hh,Nat.zero_add]

theorem sn_count (xs : List A) (p : A → Bool) :
    sn xs (fun x => if p x then 1 else 0) = (xs.filter p).length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sn_cons,ih,List.filter_cons]
    cases h : p a <;> simp [h] <;> omega

theorem sn_term (xs : List A) (f : A → Nat) (a : A) (ha : a ∈ xs) : f a ≤ sn xs f := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.mem_cons] at ha
    simp only [sn,List.map_cons,List.sum_cons]
    rcases ha with h | h
    · subst b; omega
    · have hh := ih h; simp only [sn] at hh; omega

theorem sn_pair [DecidableEq A] (xs : List A) (hn : xs.Nodup) (f : A → Nat)
    (a b : A) (ha : a ∈ xs) (hb : b ∈ xs) (hne : a ≠ b) : f a + f b ≤ sn xs f := by
  have h : sn xs (fun x => (if x=a then f a else 0)+(if x=b then f b else 0)) ≤ sn xs f := by
    apply sn_mono
    intro x _
    by_cases ea : x=a
    · subst x; simp [hne]
    · by_cases eb : x=b
      · subst x; simp [ea]
      · simp [ea,eb]
  rw [sn_add,sn_single xs hn a ha,sn_single xs hn b hb] at h
  exact h

def rowMass (w : Point → Nat) (y : F) : Nat := sn fs (fun x => w (x,y))
def res (w : Point → Nat) (p : Point) : F := Fin.ofNat 7 (w p)

theorem res_val (w : Point → Nat) (p : Point) : (res w p).val = w p % 7 := rfl

theorem res_nonzero_pos (w : Point → Nat) (p : Point) (h : res w p ≠ 0) : 0 < w p := by
  by_cases hp : 0 < w p
  · exact hp
  · exfalso
    have hz : w p = 0 := by omega
    apply h
    apply Fin.ext
    rw [res_val,hz]; decide

theorem res_positive_small (w : Point → Nat) (p : Point) (h : 0 < w p) (h7 : w p < 7) : res w p ≠ 0 := by
  intro he
  have hv := congrArg Fin.val he
  rw [res_val, Nat.mod_eq_of_lt h7] at hv
  change w p = 0 at hv
  omega

theorem row_term (w : Point → Nat) (x y : F) : w (x,y) ≤ rowMass w y :=
  sn_term fs (fun x => w (x,y)) x (mem_fs x)

theorem row_pair (w : Point → Nat) (a b y : F) (h : a ≠ b) :
    w (a,y)+w (b,y) ≤ rowMass w y :=
  sn_pair fs fs_nodup (fun x => w (x,y)) a b (mem_fs a) (mem_fs b) h

theorem light_row_moment (w : Point → Nat) (y x : F) (hr : rowMass w y = 1)
    (hx : 0 < w (x,y)) : rowMoment (res w) y = x := by
  have h1 := row_term w x y
  have hx1 : w (x,y) = 1 := by omega
  have hzero : ∀ z : F, z ≠ x → w (z,y) = 0 := by
    intro z hne
    have hh := row_pair w z x y hne
    omega
  unfold rowMoment mom
  calc
    _ = sf pts (fun p => if p = (x,y) then x else 0) := by
      apply sf_congr
      intro p _
      rcases p with ⟨a,b⟩
      by_cases hb : b=y
      · subst b
        by_cases ha : a=x
        · subst a
          have hs : res w (x,y) = 1 := by apply Fin.ext; rw [res_val,hx1]; decide
          simp [delta,hs,fom]
        · have hs : res w (a,y) = 0 := by apply Fin.ext; rw [res_val,hzero a ha]; decide
          simp [delta,hs,ha,fzm]
      · have hb' : y ≠ b := Ne.symm hb
        simp [delta,hb,hb',fzm,fmz]
    _ = _ := sf_single pts pts_nodup (x,y) (mem_pts _) _

-- The central row has weight six at x=0, hence at most rowMass−6 other points.
def supportRow (w : Point → Nat) (y : F) : List F := fs.filter (fun x => decide (0 < w (x,y)))

def otherRow (w : Point → Nat) (y x0 : F) : List F :=
  fs.filter (fun x => decide (x ≠ x0 ∧ 0 < w (x,y)))

theorem central_support_bound (w : Point → Nat) (hc : w (0,0) = 6) :
    (supportRow w 0).length + 5 ≤ rowMass w 0 := by
  have h : sn fs (fun x => (if decide (0 < w (x,0)) then 1 else 0) + (if x=0 then 5 else 0)) ≤ rowMass w 0 := by
    apply sn_mono
    intro x _
    by_cases hx : x=0
    · subst x; simp [hc]
    · by_cases hw : 0 < w (x,0) <;> simp [hx,hw] <;> omega
  rw [sn_add,sn_count,sn_single fs fs_nodup 0 (mem_fs 0)] at h
  exact h

theorem other_support_bound (w : Point → Nat) (y x0 : F) (hx0 : 0 < w (x0,y)) :
    (otherRow w y x0).length + 1 = (supportRow w y).length := by
  have h : sn fs (fun x => (if decide (x ≠ x0 ∧ 0 < w (x,y)) then 1 else 0) + (if x=x0 then 1 else 0)) =
      sn fs (fun x => if decide (0 < w (x,y)) then 1 else 0) := by
    apply sn_congr
    intro x _
    by_cases hx : x=x0
    · subst x; simp [hx0]
    · simp [hx]
  rw [sn_add,sn_count,sn_single fs fs_nodup x0 (mem_fs x0),sn_count] at h
  exact h

theorem central_has_other (w : Point → Nat) (hc : w (0,0)=6) (hr : rowMass w 0=8) :
    ∃ x : F, x ≠ 0 ∧ 0 < w (x,0) := by
  classical
  by_cases hex : ∃ x : F, x ≠ 0 ∧ 0 < w (x,0)
  · exact hex
  · have h : rowMass w 0 = sn fs (fun x => if x=0 then 6 else 0) := by
      apply sn_congr
      intro x _
      by_cases hx : x=0
      · subst x; simp [hc]
      · have hzero : w (x,0)=0 := by
          by_cases hne : w (x,0)=0
          · exact hne
          · exact False.elim (hex ⟨x,hx,by omega⟩)
        simp [hx,hzero]
    rw [sn_single fs fs_nodup 0 (mem_fs 0)] at h
    omega

def otherRows (w : Point → Nat) : List F :=
  fs.filter (fun y => decide (y ≠ 0 ∧ 0 < rowMass w y))

def otherHeavy (w : Point → Nat) : List F :=
  fs.filter (fun y => decide (y ≠ 0 ∧ 1 < rowMass w y))

theorem other_rows_bound (w : Point → Nat) (hm : sn fs (rowMass w) = 28)
    (hr : rowMass w 0=7) (hreg : ∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) :
    (otherRows w).length ≤ 3 := by
  have h : sn fs (fun y => 7*(if decide (y ≠ 0 ∧ 0 < rowMass w y) then 1 else 0) + (if y=0 then 7 else 0)) ≤ sn fs (rowMass w) := by
    apply sn_mono
    intro y _
    have hh := hreg y
    by_cases hy : y=0
    · subst y; simp [hr]
    · by_cases hp : 0 < rowMass w y <;> simp [hy,hp] <;> omega
  rw [sn_add,sn_mul,sn_count,sn_single fs fs_nodup 0 (mem_fs 0),hm] at h
  change 7*(otherRows w).length+7 ≤ 28 at h
  omega

theorem other_heavy_bound (w : Point → Nat) (hm : sn fs (rowMass w) = 28)
    (hr : rowMass w 0=8) (hreg : ∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) :
    (otherHeavy w).length ≤ 2 := by
  have h : sn fs (fun y => 1 + (7*(if decide (y ≠ 0 ∧ 1 < rowMass w y) then 1 else 0) + (if y=0 then 7 else 0))) ≤ sn fs (rowMass w) := by
    apply sn_mono
    intro y _
    have hh := hreg y
    by_cases hy : y=0
    · subst y; simp [hr]
    · by_cases hp : 1 < rowMass w y <;> simp [hy,hp] <;> omega
  rw [sn_add,sn_add,sn_const,sn_mul,sn_count,sn_single fs fs_nodup 0 (mem_fs 0),hm] at h
  have hlen : fs.length=7 := by decide
  rw [hlen] at h
  change 1*7+(7*(otherHeavy w).length+7) ≤ 28 at h
  omega

theorem no_seven_row (w : Point → Nat) (hreg : regular (res w))
    (hm : sn fs (rowMass w)=28) (hc : w (0,0)=6) (hr : rowMass w 0=7)
    (hrow : ∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) : False := by
  let rs := otherRows w
  let cs := otherRow w 0 0
  let ls := rs.map rowForm ++ cs.map colForm
  have hrs : rs.length ≤ 3 := other_rows_bound w hm hr hrow
  have hcs : cs.length ≤ 1 := by
    have h1 := central_support_bound w hc
    have h2 := other_support_bound w 0 0 (by rw [hc]; decide)
    dsimp [cs]; omega
  have hlen : ls.length ≤ 5 := by simp [ls]; omega
  have hnz : res w (0,0) ≠ 0 := res_positive_small w _ (by rw [hc]; decide) (by rw [hc]; decide)
  have hav : ∀ l ∈ ls, evalForm l (0,0) ≠ 0 := by
    intro l hl
    have h : l ∈ rs.map rowForm ∨ l ∈ cs.map colForm := by simpa [ls] using hl
    rcases h with h | h
    · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
      have hy0 : y ≠ 0 := by
        have hh := (List.mem_filter.mp (show y ∈ otherRows w from hy)).2
        simpa using (show y ≠ 0 ∧ 0 < rowMass w y from of_decide_eq_true hh).1
      intro he
      exact hy0 ((rowForm_zero y 0 0).mp he).symm
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
      have hx0 : x ≠ 0 := (of_decide_eq_true (List.mem_filter.mp (show x ∈ otherRow w 0 0 from hx)).2 : x ≠ 0 ∧ 0 < w (x,0)).1
      intro he
      exact hx0 ((colForm_zero x 0 0).mp he).symm
  have hcover : ∀ q : Point, q ≠ (0,0) → res w q ≠ 0 → evalProd ls q = 0 := by
    intro q hq hpos
    rcases q with ⟨x,y⟩
    have hp := res_nonzero_pos w (x,y) hpos
    by_cases hy : y=0
    · subst y
      have hx : x ≠ 0 := by intro he; subst x; exact hq rfl
      have hmem : x ∈ cs := List.mem_filter.mpr ⟨mem_fs x, by simpa using And.intro hx hp⟩
      have hmem' : colForm x ∈ ls := List.mem_append_right _ (List.mem_map.mpr ⟨x,hmem,rfl⟩)
      exact prod_zero_of_mem ls (x,0) (colForm x) hmem' ((colForm_zero x x 0).mpr rfl)
    · have hpos' : 0 < rowMass w y := by have ht := row_term w x y; omega
      have hmem : y ∈ rs := List.mem_filter.mpr ⟨mem_fs y, by simpa using And.intro hy hpos'⟩
      have hmem' : rowForm y ∈ ls := List.mem_append_left _ (List.mem_map.mpr ⟨y,hmem,rfl⟩)
      exact prod_zero_of_mem ls (x,y) (rowForm y) hmem' ((rowForm_zero y x y).mpr rfl)
  exact separator (res w) hreg ls hlen (0,0) hnz hav hcover

theorem no_eight_row (w : Point → Nat) (hreg : regular (res w))
    (hm : sn fs (rowMass w)=28) (hc : w (0,0)=6) (hr : rowMass w 0=8)
    (hrow : ∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) : False := by
  let b := rowMoment (res w) 0
  let a := rowMoment (res w) 1 - b
  have haff : ∀ y : F, rowMoment (res w) y = a*y+b := by
    intro y
    exact (rowMoment_affine (res w) hreg y).trans (affine_eval (rowMoment (res w) 1) b y)
  have hselect : ∃ x : F, 0 < w (x,0) ∧ x ≠ a*0+b := by
    by_cases hb : b=0
    · obtain ⟨x,hx,hp⟩ := central_has_other w hc hr
      exact ⟨x,hp,by simpa [fmz,fza,hb] using hx⟩
    · exact ⟨0,by rw [hc]; decide,by simpa [fmz,fza] using Ne.symm hb⟩
  obtain ⟨x0,hx0,havoid0⟩ := hselect
  have hsmall : w (x0,0)<7 := by
    by_cases hx : x0=0
    · subst x0; rw [hc]; decide
    · have h := row_pair w x0 0 0 hx
      omega
  let rs := otherHeavy w
  let cs := otherRow w 0 x0
  let l0 := lightForm a b
  let ls := l0 :: (rs.map rowForm ++ cs.map colForm)
  have hrs : rs.length ≤ 2 := other_heavy_bound w hm hr hrow
  have hcs : cs.length ≤ 2 := by
    have h1 := central_support_bound w hc
    have h2 := other_support_bound w 0 x0 hx0
    dsimp [cs]; omega
  have hlen : ls.length ≤ 5 := by simp [ls]; omega
  have hnz : res w (x0,0) ≠ 0 := res_positive_small w _ hx0 hsmall
  have hav : ∀ l ∈ ls, evalForm l (x0,0) ≠ 0 := by
    intro l hl
    have h : l=l0 ∨ l ∈ rs.map rowForm ∨ l ∈ cs.map colForm := by simpa [ls,eq_comm] using hl
    rcases h with he | h | h
    · subst l
      intro he
      exact havoid0 ((lightForm_zero a b x0 0).mp he)
    · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
      have hy0 : y ≠ 0 := (of_decide_eq_true (List.mem_filter.mp (show y ∈ otherHeavy w from hy)).2 : y ≠ 0 ∧ 1 < rowMass w y).1
      intro he
      exact hy0 ((rowForm_zero y x0 0).mp he).symm
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
      have hxne : x ≠ x0 := (of_decide_eq_true (List.mem_filter.mp (show x ∈ otherRow w 0 x0 from hx)).2 : x ≠ x0 ∧ 0 < w (x,0)).1
      intro he
      exact hxne ((colForm_zero x x0 0).mp he).symm
  have hcover : ∀ q : Point, q ≠ (x0,0) → res w q ≠ 0 → evalProd ls q = 0 := by
    intro q hq hpos
    rcases q with ⟨x,y⟩
    have hp := res_nonzero_pos w (x,y) hpos
    by_cases hy : y=0
    · subst y
      have hx : x ≠ x0 := by intro he; subst x; exact hq rfl
      have hmem : x ∈ cs := List.mem_filter.mpr ⟨mem_fs x, by simpa using And.intro hx hp⟩
      have hmem' : colForm x ∈ ls := List.mem_cons_of_mem _ (List.mem_append_right _ (List.mem_map.mpr ⟨x,hmem,rfl⟩))
      exact prod_zero_of_mem ls (x,0) (colForm x) hmem' ((colForm_zero x x 0).mpr rfl)
    · by_cases hh : 1 < rowMass w y
      · have hmem : y ∈ rs := List.mem_filter.mpr ⟨mem_fs y, by simpa using And.intro hy hh⟩
        have hmem' : rowForm y ∈ ls := List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_map.mpr ⟨y,hmem,rfl⟩))
        exact prod_zero_of_mem ls (x,y) (rowForm y) hmem' ((rowForm_zero y x y).mpr rfl)
      · have h1 : rowMass w y=1 := by have ht := row_term w x y; omega
        have hx := (light_row_moment w y x h1 hp).symm.trans (haff y)
        exact prod_zero_of_mem ls (x,y) l0 (by simp [ls]) ((lightForm_zero a b x y).mpr hx)
  exact separator (res w) hreg ls hlen (x0,0) hnz hav hcover

theorem no_projected_fiber (w : Point → Nat) (hreg : regular (res w))
    (hm : sn fs (rowMass w)=28) (hc : w (0,0)=6)
    (hr : rowMass w 0=7 ∨ rowMass w 0=8)
    (hrow : ∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) : False := by
  rcases hr with h7|h8
  · exact no_seven_row w hreg hm hc h7 hrow
  · exact no_eight_row w hreg hm hc h8 hrow


-- All eight directions and coordinate change; the projected-plane lemma has
-- exactly the natural-valued line congruence hypotheses used in the proof.
def rowPts (y : F) : List Point := fs.map (fun x => (x,y))
def linePts (t a : F) : List Point := pts.filter (fun p => decide (lin t p=a))
def natLine (w : Point → Nat) (t a : F) : Nat := sn (linePts t a) w

def congruent (w : Point → Nat) : Prop :=
  (∀ y : F, rowMass w y % 7 = rowMass w 0 % 7) ∧
  (∀ t a : F, natLine w t a % 7 = natLine w t 0 % 7)

theorem sn_map (xs : List A) (f : A → B) (g : B → Nat) :
    sn (xs.map f) g = sn xs (fun x => g (f x)) := by simp [sn,List.map_map,Function.comp_def]

theorem sn_append (xs ys : List A) (f : A → Nat) :
    sn (xs++ys) f = sn xs f + sn ys f := by simp [sn,List.sum_append]

theorem sn_flatMap (xs : List A) (f : A → List B) (g : B → Nat) :
    sn (xs.flatMap f) g = sn xs (fun x => sn (f x) g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [List.flatMap_cons,sn_append,ih,sn_cons]

theorem sn_swap (xs : List A) (ys : List B) (f : A → B → Nat) :
    sn xs (fun x => sn ys (f x)) = sn ys (fun y => sn xs (fun x => f x y)) := by
  induction xs with
  | nil => change 0 = sn ys (fun _ => 0); rw [sn_const]; simp
  | cons a xs ih =>
    rw [sn_cons,ih,←sn_add]
    apply sn_congr
    intro y _
    rw [sn_cons]

theorem sn_filter (xs : List A) (p : A → Bool) (f : A → Nat) :
    sn (xs.filter p) f = sn xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [List.filter_cons,sn_cons]
    cases h : p a
    · simp [h,ih]
    · simp [h,sn_cons,ih]

theorem sf_filter (xs : List A) (p : A → Bool) (f : A → F) :
    sf (xs.filter p) f = sf xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [List.filter_cons,sf_cons]
    cases h : p a
    · simp [h,ih,fza]
    · simp [h,sf_cons,ih]

theorem sn_perm {xs ys : List A} (h : xs.Perm ys) (f : A → Nat) : sn xs f = sn ys f := by
  induction h with
  | nil => rfl
  | cons a h ih => rw [sn_cons,sn_cons,ih]
  | swap a b xs => simp only [sn_cons]; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem sf_ofNat (xs : List A) (w : A → Nat) :
    sf xs (fun p => Fin.ofNat 7 (w p)) = Fin.ofNat 7 (sn xs w) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sf_cons,sn_cons,ih]
    apply Fin.ext
    rw [Fin.val_add]
    change ((w a)%7+(sn xs w)%7)%7 = (w a+sn xs w)%7
    exact (Nat.add_mod (w a) (sn xs w) 7).symm

theorem rowPts_perm : ∀ y : F, (rowPts y).Perm (pts.filter (fun p => decide (p.2=y))) := by decide

theorem row_indicator (w : Point → Nat) (y : F) :
    rowMass w y = sn pts (fun p => if p.2=y then w p else 0) := by
  calc
    _ = sn (rowPts y) w := (sn_map fs (fun x => (x,y)) w).symm
    _ = sn (pts.filter (fun p => decide (p.2=y))) w := sn_perm (rowPts_perm y) w
    _ = _ := by rw [sn_filter]; apply sn_congr; intro p _; by_cases h : p.2=y <;> simp [h]

theorem line_indicator (w : Point → Nat) (t a : F) :
    natLine w t a = sn pts (fun p => if lin t p=a then w p else 0) := by
  unfold natLine linePts
  rw [sn_filter]
  apply sn_congr
  intro p _
  by_cases h : lin t p=a <;> simp [h]

theorem field_line_val (w : Point → Nat) (t a : F) :
    (lineSum (res w) t a).val = natLine w t a % 7 := by
  have h : lineSum (res w) t a = sf (linePts t a) (res w) := by
    unfold lineSum linePts
    rw [sf_filter]
    apply sf_congr
    intro p _
    by_cases h : lin t p=a <;> simp [h]
  rw [h]
  change (sf (linePts t a) (fun p => Fin.ofNat 7 (w p))).val = _
  rw [sf_ofNat]
  rfl

theorem field_regular (w : Point → Nat) (h : congruent w) : regular (res w) := by
  intro t a
  apply Fin.ext
  rw [field_line_val,field_line_val,h.2 t a]

theorem mass_pts (w : Point → Nat) : sn pts w = sn fs (rowMass w) := by
  unfold pts
  rw [sn_flatMap]
  have he : sn fs (fun x => sn (fs.map (fun y => (x,y))) w) = sn fs (fun x => sn fs (fun y => w (x,y))) := by
    apply sn_congr
    intro x _
    rw [sn_map]
  rw [he,sn_swap]
  rfl

theorem line_mass (w : Point → Nat) (t : F) : sn fs (natLine w t) = sn pts w := by
  have he : sn fs (natLine w t) = sn fs (fun a => sn pts (fun p => if lin t p=a then w p else 0)) := by
    apply sn_congr
    intro a _
    exact line_indicator w t a
  rw [he,sn_swap]
  apply sn_congr
  intro p _
  calc
    _ = sn fs (fun a => if a=lin t p then w p else 0) := by
      apply sn_congr
      intro a _
      by_cases h : a=lin t p
      · rw [if_pos h.symm,if_pos h]
      · rw [if_neg (Ne.symm h),if_neg h]
    _ = w p := sn_single fs fs_nodup (lin t p) (mem_fs _) _

theorem radial_incidence : ∀ x y : F,
    (if y=0 then 1 else 0) + sn fs (fun t => if lin t (x,y)=0 then 1 else 0) =
      1 + (if (x,y)=(0,0) then 7 else 0) := by decide

theorem radial_total (w : Point → Nat) :
    rowMass w 0 + sn fs (fun t => natLine w t 0) = sn pts w + 7*w (0,0) := by
  have he : sn fs (fun t => natLine w t 0) = sn fs (fun t => sn pts (fun p => if lin t p=0 then w p else 0)) := by
    apply sn_congr
    intro t _
    exact line_indicator w t 0
  rw [row_indicator w 0,he,sn_swap,←sn_add]
  calc
    _ = sn pts (fun p => w p + (if p=(0,0) then 7*w (0,0) else 0)) := by
      apply sn_congr
      intro p _
      have h : sn fs (fun t => if lin t p=0 then w p else 0) = w p * sn fs (fun t => if lin t p=0 then 1 else 0) := by
        rw [←sn_mul]
        apply sn_congr
        intro t _
        by_cases h : lin t p=0 <;> simp [h]
      rw [h]
      have hh := radial_incidence p.1 p.2
      have he : (if p.2=0 then w p else 0) = w p * (if p.2=0 then 1 else 0) := by by_cases h : p.2=0 <;> simp [h]
      rw [he,←Nat.mul_add,hh,Nat.mul_add]
      by_cases h0 : p=(0,0) <;> simp [h0,Nat.mul_comm]
    _ = _ := by rw [sn_add,sn_single pts pts_nodup (0,0) (mem_pts _)]

theorem row_lower (w : Point → Nat) (hcon : congruent w) (hm : sn fs (rowMass w)=28)
    (hc : w (0,0)=6) : 7 ≤ rowMass w 0 := by
  have h := row_term w 0 0
  by_cases h7 : 7 ≤ rowMass w 0
  · exact h7
  · have h6 : rowMass w 0=6 := by omega
    have hb : sn fs (fun _ => 6) ≤ sn fs (rowMass w) := by
      apply sn_mono
      intro y _
      have hh := hcon.1 y
      omega
    rw [sn_const,hm] at hb
    have hlen : fs.length=7 := by decide
    rw [hlen] at hb
    omega

theorem line_lower (w : Point → Nat) (hcon : congruent w) (hm : sn fs (rowMass w)=28)
    (hc : w (0,0)=6) (t : F) : 7 ≤ natLine w t 0 := by
  have hmem : (0,0) ∈ linePts t 0 := by
    unfold linePts
    apply List.mem_filter.mpr
    refine ⟨mem_pts _, ?_⟩
    simp [lin,fmz,fza]
  have h := sn_term (linePts t 0) w (0,0) hmem
  change w (0,0) ≤ natLine w t 0 at h
  by_cases h7 : 7 ≤ natLine w t 0
  · exact h7
  · have h6 : natLine w t 0=6 := by omega
    have hb : sn fs (fun _ => 6) ≤ sn fs (natLine w t) := by
      apply sn_mono
      intro a _
      have hh := hcon.2 t a
      omega
    rw [sn_const,line_mass,mass_pts,hm] at hb
    have hlen : fs.length=7 := by decide
    rw [hlen] at hb
    omega

def rotate (t : F) (p : Point) : Point := (p.2-t*p.1,p.1)
def inv (s : F) : F := pow s 5

theorem rotated_row_perm : ∀ t y : F, ((rowPts y).map (rotate t)).Perm (linePts t y) := by decide
theorem rotated_zero_perm : ∀ t a : F, ((linePts 0 a).map (rotate t)).Perm (rowPts a) := by decide
theorem rotated_nonzero_perm : ∀ t s a : F, s≠0 →
    ((linePts s a).map (rotate t)).Perm (linePts (t+inv s) (a*inv s)) := by decide
theorem rotate_origin : ∀ t : F, rotate t (0,0)=(0,0) := by decide

def rotated (w : Point → Nat) (t : F) : Point → Nat := fun p => w (rotate t p)

theorem rotated_row (w : Point → Nat) (t y : F) : rowMass (rotated w t) y = natLine w t y := by
  calc
    _ = sn ((rowPts y).map (rotate t)) w := by
      rw [sn_map]
      unfold rowPts
      rw [sn_map]
      rfl
    _ = _ := sn_perm (rotated_row_perm t y) w

theorem rotated_line_zero (w : Point → Nat) (t a : F) : natLine (rotated w t) 0 a = rowMass w a := by
  calc
    _ = sn ((linePts 0 a).map (rotate t)) w := by rw [sn_map]; rfl
    _ = sn (rowPts a) w := sn_perm (rotated_zero_perm t a) w
    _ = _ := by unfold rowPts; rw [sn_map]; rfl

theorem rotated_line_nonzero (w : Point → Nat) (t s a : F) (hs : s≠0) :
    natLine (rotated w t) s a = natLine w (t+inv s) (a*inv s) := by
  calc
    _ = sn ((linePts s a).map (rotate t)) w := by rw [sn_map]; rfl
    _ = _ := sn_perm (rotated_nonzero_perm t s a hs) w

theorem rotated_congruent (w : Point → Nat) (t : F) (h : congruent w) : congruent (rotated w t) := by
  constructor
  · intro y
    rw [rotated_row,rotated_row,h.2 t y]
  · intro s a
    by_cases hs : s=0
    · subst s; rw [rotated_line_zero,rotated_line_zero,h.1 a]
    · rw [rotated_line_nonzero w t s a hs,rotated_line_nonzero w t s 0 hs,fzm,h.2 (t+inv s) (a*inv s)]

-- Full projected-plane obstruction: no favorable-direction hypothesis.
theorem no_plane_mass28 (w : Point → Nat) (hcon : congruent w)
    (hm : sn fs (rowMass w)=28) (hc : w (0,0)=6) : False := by
  have hl := row_lower w hcon hm hc
  by_cases h8 : rowMass w 0 ≤ 8
  · have hr : rowMass w 0=7 ∨ rowMass w 0=8 := by omega
    exact no_projected_fiber w (field_regular w hcon) hm hc hr hcon.1
  · have ht : ∃ t : F, natLine w t 0 ≤ 8 := by
      classical
      by_cases hex : ∃ t : F, natLine w t 0 ≤ 8
      · exact hex
      · have hb : sn fs (fun _ => 9) ≤ sn fs (fun t => natLine w t 0) := by
          apply sn_mono
          intro t _
          by_cases h : natLine w t 0 ≤ 8
          · exact False.elim (hex ⟨t,h⟩)
          · omega
        rw [sn_const] at hb
        have hlen : fs.length=7 := by decide
        rw [hlen] at hb
        have hr := radial_total w
        rw [mass_pts,hm,hc] at hr
        omega
    obtain ⟨t,ht⟩ := ht
    have ht7 := line_lower w hcon hm hc t
    let v := rotated w t
    have hvc : congruent v := rotated_congruent w t hcon
    have hvm : sn fs (rowMass v)=28 := by
      calc
        _ = sn fs (natLine w t) := sn_congr (fun y _ => rotated_row w t y)
        _ = _ := by rw [line_mass,mass_pts,hm]
    have hv0 : v (0,0)=6 := by dsimp [v,rotated]; rw [rotate_origin,hc]
    have hvr : rowMass v 0=7 ∨ rowMass v 0=8 := by
      dsimp [v]; rw [rotated_row]; omega
    exact no_projected_fiber v (field_regular v hvc) hvm hv0 hvr hvc.1

#print axioms mon_mom
#print axioms prod_mom
#print axioms separator
#print axioms rowMoment_affine
#print axioms no_projected_fiber
#print axioms no_plane_mass28
end Affine57Hole21
