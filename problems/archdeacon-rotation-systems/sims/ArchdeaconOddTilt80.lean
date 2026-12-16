import Std

def G (m p o c : Int) : Int := 8*c - (m-4)*(2*p+3*o)

theorem score_incidence (m p o c : Int) :
    8*((m-5)*c) - (m-5)*(2*((m-4)*p)+3*((m-4)*o)) =
      (m-5)*G m p o c := by
  have h : 2*((m-4)*p)+3*((m-4)*o) = (m-4)*(2*p+3*o) := by
    rw [Int.mul_add]
    congr 1 <;> ac_rfl
  rw [h, G, Int.mul_sub]
  congr 1 <;> ac_rfl

theorem two_low (m limit l h sum : Int)
    (cut : (m-5)*limit < l+(m-1)*h)
    (upper : sum <= (m-5)*limit)
    (not_two_low : l+(m-1)*h <= sum) : False := by omega

def cuts : List (Int × Int × Int × Int) := [
 (6,-13,-12,0), (7,-73,-72,-12), (8,-253,-252,-72),
 (9,-595,-360,-252), (10,-1221,-756,-594),
 (11,-2274,-1440,-1220), (12,-3944,-2600,-2273),
 (13,-6441,-4288,-3936), (14,-10058,-6800,-6440),
 (15,-15123,-10440,-10056), (16,-22021,-15400,-15122),
 (17,-31201,-22080,-22020)]

theorem cuts_strict : cuts.all (fun (m,L,l,h) => (m-5)*L < l+(m-1)*h) = true := by decide

theorem terminal_bound (g : Int) (h : ¬g <= -31201) : -31200 <= g := by omega

theorem coefficient :
    (18191 : Int) * (3*119*32*275) =
    (19635 : Int) * 32 * (25*119*32 - 300*32 + 45*119) := by decide

#print axioms score_incidence
#print axioms two_low
#print axioms cuts_strict
#print axioms terminal_bound
#print axioms coefficient
