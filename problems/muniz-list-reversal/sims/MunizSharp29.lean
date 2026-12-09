import Std
namespace MunizSharp29
abbrev L := List Nat

def Allowed (n : Nat) (F : L) (x : Nat) : Prop := 0 < x ∧ x ≤ n ∧ x ∉ F

def Valid (n : Nat) (F w : L) : Prop := w.Nodup ∧ ∀ x ∈ w, Allowed n F x

inductive Move : L → L → Prop where
  | split (P S : L) (a b : Nat) : Move (P ++ [a+b] ++ S) (P ++ [a,b] ++ S)
  | merge (P S : L) (a b : Nat) : Move (P ++ [a,b] ++ S) (P ++ [a+b] ++ S)

def Step (n : Nat) (F w v : L) : Prop := Valid n F w ∧ Valid n F v ∧ Move w v
inductive Reach (n : Nat) (F : L) : L → L → Prop where
  | refl (w) : Valid n F w → Reach n F w w
  | cons {w v z} : Step n F w v → Reach n F v z → Reach n F w z

theorem valid2 {n F x y} (hx : Allowed n F x) (hy : Allowed n F y) (hne : x ≠ y) : Valid n F [x,y] := by
  simp [Valid, List.nodup_cons, hne]; exact ⟨hx,hy⟩
theorem valid3 {n F x y z} (hx : Allowed n F x) (hy : Allowed n F y) (hz : Allowed n F z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : Valid n F [x,y,z] := by
  simp [Valid, List.nodup_cons, hxy, hxz, hyz]; exact ⟨hx,hy,hz⟩
theorem valid4 {n F w x y z} (hw : Allowed n F w) (hx : Allowed n F x) (hy : Allowed n F y) (hz : Allowed n F z)
    (hwx : w ≠ x) (hwy : w ≠ y) (hwz : w ≠ z) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : Valid n F [w,x,y,z] := by
  simp [Valid, List.nodup_cons, hwx, hwy, hwz, hxy, hxz, hyz]; exact ⟨hw,hx,hy,hz⟩

theorem splitStep {n F P S a b} (h₁ : Valid n F (P++[a+b]++S)) (h₂ : Valid n F (P++[a,b]++S)) :
    Step n F (P++[a+b]++S) (P++[a,b]++S) := ⟨h₁,h₂,.split P S a b⟩
theorem mergeStep {n F P S a b} (h₁ : Valid n F (P++[a,b]++S)) (h₂ : Valid n F (P++[a+b]++S)) :
    Step n F (P++[a,b]++S) (P++[a+b]++S) := ⟨h₁,h₂,.merge P S a b⟩

-- Four-move transfer, verified for actual literal states and inequalities.
theorem transfer_path (n a x y : Nat) (F : L)
    (ha : Allowed n F a) (hb : Allowed n F (a+x+y))
    (hx : Allowed n F x) (hy : Allowed n F y)
    (hax : Allowed n F (a+x)) (hay : Allowed n F (a+y))
    (hxy : x < y) (hxa : x ≠ a) (hya : y ≠ a) (hyax : y ≠ a+x) :
    Reach n F [a,a+x+y] [a+x+y,a] := by
  have h0 : Valid n F [a,a+x+y] := valid2 ha hb (by have := hx.1; omega)
  have h1 : Valid n F [a,x,a+y] := valid3 ha hx hay (by omega) (by have := hy.1; omega) (by omega)
  have h2 : Valid n F [a+x,a+y] := valid2 hax hay (by omega)
  have h3 : Valid n F [a+x,y,a] := valid3 hax hy ha (by omega) (by have := hx.1; omega) hya
  have h4 : Valid n F [a+x+y,a] := valid2 hb ha (by have := hx.1; omega)
  have s1 : Step n F [a,a+x+y] [a,x,a+y] := by
    have e : a+x+y=x+(a+y) := by omega
    rw [e]; exact splitStep (P:=[a]) (S:=[]) (by rw [← e]; exact h0) h1
  have s2 : Step n F [a,x,a+y] [a+x,a+y] := mergeStep (P:=[]) (S:=[a+y]) h1 h2
  have s3 : Step n F [a+x,a+y] [a+x,y,a] := by
    rw [Nat.add_comm a y]; exact splitStep (P:=[a+x]) (S:=[]) (by rw [← Nat.add_comm a y]; exact h2) h3
  have s4 : Step n F [a+x,y,a] [a+x+y,a] := mergeStep (P:=[]) (S:=[a]) h3 h4
  exact .cons s1 (.cons s2 (.cons s3 (.cons s4 (.refl _ h4))))

-- Mixed orientations p,q need not both be below a/2. The strict sum
-- p+q<a ensures cross-part inequalities, and all other collisions are explicit.
theorem buffer_path (n a d p q : Nat) (F : L)
    (ha : Allowed n F a) (hb : Allowed n F (a+d)) (hd : 0<d)
    (hp : Allowed n F p) (hq : Allowed n F q)
    (hxp : Allowed n F (a-p)) (hyq : Allowed n F (a-q))
    (hdp : Allowed n F (d+p)) (hdq : Allowed n F (d+q))
    (ht : Allowed n F (d+p+q)) (hs : p+q<a)
    (ep : p ≠ a-p) (eq : q ≠ a-q)
    (epd : a-p ≠ d+p) (eqd : a-q ≠ d+q)
    (epq : p ≠ q) (epqd : p ≠ d+q) (eqpd : q ≠ d+p)
    (es : p+q+d ≠ a) (e2p : 2*p+q+d ≠ a) (e2q : p+2*q+d ≠ a) :
    Reach n F [a,a+d] [a+d,a] := by
  let x := a-p; let y := a-q
  have hp0 := hp.1; have hq0 := hq.1
  have hx : x+p=a := by dsimp [x]; omega
  have hy : q+y=a := by dsimp [y]; omega
  have hby : d+q+y=a+d := by omega
  have hbx : x+(d+p)=a+d := by omega
  have h0 : Valid n F [x+p,d+q+y] := by rw [hx,hby]; exact valid2 ha hb (by omega)
  have h1 : Valid n F [x,p,d+q+y] := valid3 hxp hp (by rw [hby]; exact hb) (by dsimp [x]; omega) (by dsimp [x]; omega) (by dsimp [y]; omega)
  have h2 : Valid n F [x,p,d+q,y] := valid4 hxp hp hdq hyq (by dsimp [x]; omega) (by dsimp [x]; omega) (by dsimp [x,y]; omega) epqd (by dsimp [y]; omega) (by dsimp [y]; omega)
  have h3 : Valid n F [x,d+p+q,y] := valid3 hxp ht hyq (by dsimp [x]; omega) (by dsimp [x,y]; omega) (by dsimp [y]; omega)
  have h4 : Valid n F [x,d+p,q,y] := valid4 hxp hdp hq hyq epd (by dsimp [x]; omega) (by dsimp [x,y]; omega) (by omega) (by dsimp [y]; omega) (by dsimp [y]; omega)
  have h5 : Valid n F [x+(d+p),q,y] := valid3 (by rw [hbx]; exact hb) hq hyq (by omega) (by dsimp [y]; omega) (by dsimp [y]; omega)
  have h6 : Valid n F [x+(d+p),q+y] := by rw [hbx,hy]; exact valid2 hb ha (by omega)
  have s1 : Step n F [x+p,d+q+y] [x,p,d+q+y] := splitStep (P:=[]) (S:=[d+q+y]) h0 h1
  have s2 : Step n F [x,p,d+q+y] [x,p,d+q,y] := splitStep (P:=[x,p]) (S:=[]) h1 h2
  have s3 : Step n F [x,p,d+q,y] [x,d+p+q,y] := by
    have e : p+(d+q)=d+p+q := by omega
    rw [← e]; exact mergeStep (P:=[x]) (S:=[y]) h2 (by rw [e]; exact h3)
  have s4 : Step n F [x,d+p+q,y] [x,d+p,q,y] := splitStep (P:=[x]) (S:=[y]) h3 h4
  have s5 : Step n F [x,d+p,q,y] [x+(d+p),q,y] := mergeStep (P:=[]) (S:=[q,y]) h4 h5
  have s6 : Step n F [x+(d+p),q,y] [x+(d+p),q+y] := mergeStep (P:=[x+(d+p)]) (S:=[]) h5 h6
  have hr : Reach n F [x+p,d+q+y] [x+(d+p),q+y] := .cons s1 (.cons s2 (.cons s3 (.cons s4 (.cons s5 (.cons s6 (.refl _ h6))))))
  simpa only [hx,hby,hbx,hy] using hr

-- Each coordinate of the ordered star chain is nondecreasing, at least
-- one strictly increasing. All three weighted sums are injective.
theorem star_monotone (p q u v : Nat) (hp : p ≤ u) (hq : q ≤ v) (hne : p < u ∨ q < v) :
    p+q<u+v ∧ 2*p+q<2*u+v ∧ p+2*q<u+2*v := by omega

-- If H >= ceil(9r/4)+6, the low-shift regime leaves more than r
-- admissible sums after removing the five intrinsic collisions.
theorem low_count (r l H s : Nat) (hh : 4*H≥9*r+24) (hl : 4*l≤3*r)
    (hs : H≤s+r+l+1) : 2*s>r+8 := by omega

-- In the high-shift regime the mixed-orientation star has a surviving
-- candidate after split blockers, twice the non-low blockers, and 3
-- intrinsic exceptions. This form keeps all counts nonnegative.
theorem high_count (r l H p badSplit : Nat) (hh : 4*H≥9*r+24)
    (hl : 3*r<4*l) (hle : l≤r) (hb : badSplit+p≤r+l+2) :
    H>p+badSplit+2*(r-l)+3 := by omega

-- The overlap correction for d>a, e=d-a: every f hitting twice lies in
-- an interval of e-1 labels, hence at most min(r,e-1) double hits.
theorem transfer_failure (r a d : Nat) (h : a<d)
    (hbad : (d-1)/2 ≤ r+min r (d-a-1)+2) : 2*a+d≤10*r+16 := by
  by_cases hmin : r≤d-a-1
  · rw [Nat.min_eq_left hmin] at hbad; omega
  · have hh : d-a-1≤r := by omega
    rw [Nat.min_eq_right hh] at hbad; omega

def threshold (r : Nat) := 4*((9*r+3)/4)+2*r+26

theorem threshold_cover (r a d : Nat) (ha : 0<a) (hd : 0<d)
    (hs : threshold r < 2*a+d) :
    (9*r+3)/4+6 ≤ (a-1)/2 ∨
    (d≤a ∧ r<(d-1)/2) ∨
    (a<d ∧ r+min r (d-a-1)+2<(d-1)/2) := by
  by_cases h1 : (9*r+3)/4+6 ≤ (a-1)/2
  · exact Or.inl h1
  · right
    by_cases h2 : d≤a
    · left; refine ⟨h2,?_⟩; unfold threshold at hs; omega
    · right; have h3 : a<d := by omega
      refine ⟨h3,?_⟩
      apply Classical.byContradiction
      intro hb
      have he := transfer_failure r a d h3 (by omega)
      unfold threshold at hs; omega

theorem threshold_bound (r : Nat) : threshold r≤11*r+29 := by unfold threshold; omega

theorem ceil_room (r H : Nat) (h : (9*r+3)/4+6≤H) : 4*H≥9*r+24 := by omega

#print axioms transfer_path
#print axioms buffer_path
#print axioms star_monotone
#print axioms low_count
#print axioms high_count
#print axioms transfer_failure
#print axioms threshold_cover
#print axioms threshold_bound
#print axioms ceil_room
end MunizSharp29
