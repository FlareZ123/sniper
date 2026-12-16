import Std

namespace Corral104

set_option linter.unusedSimpArgs false

/-- A list enumerates the indicated set exactly once. -/
def Exact (xs : List Int) (P : Int → Prop) : Prop :=
  xs.Nodup ∧ ∀ x, x ∈ xs ↔ P x

def Icc (a b : Int) : Int → Prop := fun x => a ≤ x ∧ x ≤ b

def ad (a b : Int) : Int := if a ≤ b then b-a else a-b

def last (s : Int) : List Int → Int
  | [] => s
  | x :: xs => last x xs

def differences (s : Int) : List Int → List Int
  | [] => []
  | x :: xs => ad s x :: differences x xs

def AllEdges (P : Int → Int → Prop) (s : Int) : List Int → Prop
  | [] => True
  | x :: xs => P s x ∧ AllEdges P x xs

structure Path (s t : Int) (V D : Int → Prop) where
  rest : List Int
  end_eq : last s rest = t
  vertices : Exact (s :: rest) V
  diffs : Exact (differences s rest) D

theorem exact_congr {xs : List Int} {P Q : Int → Prop} (h : Exact xs P)
    (hpq : ∀ x, P x ↔ Q x) : Exact xs Q :=
  ⟨h.1, fun x => (h.2 x).trans (hpq x)⟩

theorem exact_append {xs ys : List Int} {P Q : Int → Prop}
    (hx : Exact xs P) (hy : Exact ys Q)
    (disj : ∀ x, P x → Q x → False) : Exact (xs ++ ys) (fun x => P x ∨ Q x) := by
  refine ⟨List.nodup_append.mpr ⟨hx.1, hy.1, ?_⟩, ?_⟩
  · intro a ha b hb eq
    subst b
    exact disj a ((hx.2 a).mp ha) ((hy.2 a).mp hb)
  · intro x
    rw [List.mem_append, hx.2, hy.2]

theorem exact_single (a : Int) : Exact [a] (fun x => x = a) := by simp [Exact]
theorem exact_nil : Exact [] (fun _ => False) := by simp [Exact]

theorem last_append (s : Int) (xs ys : List Int) :
    last s (xs ++ ys) = last (last s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [last, ih]

theorem diff_append (s : Int) (xs ys : List Int) :
    differences s (xs ++ ys) = differences s xs ++ differences (last s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [differences, last, ih]

theorem edges_append (P : Int → Int → Prop) (s : Int) (xs ys : List Int) :
    AllEdges P s (xs ++ ys) ↔ AllEdges P s xs ∧ AllEdges P (last s xs) ys := by
  induction xs generalizing s with
  | nil => simp [AllEdges,last]
  | cons x xs ih => simp [AllEdges,last,ih, and_assoc]

def single (s : Int) : Path s s (fun x => x = s) (fun _ => False) :=
  ⟨[], rfl, exact_single _, exact_nil⟩

def join {s t u v : Int} {V D V' D' : Int → Prop}
    (a : Path s t V D) (b : Path u v V' D')
    (hv : ∀ x, V x → V' x → False)
    (hd : ∀ x, D x → D' x → False)
    (hj : ¬ D (ad t u)) (hj' : ¬ D' (ad t u)) :
    Path s v (fun x => V x ∨ V' x) (fun x => D x ∨ x = ad t u ∨ D' x) := by
  refine ⟨a.rest ++ u :: b.rest, ?_, ?_, ?_⟩
  · rw [last_append, a.end_eq]
    exact b.end_eq
  · exact exact_append a.vertices b.vertices hv
  · rw [diff_append, a.end_eq]
    change Exact (differences s a.rest ++ ([ad t u] ++ differences u b.rest)) _
    exact exact_append a.diffs (exact_append (exact_single _) b.diffs (by
      intro x hx hy; exact hj' (hx ▸ hy))) (by
        intro x hx hy
        rcases hy with he|he
        · exact hj (he ▸ hx)
        · exact hd x hx he)

def relabel {s t : Int} {V D V' D' : Int → Prop} (a : Path s t V D)
    (hv : ∀ x, V x ↔ V' x) (hd : ∀ x, D x ↔ D' x) : Path s t V' D' :=
  ⟨a.rest, a.end_eq, exact_congr a.vertices hv, exact_congr a.diffs hd⟩

theorem join_edges {s t u v : Int} {V D V' D' : Int → Prop}
    (a : Path s t V D) (b : Path u v V' D')
    (hv : ∀ x, V x → V' x → False)
    (hd : ∀ x, D x → D' x → False)
    (hj : ¬ D (ad t u)) (hj' : ¬ D' (ad t u))
    (P : Int → Int → Prop) (ha : AllEdges P s a.rest)
    (hb : AllEdges P u b.rest) (hjoin : P t u) :
    AllEdges P s (join a b hv hd hj hj').rest := by
  change AllEdges P s (a.rest ++ u :: b.rest)
  rw [edges_append, a.end_eq]
  exact ⟨ha,hjoin,hb⟩


theorem exact_map {xs : List Int} {P Q : Int → Prop} (h : Exact xs P)
    (f : Int → Int)
    (inj : ∀ a b, P a → P b → f a = f b → a = b)
    (mem : ∀ y, (∃ x, P x ∧ f x = y) ↔ Q y) : Exact (xs.map f) Q := by
  refine ⟨?_, ?_⟩
  · change List.Pairwise (· ≠ ·) (xs.map f)
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ h.1
    intro a b ha hb hn eq
    exact hn (inj a b ((h.2 a).mp ha) ((h.2 b).mp hb) eq)
  · intro y
    rw [List.mem_map, ← mem]
    constructor
    · rintro ⟨x,hx,hxy⟩; exact ⟨x,(h.2 x).mp hx,hxy⟩
    · rintro ⟨x,hx,hxy⟩; exact ⟨x,(h.2 x).mpr hx,hxy⟩

theorem last_map (f : Int → Int) (s : Int) (xs : List Int) :
    last (f s) (xs.map f) = f (last s xs) := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [last,ih]

theorem diffs_map (f g : Int → Int) (P : Int → Int → Prop) (s : Int) (xs : List Int)
    (h : AllEdges P s xs) (he : ∀ a b, P a b → ad (f a) (f b) = g (ad a b)) :
    differences (f s) (xs.map f) = (differences s xs).map g := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    change ad (f s) (f x) :: differences (f x) (xs.map f) =
      g (ad s x) :: (differences x xs).map g
    rw [he s x h.1, ih x h.2]

theorem all_edges_map (f : Int → Int) (P Q : Int → Int → Prop) (s : Int) (xs : List Int)
    (h : AllEdges P s xs) (he : ∀ a b, P a b → Q (f a) (f b)) :
    AllEdges Q (f s) (xs.map f) := by
  induction xs generalizing s with
  | nil => trivial
  | cons x xs ih => exact ⟨he s x h.1, ih x h.2⟩

def cross (t : Int) (a b : Int) : Prop := (a ≤ t ∧ t < b) ∨ (b ≤ t ∧ t < a)
def up (a b x : Int) : Int := if x ≤ a then x else x + 2*b

theorem up_ad (a b x y : Int) (hb : 0 ≤ b) (h : cross a x y) :
    ad (up a b x) (up a b y) = ad x y + 2*b := by
  rcases h with h|h
  · simp [up,ad,h.1,show ¬y ≤ a by omega,show x ≤ y by omega,show x ≤ y+2*b by omega] <;> omega
  · simp [up,ad,h.1,show ¬x ≤ a by omega,show ¬x ≤ y by omega,show ¬x+2*b ≤ y by omega] <;> omega

theorem up_cross (a b x y : Int) (hb : 0 ≤ b) (h : cross a x y) :
    cross (a+b) (up a b x) (up a b y) := by
  unfold cross at *
  unfold up
  split <;> split <;> omega

def outer {j a : Int} (b : Int) (ha : 1 ≤ j) (hj : j ≤ a) (hb : 0 ≤ b)
    (p : Path j (a+j) (Icc 1 (2*a)) (Icc 1 (2*a-1)))
    (alt : AllEdges (cross a) j p.rest) :
    Path j (a+j+2*b) (fun x => Icc 1 a x ∨ Icc (a+1+2*b) (2*a+2*b) x)
      (Icc (1+2*b) (2*a-1+2*b)) := by
  have hs : up a b j = j := by simp [up,hj]
  have he : up a b (a+j) = a+j+2*b := by simp [up,show ¬ a+j ≤ a by omega]
  refine ⟨p.rest.map (up a b), ?_, ?_, ?_⟩
  · have H := last_map (up a b) j p.rest
    rw [hs,p.end_eq,he] at H
    exact H
  · suffices H : Exact ((j :: p.rest).map (up a b)) (fun x => Icc 1 a x ∨ Icc (a+1+2*b) (2*a+2*b) x) by
      simpa only [List.map_cons,hs] using H
    apply exact_map p.vertices
    · intro x y _ _ h
      unfold up at h; split at h <;> (try split at h) <;> omega
    · intro y; simp only [Icc, up]
      constructor
      · rintro ⟨x,hx,heq⟩
        split at heq <;> omega
      · intro h; rcases h with h|h
        · refine ⟨y, ?_, ?_⟩
          · omega
          · simp [show y ≤ a by omega]
        · refine ⟨y-2*b, ?_, ?_⟩
          · omega
          · simp [show ¬ y-2*b ≤ a by omega]
  · have H := diffs_map (up a b) (·+2*b) (cross a) j p.rest alt (fun x y h => up_ad a b x y hb h)
    rw [hs] at H
    rw [H]
    apply exact_map p.diffs
    · intro x y _ _ h; omega
    · intro y; simp only [Icc]
      constructor
      · rintro ⟨x,hx,heq⟩; omega
      · intro h; exact ⟨y-2*b,by omega,by omega⟩

theorem outer_alt {j a : Int} (b : Int) (ha : 1 ≤ j) (hj : j ≤ a) (hb : 0 ≤ b)
    (p : Path j (a+j) (Icc 1 (2*a)) (Icc 1 (2*a-1)))
    (alt : AllEdges (cross a) j p.rest) :
    AllEdges (cross (a+b)) j (outer b ha hj hb p alt).rest := by
  change AllEdges (cross (a+b)) j (p.rest.map (up a b))
  have hs : up a b j = j := by simp [up,hj]
  simpa only [hs] using all_edges_map _ _ _ _ _ alt (fun x y h => up_cross a b x y hb h)

theorem translate_ad (a x y : Int) : ad (x+a) (y+a) = ad x y := by
  unfold ad; split <;> split <;> omega

theorem all_true (s : Int) (xs : List Int) : AllEdges (fun _ _ => True) s xs := by
  induction xs generalizing s with
  | nil => trivial
  | cons x xs ih => exact ⟨trivial, ih x⟩

def translate {s t : Int} {V D : Int → Prop} (a : Int) (p : Path s t V D) :
    Path (s+a) (t+a) (fun x => V (x-a)) D := by
  refine ⟨p.rest.map (·+a), ?_, ?_, ?_⟩
  · rw [last_map (·+a),p.end_eq]
  · change Exact ((s::p.rest).map (·+a)) _
    apply exact_map p.vertices
    · intro x y _ _ h; omega
    · intro y; constructor
      · rintro ⟨x,hx,heq⟩; have h : y-a = x := by omega
        simpa only [h] using hx
      · intro h; exact ⟨y-a,h,by omega⟩
  · rw [diffs_map (·+a) id (fun _ _ => True) s p.rest]
    · simpa using p.diffs
    · exact all_true _ _
    · intro x y _; exact translate_ad a x y

theorem translate_alt {s t b : Int} {V D : Int → Prop} (a : Int) (p : Path s t V D)
    (alt : AllEdges (cross b) s p.rest) :
    AllEdges (cross (b+a)) (s+a) (translate a p).rest := by
  exact all_edges_map (·+a) _ _ _ _ alt (by intro x y h; unfold cross at *; omega)


def Band (j t : Int) : Prop :=
  ∃ p : Path j (t+j) (Icc 1 (2*t)) (Icc 1 (2*t-1)), AllEdges (cross t) j p.rest

theorem band_join {j a b : Int} (hj : 1 ≤ j) (ha : j ≤ a) (hb : j ≤ b)
    (p : Path j (a+j) (Icc 1 (2*a)) (Icc 1 (2*a-1)))
    (q : Path j (b+j) (Icc 1 (2*b)) (Icc 1 (2*b-1)))
    (pa : AllEdges (cross a) j p.rest) (qa : AllEdges (cross b) j q.rest) :
    Band j (a+b) := by
  let p' := outer b hj ha (by omega) p pa
  let q' := translate a q
  have d : ad (a+j+2*b) (j+a) = 2*b := by unfold ad; split <;> omega
  have hv : ∀ x, (Icc 1 a x ∨ Icc (a+1+2*b) (2*a+2*b) x) → Icc 1 (2*b) (x-a) → False := by
    intro x h h'; unfold Icc at *; omega
  have hd : ∀ x, Icc (1+2*b) (2*a-1+2*b) x → Icc 1 (2*b-1) x → False := by
    intro x h h'; unfold Icc at *; omega
  have hj₁ : ¬ Icc (1+2*b) (2*a-1+2*b) (ad (a+j+2*b) (j+a)) := by rw [d]; unfold Icc; omega
  have hj₂ : ¬ Icc 1 (2*b-1) (ad (a+j+2*b) (j+a)) := by rw [d]; unfold Icc; omega
  let r := join p' q' hv hd hj₁ hj₂
  refine ⟨⟨r.rest, ?_, ?_, ?_⟩, ?_⟩
  · have h := r.end_eq; omega
  · apply exact_congr r.vertices; intro x; unfold Icc; omega
  · apply exact_congr r.diffs; intro x; rw [d]; unfold Icc; omega
  · change AllEdges (cross (a+b)) j r.rest
    apply join_edges
    · exact outer_alt b hj ha (by omega) p pa
    · have h := translate_alt a q qa
      simpa only [Int.add_comm b a] using h
    · unfold cross; omega

def base22 : Path 2 (2+2) (Icc 1 (2*2)) (Icc 1 (2*2-1)) := by
  refine ⟨[3,1,4],by decide,?_,?_⟩
  · constructor
    · decide
    · intro x; simp [Icc]; omega
  · constructor
    · decide
    · intro x; simp [differences,ad,Icc]; omega

def base23 : Path 2 (3+2) (Icc 1 (2*3)) (Icc 1 (2*3-1)) := by
  refine ⟨[6,1,4,3,5],by decide,?_,?_⟩
  · constructor
    · decide
    · intro x; simp [Icc]; omega
  · constructor
    · decide
    · intro x; simp [differences,ad,Icc]; omega

def base33 : Path 3 (3+3) (Icc 1 (2*3)) (Icc 1 (2*3-1)) := by
  refine ⟨[4,2,5,1,6],by decide,?_,?_⟩
  · constructor
    · decide
    · intro x; simp [Icc]; omega
  · constructor
    · decide
    · intro x; simp [differences,ad,Icc]; omega

def base34 : Path 3 (4+3) (Icc 1 (2*4)) (Icc 1 (2*4-1)) := by
  refine ⟨[6,4,5,1,8,2,7],by decide,?_,?_⟩
  · constructor
    · decide
    · intro x; simp [Icc]; omega
  · constructor
    · decide
    · intro x; simp [differences,ad,Icc]; omega

def base35 : Path 3 (5+3) (Icc 1 (2*5)) (Icc 1 (2*5-1)) := by
  refine ⟨[7,1,10,2,9,4,6,5,8],by decide,?_,?_⟩
  · constructor
    · decide
    · intro x; simp [Icc]; omega
  · constructor
    · decide
    · intro x; simp [differences,ad,Icc]; omega



theorem band2 (t : Nat) (ht : 2 ≤ t) :
    Band 2 (t:Int) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h2 : t=2
    · subst t; exact ⟨base22,by simp [base22,AllEdges,cross]⟩
    by_cases h3 : t=3
    · subst t; exact ⟨base23,by simp [base23,AllEdges,cross]⟩
    have hb : 2 ≤ t-2 := by omega
    obtain ⟨q,hq⟩ := ih (t-2) (by omega) hb
    have H := band_join (j:=2) (a:=2) (b:=((t-2:Nat):Int)) (by omega) (by omega) (by omega) base22 q (by simp [base22,AllEdges,cross]) hq
    have e₂ : 2+((t-2:Nat):Int) = (t:Int) := by omega
    rw [e₂] at H
    exact H

theorem band3 (t : Nat) (ht : 3 ≤ t) :
    Band 3 (t:Int) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h3 : t=3
    · subst t; exact ⟨base33,by simp [base33,AllEdges,cross]⟩
    by_cases h4 : t=4
    · subst t; exact ⟨base34,by simp [base34,AllEdges,cross]⟩
    by_cases h5 : t=5
    · subst t; exact ⟨base35,by simp [base35,AllEdges,cross]⟩
    have hb : 3 ≤ t-3 := by omega
    obtain ⟨q,hq⟩ := ih (t-3) (by omega) hb
    have H := band_join (j:=3) (a:=3) (b:=((t-3:Nat):Int)) (by omega) (by omega) (by omega) base33 q (by simp [base33,AllEdges,cross]) hq
    have e₂ : 3+((t-3:Nat):Int) = (t:Int) := by omega
    rw [e₂] at H
    exact H

theorem O2 (q : Int) (t : Nat) (ht : 2 ≤ t) (hq : (t:Int) ≤ q) :
    Nonempty (Path 2 (2*q-(t:Int)+2) (fun x => Icc 1 (t:Int) x ∨ Icc (2*q-(t:Int)+1) (2*q) x)
      (Icc (2*q-2*(t:Int)+1) (2*q-1))) := by
  obtain ⟨p,hp⟩ := band2 t ht
  let r := outer (q-(t:Int)) (j:=2) (a:=(t:Int)) (by omega) (by omega) (by omega) p hp
  have e : (t:Int)+2+2*(q-(t:Int)) = 2*q-(t:Int)+2 := by omega
  have H : Nonempty (Path 2 ((t:Int)+2+2*(q-(t:Int))) (fun x => Icc 1 (t:Int) x ∨ Icc (2*q-(t:Int)+1) (2*q) x) (Icc (2*q-2*(t:Int)+1) (2*q-1))) := ⟨relabel r
      (by intro x; unfold Icc; omega) (by intro x; unfold Icc; omega)⟩
  exact e ▸ H

theorem O3 (q : Int) (t : Nat) (ht : 3 ≤ t) (hq : (t:Int) ≤ q) :
    Nonempty (Path 3 (2*q-(t:Int)+3) (fun x => Icc 1 (t:Int) x ∨ Icc (2*q-(t:Int)+1) (2*q) x)
      (Icc (2*q-2*(t:Int)+1) (2*q-1))) := by
  obtain ⟨p,hp⟩ := band3 t ht
  let r := outer (q-(t:Int)) (j:=3) (a:=(t:Int)) (by omega) (by omega) (by omega) p hp
  have e : (t:Int)+3+2*(q-(t:Int)) = 2*q-(t:Int)+3 := by omega
  have H : Nonempty (Path 3 ((t:Int)+3+2*(q-(t:Int))) (fun x => Icc 1 (t:Int) x ∨ Icc (2*q-(t:Int)+1) (2*q) x) (Icc (2*q-2*(t:Int)+1) (2*q-1))) := ⟨relabel r
      (by intro x; unfold Icc; omega) (by intro x; unfold Icc; omega)⟩
  exact e ▸ H


def joinWith {s t u v d : Int} {V D V' D' : Int → Prop}
    (a : Path s t V D) (b : Path u v V' D') (he : ad t u = d)
    (hv : ∀ x, V x → V' x → False)
    (hd : ∀ x, D x → D' x → False)
    (hj : ¬ D d) (hj' : ¬ D' d) :
    Path s v (fun x => V x ∨ V' x) (fun x => D x ∨ x = d ∨ D' x) :=
  relabel (join a b hv hd (he.symm ▸ hj) (he.symm ▸ hj')) (by intro x; rfl)
    (by intro x; simp only [he])

def Zig (l u : Int) (r : Nat) : Prop :=
  Nonempty (Path l (u-(r:Int)+1) (fun x => Icc l (l+(r:Int)-1) x ∨ Icc (u-(r:Int)+1) u x)
    (Icc (u-l-2*(r:Int)+2) (u-l)))

theorem zig (r : Nat) (hr : 1 ≤ r) (l u : Int) (hu : 2*(r:Int)-1 ≤ u-l) : Zig l u r := by
  induction r generalizing l u with
  | zero => omega
  | succ r ih =>
    by_cases h : r=0
    · subst r
      let p := joinWith (d:=u-l) (single l) (single u) (by unfold ad; split <;> omega) (by intro x h h'; omega) (by simp) (by simp) (by simp)
      refine ⟨⟨p.rest, ?_, ?_, ?_⟩⟩
      · have hh := p.end_eq; omega
      · apply exact_congr p.vertices; intro x; simp only [Icc,false_or,or_false]; omega
      · apply exact_congr p.diffs; intro x; simp only [Icc,false_or,or_false]; omega
    · have hpos : 1 ≤ r := by omega
      obtain ⟨q⟩ := ih hpos (l+1) (u-1) (by omega)
      let p := joinWith (d:=u-l) (single l) (single u) (by unfold ad; split <;> omega) (by intro x h h'; omega) (by simp) (by simp) (by simp)
      let pq := joinWith (d:=u-l-1) p q (by unfold ad; split <;> omega)
        (by intro x h h'; simp only [Icc,false_or,or_false] at *; omega)
        (by intro x h h'; simp only [Icc,false_or,or_false] at *; omega)
        (by simp only [false_or,or_false]; omega)
        (by simp only [Icc,false_or,or_false]; omega)
      refine ⟨⟨pq.rest, ?_, ?_, ?_⟩⟩
      · have hh := pq.end_eq; omega
      · apply exact_congr pq.vertices; intro x; simp only [Icc,false_or,or_false]; omega
      · apply exact_congr pq.diffs; intro x; simp only [Icc,false_or,or_false]; omega


def Outer (j q t : Int) : Prop :=
  Nonempty (Path j (2*q-t+j) (fun x => Icc 1 t x ∨ Icc (2*q-t+1) (2*q) x)
    (Icc (2*q-2*t+1) (2*q-1)))

theorem outer2 (q t : Int) (ht : 2 ≤ t) (hq : t ≤ q) : Outer 2 q t := by
  have he : (t.toNat:Int) = t := by omega
  have H : Outer 2 q (t.toNat:Int) := O2 q t.toNat (by omega) (by omega)
  rw [he] at H
  exact H

theorem outer3 (q t : Int) (ht : 3 ≤ t) (hq : t ≤ q) : Outer 3 q t := by
  have he : (t.toNat:Int) = t := by omega
  have H : Outer 3 q (t.toNat:Int) := O3 q t.toNat (by omega) (by omega)
  rw [he] at H
  exact H

def ZigI (l u r : Int) : Prop :=
  Nonempty (Path l (u-r+1) (fun x => Icc l (l+r-1) x ∨ Icc (u-r+1) u x)
    (Icc (u-l-2*r+2) (u-l)))

theorem zigI (l u r : Int) (hr : 1 ≤ r) (hu : 2*r-1 ≤ u-l) : ZigI l u r := by
  have he : (r.toNat:Int) = r := by omega
  have H : ZigI l u (r.toNat:Int) := zig r.toNat (by omega) l u (by omega)
  rw [he] at H
  exact H

/-- A graceful permutation of [1,2q] with the required three initial entries. -/
def Prefix (q B : Int) : Prop :=
  1 < B ∧ B < q ∧ ∃ tail : List Int,
    Exact ((q+B) :: B :: (q+1) :: tail) (Icc 1 (2*q)) ∧
    Exact (differences (q+B) (B :: (q+1) :: tail)) (Icc 1 (2*q-1))

set_option maxHeartbeats 2000000

/-- Checked concatenation: the only generated obligations are disjoint affine
    vertex/difference intervals and the exact bridge difference. -/
macro "cj(" d:term "," a:term "," b:term ")" : term =>
  `(joinWith (d:=$d) $a $b
    (by unfold ad; split <;> omega)
    (by intro x h h'; (try simp only [Icc,false_or,or_false] at *) <;> first | trivial | omega)
    (by intro x h h'; (try simp only [Icc,false_or,or_false] at *) <;> first | trivial | omega)
    (by (try simp only [Icc,false_or,or_false]) <;> first | trivial | omega)
    (by (try simp only [Icc,false_or,or_false]) <;> first | trivial | omega))

theorem family9 (k : Int) (hk : 0 ≤ k) : Prefix (4*k+9) (2*k+5) := by
  let piece0 := single ((4*k+9)+(2*k+5))
  let piece1 := single (2*k+5)
  let piece2 := single ((4*k+9)+1)
  obtain ⟨piece3⟩ := outer2 (4*k + 9) (2*k + 4) (by omega) (by omega)
  obtain ⟨piece4⟩ := zigI (2*k + 6) (6*k + 13) (k + 1) (by omega) (by omega)
  let piece5 := single (3*k + 7)
  obtain ⟨piece6⟩ := zigI (3*k + 8) (5*k + 12) (k + 2) (by omega) (by omega)
  let p0 := piece0
  let p1 := cj((4*k + 9), p0, piece1)
  let p2 := cj((2*k + 5), p1, piece2)
  let p3 := cj((4*k + 8), p2, piece3)
  let p4 := cj((4*k + 10), p3, piece4)
  let p5 := cj((2*k + 6), p4, piece5)
  let p6 := cj((1), p5, piece6)
  obtain ⟨tail,ht⟩ : ∃ tail, p6.rest = (2*k+5) :: ((4*k+9)+1) :: tail := by
    exact ⟨_,rfl⟩
  refine ⟨by omega,by omega,tail,?_,?_⟩
  · rw [←ht]
    apply exact_congr p6.vertices
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega
  · rw [←ht]
    apply exact_congr p6.diffs
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega

theorem family10 (k : Int) (hk : 0 ≤ k) : Prefix (4*k+10) (2*k+6) := by
  let piece0 := single ((4*k+10)+(2*k+6))
  let piece1 := single (2*k+6)
  let piece2 := single ((4*k+10)+1)
  obtain ⟨piece3⟩ := outer2 (4*k + 10) (2*k + 3) (by omega) (by omega)
  let piece4 := single (2*k + 5)
  let piece5 := single (6*k + 17)
  let piece6 := single (2*k + 4)
  let piece7 := single (6*k + 15)
  obtain ⟨piece8⟩ := zigI (2*k + 7) (6*k + 14) (k + 1) (by omega) (by omega)
  let piece9 := single (3*k + 8)
  obtain ⟨piece10⟩ := zigI (3*k + 9) (5*k + 13) (k + 2) (by omega) (by omega)
  let p0 := piece0
  let p1 := cj((4*k + 10), p0, piece1)
  let p2 := cj((2*k + 5), p1, piece2)
  let p3 := cj((4*k + 9), p2, piece3)
  let p4 := cj((4*k + 14), p3, piece4)
  let p5 := cj((4*k + 12), p4, piece5)
  let p6 := cj((4*k + 13), p5, piece6)
  let p7 := cj((4*k + 11), p6, piece7)
  let p8 := cj((4*k + 8), p7, piece8)
  let p9 := cj((2*k + 6), p8, piece9)
  let p10 := cj((1), p9, piece10)
  obtain ⟨tail,ht⟩ : ∃ tail, p10.rest = (2*k+6) :: ((4*k+10)+1) :: tail := by
    exact ⟨_,rfl⟩
  refine ⟨by omega,by omega,tail,?_,?_⟩
  · rw [←ht]
    apply exact_congr p10.vertices
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega
  · rw [←ht]
    apply exact_congr p10.diffs
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega

theorem family12 (k : Int) (hk : 0 ≤ k) : Prefix (4*k+12) (2*k+6) := by
  let piece0 := single ((4*k+12)+(2*k+6))
  let piece1 := single (2*k+6)
  let piece2 := single ((4*k+12)+1)
  obtain ⟨piece3⟩ := outer3 (4*k + 12) (2*k + 4) (by omega) (by omega)
  let piece4 := single (2*k + 7)
  let piece5 := single (6*k + 20)
  let piece6 := single (2*k + 5)
  let piece7 := single (6*k + 19)
  obtain ⟨piece8⟩ := zigI (2*k + 8) (6*k + 17) (k + 1) (by omega) (by omega)
  let piece9 := single (3*k + 9)
  obtain ⟨piece10⟩ := zigI (3*k + 10) (5*k + 16) (k + 3) (by omega) (by omega)
  let p0 := piece0
  let p1 := cj((4*k + 12), p0, piece1)
  let p2 := cj((2*k + 7), p1, piece2)
  let p3 := cj((4*k + 10), p2, piece3)
  let p4 := cj((4*k + 16), p3, piece4)
  let p5 := cj((4*k + 13), p4, piece5)
  let p6 := cj((4*k + 15), p5, piece6)
  let p7 := cj((4*k + 14), p6, piece7)
  let p8 := cj((4*k + 11), p7, piece8)
  let p9 := cj((2*k + 8), p8, piece9)
  let p10 := cj((1), p9, piece10)
  obtain ⟨tail,ht⟩ : ∃ tail, p10.rest = (2*k+6) :: ((4*k+12)+1) :: tail := by
    exact ⟨_,rfl⟩
  refine ⟨by omega,by omega,tail,?_,?_⟩
  · rw [←ht]
    apply exact_congr p10.vertices
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega
  · rw [←ht]
    apply exact_congr p10.diffs
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega

theorem family15 (k : Int) (hk : 0 ≤ k) : Prefix (4*k+15) (2*k+9) := by
  let piece0 := single ((4*k+15)+(2*k+9))
  let piece1 := single (2*k+9)
  let piece2 := single ((4*k+15)+1)
  obtain ⟨piece3⟩ := outer3 (4*k + 15) (2*k + 4) (by omega) (by omega)
  let piece4 := single (2*k + 7)
  let piece5 := single (6*k + 23)
  obtain ⟨piece6⟩ := zigI (2*k + 5) (6*k + 26) (2) (by omega) (by omega)
  let piece7 := single (2*k + 8)
  let piece8 := single (6*k + 22)
  obtain ⟨piece9⟩ := zigI (2*k + 10) (6*k + 21) (k + 2) (by omega) (by omega)
  let piece10 := single (3*k + 12)
  obtain ⟨piece11⟩ := zigI (3*k + 13) (5*k + 19) (k + 3) (by omega) (by omega)
  let p0 := piece0
  let p1 := cj((4*k + 15), p0, piece1)
  let p2 := cj((2*k + 7), p1, piece2)
  let p3 := cj((4*k + 13), p2, piece3)
  let p4 := cj((4*k + 22), p3, piece4)
  let p5 := cj((4*k + 16), p4, piece5)
  let p6 := cj((4*k + 18), p5, piece6)
  let p7 := cj((4*k + 17), p6, piece7)
  let p8 := cj((4*k + 14), p7, piece8)
  let p9 := cj((4*k + 12), p8, piece9)
  let p10 := cj((2*k + 8), p9, piece10)
  let p11 := cj((1), p10, piece11)
  obtain ⟨tail,ht⟩ : ∃ tail, p11.rest = (2*k+9) :: ((4*k+15)+1) :: tail := by
    exact ⟨_,rfl⟩
  refine ⟨by omega,by omega,tail,?_,?_⟩
  · rw [←ht]
    apply exact_congr p11.vertices
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega
  · rw [←ht]
    apply exact_congr p11.diffs
    intro x; (try simp only [Icc,false_or,or_false]) <;> omega


theorem prefix_all (q : Int) (hq : q=9 ∨ q=10 ∨ 12 ≤ q) : ∃ B : Int, Prefix q B := by
  have hr : 0 ≤ q % 4 ∧ q % 4 < 4 := by omega
  by_cases h0 : q % 4 = 0
  · let k := (q-12)/4
    have hk : 0 ≤ k := by omega
    have h : 4*k+12=q := by omega
    exact ⟨2*k+6,h ▸ family12 k hk⟩
  by_cases h1 : q % 4 = 1
  · let k := (q-9)/4
    have hk : 0 ≤ k := by omega
    have h : 4*k+9=q := by omega
    exact ⟨2*k+5,h ▸ family9 k hk⟩
  by_cases h2 : q % 4 = 2
  · let k := (q-10)/4
    have hk : 0 ≤ k := by omega
    have h : 4*k+10=q := by omega
    exact ⟨2*k+6,h ▸ family10 k hk⟩
  · let k := (q-15)/4
    have hk : 0 ≤ k := by omega
    have h : 4*k+15=q := by omega
    exact ⟨2*k+9,h ▸ family15 k hk⟩

#print axioms prefix_all
#print axioms band2
#print axioms band3
#print axioms zig

end Corral104
