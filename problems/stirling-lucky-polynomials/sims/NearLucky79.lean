import Std

namespace NearLucky79

inductive Car where | L | U | H deriving DecidableEq, Repr
open Car

def mask (w : List Car) : List Bool := w.map (fun x => x == L)
def paint (w : List Bool) : List Car := w.map (fun b => if b then L else H)
def us (w : List Car) : Nat := w.count U

inductive Reach : List Car → Prop where
  | nil : Reach []
  | a (p s : List Car) : Reach (p ++ s) → H ∉ p → Reach (p ++ [L,H] ++ s)
  | b (p q r : List Car) : Reach (p ++ [H] ++ q ++ r) → H ∉ p →
      Reach (p ++ [U] ++ q ++ [H,H] ++ r)

def walk : Int → List Bool → Prop
  | h, [] => h = 0
  | h, b :: bs => 0 ≤ h ∧ walk (h + if b then 1 else -1) bs

def Dyck (w : List Bool) : Prop := walk 0 w

theorem walk_nonneg (h : Int) (w : List Bool) (hw : walk h w) : 0 ≤ h := by
  cases w with
  | nil => simp [walk] at hw; omega
  | cons b bs => exact hw.1

theorem walk_insert (p s : List Bool) (h : Int) :
    walk h (p ++ s) → walk h (p ++ [true,false] ++ s) := by
  induction p generalizing h with
  | nil =>
    intro hw
    simp only [List.nil_append] at hw ⊢
    have hn := walk_nonneg h s hw
    simp only [List.cons_append, List.nil_append, walk, ite_true, Bool.false_eq_true, ite_false]
    have he : h + 1 + (-1) = h := by omega
    rw [he]
    exact ⟨hn, by omega, hw⟩
  | cons a p ih =>
    intro hw
    exact ⟨hw.1, ih _ hw.2⟩

theorem walk_remove (p s : List Bool) (h : Int) :
    walk h (p ++ [true,false] ++ s) → walk h (p ++ s) := by
  induction p generalizing h with
  | nil =>
    intro hw
    simp only [List.nil_append, List.cons_append, walk, ite_true, Bool.false_eq_true, ite_false] at hw
    have he : h + 1 + (-1) = h := by omega
    rw [he] at hw
    simpa using hw.2.2
  | cons a p ih =>
    intro hw
    exact ⟨hw.1, ih _ hw.2⟩

@[simp] theorem mask_append (p q : List Car) : mask (p++q) = mask p ++ mask q := by simp [mask]
@[simp] theorem paint_append (p q : List Bool) : paint (p++q) = paint p ++ paint q := by simp [paint]
@[simp] theorem us_append (p q : List Car) : us (p++q) = us p + us q := by simp [us, List.count_append]
@[simp] theorem mask_LH : mask [L,H] = [true,false] := rfl
@[simp] theorem mask_HH : mask [H,H] = [false,false] := rfl
@[simp] theorem mask_U : mask [U] = [false] := rfl
@[simp] theorem mask_H : mask [H] = [false] := rfl
@[simp] theorem us_LH : us [L,H] = 0 := rfl
@[simp] theorem us_HH : us [H,H] = 0 := rfl
@[simp] theorem us_U : us [U] = 1 := rfl
@[simp] theorem us_H : us [H] = 0 := rfl

@[simp] theorem mask_cons_L (s : List Car) : mask (L::s) = true :: mask s := rfl
@[simp] theorem mask_cons_U (s : List Car) : mask (U::s) = false :: mask s := rfl
@[simp] theorem mask_cons_H (s : List Car) : mask (H::s) = false :: mask s := rfl
@[simp] theorem us_cons_L (s : List Car) : us (L::s) = us s := rfl
@[simp] theorem us_cons_H (s : List Car) : us (H::s) = us s := rfl
@[simp] theorem us_cons_U (s : List Car) : us (U::s) = us s + 1 := by simp [us]

-- A prefix not containing H cannot pass either H of the distinguished pair.
theorem split_before_H {p s a b : List Car} (he : p++s = a++[H,H]++b) (hn : H ∉ p) :
    ∃ t, a = p++t ∧ s = t++[H,H]++b := by
  induction p generalizing s a with
  | nil => exact ⟨a, rfl, by simpa using he⟩
  | cons x p ih =>
    cases a with
    | nil =>
      simp at he
      have hx : x = H := he.1
      exact False.elim (hn (by simp [hx]))
    | cons y a =>
      simp only [List.cons_append, List.cons.injEq] at he
      have hp : H ∉ p := fun hm => hn (List.mem_cons_of_mem _ hm)
      obtain ⟨t, ht, hs⟩ := ih he.2 hp
      exact ⟨t, by simp [he.1, ht], hs⟩

-- Zero B steps give a Dyck mask. Exactly one B step leaves a distinguished
-- adjacent HH pair, preceded by its consumed U, whose removal leaves Dyck.
theorem normal_necessary {w : List Car} (hr : Reach w) :
    (us w = 0 → Dyck (mask w)) ∧
    (us w = 1 → ∃ p q, w = p++[H,H]++q ∧ U ∈ p ∧ Dyck (mask (p++q))) := by
  induction hr with
  | nil => constructor <;> simp [us, mask, Dyck, walk]
  | a p s hR hn ih =>
    constructor
    · intro hz
      have h0 : us (p++s) = 0 := by simpa using hz
      have hD := ih.1 h0
      simpa [Dyck] using walk_insert (mask p) (mask s) 0 (by simpa [Dyck] using hD)
    · intro hz
      have h1 : us (p++s) = 1 := by simpa using hz
      obtain ⟨a,b,he,hu,hd⟩ := ih.2 h1
      obtain ⟨t,ha,hs⟩ := split_before_H he hn
      refine ⟨p++[L,H]++t,b,?_,?_,?_⟩
      · rw [hs]; simp [List.append_assoc]
      · rw [ha] at hu
        simp only [List.mem_append] at hu ⊢
        exact hu.elim (fun h => Or.inl (Or.inl h)) Or.inr
      · rw [ha] at hd
        have hd' : walk 0 (mask p ++ (mask t ++ mask b)) := by simpa [Dyck,List.append_assoc] using hd
        simpa [Dyck,List.append_assoc] using walk_insert (mask p) (mask t ++ mask b) 0 hd'
  | b p q r hR hn ih =>
    constructor
    · simp
    · intro hz
      have h0 : us (p++[H]++q++r) = 0 := by simp at hz ⊢; omega
      have hd := ih.1 h0
      refine ⟨p++[U]++q,r,?_,?_,?_⟩
      · rfl
      · simp
      · simpa [Dyck,List.append_assoc] using hd

-- First down-step of a nonempty Dyck path has a nonempty up-run.
theorem split_down (w : List Bool) (h : Int) (hw : walk h w) (hp : 0 < h) :
    ∃ k q, w = List.replicate k true ++ false :: q := by
  induction w generalizing h with
  | nil => simp [walk] at hw; omega
  | cons b bs ih =>
    cases b with
    | false => exact ⟨0,bs,rfl⟩
    | true =>
      have hn : walk (h+1) bs := by simpa [walk] using hw.2
      obtain ⟨k,q,he⟩ := ih _ hn (by omega)
      exact ⟨k+1,q,by simp [he,List.replicate_succ]⟩

theorem first_peak (w : List Bool) (hw : Dyck w) (hn : w ≠ []) :
    ∃ k q, w = List.replicate k true ++ [true,false] ++ q := by
  cases w with
  | nil => contradiction
  | cons b bs =>
    cases b with
    | false =>
      have hbad : walk (-1) bs := by simpa [Dyck,walk] using hw.2
      have := walk_nonneg (-1) bs hbad
      omega
    | true =>
      have h1 : walk 1 bs := by simpa [Dyck,walk] using hw.2
      obtain ⟨k,q,he⟩ := split_down bs 1 h1 (by omega)
      refine ⟨k,q,?_⟩
      rw [he]
      simp only [List.append_assoc, List.cons_append, List.nil_append]
      have hrep : true :: List.replicate k true = List.replicate k true ++ [true] := by
        rw [← List.replicate_succ, List.replicate_succ']
      calc
        true :: (List.replicate k true ++ false :: q) = (true :: List.replicate k true) ++ false :: q := rfl
        _ = List.replicate k true ++ true :: false :: q := by rw [hrep]; simp

@[simp] theorem paint_true_replicate (k : Nat) : paint (List.replicate k true) = List.replicate k L := by simp [paint, List.map_replicate]

theorem dyck_reach (w : List Bool) (hw : Dyck w) : Reach (paint w) := by
  by_cases hn : w = []
  · subst w; exact Reach.nil
  · obtain ⟨k,q,he⟩ := first_peak w hw hn
    have hd : Dyck (List.replicate k true ++ q) := by
      rw [he] at hw
      exact walk_remove (List.replicate k true) q 0 hw
    have hlen : (List.replicate k true ++ q).length < w.length := by simp [he]; omega
    have hr := dyck_reach (List.replicate k true ++ q) hd
    have hr' : Reach (List.replicate k L ++ paint q) := by simpa using hr
    rw [he]
    simp only [paint_append, paint_true_replicate]
    exact Reach.a _ _ hr' (by simp)
termination_by w.length

@[simp] theorem mask_paint (w : List Bool) : mask (paint w) = w := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [paint, mask] at ih ⊢ <;> exact ih

@[simp] theorem us_paint (w : List Bool) : us (paint w) = 0 := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simpa [paint] using ih

@[simp] theorem paint_cons_false (w : List Bool) : paint (false::w) = H :: paint w := rfl
@[simp] theorem paint_cons_true (w : List Bool) : paint (true::w) = L :: paint w := rfl
@[simp] theorem us_replicate_L (k : Nat) : us (List.replicate k L) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simpa [List.replicate_succ] using ih
@[simp] theorem mask_replicate_L (k : Nat) : mask (List.replicate k L) = List.replicate k true := by simp [mask,List.map_replicate]

theorem first_false (p : List Bool) (hf : false ∈ p) :
    ∃ k q, p = List.replicate k true ++ [false] ++ q := by
  induction p with
  | nil => simp at hf
  | cons b p ih =>
    cases b with
    | false => exact ⟨0,p,rfl⟩
    | true =>
      have hp : false ∈ p := by simpa using hf
      obtain ⟨k,q,he⟩ := ih hp
      exact ⟨k+1,q,by simp [he,List.replicate_succ]⟩

-- Equivalence, over every finite mask, not a bounded census.
theorem one_unlucky_normal_form (m : List Bool) :
    (∃ w, Reach w ∧ us w = 1 ∧ mask w = m) ↔
    (∃ p q, m = p++[false,false]++q ∧ false ∈ p ∧ Dyck (p++q)) := by
  constructor
  · rintro ⟨w,hr,hu,hm⟩
    obtain ⟨p,q,he,hU,hd⟩ := (normal_necessary hr).2 hu
    refine ⟨mask p,mask q,?_,?_,?_⟩
    · rw [← hm,he]; simp
    · exact List.mem_map.mpr ⟨U,hU,rfl⟩
    · simpa using hd
  · rintro ⟨p,q,hm,hf,hd⟩
    obtain ⟨k,t,hp⟩ := first_false p hf
    have hr := dyck_reach (p++q) hd
    rw [hp] at hr
    have hr' : Reach (List.replicate k L ++ [H] ++ paint t ++ paint q) := by simpa using hr
    let w := List.replicate k L ++ [U] ++ paint t ++ [H,H] ++ paint q
    have hR : Reach w := Reach.b _ _ _ hr' (by simp)
    refine ⟨w,hR,?_,?_⟩
    · simp [w]
    · rw [hm,hp]
      simp [w]

-- A path with specified endpoint (including nonnegativity at the endpoint).
def step (b : Bool) : Int := if b then 1 else -1
def path : Int → Int → List Bool → Prop
  | h,t,[] => h=t ∧ 0≤h
  | h,t,b::bs => 0≤h ∧ path (h+step b) t bs

theorem path_end_nonneg (h t : Int) (p : List Bool) (hp : path h t p) : 0 ≤ t := by
  induction p generalizing h with
  | nil => exact hp.1 ▸ hp.2
  | cons b p ih => exact ih _ hp.2

theorem path_prepend_walk (h t : Int) (p q : List Bool) (hp : path h t p) (hq : walk t q) :
    walk h (p++q) := by
  induction p generalizing h with
  | nil => simp only [path] at hp; simpa [hp.1] using hq
  | cons b p ih => exact ⟨hp.1, ih _ hp.2⟩

theorem walk_after_path (h t d : Int) (p q : List Bool) (hp : path h t p)
    (hw : walk (h+d) (p++q)) : walk (t+d) q := by
  induction p generalizing h with
  | nil => simp only [path] at hp; simpa [hp.1] using hw
  | cons b p ih =>
    have hw' : walk (h+d+step b) (p++q) := hw.2
    have he : h+d+step b = h+step b+d := by omega
    rw [he] at hw'
    exact ih _ hp.2 hw'

theorem walk_insert_two_down (h : Int) (p q : List Bool) (hw : walk h (p++q)) :
    walk (h+2) (p++[false,false]++q) := by
  induction p generalizing h with
  | nil =>
    have hq : walk h q := hw
    have hn := walk_nonneg h q hq
    have he : h+2+(-1)+(-1) = h := by omega
    simp only [List.nil_append,List.cons_append,walk,Bool.false_eq_true,ite_false]
    rw [he]
    exact ⟨by omega,by omega,hq⟩
  | cons b p ih =>
    have h' := ih _ hw.2
    have he : h+(if b then 1 else -1)+2 = h+2+(if b then 1 else -1) := by omega
    rw [he] at h'
    exact ⟨by have := hw.1; omega, h'⟩

-- The first step below the unshifted zero height. The shifted path ends
-- at zero, so such a step exists whenever the unshifted start is >= 0.
theorem first_drop (w : List Bool) (h : Int) (hn : 0≤h) (hw : walk (h+2) w) :
    ∃ p q, w = p++[false]++q ∧ path h 0 p := by
  induction w generalizing h with
  | nil => simp [walk] at hw; omega
  | cons b w ih =>
    by_cases hz : h+step b < 0
    · have hb : b = false := by cases b <;> simp [step] at hz ⊢ <;> omega
      have hh : h = 0 := by simp [step,hb] at hz; omega
      exact ⟨[],w,by simp [hb],⟨hh,hn⟩⟩
    · have hw' : walk (h+2+step b) w := hw.2
      have he : h+2+step b=h+step b+2 := by omega
      rw [he] at hw'
      obtain ⟨p,q,hpq,hp⟩ := ih _ (by omega) hw'
      exact ⟨b::p,q,by simp [hpq],⟨hn,hp⟩⟩

theorem path_remove_last (p : List Bool) (b : Bool) (h t : Int)
    (hp : path h t (p++[b])) : path h (t-step b) p := by
  induction p generalizing h with
  | nil =>
    have h0 := hp.1
    have he := hp.2.1
    exact ⟨by omega,h0⟩
  | cons a p ih => exact ⟨hp.1,ih _ hp.2⟩

theorem all_true_height (p : List Bool) (h t : Int) (hp : path h t p)
    (hn : false ∉ p) : h + (p.length : Int) = t := by
  induction p generalizing h with
  | nil => simpa [path] using hp.1
  | cons b p ih =>
    have hb : b = true := by cases b <;> simp_all
    have h' : false ∉ p := fun hm => hn (List.mem_cons_of_mem _ hm)
    have he := ih _ hp.2 h'
    simp [step,hb] at he
    simp; omega

-- Simple path criterion, with no reference to a rewrite history.
def Direct (w : List Bool) : Prop :=
    w.head? = some true ∧ walk 2 w ∧ ¬ ∃ r, w = [true,false,false,true] ++ r

theorem direct_to_normal {w : List Bool} (hd : Direct w) :
    ∃ p q, w = p++[false,false]++q ∧ false ∈ p ∧ Dyck (p++q) := by
  obtain ⟨p,q,he,hp⟩ := first_drop w 0 (by omega) hd.2.1
  have hpn : p ≠ [] := by intro h; rw [h] at he; rw [he] at hd; simp [Direct] at hd
  obtain ⟨p0,b,hpb⟩ : ∃ p0 b, p=p0++[b] := ⟨p.dropLast,p.getLast hpn,(List.dropLast_concat_getLast hpn).symm⟩
  rw [hpb] at hp he
  have hprev := path_remove_last p0 b 0 0 hp
  have hb : b = false := by
    cases b with
    | false => rfl
    | true => have := path_end_nonneg _ _ _ hprev; simp [step] at this
  subst b
  have hp0 : path 0 1 p0 := by simpa [step] using hprev
  have he' : w=p0++[false,false]++q := by simpa [List.append_assoc] using he
  have hq : walk 1 q := by
    have hw := hd.2.1
    rw [he'] at hw
    have hh := walk_after_path 0 1 2 p0 ([false,false]++q) hp0 (by simpa [List.append_assoc] using hw)
    exact hh.2.2
  by_cases hf : false ∈ p0
  · exact ⟨p0,q,he',hf,path_prepend_walk 0 1 p0 q hp0 hq⟩
  · have hh := all_true_height p0 0 1 hp0 hf
    have hlen : p0.length = 1 := by omega
    cases p0 with
    | nil => simp at hlen
    | cons a p0 =>
      have hap : a = true := by cases a <;> simp_all
      have hnil : p0 = [] := by simpa using hlen
      subst a; subst p0
      cases q with
      | nil => simp [walk] at hq
      | cons c q =>
        cases c with
        | true => exact False.elim (hd.2.2 ⟨q,by simpa using he'⟩)
        | false =>
          exact ⟨[true,false],q,by simpa using he',by simp,by simp [Dyck,walk] at hq ⊢; exact hq⟩

theorem normal_to_direct {w : List Bool}
    (hn : ∃ p q, w = p++[false,false]++q ∧ false ∈ p ∧ Dyck (p++q)) : Direct w := by
  obtain ⟨p,q,rfl,hf,hd⟩ := hn
  have hw := walk_insert_two_down 0 p q hd
  cases p with
  | nil => simp at hf
  | cons a p =>
    cases a with
    | false =>
      have hb : walk (-1) (p++q) := hd.2
      have := walk_nonneg (-1) _ hb
      omega
    | true =>
      refine ⟨rfl,hw,?_⟩
      rintro ⟨r,he⟩
      cases p with
      | nil => simp at hf
      | cons b p =>
        cases p with
        | nil => simp at he
        | cons c p =>
          cases b <;> cases c <;> simp at he
          have hb : walk (-1) (p++q) := hd.2.2.2
          have := walk_nonneg (-1) _ hb
          omega

theorem one_unlucky_direct (m : List Bool) :
    (∃ w, Reach w ∧ us w = 1 ∧ mask w = m) ↔ Direct m :=
  (one_unlucky_normal_form m).trans ⟨normal_to_direct,direct_to_normal⟩

theorem mask_length (w : List Car) : (mask w).length = w.length := by simp [mask]

theorem mask_luck (w : List Car) : (mask w).count true = w.count L := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [mask] at ih ⊢ <;> omega

theorem reach_size {w : List Car} (hr : Reach w) : w.length = 2 * (w.count L + us w) := by
  induction hr with
  | nil => rfl
  | a p s hR hn ih => simp [List.count_append] at ih ⊢; omega
  | b p q r hR hn ih => simp [List.count_append] at ih ⊢; omega

theorem near_max_lucky_iff (n : Nat) (hn : 1 ≤ n) (m : List Bool)
    (hlen : m.length = 2*n) (hk : m.count true = n-1) :
    (∃ w, Reach w ∧ mask w = m) ↔ Direct m := by
  rw [← one_unlucky_direct]
  constructor
  · rintro ⟨w,hr,hm⟩
    have hl := mask_length w
    have hc := mask_luck w
    have hs := reach_size hr
    rw [hm,hlen] at hl
    rw [hm,hk] at hc
    exact ⟨w,hr,by omega,hm⟩
  · rintro ⟨w,hr,hu,hm⟩
    exact ⟨w,hr,hm⟩

#print axioms near_max_lucky_iff
#print axioms direct_to_normal
#print axioms normal_to_direct
#print axioms one_unlucky_direct
#print axioms normal_necessary
#print axioms dyck_reach
#print axioms one_unlucky_normal_form
end NearLucky79
