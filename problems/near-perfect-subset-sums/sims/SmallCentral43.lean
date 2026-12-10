import Std
set_option maxHeartbeats 0
set_option maxRecDepth 20000

namespace Q12Small43

/-- All weak compositions, with no pruning or presumed orbit classification. -/
def comps : Nat → Nat → List (List Nat)
  | 0, m => if m=0 then [[]] else []
  | d+1,m => (List.range (m+1)).flatMap fun k => (comps d (m-k)).map (k::·)

theorem comps_complete (v : List Nat) (d m : Nat) (hl : v.length=d) (hs : v.sum=m) :
    v ∈ comps d m := by
  induction v generalizing d m with
  | nil => simp at hl hs; subst d; subst m; simp [comps]
  | cons a v ih =>
    cases d with
    | zero => simp at hl
    | succ d =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      simp only [List.sum_cons] at hs
      simp only [comps,List.mem_flatMap,List.mem_range,List.mem_map]
      refine ⟨a,by omega,v,ih d (m-a) hl (by omega),rfl⟩

/-- Expand one entry per indexed occurrence, NOT one per distinct residue. -/
def labels : Nat → List Nat → List Nat
  | _,[] => []
  | x,c::cs => List.replicate c x ++ labels (x+1) cs

/-- Enumerates sums of exactly k distinct indices, reducing each sum mod p. -/
def sums : Nat → List Nat → Nat → List Nat
  | _,_,0 => [0]
  | _,[],_+1 => []
  | p,x::xs,k+1 => sums p xs (k+1) ++ (sums p xs k).map (fun y => (x+y)%p)

def mass : Nat → List Nat → Nat
  | _,[] => 0
  | x,c::cs => x*c + mass (x+1) cs

theorem mass_sound (x : Nat) (v : List Nat) : (labels x v).sum=mass x v := by
  induction v generalizing x with
  | nil => rfl
  | cons c cs ih => simp [labels,mass,List.sum_append,ih,Nat.mul_comm]

def centered (p : Nat) (v : List Nat) : Bool := mass 0 v % p == 0

/-- Exact elementary-symmetric coefficients, with one rolling row. -/
def e : List Nat → Nat → Nat
  | _,0 => 1
  | [],_+1 => 0
  | x::xs,k+1 => e xs (k+1)+x*e xs k

def erow : List Nat → Nat → List Nat
  | [],r => 1::List.replicate r 0
  | x::xs,r => let a:=erow xs r; List.zipWith (fun b c => b+x*c) a (0::a)

theorem erow_length (xs : List Nat) (r : Nat) : (erow xs r).length=r+1 := by
  induction xs with
  | nil => simp [erow]
  | cons x xs ih => simp [erow,List.length_zipWith,ih]

theorem erow_sound (xs : List Nat) (r k : Nat) (hk : k≤r) : (erow xs r).getD k 0=e xs k := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => rfl
    | succ k => simp [erow,e,List.getD_eq_getElem?_getD,List.getElem?_replicate,show k<r by omega]
  | cons x xs ih =>
    have hl := erow_length xs r
    cases k with
    | zero =>
      have h0 : 0<(erow xs r).length := by omega
      have he := ih 0 (by omega)
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h0] at he
      simp only [Option.getD_some] at he
      simp [erow,List.getD_eq_getElem?_getD,List.getElem?_zipWith,List.getElem?_eq_getElem h0,he,e]
    | succ k =>
      have h0 : k<(erow xs r).length := by omega
      have h1 : k+1<(erow xs r).length := by omega
      have he0 := ih k (by omega)
      have he1 := ih (k+1) hk
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h0] at he0
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h1] at he1
      simp only [Option.getD_some] at he0 he1
      simp [erow,List.getD_eq_getElem?_getD,List.getElem?_zipWith,List.getElem?_eq_getElem h0,List.getElem?_eq_getElem h1,he0,he1,e]

/-- Root evaluation; no field operations or division are needed. -/
def rootPass (q w r : Nat) (v : List Nat) : Bool :=
  ((erow ((labels 0 v).map fun x => w^x%q) r).getD r 0)%q==0

/-- Sum of pointwise modularly equal lists, with identical indexing. -/
theorem sum_map_mod_congr {α : Type} (xs : List α) (f g : α → Nat) (q : Nat)
    (h : ∀ x∈xs, f x%q=g x%q) : (xs.map f).sum%q=(xs.map g).sum%q := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.add_mod (f x),Nat.add_mod (g x),h x (by simp),ih (fun y hy => h y (by simp [hy]))]

theorem sum_map_mul {α : Type} (xs : List α) (f : α → Nat) (a : Nat) :
    (xs.map fun x => a*f x).sum=a*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem pow_period (q w p a : Nat) (h : w^p%q=1) : w^(a%p)%q=w^a%q := by
  calc
    w^(a%p)%q = ((w^p)^(a/p)*w^(a%p))%q := by
      rw [Nat.mul_mod,Nat.pow_mod (w^p),h,Nat.one_pow,Nat.mod_mul_mod,Nat.one_mul,Nat.mod_mod]
    _ = w^a%q := by rw [← Nat.pow_mul,← Nat.pow_add,Nat.div_add_mod]

theorem root_eval (p q w : Nat) (h : w^p%q=1) (xs : List Nat) (k : Nat) :
    e (xs.map fun x => w^x%q) k % q = ((sums p xs k).map fun y => w^y).sum%q := by
  induction xs generalizing k with
  | nil => cases k <;> simp [e,sums]
  | cons x xs ih =>
    cases k with
    | zero => simp [e,sums]
    | succ k =>
      simp only [List.map_cons,e,sums,List.map_append,List.sum_append,List.map_map,Function.comp_def]
      have ht : ((sums p xs k).map fun y => w^((x+y)%p)).sum%q =
          ((sums p xs k).map fun y => w^x*w^y).sum%q := by
        apply sum_map_mod_congr
        intro y hy
        rw [pow_period q w p (x+y) h,Nat.pow_add]
      rw [sum_map_mul] at ht
      rw [Nat.add_mod (e _ _),Nat.add_mod ((sums p xs (k+1)).map _).sum,ih (k+1),ht,
        Nat.mul_mod (w^x%q),Nat.mod_mod,ih k,← Nat.mul_mod]

def target (p n : Nat) : List Nat := (List.range p).flatMap (fun x => List.replicate n x)

theorem sum_perm {xs ys : List Nat} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Nat.add_comm,Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem target_root_sum (xs : List Nat) (n w : Nat) :
    ((xs.flatMap fun x => List.replicate n x).map fun y => w^y).sum = n*(xs.map fun y => w^y).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.sum_append,ih,Nat.mul_add]

theorem rootPass_necessary (p q w r n : Nat) (v : List Nat)
    (horder : w^p%q=1) (hgeom : ((List.range p).map fun y => w^y).sum%q=0)
    (hu : (sums p (labels 0 v) r).Perm (target p n)) : rootPass q w r v=true := by
  unfold rootPass
  rw [erow_sound _ r r (by omega),root_eval p q w horder]
  rw [sum_perm (hu.map (fun y => w^y)),target,target_root_sum,Nat.mul_mod,hgeom,Nat.mul_zero,Nat.zero_mod]
  rfl

def root3 (v : List Nat) : Bool := rootPass 19 7 5 v
def root7 (r : Nat) (v : List Nat) : Bool := rootPass 29 7 r v && rootPass 29 16 r v
def root9 (v : List Nat) : Bool := rootPass 19 4 5 v && rootPass 19 6 5 v && rootPass 19 7 5 v

def odds (v : List Nat) : Nat := (v.filter (fun x => x%2==1)).length

def regular9 : List Nat := [2,1,1,1,1,1,1,1,1]
def regular3 : List Nat := [4,3,3]
def regular7 : List Nat := [2,1,1,1,1,1,1]
def exceptional7a : List Nat := [5,1,1,0,1,0,0]
def exceptional7b : List Nat := [5,0,0,1,0,1,1]

def good9 (v : List Nat) : Bool := !(centered 9 v && root9 v) || v==regular9
def good3 (v : List Nat) : Bool := !(centered 3 v && root3 v) || v==regular3
def good7r5 (v : List Nat) : Bool := !(centered 7 v && decide (odds v ≤ 2) && root7 5 v)
def good7r4 (v : List Nat) : Bool := !(centered 7 v && root7 4 v) || [regular7,exceptional7a,exceptional7b].contains v

/-- Independent fixed-prefix chunking of the exhaustive composition proof. -/
def checkTree : Nat → Nat → (List Nat → Bool) → Bool
  | 0,m,ok => if m=0 then ok [] else true
  | d+1,m,ok => (List.range (m+1)).all fun a => checkTree d (m-a) (fun t => ok (a::t))

theorem checkTree_sound (d m : Nat) (ok : List Nat → Bool) (hc : checkTree d m ok=true)
    (v : List Nat) (hl : v.length=d) (hs : v.sum=m) : ok v=true := by
  induction d generalizing m ok v with
  | zero => have hv : v=[] := List.length_eq_zero_iff.mp hl; subst v; simp at hs; subst m; simpa [checkTree] using hc
  | succ d ih =>
    cases v with
    | nil => simp at hl
    | cons a t =>
      have ha : a≤m := by simp at hs; omega
      have h := List.all_eq_true.mp hc a (List.mem_range.mpr (by omega))
      exact ih (m-a) (fun t => ok (a::t)) h t (by simp at hl; omega) (by simp at hs; omega)

def row (d m a : Nat) (ok : List Nat → Bool) : Bool :=
  checkTree d (m-a) (fun t => ok (a::t))

theorem row_cover (d m : Nat) (ok : List Nat → Bool)
    (hr : ∀ a, a≤m → row d m a ok=true)
    (v : List Nat) (hl : v.length=d+1) (hs : v.sum=m) : ok v=true := by
  cases v with
  | nil => simp at hl
  | cons a t =>
    have ha : a≤m := by simp at hs; omega
    exact checkTree_sound d (m-a) (fun t => ok (a::t)) (hr a ha) t (by simp at hl; omega) (by simp at hs; omega)


-- The three short censuses and every prefix of the longer C9 census are
-- decided in the kernel, not by native_decide.
theorem c3_rows : ∀ a, a≤10 → row 2 10 a good3 = true := by
  intro a ha
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem c7r4_rows : ∀ a, a≤8 → row 6 8 a good7r4 = true := by
  intro a ha
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem c7r5_rows : ∀ a, a≤10 → row 6 10 a good7r5 = true := by
  intro a ha
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide



theorem c9_0_0 : checkTree 7 10 (fun t => good9 (0::0::t)) = true := by decide

theorem c9_0_1 : checkTree 7 9 (fun t => good9 (0::1::t)) = true := by decide

theorem c9_0_2 : checkTree 7 8 (fun t => good9 (0::2::t)) = true := by decide

theorem c9_0_3 : checkTree 7 7 (fun t => good9 (0::3::t)) = true := by decide

theorem c9_0_4 : checkTree 7 6 (fun t => good9 (0::4::t)) = true := by decide

theorem c9_0_5 : checkTree 7 5 (fun t => good9 (0::5::t)) = true := by decide

theorem c9_0_6 : checkTree 7 4 (fun t => good9 (0::6::t)) = true := by decide

theorem c9_0_7 : checkTree 7 3 (fun t => good9 (0::7::t)) = true := by decide

theorem c9_0_8 : checkTree 7 2 (fun t => good9 (0::8::t)) = true := by decide

theorem c9_0_9 : checkTree 7 1 (fun t => good9 (0::9::t)) = true := by decide

theorem c9_0_10 : checkTree 7 0 (fun t => good9 (0::10::t)) = true := by decide

theorem c9_row0 : row 8 10 0 good9=true := by
  change (List.range (11)).all (fun b => checkTree 7 (10-b) (fun t => good9 (0::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 ∨ b=8 ∨ b=9 ∨ b=10 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_0_0
  · exact c9_0_1
  · exact c9_0_2
  · exact c9_0_3
  · exact c9_0_4
  · exact c9_0_5
  · exact c9_0_6
  · exact c9_0_7
  · exact c9_0_8
  · exact c9_0_9
  · exact c9_0_10

theorem c9_1_0 : checkTree 7 9 (fun t => good9 (1::0::t)) = true := by decide

theorem c9_1_1 : checkTree 7 8 (fun t => good9 (1::1::t)) = true := by decide

theorem c9_1_2 : checkTree 7 7 (fun t => good9 (1::2::t)) = true := by decide

theorem c9_1_3 : checkTree 7 6 (fun t => good9 (1::3::t)) = true := by decide

theorem c9_1_4 : checkTree 7 5 (fun t => good9 (1::4::t)) = true := by decide

theorem c9_1_5 : checkTree 7 4 (fun t => good9 (1::5::t)) = true := by decide

theorem c9_1_6 : checkTree 7 3 (fun t => good9 (1::6::t)) = true := by decide

theorem c9_1_7 : checkTree 7 2 (fun t => good9 (1::7::t)) = true := by decide

theorem c9_1_8 : checkTree 7 1 (fun t => good9 (1::8::t)) = true := by decide

theorem c9_1_9 : checkTree 7 0 (fun t => good9 (1::9::t)) = true := by decide

theorem c9_row1 : row 8 10 1 good9=true := by
  change (List.range (10)).all (fun b => checkTree 7 (9-b) (fun t => good9 (1::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 ∨ b=8 ∨ b=9 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_1_0
  · exact c9_1_1
  · exact c9_1_2
  · exact c9_1_3
  · exact c9_1_4
  · exact c9_1_5
  · exact c9_1_6
  · exact c9_1_7
  · exact c9_1_8
  · exact c9_1_9

theorem c9_2_0 : checkTree 7 8 (fun t => good9 (2::0::t)) = true := by decide

theorem c9_2_1 : checkTree 7 7 (fun t => good9 (2::1::t)) = true := by decide

theorem c9_2_2 : checkTree 7 6 (fun t => good9 (2::2::t)) = true := by decide

theorem c9_2_3 : checkTree 7 5 (fun t => good9 (2::3::t)) = true := by decide

theorem c9_2_4 : checkTree 7 4 (fun t => good9 (2::4::t)) = true := by decide

theorem c9_2_5 : checkTree 7 3 (fun t => good9 (2::5::t)) = true := by decide

theorem c9_2_6 : checkTree 7 2 (fun t => good9 (2::6::t)) = true := by decide

theorem c9_2_7 : checkTree 7 1 (fun t => good9 (2::7::t)) = true := by decide

theorem c9_2_8 : checkTree 7 0 (fun t => good9 (2::8::t)) = true := by decide

theorem c9_row2 : row 8 10 2 good9=true := by
  change (List.range (9)).all (fun b => checkTree 7 (8-b) (fun t => good9 (2::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 ∨ b=8 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_2_0
  · exact c9_2_1
  · exact c9_2_2
  · exact c9_2_3
  · exact c9_2_4
  · exact c9_2_5
  · exact c9_2_6
  · exact c9_2_7
  · exact c9_2_8

theorem c9_3_0 : checkTree 7 7 (fun t => good9 (3::0::t)) = true := by decide

theorem c9_3_1 : checkTree 7 6 (fun t => good9 (3::1::t)) = true := by decide

theorem c9_3_2 : checkTree 7 5 (fun t => good9 (3::2::t)) = true := by decide

theorem c9_3_3 : checkTree 7 4 (fun t => good9 (3::3::t)) = true := by decide

theorem c9_3_4 : checkTree 7 3 (fun t => good9 (3::4::t)) = true := by decide

theorem c9_3_5 : checkTree 7 2 (fun t => good9 (3::5::t)) = true := by decide

theorem c9_3_6 : checkTree 7 1 (fun t => good9 (3::6::t)) = true := by decide

theorem c9_3_7 : checkTree 7 0 (fun t => good9 (3::7::t)) = true := by decide

theorem c9_row3 : row 8 10 3 good9=true := by
  change (List.range (8)).all (fun b => checkTree 7 (7-b) (fun t => good9 (3::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_3_0
  · exact c9_3_1
  · exact c9_3_2
  · exact c9_3_3
  · exact c9_3_4
  · exact c9_3_5
  · exact c9_3_6
  · exact c9_3_7

theorem c9_4_0 : checkTree 7 6 (fun t => good9 (4::0::t)) = true := by decide

theorem c9_4_1 : checkTree 7 5 (fun t => good9 (4::1::t)) = true := by decide

theorem c9_4_2 : checkTree 7 4 (fun t => good9 (4::2::t)) = true := by decide

theorem c9_4_3 : checkTree 7 3 (fun t => good9 (4::3::t)) = true := by decide

theorem c9_4_4 : checkTree 7 2 (fun t => good9 (4::4::t)) = true := by decide

theorem c9_4_5 : checkTree 7 1 (fun t => good9 (4::5::t)) = true := by decide

theorem c9_4_6 : checkTree 7 0 (fun t => good9 (4::6::t)) = true := by decide

theorem c9_row4 : row 8 10 4 good9=true := by
  change (List.range (7)).all (fun b => checkTree 7 (6-b) (fun t => good9 (4::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_4_0
  · exact c9_4_1
  · exact c9_4_2
  · exact c9_4_3
  · exact c9_4_4
  · exact c9_4_5
  · exact c9_4_6

theorem c9_5_0 : checkTree 7 5 (fun t => good9 (5::0::t)) = true := by decide

theorem c9_5_1 : checkTree 7 4 (fun t => good9 (5::1::t)) = true := by decide

theorem c9_5_2 : checkTree 7 3 (fun t => good9 (5::2::t)) = true := by decide

theorem c9_5_3 : checkTree 7 2 (fun t => good9 (5::3::t)) = true := by decide

theorem c9_5_4 : checkTree 7 1 (fun t => good9 (5::4::t)) = true := by decide

theorem c9_5_5 : checkTree 7 0 (fun t => good9 (5::5::t)) = true := by decide

theorem c9_row5 : row 8 10 5 good9=true := by
  change (List.range (6)).all (fun b => checkTree 7 (5-b) (fun t => good9 (5::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_5_0
  · exact c9_5_1
  · exact c9_5_2
  · exact c9_5_3
  · exact c9_5_4
  · exact c9_5_5

theorem c9_6_0 : checkTree 7 4 (fun t => good9 (6::0::t)) = true := by decide

theorem c9_6_1 : checkTree 7 3 (fun t => good9 (6::1::t)) = true := by decide

theorem c9_6_2 : checkTree 7 2 (fun t => good9 (6::2::t)) = true := by decide

theorem c9_6_3 : checkTree 7 1 (fun t => good9 (6::3::t)) = true := by decide

theorem c9_6_4 : checkTree 7 0 (fun t => good9 (6::4::t)) = true := by decide

theorem c9_row6 : row 8 10 6 good9=true := by
  change (List.range (5)).all (fun b => checkTree 7 (4-b) (fun t => good9 (6::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl
  · exact c9_6_0
  · exact c9_6_1
  · exact c9_6_2
  · exact c9_6_3
  · exact c9_6_4

theorem c9_7_0 : checkTree 7 3 (fun t => good9 (7::0::t)) = true := by decide

theorem c9_7_1 : checkTree 7 2 (fun t => good9 (7::1::t)) = true := by decide

theorem c9_7_2 : checkTree 7 1 (fun t => good9 (7::2::t)) = true := by decide

theorem c9_7_3 : checkTree 7 0 (fun t => good9 (7::3::t)) = true := by decide

theorem c9_row7 : row 8 10 7 good9=true := by
  change (List.range (4)).all (fun b => checkTree 7 (3-b) (fun t => good9 (7::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 ∨ b=3 := by omega
  rcases h with rfl | rfl | rfl | rfl
  · exact c9_7_0
  · exact c9_7_1
  · exact c9_7_2
  · exact c9_7_3

theorem c9_8_0 : checkTree 7 2 (fun t => good9 (8::0::t)) = true := by decide

theorem c9_8_1 : checkTree 7 1 (fun t => good9 (8::1::t)) = true := by decide

theorem c9_8_2 : checkTree 7 0 (fun t => good9 (8::2::t)) = true := by decide

theorem c9_row8 : row 8 10 8 good9=true := by
  change (List.range (3)).all (fun b => checkTree 7 (2-b) (fun t => good9 (8::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases h with rfl | rfl | rfl
  · exact c9_8_0
  · exact c9_8_1
  · exact c9_8_2

theorem c9_9_0 : checkTree 7 1 (fun t => good9 (9::0::t)) = true := by decide

theorem c9_9_1 : checkTree 7 0 (fun t => good9 (9::1::t)) = true := by decide

theorem c9_row9 : row 8 10 9 good9=true := by
  change (List.range (2)).all (fun b => checkTree 7 (1-b) (fun t => good9 (9::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 ∨ b=1 := by omega
  rcases h with rfl | rfl
  · exact c9_9_0
  · exact c9_9_1

theorem c9_10_0 : checkTree 7 0 (fun t => good9 (10::0::t)) = true := by decide

theorem c9_row10 : row 8 10 10 good9=true := by
  change (List.range (1)).all (fun b => checkTree 7 (0-b) (fun t => good9 (10::b::t))) = true
  apply List.all_eq_true.mpr
  intro b hb
  have hb' := List.mem_range.mp hb
  have h : b=0 := by omega
  subst b
  exact c9_10_0

theorem c9_rows : ∀ a, a≤10 → row 8 10 a good9=true := by
  intro a ha
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c9_row0
  · exact c9_row1
  · exact c9_row2
  · exact c9_row3
  · exact c9_row4
  · exact c9_row5
  · exact c9_row6
  · exact c9_row7
  · exact c9_row8
  · exact c9_row9
  · exact c9_row10

-- End-to-end scalar necessary statements, based on the actual indexed sum list.
theorem cyclic3_profile (v : List Nat) (hl : v.length=3) (hs : v.sum=10)
    (hc : centered 3 v=true) (hu : (sums 3 (labels 0 v) 5).Perm (target 3 84)) : v=regular3 := by
  have h := row_cover 2 10 good3 c3_rows v hl hs
  have h1 := rootPass_necessary 3 19 7 5 84 v (by decide) (by decide) hu
  simpa [good3,root3,hc,h1] using h

theorem cyclic9_profile (v : List Nat) (hl : v.length=9) (hs : v.sum=10)
    (hc : centered 9 v=true) (hu : (sums 9 (labels 0 v) 5).Perm (target 9 28)) : v=regular9 := by
  have h := row_cover 8 10 good9 c9_rows v hl hs
  have h1 := rootPass_necessary 9 19 4 5 28 v (by decide) (by decide) hu
  have h2 := rootPass_necessary 9 19 6 5 28 v (by decide) (by decide) hu
  have h3 := rootPass_necessary 9 19 7 5 28 v (by decide) (by decide) hu
  simpa [good9,root9,hc,h1,h2,h3] using h

theorem cyclic7_r5_impossible (v : List Nat) (hl : v.length=7) (hs : v.sum=10)
    (hc : centered 7 v=true) (ho : odds v≤2) (hu : (sums 7 (labels 0 v) 5).Perm (target 7 36)) : False := by
  have h := row_cover 6 10 good7r5 c7r5_rows v hl hs
  have h1 := rootPass_necessary 7 29 7 5 36 v (by decide) (by decide) hu
  have h2 := rootPass_necessary 7 29 16 5 36 v (by decide) (by decide) hu
  simp [good7r5,root7,hc,ho,h1,h2] at h

theorem cyclic7_r4_profile (v : List Nat) (hl : v.length=7) (hs : v.sum=8)
    (hc : centered 7 v=true) (hu : (sums 7 (labels 0 v) 4).Perm (target 7 10)) :
    v ∈ [regular7,exceptional7a,exceptional7b] := by
  have h := row_cover 6 8 good7r4 c7r4_rows v hl hs
  have h1 := rootPass_necessary 7 29 7 4 10 v (by decide) (by decide) hu
  have h2 := rootPass_necessary 7 29 16 4 10 v (by decide) (by decide) hu
  simpa [good7r4,root7,hc,h1,h2] using h

#print axioms erow_sound
#print axioms rootPass_necessary
#print axioms checkTree_sound
#print axioms cyclic3_profile
#print axioms cyclic9_profile
#print axioms cyclic7_r5_impossible
#print axioms cyclic7_r4_profile
end Q12Small43
