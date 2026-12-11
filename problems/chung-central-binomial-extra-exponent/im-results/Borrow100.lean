import Std

namespace Borrow100

-- Little-endian finite binary words. A carry here is an outgoing subtraction
-- borrow; it is counted even when it is cleared at the next digit.
def bit (b : Bool) : Nat := if b then 1 else 0

def value : List Bool -> Nat
  | [] => 0
  | b :: bs => bit b + 2 * value bs

def out (a b c : Bool) : Bool := decide (bit a < bit b + bit c)

def scan : List Bool -> List Bool -> Bool -> Nat × Bool
  | a :: as, b :: bs, c =>
    let d := out a b c
    let r := scan as bs d
    (bit d + r.1, r.2)
  | _, _, c => (0, c)

@[simp] theorem bit_false : bit false = 0 := rfl
@[simp] theorem bit_true : bit true = 1 := rfl
@[simp] theorem out_zero_true (b : Bool) : out false b true = true := by cases b <;> decide
@[simp] theorem out_zero_false (b : Bool) : out false b false = b := by cases b <;> decide

 theorem scan_append (as bs cs ds : List Bool) (c : Bool)
    (h : as.length = bs.length) :
    scan (as ++ cs) (bs ++ ds) c =
      (let r := scan as bs c; let s := scan cs ds r.2; (r.1 + s.1, s.2)) := by
  induction as generalizing bs c with
  | nil =>
    cases bs with
    | nil => simp [scan]
    | cons b bs => simp at h
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.cons_append, scan]
      rw [ih bs (out a b c) h]
      simp [Nat.add_assoc]

 theorem scan_final_true_positive (as bs : List Bool) (h : as.length = bs.length)
    (ha : as ≠ []) (c : Bool) (hf : (scan as bs c).2 = true) :
    1 ≤ (scan as bs c).1 := by
  induction as generalizing bs c with
  | nil => exact False.elim (ha rfl)
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      cases as with
      | nil =>
        cases bs with
        | nil => simp [scan] at hf ⊢; simp [hf]
        | cons b bs => simp at h
      | cons a' as' =>
        have hp := ih bs h (by simp) (out a b c) (by simpa [scan] using hf)
        simp only [scan]; omega

 theorem scan_two_zeros_true (b d : Bool) (as bs : List Bool) :
    2 ≤ (scan (false :: false :: as) (b :: d :: bs) true).1 := by
  simp [scan]; omega

 theorem scan_zeros_true (g : Nat) (bs : List Bool) (h : bs.length = g) :
    scan (List.replicate g false) bs true = (g, true) := by
  induction g generalizing bs with
  | zero =>
    cases bs <;> simp [scan] at *
  | succ g ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp [List.replicate_succ, scan, ih bs h, Nat.add_comm]

 theorem zero_prefix_clear (g : Nat) (xs : List Bool) (u v : Bool) (ys zs : List Bool)
    (h : xs.length = g)
    (hb : (scan (List.replicate g false ++ false :: false :: ys)
      (xs ++ u :: v :: zs) false).1 ≤ 2) : xs = List.replicate g false := by
  induction g generalizing xs with
  | zero => cases xs <;> simp at *
  | succ g ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      cases x with
      | false =>
        simp [List.replicate_succ, scan] at hb
        simp [List.replicate_succ, ih xs h hb]
      | true =>
        simp only [List.replicate_succ, List.cons_append, scan, out_zero_false, bit_true] at hb
        rw [scan_append (List.replicate g false) xs (false :: false :: ys) (u :: v :: zs) true (by simp [h])] at hb
        simp only [scan_zeros_true g xs h] at hb
        have hp := scan_two_zeros_true u v ys zs
        omega

 theorem zeros_no_borrow (g : Nat) : scan (List.replicate g false) (List.replicate g false) false = (0,false) := by
  induction g with
  | zero => rfl
  | succ g ih => simp [List.replicate_succ, scan, ih]

 def cost (c : Nat) : Nat := if c = 0 ∨ c = 4 then 0 else if c = 2 then 1 else 2

 theorem triple (x y z : Bool) (hf : (scan [false,false,true] [x,y,z] false).2 = false) :
    value [x,y,z] ≤ 4 ∧ (scan [false,false,true] [x,y,z] false).1 = cost (value [x,y,z]) := by
  cases x <;> cases y <;> cases z <;> simp [scan, out, bit, value, cost] at hf ⊢


 def block (g : Nat) : List Bool := List.replicate g false ++ [false,false,true]
 def sparse : List Nat -> List Bool
  | [] => []
  | g :: gs => block g ++ sparse gs

 def weighted : List Nat -> List Nat -> Nat
  | g :: gs, c :: cs => 2^g * (c + 8 * weighted gs cs)
  | _, _ => 0

 theorem split3 (g : Nat) (bs : List Bool) (h : g+3 ≤ bs.length) :
    ∃ xs x y z rest, xs.length = g ∧ bs = xs ++ x :: y :: z :: rest := by
  induction g generalizing bs with
  | zero =>
    cases bs with
    | nil => simp at h
    | cons x bs =>
      cases bs with
      | nil => simp at h
      | cons y bs =>
        cases bs with
        | nil => simp at h
        | cons z rest => exact ⟨[], x, y, z, rest, rfl, rfl⟩
  | succ g ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      have hp : g+3 ≤ bs.length := by simp at h; omega
      obtain ⟨xs,x,y,z,rest,hx,he⟩ := ih bs hp
      exact ⟨b::xs,x,y,z,rest,by simp [hx],by simp [he]⟩

 theorem sparse_two (g : Nat) (gs : List Nat) :
    ∃ rest, sparse (g::gs) = false :: false :: rest := by
  cases g with
  | zero => exact ⟨true :: sparse gs, rfl⟩
  | succ g =>
    cases g with
    | zero => exact ⟨false :: true :: sparse gs, rfl⟩
    | succ g => exact ⟨block g ++ sparse gs, rfl⟩

 theorem value_append (as bs : List Bool) :
    value (as ++ bs) = value as + 2^as.length * value bs := by
  induction as with
  | nil => simp [value]
  | cons a as ih =>
    simp [value, ih, Nat.pow_succ, Nat.mul_add, Nat.add_assoc, Nat.mul_assoc]
    simp [Nat.mul_left_comm]

 theorem value_zeros (g : Nat) : value (List.replicate g false) = 0 := by
  induction g with
  | zero => rfl
  | succ g ih => simp [List.replicate_succ,value,ih]

 theorem sparse_low (gs : List Nat) (bs : List Bool)
    (hl : bs.length = (sparse gs).length)
    (hb : (scan (sparse gs) bs false).1 ≤ 2)
    (hf : (scan (sparse gs) bs false).2 = false) :
    ∃ cs : List Nat, cs.length = gs.length ∧ (∀ c ∈ cs, c ≤ 4) ∧
      (cs.map cost).sum = (scan (sparse gs) bs false).1 ∧
      value bs = weighted gs cs := by
  induction gs generalizing bs with
  | nil =>
    have he : bs = [] := by simpa [sparse] using hl
    subst bs
    exact ⟨[],rfl,by simp,rfl,rfl⟩
  | cons g gs ih =>
    have hlen : g+3 ≤ bs.length := by simp [sparse,block] at hl; omega
    obtain ⟨xs,x,y,z,rest,hx,he⟩ := split3 g bs hlen
    subst bs
    have hrest : rest.length = (sparse gs).length := by simp [sparse,block,hx] at hl; omega
    have hclear : xs = List.replicate g false := by
      apply zero_prefix_clear g xs x y (true :: sparse gs) (z :: rest) hx
      simpa [sparse,block,List.append_assoc] using hb
    subst xs
    let r := scan [false,false,true] [x,y,z] false
    have hscan : scan (sparse (g::gs)) (List.replicate g false ++ x :: y :: z :: rest) false =
        (r.1 + (scan (sparse gs) rest r.2).1,(scan (sparse gs) rest r.2).2) := by
      simp only [sparse,block,List.append_assoc]
      rw [scan_append (List.replicate g false) (List.replicate g false) ([false,false,true] ++ sparse gs) (x::y::z::rest) false (by rfl)]
      simp only [zeros_no_borrow, Nat.zero_add]
      change scan ([false,false,true] ++ sparse gs) ([x,y,z] ++ rest) false = _
      rw [scan_append [false,false,true] [x,y,z] (sparse gs) rest false (by rfl)]
    rw [hscan] at hb hf
    simp only at hb hf
    have hr : r.2 = false := by
      cases hrs : r.2 with
      | false => rfl
      | true =>
        have hp : 1 ≤ r.1 := scan_final_true_positive [false,false,true] [x,y,z] (by rfl) (by simp) false hrs
        cases gs with
        | nil => simp [sparse,scan,hrs] at hf
        | cons g' gs' =>
          obtain ⟨tail,htail⟩ := sparse_two g' gs'
          have hrest2 : 2 ≤ rest.length := by rw [htail] at hrest; simp at hrest; omega
          cases rest with
          | nil => simp at hrest2
          | cons u rest =>
            cases rest with
            | nil => simp at hrest2
            | cons v rest =>
              have ht := scan_two_zeros_true u v tail rest
              rw [htail,hrs] at hb
              omega
    rw [hr] at hb hf
    have ht := triple x y z hr
    obtain ⟨cs,hcs,hbound,hcost,hval⟩ := ih rest hrest (by omega) hf
    refine ⟨value [x,y,z] :: cs, by simp [hcs], ?_, ?_, ?_⟩
    · intro c hc
      simp at hc
      rcases hc with h | h
      · simpa [h] using ht.1
      · exact hbound c h
    · rw [hscan,hr]
      simp [ht.2,hcost,r,Nat.add_comm]
    · rw [value_append,value_zeros]
      simp only [List.length_replicate,Nat.zero_add,weighted]
      change 2^g * value ([x,y,z] ++ rest) = _
      rw [value_append,hval]
      rfl


 theorem final_compare (as bs : List Bool) (hl : as.length = bs.length) (c : Bool) :
    (scan as bs c).2 = false ↔ value bs + bit c ≤ value as := by
  induction as generalizing bs c with
  | nil =>
    cases bs with
    | nil => cases c <;> decide
    | cons b bs => simp at hl
  | cons a as ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      simp only [List.length_cons,Nat.succ.injEq] at hl
      simp only [scan,ih bs hl (out a b c),value]
      cases a <;> cases b <;> cases c <;> simp [out,bit] <;> omega

 theorem value_lt (bs : List Bool) : value bs < 2^bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    cases b <;> simp [value,Nat.pow_succ] <;> omega

 def binaryWord : Nat -> Nat -> List Bool
  | 0, _ => []
  | l+1, x => (x % 2 == 1) :: binaryWord l (x / 2)

 theorem binaryWord_length (l x : Nat) : (binaryWord l x).length = l := by
  induction l generalizing x with
  | zero => rfl
  | succ l ih => simp [binaryWord, ih]

 theorem binaryWord_value (l x : Nat) (h : x < 2^l) : value (binaryWord l x) = x := by
  induction l generalizing x with
  | zero =>
    have he : x = 0 := by simp at h; omega
    simp [binaryWord,value,he]
  | succ l ih =>
    have hdiv : x/2 < 2^l := by rw [Nat.pow_succ] at h; omega
    have hb : bit (x % 2 == 1) = x % 2 := by
      by_cases hh : x % 2 = 1
      · simp [bit,hh]
      · have hz : x % 2 = 0 := by omega
        simp [bit,hz]
    simp [binaryWord,value,ih (x/2) hdiv,hb]
    omega

 theorem binaryWord_inv (bs : List Bool) : binaryWord bs.length (value bs) = bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have he : (bit b + 2 * value bs)/2 = value bs := by cases b <;> simp [bit] <;> omega
    simp [binaryWord,value,he,ih]
    cases b <;> decide

 def numericBorrows (l n k : Nat) : Nat := (scan (binaryWord l n) (binaryWord l k) false).1

 theorem sparse_number (gs : List Nat) (k : Nat)
    (hk : k ≤ value (true :: sparse gs)) (heven : k % 2 = 0)
    (hb : numericBorrows (true :: sparse gs).length (value (true :: sparse gs)) k ≤ 2) :
    ∃ cs : List Nat, cs.length = gs.length ∧ (∀ c ∈ cs, c ≤ 4) ∧
      (cs.map cost).sum = numericBorrows (true :: sparse gs).length (value (true :: sparse gs)) k ∧
      k = 2 * weighted gs cs := by
  let l := (sparse gs).length
  have hklt : k < 2^(l+1) := Nat.lt_of_le_of_lt hk (value_lt (true :: sparse gs))
  let bs := binaryWord l (k/2)
  have hv : value bs = k/2 := by
    apply binaryWord_value
    rw [Nat.pow_succ] at hklt
    omega
  have hl : bs.length = (sparse gs).length := binaryWord_length l (k/2)
  have hword : binaryWord (l+1) k = false :: bs := by simp [binaryWord,heven,bs]
  have hscan : numericBorrows (true :: sparse gs).length (value (true :: sparse gs)) k = (scan (sparse gs) bs false).1 := by
    unfold numericBorrows
    rw [binaryWord_inv]
    change (scan (true::sparse gs) (binaryWord (l+1) k) false).1 = _
    rw [hword]
    simp [scan,out,bit]
  rw [hscan] at hb
  have hf : (scan (sparse gs) bs false).2 = false := by
    apply (final_compare (sparse gs) bs hl.symm false).2
    simp [value] at hk
    simp [hv]
    omega
  obtain ⟨cs,hcs,hc,hcost,hval⟩ := sparse_low gs bs hl hb hf
  refine ⟨cs,hcs,hc,by rw [hscan,hcost],?_⟩
  omega

#print axioms sparse_low
#print axioms final_compare
#print axioms binaryWord_value
#print axioms binaryWord_inv
#print axioms sparse_number

 theorem sparse_value (gs : List Nat) : value (sparse gs) = weighted gs (List.replicate gs.length 4) := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    simp only [sparse,block,List.append_assoc,List.length_cons,List.replicate_succ,weighted]
    rw [value_append,value_zeros]
    simp only [Nat.zero_add,List.length_replicate]
    rw [value_append,ih]
    rfl

 theorem four_weight (g h i j a b c d : Nat) :
    2 * weighted [g,h,i,j] [a,b,c,d] =
      a*2^(g+1) + b*2^(g+h+4) + c*2^(g+h+i+7) + d*2^(g+h+i+j+10) := by
  simp [weighted,Nat.pow_add,Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm,Nat.add_assoc]
  grind

 theorem four_top (g h i j : Nat) : value (true :: sparse [g,h,i,j]) =
      1+2^(g+3)+2^(g+h+6)+2^(g+h+i+9)+2^(g+h+i+j+12) := by
  rw [value,sparse_value]
  change 1 + 2 * weighted [g,h,i,j] [4,4,4,4] = _
  rw [four_weight]
  simp [Nat.pow_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm,Nat.add_assoc]
  grind

 theorem four_coefficients (g h i j k : Nat)
    (hk : k ≤ 1+2^(g+3)+2^(g+h+6)+2^(g+h+i+9)+2^(g+h+i+j+12))
    (he : k%2=0)
    (hb : numericBorrows (true::sparse [g,h,i,j]).length
          (1+2^(g+3)+2^(g+h+6)+2^(g+h+i+9)+2^(g+h+i+j+12)) k ≤ 2) :
    ∃ a b c d : Nat, a≤4 ∧ b≤4 ∧ c≤4 ∧ d≤4 ∧
      cost a + cost b + cost c + cost d ≤ 2 ∧
      k = a*2^(g+1) + b*2^(g+h+4) + c*2^(g+h+i+7) + d*2^(g+h+i+j+10) := by
  rw [←four_top] at hk hb
  obtain ⟨cs,hlen,hbnd,hcost,hk⟩ := sparse_number [g,h,i,j] k hk he hb
  simp only [List.length_cons,List.length_nil] at hlen
  obtain ⟨a,b,c,d,rfl⟩ : ∃ a b c d, cs = [a,b,c,d] := by
    cases cs with
    | nil => simp at hlen
    | cons a cs =>
      cases cs with
      | nil => simp at hlen
      | cons b cs =>
        cases cs with
        | nil => simp at hlen
        | cons c cs =>
          cases cs with
          | nil => simp at hlen
          | cons d cs =>
            cases cs with
            | nil => exact ⟨a,b,c,d,rfl⟩
            | cons e cs => simp at hlen
  refine ⟨a,b,c,d,hbnd a (by simp),hbnd b (by simp),hbnd c (by simp),hbnd d (by simp),?_,?_⟩
  · simp [Nat.add_assoc] at hcost hb ⊢
    omega
  · rwa [four_weight] at hk

#print axioms four_coefficients
end Borrow100
