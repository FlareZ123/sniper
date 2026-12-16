import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace Johnson17Witness75

/-- Integer dot product; unused tails are zero-padded. -/
def dot : List Int → List Int → Int
  | a::as, d::ds => a*d+dot as ds
  | _,_ => 0

def addRow : List Int → List Int → List Int
  | [],v => v
  | u,[] => u
  | a::as,b::bs => (a+b)::addRow as bs

def scaleRow (c : Int) (r : List Int) : List Int := r.map (c*·)

def combine : List Int → List (List Int) → List Int
  | c::cs,r::rs => addRow (scaleRow c r) (combine cs rs)
  | _,_ => []

theorem dot_add (u v d : List Int) : dot (addRow u v) d = dot u d + dot v d := by
  induction d generalizing u v with
  | nil => cases u <;> cases v <;> simp [dot,addRow]
  | cons a ds ih =>
    cases u <;> cases v <;> simp [dot,addRow,ih,Int.add_mul] <;> omega

theorem dot_scale (c : Int) (r d : List Int) : dot (scaleRow c r) d = c * dot r d := by
  induction d generalizing r with
  | nil => cases r <;> simp [scaleRow,dot]
  | cons a ds ih =>
    cases r with
    | nil => simp [scaleRow,dot]
    | cons b bs =>
      simp only [scaleRow,List.map_cons,dot]
      change c*b*a+dot (scaleRow c bs) ds = c*(b*a+dot bs ds)
      rw [ih,Int.mul_add,Int.mul_assoc]

theorem dot_combine_zero (cs : List Int) (rs : List (List Int)) (d : List Int)
    (h : ∀ r ∈ rs, dot r d=0) : dot (combine cs rs) d=0 := by
  induction cs generalizing rs with
  | nil => simp [combine,dot]
  | cons c cs ih =>
    cases rs with
    | nil => simp [combine,dot]
    | cons r rs =>
      simp only [combine,dot_add,dot_scale]
      rw [h r (by simp),ih rs (fun u hu => h u (by simp [hu]))]
      simp

/-- A symmetric residual bound for any signed ternary assignment. -/
def ab (a : Int) : Int := max a (-a)
def slack (r : List Int) : Int := (r.map ab).sum

def Ternary (ds : List Int) : Prop := ∀ d ∈ ds, d = -1 ∨ d=0 ∨ d=1

theorem ab_nonneg (a : Int) : 0 ≤ ab a := by
  unfold ab
  omega

theorem slack_nonneg (r : List Int) : 0 ≤ slack r := by
  induction r with
  | nil => simp [slack]
  | cons a as ih =>
    change 0 ≤ ab a+slack as
    have := ab_nonneg a
    omega

theorem mul_bound (a d : Int) (h : d = -1 ∨ d=0 ∨ d=1) : -ab a ≤ a*d ∧ a*d ≤ ab a := by
  rcases h with rfl | rfl | rfl <;> simp [ab] <;> omega

theorem dot_bound (r ds : List Int) (h : Ternary ds) : -slack r ≤ dot r ds ∧ dot r ds ≤ slack r := by
  induction r generalizing ds with
  | nil => simp [slack,dot]
  | cons a as ih =>
    cases ds with
    | nil => have := slack_nonneg (a::as); simp [dot]; omega
    | cons d ds =>
      have hd := mul_bound a d (h d (by simp))
      have ht := ih ds (fun x hx => h x (by simp [hx]))
      change - (ab a+slack as) ≤ a*d+dot as ds ∧ a*d+dot as ds ≤ ab a+slack as
      omega

/-- Exact scalar search; room is the sum of absolute values of unused coefficients. -/
def scalarSearch : List Int → Int → Int → List (List Int)
  | [],t,r => if -r ≤ t ∧ t≤r then [[]] else []
  | a::as,t,r => if -r ≤ t ∧ t≤r then
      ([-1,0,1] : List Int).flatMap (fun d =>
        (scalarSearch as (t-a*d) (r-ab a)).map (d::·))
    else []

theorem scalar_complete (ws ds : List Int) (t : Int)
    (hl : ds.length=ws.length) (ht : Ternary ds) (hd : dot ws ds=t) :
    ds∈scalarSearch ws t (slack ws) := by
  have hb := dot_bound ws ds ht
  rw [hd] at hb
  induction ws generalizing ds t with
  | nil =>
    cases ds with
    | nil => simp [scalarSearch,slack] at hb ⊢; omega
    | cons d ds => simp at hl
  | cons a as ih =>
    cases ds with
    | nil => simp at hl
    | cons d ds =>
      have htl : Ternary ds := fun x hx => ht x (by simp [hx])
      have hl' : ds.length=as.length := by simpa using hl
      have hd' : dot as ds=t-a*d := by simp only [dot] at hd; omega
      have hh := ih ds (t-a*d) hl' htl hd' (by rw [←hd']; exact dot_bound as ds htl)
      simp only [scalarSearch,ite_eq_left hb,List.mem_flatMap]
      refine ⟨d,?_,?_⟩
      · simpa using ht d (by simp)
      · have hr : slack (a::as)-ab a=slack as := by change ab a+slack as-ab a=slack as; omega
        rw [hr]
        exact List.mem_map.mpr ⟨ds,hh,rfl⟩

def landmarks : List (List Int) :=
  [[1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0],
   [1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 0, 1, 0, 0, 1, 1, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1],
   [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0],
   [1, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1],
   [1, 0, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 1, 1, 0, 1, 0],
   [0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1],
   [1, 1, 0, 1, 1, 1, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0],
   [1, 0, 1, 0, 1, 1, 0, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1],
   [1, 0, 1, 0, 1, 1, 1, 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0],
   [1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1],
   [0, 0, 0, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0],
   [0, 0, 1, 1, 0, 0, 0, 1, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1],
   [1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1, 1, 0, 1, 0],
   [1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1],
   [1, 0, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0],
   [0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1],
   [0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0]]

def comboWeights : List Int := [1277873588939747380541031409, -37513334523799402269671423, -39855630533090291777241087, 37440137773509061972557825, -39933473487238407669121023, 37513262972860322355838977, 39855554514580381507813377, -37440066362181570507341823, -39933549654294466938241023, 37513334523731165911678977, 39855630533017794807627777, -37440137773440958758682623, 39933473487165769103998977, -37513262972792086128001023, -39855554514507884676481023, 37440066362113467423358977, -1237940039285380274899124224, 32]

def sigHead : Int := 1200426847723919940848223259
def sigTail : List Int := [-1158151011283702360645304284, -309485009821345068724781016, 154820424027513847384376348, 77295692287948843435164702, 37440137773440958758683679, -9671406556917033397649368, 4840425644941386339845148, 2420210514378085313283102, 302231454903657293677592, -151115731955290835255260, -73196750290340297113566, -9444732965739290427352, -4722370986464977616860, -295147905179352825816, 147429837401604752412, 71550939079913833502, 9223372036854776856, 4616189618050565148, 288230376151712792, -148618787703095260, 9007199254742040, 281474976711704, -136339441975260, -68236357992414, -8796093022168, -4393755738076, 274877907992, -141733789660, -8589934552, 268436504, -138280924, 8389656, -262104]
def signature : List Int := sigHead::sigTail

def rawRows : List (List Int) := landmarks ++ [List.replicate 34 1]

theorem legal_landmarks : landmarks.length=17 ∧
    ∀ r ∈ landmarks, r.length=34 ∧ r.sum=17 ∧ ∀ x ∈ r, x=0 ∨ x=1 := by decide

theorem signature_eq : combine comboWeights rawRows = signature := by decide

def fullRoom : Int := 2955092405089808362670146376
def tailRoom : Int := 1754665557365888421821923117

theorem room_eq : slack signature=fullRoom := by decide

theorem tail_neg : scalarSearch sigTail sigHead tailRoom = [] := by decide +kernel
theorem tail_zero : scalarSearch sigTail 0 tailRoom = [List.replicate 33 0] := by decide +kernel
theorem tail_pos : scalarSearch sigTail (-sigHead) tailRoom = [] := by decide +kernel

theorem scalar_step (a : Int) (as : List Int) (t r : Int) (h : -r≤t ∧ t≤r) :
    scalarSearch (a::as) t r =
      (scalarSearch as (t-a*(-1)) (r-ab a)).map ((-1)::·) ++
      ((scalarSearch as (t-a*0) (r-ab a)).map (0::·) ++
      (scalarSearch as (t-a*1) (r-ab a)).map (1::·)) := by
  rw [scalarSearch,ite_eq_left h]
  simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil]

theorem scalar_certificate : scalarSearch signature 0 (slack signature) = [List.replicate 34 0] := by
  rw [room_eq,signature]
  rw [scalar_step _ _ _ _ (by decide)]
  have hr : fullRoom-ab sigHead=tailRoom := by decide
  rw [hr]
  simp only [Int.mul_neg,Int.mul_one,Int.mul_zero,Int.zero_sub,Int.neg_neg,Int.sub_zero]
  rw [tail_neg,tail_zero,tail_pos]
  rfl

theorem no_difference (d : List Int) (hl : d.length=34) (ht : Ternary d)
    (hraw : ∀ r ∈ rawRows, dot r d=0) : d=List.replicate 34 0 := by
  have h := dot_combine_zero comboWeights rawRows d hraw
  rw [signature_eq] at h
  have hs := scalar_complete signature d 0 (by rw [hl]; decide) ht h
  rw [scalar_certificate] at hs
  simpa using hs

/-- The incidence-vector model of the literal Johnson vertex set. -/
def Binary (u : List Int) : Prop := ∀ x ∈ u, x=0 ∨ x=1

def diff : List Int → List Int → List Int
  | a::as,b::bs => (a-b)::diff as bs
  | _,_ => []

theorem diff_length (u v : List Int) (h : u.length=v.length) : (diff u v).length=u.length := by
  induction u generalizing v with
  | nil => simp [diff]
  | cons a as ih =>
    cases v with
    | nil => simp at h
    | cons b bs => simp only [List.length_cons,Nat.succ.injEq] at h; simp [diff,ih bs h]

theorem diff_ternary (u v : List Int) (hu : Binary u) (hv : Binary v) : Ternary (diff u v) := by
  induction u generalizing v with
  | nil => simp [diff,Ternary]
  | cons a as ih =>
    cases v with
    | nil => simp [diff,Ternary]
    | cons b bs =>
      have ha := hu a (by simp)
      have hb := hv b (by simp)
      have h := ih bs (fun x hx=>hu x (by simp [hx])) (fun x hx=>hv x (by simp [hx]))
      intro d hd
      simp only [diff,List.mem_cons] at hd
      rcases hd with rfl | hd
      · omega
      · exact h d hd

theorem dot_diff (r u v : List Int) (h : u.length=v.length) :
    dot r (diff u v)=dot r u-dot r v := by
  induction u generalizing r v with
  | nil =>
    cases v with
    | nil => cases r <;> simp [diff,dot]
    | cons b bs => simp at h
  | cons a as ih =>
    cases v with
    | nil => simp at h
    | cons b bs =>
      cases r with
      | nil => simp [dot]
      | cons c cs =>
        simp only [List.length_cons,Nat.succ.injEq] at h
        simp only [diff,dot,ih cs bs h,Int.mul_sub]
        omega

theorem diff_zero_eq (u v : List Int) (h : u.length=v.length) (hz : diff u v=List.replicate u.length 0) : u=v := by
  induction u generalizing v with
  | nil => simpa using h.symm
  | cons a as ih =>
    cases v with
    | nil => simp at h
    | cons b bs =>
      simp only [diff,List.length_cons,List.replicate_succ,List.cons.injEq] at hz
      simp only [List.length_cons,Nat.succ.injEq] at h
      have he : a=b := by omega
      rw [he,ih bs h hz.2]

theorem ones_dot (u : List Int) (n : Nat) (h : u.length=n) :
    dot (List.replicate n 1) u=u.sum := by
  induction u generalizing n with
  | nil => simp [dot]
  | cons a as ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp [List.replicate_succ,dot,ih n h]

/-- A vertex is exactly a binary incidence vector of a 17-subset of 34 points. -/
def Vertex := {u : List Int // u.length=34 ∧ u.sum=17 ∧ Binary u}

/-- The Johnson distance k minus intersection cardinality. -/
def johnsonDistance (u v : Vertex) : Int := 17-dot u.val v.val

theorem resolving (u v : Vertex)
    (h : ∀ r ∈ landmarks, 17-dot r u.val=17-dot r v.val) : u=v := by
  rcases u with ⟨u,hu,huSum,huBin⟩
  rcases v with ⟨v,hv,hvSum,hvBin⟩
  have hl : u.length=v.length := hu.trans hv.symm
  have hz : ∀ r ∈ rawRows, dot r (diff u v)=0 := by
    intro r hr
    rw [dot_diff r u v hl]
    simp only [rawRows,List.mem_append,List.mem_singleton] at hr
    rcases hr with hr | rfl
    · have he := h r hr
      change 17-dot r u=17-dot r v at he
      omega
    · rw [ones_dot u 34 hu,ones_dot v 34 hv,huSum,hvSum]
      simp
  have hd := no_difference (diff u v) ((diff_length u v hl).trans hu) (diff_ternary u v huBin hvBin) hz
  have he := diff_zero_eq u v hl (by simpa only [hu] using hd)
  exact Subtype.ext he

#print axioms scalar_complete
#print axioms legal_landmarks
#print axioms signature_eq
#print axioms scalar_certificate
#print axioms no_difference
#print axioms resolving

end Johnson17Witness75
