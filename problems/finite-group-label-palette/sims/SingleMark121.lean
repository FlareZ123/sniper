import Std

namespace SingleMark121

def sign (b : Bool) : Int := if b then 1 else -1

theorem signed_defect (B C : Int) (a b t : Bool)
    (hB : B = 0 ∨ B = 1) (hC : C = 0 ∨ C = 1)
    (h : if B = C then a ≠ b else a = b) :
    (4*B+2*sign a*sign t)%8 ≠ (4*C+2*sign b*sign t)%8 := by
  cases a <;> cases b <;> cases t <;> simp [sign] at * <;> omega

theorem signed_wrap (neg opp p : Int)
    (hp : p%2 = neg%2) (ho : opp%2 = p%2) : (neg+opp)%2 = 0 := by omega

theorem removed_pair_parity (a b : Bool) :
    ((if a then 1 else 0 : Int)+(if b then 1 else 0))%2 =
    (if a = b then 0 else 1) := by cases a <;> cases b <;> decide

theorem equal_correct (eta t : Bool) :
    (2*sign eta-sign eta-sign eta)*sign t = 0 := by cases eta <;> cases t <;> decide

theorem equal_wrong (eta t : Bool) :
    (2*sign eta-sign (!eta)-sign (!eta))*sign t = 4*sign eta*sign t := by
  cases eta <;> cases t <;> decide

theorem opposite_ports (eta t a : Bool) :
    (2*sign eta-sign a-sign (!a))*sign t = 2*sign eta*sign t := by
  cases eta <;> cases t <;> cases a <;> decide

-- The endpoint spin of the signed compressed edge is exactly the required
-- relative phase at each end.
theorem signed_port (a b t : Bool) :
    (sign a*sign b)*(sign a*sign t) = sign b*sign t := by
  cases a <;> cases b <;> cases t <;> decide

-- The word is uniquely forced by the parity bits and its first phase.
def word (t : Bool) : List Bool → List Bool
  | [] => [t]
  | b::bs => t :: word (t ^^ b) bs

def follows : List Bool → List Bool → Prop
  | [], [_] => True
  | b::bs, t::u::us => (u = (t ^^ b)) ∧ follows bs (u::us)
  | _, _ => False

theorem word_len (t : Bool) (bs : List Bool) : (word t bs).length = bs.length+1 := by
  induction bs generalizing t with
  | nil => rfl
  | cons b bs ih => simp [word, ih]

theorem word_head (t : Bool) (bs : List Bool) : (word t bs).head? = some t := by
  cases bs <;> rfl

theorem word_unique (bs xs : List Bool) (t : Bool)
    (hh : xs.head? = some t) (h : follows bs xs) : xs = word t bs := by
  induction bs generalizing xs t with
  | nil =>
    cases xs with
    | nil => simp at hh
    | cons a xs =>
      cases xs with
      | nil => simp [word] at *; exact hh
      | cons b xs => simp [follows] at h
  | cons b bs ih =>
    cases xs with
    | nil => simp at hh
    | cons a xs =>
      cases xs with
      | nil => simp [follows] at h
      | cons u us =>
        simp [follows] at h
        have ha : a = t := by simpa using hh
        subst a
        have hu : u = (t ^^ b) := h.1
        have hh' : (u::us).head? = some (t ^^ b) := by simpa using hu
        have tail := ih (u::us) (t ^^ b) hh' h.2
        simp [word, tail]

-- Symmetric-difference trails: a surplus of plus endpoints forces a trail
-- with two plus endpoints, decreasing the red degree at the free mark by 2.
theorem plus_plus_trail (pp pm mm : Nat)
    (h : 2*pp+pm > 2*mm+pm) : pp > 0 := by omega

theorem two_red_step (d r : Int) : 2*(r-2)-d = (2*r-d)-4 := by omega

theorem nearest_four (s : Int) (h : s%8=4) : s≥4 ∨ s≤-4 := by omega

theorem slot_count (g f k : Nat) (hg : g≤k) (hf : k≤f)
    (hp : k%2=f%2) : f-k≤f-g ∧ (f-k)%2=0 := by omega

-- A negative compressed edge is essential in this four-root example.
def E : List (Nat × Nat) := [(0,1),(1,2),(2,3),(0,4),(3,4),(0,5),(0,5),(1,6),(1,6),(3,7),(3,7)]
def x : List Int := [1,-1,-1,-1,-1,1,1,-1,-1,1,1]
def p : List Int := [1,1,0,0,0,0,0,0]
def degree (v : Nat) : Int := Int.ofNat ((E.filter (fun e => e.1 == v || e.2 == v)).length)
def vertexSpin (v : Nat) : Int := ((E.zip x).filter (fun q => q.1.1 == v || q.1.2 == v)).foldl (fun a q => a+q.2) 0
def weight (v : Nat) : Int := (2*degree v+vertexSpin v)%8

theorem negative_port_witness :
    ((List.range 8).all (fun v => (degree v + vertexSpin v)/2%2 == p[v]!)) = true ∧
    (E.all (fun e => if e.1 < 4 && e.2 < 4 then weight e.1 != weight e.2 else true)) = true := by decide

-- With odd switches at the first and fourth interior, the unique five-edge
-- word has three consecutive reversed edges, not a matching.
theorem long_word : word true [true,false,false,true] = [true,false,false,false,true] := by decide

end SingleMark121

#print axioms SingleMark121.signed_defect
#print axioms SingleMark121.signed_wrap
#print axioms SingleMark121.removed_pair_parity
#print axioms SingleMark121.equal_correct
#print axioms SingleMark121.equal_wrong
#print axioms SingleMark121.opposite_ports
#print axioms SingleMark121.signed_port
#print axioms SingleMark121.word_len
#print axioms SingleMark121.word_head
#print axioms SingleMark121.word_unique
#print axioms SingleMark121.plus_plus_trail
#print axioms SingleMark121.two_red_step
#print axioms SingleMark121.nearest_four
#print axioms SingleMark121.slot_count
#print axioms SingleMark121.negative_port_witness
#print axioms SingleMark121.long_word
