import Std

namespace JohnsonWalsh75

/-- The Boolean cube, with each word appearing exactly once. -/
def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (false::·) ++ (cube n).map (true::·)

def flipAt : Nat → List Bool → List Bool
  | _, [] => []
  | 0, b::xs => (!b)::xs
  | j+1, b::xs => b::flipAt j xs

def hit : List Bool → Nat → Bool
  | [], _ => false
  | b::_, 0 => b
  | _::bs,j+1 => hit bs j

def restrict : List Bool → List Bool → List Bool
  | b::bs,x::xs => if b then x::restrict bs xs else restrict bs xs
  | _,_ => []

def sign : List Bool → Int
  | [] => 1
  | b::bs => (if b then -1 else 1)*sign bs

def weight : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0)+weight bs

theorem cubeLength (n : Nat) (x : List Bool) (h : x ∈ cube n) : x.length=n := by
  induction n generalizing x with
  | zero => simp [cube] at h; simp [h]
  | succ n ih =>
    simp [cube] at h
    rcases h with ⟨y,hy,rfl⟩ | ⟨y,hy,rfl⟩ <;> simp [ih y hy]

theorem cubeFlip (n j : Nat) (h : j<n) : ((cube n).map (flipAt j)).Perm (cube n) := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    cases j with
    | zero =>
      simp only [cube,List.map_append,List.map_map,Function.comp_def,flipAt,Bool.not_false,Bool.not_true]
      exact List.perm_append_comm
    | succ j =>
      simp only [cube,List.map_append,List.map_map,Function.comp_def,flipAt]
      have h' := ih j (by omega)
      have ha := h'.map (false::·)
      have hb := h'.map (true::·)
      simpa only [List.map_map,Function.comp_def] using ha.append hb

theorem restrictFlipFalse (T x : List Bool) (j : Nat) (h : hit T j=false) :
    restrict T (flipAt j x)=restrict T x := by
  induction j generalizing T x with
  | zero =>
    cases T with
    | nil => simp [restrict]
    | cons b bs =>
      cases x with
      | nil => simp [flipAt,restrict]
      | cons a xs => simp [hit] at h; simp [restrict,flipAt,h]
  | succ j ih =>
    cases T with
    | nil => simp [restrict]
    | cons b bs =>
      cases x with
      | nil => simp [restrict,flipAt]
      | cons a xs =>
        simp only [hit] at h
        simp [restrict,flipAt,ih bs xs h]

theorem signFlipTrue (S x : List Bool) (j : Nat) (h : hit S j=true) (hj : j<x.length) :
    sign (restrict S (flipAt j x)) = -sign (restrict S x) := by
  induction j generalizing S x with
  | zero =>
    cases S with
    | nil => simp [hit] at h
    | cons b bs =>
      cases x with
      | nil => simp at hj
      | cons a xs =>
        simp [hit] at h
        cases a <;> simp [restrict,flipAt,h,sign] <;> grind
  | succ j ih =>
    cases S with
    | nil => simp [hit] at h
    | cons b bs =>
      cases x with
      | nil => simp at hj
      | cons a xs =>
        simp only [hit] at h
        have h' := ih bs xs h (by simp at hj; omega)
        cases b <;> simp [restrict,flipAt,sign,h'] <;> grind

theorem permSumInt {l r : List Int} (hp : l.Perm r) : l.sum = r.sum := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem weightLeLength (S : List Bool) : weight S ≤ S.length := by
  induction S with
  | nil => simp [weight]
  | cons b bs ih => cases b <;> simp [weight] <;> omega

/-- General Walsh cancellation when the column omits a character coordinate. -/
theorem walshCancel (n j : Nat) (S T : List Bool) (f : List Bool → Int)
    (hj : j<n) (hs : hit S j=true) (ht : hit T j=false) :
    ((cube n).map (fun x => sign (restrict S x)*f (restrict T x))).sum=0 := by
  let g := fun x => sign (restrict S x)*f (restrict T x)
  have hp := (cubeFlip n j hj).map g
  have he := permSumInt hp
  have hmap : ((cube n).map (fun x => g (flipAt j x))).sum = ((cube n).map (fun x => -g x)).sum := by
    congr 1
    apply List.map_congr_left
    intro x hx
    have hl := cubeLength n x hx
    dsimp [g]
    rw [restrictFlipFalse T x j ht, signFlipTrue S x j hs (by omega)]
    grind
  simp only [List.map_map,Function.comp_def] at he
  rw [hmap] at he
  have hn : ∀ l : List (List Bool), (l.map (fun x => -g x)).sum = -(l.map g).sum := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih => simp [ih]; omega
  rw [hn] at he
  change (List.map g (cube n)).sum=0
  omega

/-- Every restricted word has precisely 2^(unselected coordinates) extensions;
    stated as an identity for arbitrary integer test functions. -/
theorem restrictionSum (S : List Bool) (f : List Bool → Int) :
    ((cube S.length).map (fun x => f (restrict S x))).sum =
      (2:Int)^(S.length-weight S)*((cube (weight S)).map f).sum := by
  induction S generalizing f with
  | nil => simp [cube,weight,restrict]
  | cons b bs ih =>
    cases b with
    | false =>
      simp only [List.length_cons,cube,List.map_append,List.map_map,Function.comp_def,restrict,Bool.false_eq_true,ite_false,List.sum_append,weight,Nat.zero_add]
      rw [ih]
      have hw := weightLeLength bs
      have he : bs.length+1-weight bs = (bs.length-weight bs)+1 := by omega
      rw [he,Int.pow_succ]
      grind
    | true =>
      simp only [List.length_cons,cube,List.map_append,List.map_map,Function.comp_def,restrict,ite_true,List.sum_append,weight]
      have he : 1+weight bs = weight bs+1 := by omega
      rw [he]
      simp only [cube,List.map_append,List.map_map,Function.comp_def,List.sum_append]
      rw [ih (fun x => f (false::x)),ih (fun x => f (true::x))]
      have hsub : bs.length+1-(weight bs+1)=bs.length-weight bs := by omega
      rw [hsub]
      grind

/-- Balanced signed binary expansion cannot vanish nontrivially. -/
def signedValue : List Int → Int
  | [] => 0
  | a::as => a+2*signedValue as

theorem signedBinary (ds : List Int) (h : ∀ d ∈ ds, -1 ≤ d ∧ d ≤ 1)
    (hz : signedValue ds=0) : ∀ d ∈ ds, d=0 := by
  induction ds with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have htail : ∀ d ∈ as, -1 ≤ d ∧ d ≤ 1 := fun d hd => h d (by simp [hd])
    simp only [signedValue] at hz
    have ha0 : a=0 := by omega
    have htail0 : signedValue as=0 := by omega
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact ha0
    · exact ih htail htail0 d hd

/-- Sum of row contributions under column complementation. -/
def dot (xs : List (Bool × Bool × Int)) : Int :=
  (xs.map (fun (a,_,d) => if a then d else 0)).sum

def flippedDot (xs : List (Bool × Bool × Int)) : Int :=
  (xs.map (fun (a,b,d) => if a != b then d else 0)).sum

def signedDot (xs : List (Bool × Bool × Int)) : Int :=
  (xs.map (fun (a,b,d) => if a then (if b then -d else d) else 0)).sum

def offset (xs : List (Bool × Bool × Int)) : Int :=
  (xs.map (fun (_,b,d) => if b then d else 0)).sum

theorem columnFlipIdentity (xs : List (Bool × Bool × Int)) :
    flippedDot xs = signedDot xs + offset xs := by
  induction xs with
  | nil => simp [flippedDot,signedDot,offset]
  | cons p tail ih =>
    rcases p with ⟨a,b,d⟩
    cases a <;> cases b <;> simp [flippedDot,signedDot,offset] at ih ⊢ <;> omega

/-- Calibration is enough to force the common padding value to zero. -/
theorem calibration (n : Nat) (c : Int) (hN : 0<n) (h : (n:Int)*c=0) : c=0 := by
  have hn : (0:Int)<(n:Int) := by exact_mod_cast hN
  rcases Int.mul_eq_zero.mp h with h0 | hc
  · omega
  · exact hc

#print axioms cubeFlip
#print axioms walshCancel
#print axioms restrictionSum
#print axioms signedBinary
#print axioms columnFlipIdentity
#print axioms calibration

end JohnsonWalsh75
