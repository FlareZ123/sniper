import Std
namespace MarkerResidual85
abbrev Word := List Bool
abbrev Code := List Word

def Good (C : Code) (xs : List Word) : Prop := ∀ w ∈ xs, w ∈ C

def UD (C : Code) : Prop := ∀ xs ys, Good C xs → Good C ys → xs.flatten = ys.flatten → xs = ys

def Step (C : Code) (r s : Word) : Prop :=
  ∃ w ∈ C, r = w ++ s ∨ w = r ++ s

def Start (C : Code) (r : Word) : Prop :=
  ∃ u ∈ C, ∃ v ∈ C, u ≠ v ∧ v = u ++ r

inductive Path (R : Word → Word → Prop) : Word → Word → Prop
  | nil (x) : Path R x x
  | cons {x y z} : R x y → Path R y z → Path R x z

theorem Path.mono {R S : Word → Word → Prop} (h : ∀ x y, R x y → S x y)
    {x y} (p : Path R x y) : Path S x y := by
  induction p with
  | nil x => exact .nil x
  | cons e p ih => exact .cons (h _ _ e) ih

theorem good_append {C : Code} {xs ys : List Word} : Good C (xs++ys) ↔ Good C xs ∧ Good C ys := by
  constructor
  · intro h; exact ⟨fun w hw => h w (List.mem_append.mpr (Or.inl hw)),fun w hw => h w (List.mem_append.mpr (Or.inr hw))⟩
  · intro ⟨h1,h2⟩ w hw; exact (List.mem_append.mp hw).elim (h1 w) (h2 w)

def Witness (C : Code) (r : Word) : Prop :=
  ∃ xs ys, Good C xs ∧ Good C ys ∧ xs.head? ≠ ys.head? ∧
    xs.head?.isSome = true ∧ ys.head?.isSome = true ∧ xs.flatten ++ r = ys.flatten

theorem start_witness {C : Code} {r : Word} (h : Start C r) : Witness C r := by
  obtain ⟨u,hu,v,hv,hn,he⟩ := h
  exact ⟨[u],[v],by simpa [Good] using hu,by simpa [Good] using hv,by simpa using hn,by simp,by simp,by simpa using he.symm⟩

theorem step_witness {C : Code} {r s : Word} (hr : Witness C r) (hs : Step C r s) : Witness C s := by
  obtain ⟨xs,ys,hx,hy,hn,hxs,hys,he⟩ := hr
  obtain ⟨w,hw,hh⟩ := hs
  have hgood : Good C (xs++[w]) := good_append.mpr ⟨hx,by simpa [Good] using hw⟩
  have hd : (xs++[w]).head? = xs.head? := by
    cases xs with
    | nil => simp at hxs
    | cons x xs => rfl
  rcases hh with hh|hh
  · refine ⟨xs++[w],ys,hgood,hy,by simpa [hd] using hn,by simpa [hd] using hxs,hys,?_⟩
    simpa [List.flatten_append,List.append_assoc,hh] using he
  · refine ⟨ys,xs++[w],hy,hgood,by simpa [hd] using Ne.symm hn,hys,by simpa [hd] using hxs,?_⟩
    simp [List.flatten_append,hh,← List.append_assoc,he]

theorem path_witness {C : Code} {r s : Word} (hr : Witness C r) (p : Path (Step C) r s) : Witness C s := by
  induction p with
  | nil x => exact hr
  | cons e p ih => exact ih (step_witness hr e)

theorem witness_nil_not_ud {C : Code} (h : Witness C []) : ¬ UD C := by
  obtain ⟨xs,ys,hx,hy,hn,_,_,he⟩ := h
  intro hud
  have hxy := hud xs ys hx hy (by simpa using he)
  exact hn (congrArg List.head? hxy)

/-- An equal pair of remaining literal strings admits residual cancellation. -/
theorem consume {C : Code} (hn : ∀ w ∈ C, w ≠ []) (r : Word) (xs ys : List Word)
    (hx : Good C xs) (hy : Good C ys) (he : r ++ xs.flatten = ys.flatten) :
    Path (Step C) r [] := by
  by_cases hr : r=[]
  · subst r; exact .nil []
  cases ys with
  | nil => simp [List.append_eq_nil_iff] at he; exact (hr he.1).elim
  | cons w ws =>
    have hw : w ∈ C := hy w (by simp)
    have hws : Good C ws := by intro v hv; exact hy v (by simp [hv])
    rw [List.flatten_cons,List.append_eq_append_iff] at he
    rcases he with ⟨s,hs,hh⟩|⟨s,hs,hh⟩
    · exact .cons ⟨w,hw,Or.inr hs⟩ (consume hn s ws xs hws hx hh.symm)
    · exact .cons ⟨w,hw,Or.inl hs⟩ (consume hn s xs ws hx hws hh.symm)
termination_by xs.length + ys.length

theorem flatten_nil {C : Code} (hn : ∀ w ∈ C, w ≠ []) {xs : List Word} (hx : Good C xs)
    (he : xs.flatten=[]) : xs=[] := by
  cases xs with
  | nil => rfl
  | cons w ws =>
    rw [List.flatten_cons,List.append_eq_nil_iff] at he
    exact (hn w (hx w (by simp)) he.1).elim

theorem collision_path {C : Code} (hn : ∀ w ∈ C, w ≠ []) (xs ys : List Word)
    (hx : Good C xs) (hy : Good C ys) (hne : xs ≠ ys) (he : xs.flatten = ys.flatten) :
    ∃ r, Start C r ∧ Path (Step C) r [] := by
  cases xs with
  | nil => exact (hne (flatten_nil hn hy he.symm).symm).elim
  | cons u us =>
    cases ys with
    | nil => exact (hne (flatten_nil hn hx he)).elim
    | cons v vs =>
      have hu : u ∈ C := hx u (by simp)
      have hv : v ∈ C := hy v (by simp)
      have hus : Good C us := by intro w hw; exact hx w (by simp [hw])
      have hvs : Good C vs := by intro w hw; exact hy w (by simp [hw])
      by_cases huv : u=v
      · subst v
        have he' : us.flatten=vs.flatten := by simpa using he
        exact collision_path hn us vs hus hvs (by intro h; exact hne (by simp [h])) he'
      · rw [List.flatten_cons,List.flatten_cons,List.append_eq_append_iff] at he
        rcases he with ⟨r,hr,ht⟩|⟨r,hr,ht⟩
        · exact ⟨r,⟨u,hu,v,hv,huv,hr⟩,consume hn r vs us hvs hus ht.symm⟩
        · exact ⟨r,⟨v,hv,u,hu,Ne.symm huv,hr⟩,consume hn r us vs hus hvs ht.symm⟩
termination_by xs.length+ys.length

theorem ud_iff_no_path (C : Code) (hn : ∀ w ∈ C, w ≠ []) :
    UD C ↔ ¬ ∃ r, Start C r ∧ Path (Step C) r [] := by
  constructor
  · intro hud ⟨r,hs,hp⟩
    exact witness_nil_not_ud (path_witness (start_witness hs) hp) hud
  · intro hnpath xs ys hx hy he
    by_cases hne : xs=ys
    · exact hne
    · exact (hnpath (collision_path hn xs ys hx hy hne he)).elim

def marker (h : Nat) : Word := List.replicate h true

def Jump (h : Nat) (r s : Word) : Prop := r ≠ [] ∧ r.length<h ∧ r++s=marker h

def HasB (C : Code) : Prop := ∀ w ∈ C, false ∈ w

def LenBound (C : Code) (h : Nat) : Prop := ∀ w ∈ C, w.length≤h

theorem marker_no_b (h : Nat) : false ∉ marker h := by simp [marker]

theorem hasB_nonempty {C : Code} (hb : HasB C) : ∀ w ∈ C, w ≠ [] := by
  intro w hw he
  have h := hb w hw
  simp [he] at h

theorem start_augmented {C : Code} {h : Nat} (hb : HasB C) (hl : LenBound C h) (r : Word) :
    Start (marker h :: C) r ↔ Start C r := by
  constructor
  · intro ⟨u,hu,v,hv,hn,he⟩
    simp only [List.mem_cons] at hu hv
    rcases hu with hu|hu <;> rcases hv with hv|hv
    · exact (hn (hu.trans hv.symm)).elim
    · subst u
      have hh := hl v hv
      have hlen := congrArg List.length he
      simp [marker] at hlen
      have hr : r=[] := List.length_eq_zero_iff.mp (by omega)
      have hnot := hb v hv
      rw [he,hr,List.append_nil] at hnot
      exact (marker_no_b h hnot).elim
    · have hnot : false ∈ u ++ r := List.mem_append.mpr (Or.inl (hb u hu))
      rw [←he,hv] at hnot
      exact (marker_no_b h hnot).elim
    · exact ⟨u,hu,v,hv,hn,he⟩
  · intro ⟨u,hu,v,hv,hn,he⟩
    exact ⟨u,List.mem_cons.mpr (Or.inr hu),v,List.mem_cons.mpr (Or.inr hv),hn,he⟩

theorem start_len_lt {C : Code} {h : Nat} (hn : ∀ w ∈ C, w ≠ []) (hl : LenBound C h)
    {r : Word} (hs : Start C r) : r.length<h := by
  obtain ⟨u,hu,v,hv,_,he⟩ := hs
  have hpos : 0<u.length := by simpa [List.length_pos_iff] using hn u hu
  have hlen := congrArg List.length he
  simp only [List.length_append] at hlen
  have := hl v hv
  omega

theorem step_len_lt {C : Code} {h : Nat} (hn : ∀ w ∈ C, w ≠ []) (hl : LenBound C h)
    {r s : Word} (hr : r ≠ []) (hrl : r.length<h) (hs : Step C r s) : s.length<h := by
  obtain ⟨w,hw,he⟩ := hs
  have hwpos : 0<w.length := by simpa [List.length_pos_iff] using hn w hw
  have hrpos : 0<r.length := by simpa [List.length_pos_iff] using hr
  have hh := hl w hw
  rcases he with e|e
  · have eq := congrArg List.length e; simp only [List.length_append] at eq; omega
  · have eq := congrArg List.length e; simp only [List.length_append] at eq; omega

theorem jump_powers {h : Nat} {r s : Word} : Jump h r s ↔
    ∃ i, 0<i ∧ i<h ∧ r=marker i ∧ s=marker (h-i) := by
  constructor
  · intro ⟨hr,hlen,he⟩
    have hp : 0<r.length := by simpa [List.length_pos_iff] using hr
    have hl := congrArg List.length he
    simp [marker] at hl
    have hall : ∀ x ∈ r++s, x=true := by
      intro x hx
      rw [he] at hx
      simpa [marker] using (List.mem_replicate.mp hx).2
    refine ⟨r.length,hp,hlen,?_,?_⟩
    · exact List.eq_replicate_of_mem (fun x hx=>hall x (List.mem_append.mpr (Or.inl hx)))
    · have hrep := List.eq_replicate_of_mem (fun x hx=>hall x (List.mem_append.mpr (Or.inr hx)))
      have hs : s.length=h-r.length := by omega
      simpa [marker,hs] using hrep
  · intro ⟨i,hi,hih,hr,hs⟩
    rw [hr,hs]
    refine ⟨by simp [marker, Nat.ne_of_gt hi],by simpa [marker] using hih,?_⟩
    apply List.eq_replicate_iff.mpr
    constructor
    · simp [marker]; omega
    · simp [marker]

theorem step_augmented {C : Code} {h : Nat} {r s : Word} (hr : r ≠ []) (hl : r.length<h) :
    Step (marker h :: C) r s ↔ Step C r s ∨ Jump h r s := by
  constructor
  · intro ⟨w,hw,he⟩
    rcases List.mem_cons.mp hw with rfl|hw
    · rcases he with he|he
      · have hh := congrArg List.length he
        simp [marker] at hh
        omega
      · exact Or.inr ⟨hr,hl,he.symm⟩
    · exact Or.inl ⟨w,hw,he⟩
  · intro he
    rcases he with ⟨w,hw,he⟩|⟨_,_,he⟩
    · exact ⟨w,List.mem_cons.mpr (Or.inr hw),he⟩
    · exact ⟨marker h,by simp,Or.inr he.symm⟩

theorem path_augmented {C : Code} {h : Nat} (hp : 0<h) (hb : HasB C) (hl : LenBound C h)
    {r z : Word} (hr : r.length<h) (p : Path (Step (marker h :: C)) r z) (hz : z=[]) :
    Path (fun x y=>Step C x y ∨ Jump h x y) r [] := by
  induction p with
  | nil x => subst x; exact .nil []
  | @cons x y z e p ih =>
    by_cases hx : x=[]
    · subst x; exact .nil []
    have hna : ∀ w ∈ marker h :: C, w ≠ [] := by
      intro w hw
      rcases List.mem_cons.mp hw with rfl|hw
      · simp [marker,Nat.ne_of_gt hp]
      · exact hasB_nonempty hb w hw
    have hla : LenBound (marker h :: C) h := by
      intro w hw
      rcases List.mem_cons.mp hw with rfl|hw
      · simp [marker]
      · exact hl w hw
    exact .cons ((step_augmented hx hr).mp e) (ih (step_len_lt hna hla hx hr e) hz)

theorem exact_jump_test (C : Code) (h : Nat) (hp : 0<h) (hb : HasB C) (hl : LenBound C h) :
    UD (marker h::C) ↔ ¬∃ r, Start C r ∧ Path (fun x y=>Step C x y ∨ Jump h x y) r [] := by
  have hna : ∀ w ∈ marker h :: C, w ≠ [] := by
    intro w hw
    rcases List.mem_cons.mp hw with rfl|hw
    · simp [marker,Nat.ne_of_gt hp]
    · exact hasB_nonempty hb w hw
  rw [ud_iff_no_path _ hna]
  constructor
  · intro hnone ⟨r,hs,p⟩
    apply hnone
    refine ⟨r,(start_augmented hb hl r).mpr hs,p.mono ?_⟩
    intro x y he
    rcases he with ⟨w,hw,he⟩|⟨_,_,he⟩
    · exact ⟨w,List.mem_cons.mpr (Or.inr hw),he⟩
    · exact ⟨marker h,by simp,Or.inr he.symm⟩
  · intro hnone ⟨r,hs,p⟩
    have hs' := (start_augmented hb hl r).mp hs
    exact hnone ⟨r,hs',path_augmented hp hb hl (start_len_lt (hasB_nonempty hb) hl hs') p rfl⟩

#print axioms ud_iff_no_path
#print axioms start_augmented
#print axioms jump_powers
#print axioms step_augmented
#print axioms exact_jump_test
end MarkerResidual85
