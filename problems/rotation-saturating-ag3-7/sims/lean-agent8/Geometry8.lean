import Profile8
namespace RotationSaturating8

def allF := List.finRange 7
def allV := allF.flatMap (fun b => allF.map (b, ·))
def allPt := allF.flatMap (fun a => allV.map (a, ·))
def aff (a b t : F) : F := a + t*(b-a)
def lineV (p q : V) (t : F) : V := (aff p.1 q.1 t,aff p.2 q.2 t)
def lineP (p q : Pt) (t : F) : Pt := (aff p.1 q.1 t,lineV p.2 q.2 t)
def rotate (p : Pt) : Pt := (p.1,rot p.2)
def onRad (d : D) (p : V) : Bool := p != zero && det0 p (dir d)
def offRad (d : D) (p : V) : Bool := p == zero || !det0 p (dir d)
def radCount (d : D) (p q : V) := allF.countP (fun t => onRad d (lineV p q t))
def radBound (d : D) (p q : V) := if p != zero && q != zero && crossHit (dir d) p q then 1 else 0
def axisCount (p q : V) := allF.countP (fun t => lineV p q t == zero)
def axisBound (p q : V) := if axisHit p q then 1 else 0

theorem allF_mem (x : F) : x ∈ allF := List.mem_finRange x
theorem allV_mem (x : V) : x ∈ allV := by
  exact List.mem_flatMap.mpr ⟨x.1,allF_mem _,List.mem_map.mpr ⟨x.2,allF_mem _,Prod.eta _⟩⟩
theorem allPt_mem (x : Pt) : x ∈ allPt := by
  exact List.mem_flatMap.mpr ⟨x.1,allF_mem _,List.mem_map.mpr ⟨x.2,allV_mem _,Prod.eta _⟩⟩

-- Finite geometric identities for the actual field of order seven.
def radCheck (d : D) : Bool := allV.all (fun p => allV.all (fun q => !offRad d p || !offRad d q || decide (radCount d p q ≤ radBound d p q)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem radCheck_all : allDirs.all radCheck = true := by decide +kernel

theorem rad_count_le (d : D) (p q : V) (hp : offRad d p = true) (hq : offRad d q = true) : radCount d p q ≤ radBound d p q := by
  have h := List.all_eq_true.mp radCheck_all d (List.mem_finRange d)
  have h := List.all_eq_true.mp h p (allV_mem p)
  have h := List.all_eq_true.mp h q (allV_mem q)
  simpa [hp,hq] using h

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem axisCheck : allV.all (fun p => allV.all (fun q => p == zero || q == zero || decide (axisCount p q ≤ axisBound p q))) = true := by decide +kernel

theorem axis_count_le (p q : V) (hp : p ≠ zero) (hq : q ≠ zero) : axisCount p q ≤ axisBound p q := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp axisCheck p (allV_mem p)) q (allV_mem q)
  simpa [hp,hq] using h

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem affCheck : allF.all (fun a => allF.all (fun b => allF.all (fun t =>
    aff a b t == aff b a (1-t) && 2*aff a b t == aff (2*a) (2*b) t && 4*aff a b t == aff (4*a) (4*b) t &&
    (t != 0 || aff a b t == a) && (t != 1 || aff a b t == b) &&
    (b == 0 || aff 0 b t != 0 || t == 0)))) = true := by decide +kernel

theorem affFacts (a b t : F) : aff a b t = aff b a (1-t) ∧
    2*aff a b t = aff (2*a) (2*b) t ∧ 4*aff a b t = aff (4*a) (4*b) t ∧
    (t = 0 → aff a b t = a) ∧ (t = 1 → aff a b t = b) ∧
    (b ≠ 0 → aff 0 b t = 0 → t = 0) := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp affCheck a (allF_mem a)) b (allF_mem b)) t (allF_mem t)
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, bne_iff_ne] at h
  rcases h with ⟨⟨⟨⟨⟨h1,h2⟩,h3⟩,h4⟩,h5⟩,h6⟩
  refine ⟨h1,h2,h3,?_,?_,?_⟩
  · intro ht; exact h4.resolve_left (by simp [ht])
  · intro ht; exact h5.resolve_left (by simp [ht])
  · intro hb hh; exact h6.resolve_left (by simp [hb,hh])

theorem line_reverse (p q : Pt) (t : F) : lineP p q t = lineP q p (1-t) := by
  exact Prod.ext (affFacts p.1 q.1 t).1 (Prod.ext (affFacts p.2.1 q.2.1 t).1 (affFacts p.2.2 q.2.2 t).1)
theorem line_rotate (p q : Pt) (t : F) : rotate (lineP p q t) = lineP (rotate p) (rotate q) t := by
  exact Prod.ext rfl (Prod.ext (affFacts p.2.1 q.2.1 t).2.1 (affFacts p.2.2 q.2.2 t).2.2.1)
theorem line_start (p q : Pt) : lineP p q 0 = p := by
  exact Prod.ext ((affFacts p.1 q.1 0).2.2.2.1 rfl) (Prod.ext ((affFacts p.2.1 q.2.1 0).2.2.2.1 rfl) ((affFacts p.2.2 q.2.2 0).2.2.2.1 rfl))

theorem fixed_hit (p q : Pt) (t : F) (hp : p.2 = zero) (hq : q.2 ≠ zero) (h : (lineP p q t).2 = zero) : lineP p q t = p := by
  have h1 : aff 0 q.2.1 t = 0 := by
    have := congrArg Prod.fst h
    simpa [lineP,lineV,hp,zero] using this
  have h2 : aff 0 q.2.2 t = 0 := by
    have := congrArg Prod.snd h
    simpa [lineP,lineV,hp,zero] using this
  have ht : t = 0 := by
    by_cases hq1 : q.2.1 = 0
    · have hq2 : q.2.2 ≠ 0 := by
        intro hq2; exact hq (Prod.ext hq1 hq2)
      exact (affFacts 0 q.2.2 t).2.2.2.2.2 hq2 h2
    · exact (affFacts 0 q.2.1 t).2.2.2.2.2 hq1 h1
  rw [ht]; exact line_start p q

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rotationCheck : allV.all (fun p => rot (rot (rot p)) == p) = true := by decide +kernel

theorem rotate_cube (p : Pt) : rotate (rotate (rotate p)) = p := by
  have h := List.all_eq_true.mp rotationCheck p.2 (allV_mem p.2)
  exact Prod.ext rfl (beq_iff_eq.mp h)
theorem rotate_fixed (p : Pt) (h : p.2 = zero) : rotate p = p := by
  exact Prod.ext rfl (by change rot p.2 = p.2; rw [h]; rfl)

end RotationSaturating8
