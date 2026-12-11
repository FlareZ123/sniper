import Std
import Lean

namespace CollisionSelect18

-- A product dominates the two-threshold inclusion-exclusion expression.
theorem trunc_product (a b k l : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hk : 0 ≤ k) (hl : 0 ≤ l) :
    l * min k a + k * min l b - k*l ≤ a*b := by
  have h1 := Int.mul_nonneg (show 0 ≤ k-min k a by omega)
    (show 0 ≤ l-min l b by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (Int.min_le_right k a)
    (show 0 ≤ min l b by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (Int.min_le_right l b) ha
  grind

-- All representations are restricted to their common containing support S.
theorem lower_collision (L : List (Int × Int)) (k l : Int)
    (hk : 0 ≤ k) (hl : 0 ≤ l)
    (h : ∀ v ∈ L, 0 ≤ v.1 ∧ 0 ≤ v.2) :
    l*(L.map (fun v => min k v.1)).sum + k*(L.map (fun v => min l v.2)).sum
      - k*l*(Int.ofNat L.length) ≤ (L.map (fun v => v.1*v.2)).sum := by
  induction L with
  | nil => simp
  | cons a xs ih =>
    have hp := h a (by simp)
    have hp' := trunc_product a.1 a.2 k l hp.1 hp.2 hk hl
    have hi := ih (fun v hv => h v (by simp [hv]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    grind

-- If every overlapping direction has B-difference count at most m,
-- the collision energy is bounded by m times the mixed representation mass.
theorem upper_collision (L : List (Int × Int)) (m : Int)
    (h : ∀ v ∈ L, 0 ≤ v.2 ∧ (0 < v.2 → v.1 ≤ m)) :
    (L.map (fun v => v.1*v.2)).sum ≤ m*(L.map Prod.snd).sum := by
  induction L with
  | nil => simp
  | cons a xs ih =>
    have hp := h a (by simp)
    have hpa : a.1*a.2 ≤ m*a.2 := by
      by_cases hz : a.2 = 0
      · simp [hz]
      · exact Int.mul_le_mul_of_nonneg_right (hp.2 (by omega)) hp.1
    have hi := ih (fun v hv => h v (by simp [hv]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem select_direction (L : List (Int × Int)) (m : Int)
    (h : ∀ v ∈ L, 0 ≤ v.2)
    (strict : m*(L.map Prod.snd).sum < (L.map (fun v => v.1*v.2)).sum) :
    ∃ v ∈ L, 0 < v.2 ∧ m < v.1 := by
  by_cases he : ∃ v ∈ L, 0 < v.2 ∧ m < v.1
  · exact he
  · have hh : ∀ v ∈ L, 0 < v.2 → v.1 ≤ m := by
      intro v hv hpos
      by_cases hm : m < v.1
      · exact False.elim (he ⟨v,hv,hpos,hm⟩)
      · omega
    have hupper := upper_collision L m (fun v hv => ⟨h v hv,hh v hv⟩)
    omega

-- Generic finite double counting. A list enumerating all labels once is
-- expressed by the exact frequency-one hypothesis; input lists may contain
-- repetitions, so these are representation counts, not support counts.
def S {α : Type} (L : List α) (f : α → Nat) : Nat := (L.map f).sum

private theorem sadd {α : Type} (L : List α) (f g : α → Nat) :
    S L (fun x => f x + g x) = S L f + S L g := by
  induction L with
  | nil => simp [S]
  | cons a xs ih => simp only [S,List.map_cons,List.sum_cons] at *; omega

private theorem smul {α : Type} (L : List α) (f : α → Nat) (k : Nat) :
    S L (fun x => k*f x) = k*S L f := by
  induction L with
  | nil => simp [S]
  | cons a xs ih => simp [S,List.sum_cons,Nat.mul_add] at *; omega

private theorem scongr {α : Type} (L : List α) (f g : α → Nat)
    (h : ∀ x ∈ L, f x = g x) : S L f = S L g := by
  unfold S
  congr 1
  exact List.map_congr_left h

private theorem scomm {α β : Type} (L : List α) (M : List β) (f : α → β → Nat) :
    S L (fun x => S M (f x)) = S M (fun y => S L (fun x => f x y)) := by
  induction L with
  | nil => induction M with
    | nil => simp [S]
    | cons b ys ih => simp [S] at *; exact ih
  | cons a xs ih =>
    change S M (f a) + S xs (fun x => S M (f x)) =
      S M (fun y => f a y + S xs (fun x => f x y))
    rw [sadd,ih]

private theorem one_label {G : Type} [DecidableEq G] (U : List G)
    (u : G) (f : G → Nat) :
    S U (fun v => (if u=v then 1 else 0)*f v) =
      (U.countP (fun v => decide (u=v)))*f u := by
  induction U with
  | nil => simp [S]
  | cons a xs ih =>
    simp only [S,List.map_cons,List.sum_cons,List.countP_cons] at *
    by_cases h : u=a
    · subst a; simp [ih,Nat.add_mul,Nat.add_comm]
    · simp [h,ih]

-- Grouping equal-label pairs by their common label preserves the count.
theorem group_count {α β G : Type} [DecidableEq G]
    (X : List α) (Y : List β) (U : List G) (f : α → G) (g : β → G)
    (hu : ∀ u, U.countP (fun v => decide (u=v)) = 1) :
    S U (fun u => X.countP (fun x => decide (f x=u)) *
                    Y.countP (fun y => decide (g y=u))) =
      S X (fun x => Y.countP (fun y => decide (g y=f x))) := by
  induction X with
  | nil =>
    have hz : S U (fun _ => 0) = 0 := by
      clear hu
      induction U with
      | nil => rfl
      | cons u us ih => simpa [S] using ih
    simpa [S] using hz
  | cons a xs ih =>
    have h1 : S U (fun u => (if f a=u then 1 else 0)*Y.countP (fun y => decide (g y=u))) =
        Y.countP (fun y => decide (g y=f a)) := by
      rw [one_label,hu]; simp
    have h2 : S U (fun u => (a::xs).countP (fun x => decide (f x=u)) *
                    Y.countP (fun y => decide (g y=u))) =
        S U (fun u => (if f a=u then 1 else 0)*Y.countP (fun y => decide (g y=u)) +
                    xs.countP (fun x => decide (f x=u))*Y.countP (fun y => decide (g y=u))) := by
      apply scongr
      intro u _
      simp only [List.countP_cons,decide_eq_true_eq]
      by_cases h : f a=u <;> simp [h,Nat.add_mul,Nat.add_comm]
    rw [h2,sadd,h1,ih]
    rfl

-- Collision equality for two sumset representation counts and two
-- difference representation counts. The only group fact needed is the
-- displayed equivalence between the two quadruple equations.
def pairs {α β : Type} (X : List α) (Y : List β) : List (α × β) :=
  X.flatMap (fun x => Y.map (fun y => (x,y)))

private theorem spairs {α β : Type} (X : List α) (Y : List β) (f : α × β → Nat) :
    S (pairs X Y) f = S X (fun x => S Y (fun y => f (x,y))) := by
  induction X with
  | nil => simp [S,pairs]
  | cons a xs ih => simp [S,pairs,List.flatMap_cons,List.map_append,List.sum_append,List.map_map,Function.comp_def] at *; rw [ih]

private theorem count_s {α : Type} (X : List α) (p : α → Bool) :
    X.countP p = S X (fun x => if p x then 1 else 0) := by
  induction X with
  | nil => rfl
  | cons a xs ih => simp only [List.countP_cons,S,List.map_cons,List.sum_cons] at *; omega

-- B+B and C+B are ordered representation counts. The collision identity
-- is valid for any finite abelian group via add/sub equivalence.
theorem collision_identity {G : Type} [DecidableEq G]
    (B C U : List G) (add sub : G → G → G)
    (hu : ∀ u, U.countP (fun v => decide (u=v)) = 1)
    (heq : ∀ b1 b2 c b3, sub c b3 = sub b1 b2 ↔ add c b2 = add b1 b3) :
    S U (fun d => (pairs B B).countP (fun v => decide (sub v.1 v.2=d))*
                    (pairs C B).countP (fun v => decide (sub v.1 v.2=d))) =
    S U (fun d => (pairs B B).countP (fun v => decide (add v.1 v.2=d))*
                    (pairs C B).countP (fun v => decide (add v.1 v.2=d))) := by
  rw [group_count _ _ _ _ _ hu, group_count _ _ _ _ _ hu]
  simp only [count_s,spairs]
  apply scongr
  intro b1 _
  -- The two B indices b2 and b3 can be exchanged in the finite sum.
  rw [scomm B C (fun b2 c => S B (fun b3 => if decide (sub c b3 = sub b1 b2) then 1 else 0))]
  rw [scomm B C (fun b3 c => S B (fun b2 => if decide (add c b2 = add b1 b3) then 1 else 0))]
  apply scongr
  intro c _
  rw [scomm B B (fun b2 b3 => if decide (sub c b3 = sub b1 b2) then 1 else 0)]
  apply scongr
  intro b3 _
  apply scongr
  intro b2 _
  simp [heq]

-- The group equation used in collision_identity follows from the literal
-- commutative group laws and cancellation; it is not an extra assumption.
theorem group_equation {G : Type} (add sub : G → G → G)
    (assoc : ∀ x y z, add (add x y) z = add x (add y z))
    (comm : ∀ x y, add x y = add y x)
    (subcancel : ∀ x y, add (sub x y) y = x)
    (cancel : ∀ x y z, add x z = add y z → x=y)
    (b1 b2 c b3 : G) : sub c b3 = sub b1 b2 ↔ add c b2 = add b1 b3 := by
  have h1 : add c b2 = add (sub c b3) (add b2 b3) := by
    rw [comm b2 b3, ←assoc, subcancel]
  have h2 : add b1 b3 = add (sub b1 b2) (add b2 b3) := by
    rw [←assoc, subcancel]
  constructor
  · intro h; rw [h1,h2,h]
  · intro h; rw [h1,h2] at h; exact cancel _ _ _ h

private theorem smono {α : Type} (L : List α) (f g : α → Nat)
    (h : ∀ x ∈ L, f x ≤ g x) : S L f ≤ S L g := by
  induction L with
  | nil => simp [S]
  | cons a xs ih =>
    have hp := h a (by simp)
    have hq := ih (fun x hx => h x (by simp [hx]))
    simp only [S,List.map_cons,List.sum_cons] at *
    omega

private theorem freq_total {α G : Type} [DecidableEq G]
    (X : List α) (U : List G) (f : α → G)
    (hu : ∀ u, U.countP (fun v => decide (u=v)) = 1) :
    S U (fun u => X.countP (fun x => decide (f x=u))) = X.length := by
  induction X with
  | nil =>
    clear hu
    induction U with
    | nil => rfl
    | cons u us ih => simpa [S] using ih
  | cons a xs ih =>
    have h1 : S U (fun u => if f a=u then 1 else 0) = 1 := by
      have h := one_label U (f a) (fun _ => 1)
      simpa [hu] using h
    have h2 : S U (fun u => (a::xs).countP (fun x => decide (f x=u))) =
        S U (fun u => (if f a=u then 1 else 0)+xs.countP (fun x => decide (f x=u))) := by
      apply scongr
      intro u _
      by_cases h : f a=u <;> simp [List.countP_cons,h,Nat.add_comm]
    rw [h2,sadd,h1,ih]
    simp [Nat.add_comm]

private theorem pairs_length {α β : Type} (X : List α) (Y : List β) :
    (pairs X Y).length = X.length*Y.length := by
  induction X with
  | nil => simp [pairs]
  | cons a xs ih =>
    simp only [pairs,List.flatMap_cons,List.length_append,List.length_map,List.length_cons] at *
    rw [ih,Nat.add_mul]
    omega

private theorem trunc_product_nat (a b k l : Nat) :
    l*min k a+k*min l b ≤ a*b+k*l := by
  let x := min k a
  let y := min l b
  have hx : x ≤ k := Nat.min_le_left _ _
  have hy : y ≤ l := Nat.min_le_left _ _
  have hxa : x ≤ a := Nat.min_le_right _ _
  have hyb : y ≤ b := Nat.min_le_right _ _
  have hxy := Nat.mul_le_mul hxa hyb
  have h1 : k=(k-x)+x := by omega
  have h2 : l=(l-y)+y := by omega
  change l*x+k*y ≤ a*b+k*l
  have hi : l*x+k*y+(k-x)*(l-y) = k*l+x*y := by
    grind
  omega

private theorem sum_bound {G : Type} (U : List G) (a b : G → Nat) (k l : Nat) :
    l*S U (fun u => min k (a u)) + k*S U (fun u => min l (b u)) ≤
      S U (fun u => a u*b u) + k*l*S U (fun u => if a u+b u=0 then 0 else 1) := by
  rw [←smul,←smul,←sadd,←smul,←sadd]
  apply smono
  intro u _
  by_cases h : a u+b u=0
  · have h1 : a u=0 := by omega
    have h2 : b u=0 := by omega
    simp [h,h1,h2]
  · have hh : ¬(a u=0 ∧ b u=0) := by omega
    simp [hh]
    exact trunc_product_nat _ _ _ _

-- A complete finite-group direction-selection theorem with the sumset
-- support and both truncated representation functions defined literally.
-- No nonnegativity or mass assumptions are left implicit.
theorem select_overlap {G : Type} [DecidableEq G] (B C U : List G)
    (add sub : G → G → G)
    (assoc : ∀ x y z, add (add x y) z = add x (add y z))
    (comm : ∀ x y, add x y = add y x)
    (subcancel : ∀ x y, add (sub x y) y=x)
    (cancel : ∀ x y z, add x z=add y z → x=y)
    (hu : ∀ u, U.countP (fun v => decide (u=v))=1)
    (k l m : Nat)
    (h :
      let a := fun u => (pairs B B).countP (fun v => decide (add v.1 v.2=u))
      let b := fun u => (pairs C B).countP (fun v => decide (add v.1 v.2=u))
      m*(C.length*B.length) + k*l*S U (fun u => if a u+b u=0 then 0 else 1) <
      l*S U (fun u => min k (a u)) + k*S U (fun u => min l (b u))) :
    ∃ d ∈ U, m < (pairs B B).countP (fun v => decide (sub v.1 v.2=d)) ∧
      0 < (pairs C B).countP (fun v => decide (sub v.1 v.2=d)) := by
  let a := fun u => (pairs B B).countP (fun v => decide (add v.1 v.2=u))
  let b := fun u => (pairs C B).countP (fun v => decide (add v.1 v.2=u))
  let r := fun u => (pairs B B).countP (fun v => decide (sub v.1 v.2=u))
  let e := fun u => (pairs C B).countP (fun v => decide (sub v.1 v.2=u))
  have hl := sum_bound U a b k l
  have he : S U (fun u => r u*e u)=S U (fun u => a u*b u) :=
    collision_identity B C U add sub hu (group_equation add sub assoc comm subcancel cancel)
  have hmass : S U e = C.length*B.length := by
    unfold e
    rw [freq_total _ _ _ hu,pairs_length]
  change m*(C.length*B.length)+k*l*S U (fun u => if a u+b u=0 then 0 else 1) <
    l*S U (fun u => min k (a u))+k*S U (fun u => min l (b u)) at h
  have hstrict : m*S U e < S U (fun u => r u*e u) := by
    rw [hmass,he]
    omega
  change ∃ d ∈ U, m<r d ∧ 0<e d
  by_cases hx : ∃ d ∈ U, m<r d ∧ 0<e d
  · exact hx
  · have hbnd : S U (fun u => r u*e u) ≤ m*S U e := by
      rw [←smul]
      apply smono
      intro u hu'
      by_cases hz : e u=0
      · simp [hz]
      · have hbnd' : r u≤m := by
          by_cases hlt : m<r u
          · exact False.elim (hx ⟨u,hu',hlt,by omega⟩)
          · omega
        exact Nat.mul_le_mul_right (e u) hbnd'
    omega

#print axioms group_equation
#print axioms select_overlap
#print axioms trunc_product
#print axioms lower_collision
#print axioms upper_collision
#print axioms select_direction
#print axioms group_count
#print axioms collision_identity
end CollisionSelect18
