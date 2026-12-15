import Std

open Lean.Grind

set_option warningAsError true

namespace SunTwistMoment4

variable {F : Type} [CommRing F]

def top (z : F) : F := (3 : F) * z^6 + (-8 : F) * z^5 + (9 : F) * z^4 + (-9 : F) * z^3 + (9 : F) * z^2 + (-8 : F) * z^1 + (3 : F)

def rawTop (z : F) : F := (-1680 : F) * z^15 + (4480 : F) * z^14 + (-5040 : F) * z^13 + (5040 : F) * z^12 + (-5040 : F) * z^11 + (4480 : F) * z^10 + (-1680 : F) * z^9

theorem top_factor (z : F) : rawTop z = -560*z^9*top z := by
  simp [rawTop, top]; grind

def a21 (z : F) : F := (-180 : F) * z^10 + (420 : F) * z^9 + (-390 : F) * z^8 + (360 : F) * z^7 + (-270 : F) * z^6 + (180 : F) * z^5 + (-60 : F) * z^4

def b21 (z : F) : F := (-840 : F) * z^16 + (2800 : F) * z^15 + (-4900 : F) * z^14 + (7560 : F) * z^13 + (-9520 : F) * z^12 + (9968 : F) * z^11 + (-9016 : F) * z^10 + (7280 : F) * z^9 + (-4648 : F) * z^8 + (2688 : F) * z^7 + (-1316 : F) * z^6 + (616 : F) * z^5 + (-168 : F) * z^4

def a22 (z : F) : F := (-180 : F) * z^9 + (360 : F) * z^8 + (-300 : F) * z^7 + (180 : F) * z^6 + (-120 : F) * z^5 + (60 : F) * z^4

def b22 (z : F) : F := (-840 : F) * z^13 + (2128 : F) * z^12 + (-2968 : F) * z^11 + (3136 : F) * z^10 + (-4088 : F) * z^9 + (3920 : F) * z^8 + (-2408 : F) * z^7 + (1120 : F) * z^6 + (-448 : F) * z^5 + (168 : F) * z^4

def h21 (z : F) : F := (-90 : F) * z^15 + (480 : F) * z^14 + (-1185 : F) * z^13 + (2012 : F) * z^12 + (-2830 : F) * z^11 + (3461 : F) * z^10 + (-3560 : F) * z^9 + (2989 : F) * z^8 + (-2092 : F) * z^7 + (1196 : F) * z^6 + (-501 : F) * z^5 + (82 : F) * z^4 + (74 : F) * z^3 + (-68 : F) * z^2 + (28 : F) * z^1 + (-6 : F)

theorem minor21 (z : F) : a21 z*b22 z-b21 z*a22 z = (1680 : F)*z^10*h21 z := by
  simp [a21,b21,a22,b22,h21]; grind

def a23 (z : F) : F := (-60 : F) * z^11 + (240 : F) * z^10 + (-240 : F) * z^9 + (180 : F) * z^8 + (-240 : F) * z^7 + (180 : F) * z^6 + (-60 : F) * z^5

def b23 (z : F) : F := (-168 : F) * z^17 + (1008 : F) * z^16 + (-1120 : F) * z^15 + (840 : F) * z^14 + (-2240 : F) * z^13 + (3080 : F) * z^12 + (-2968 : F) * z^11 + (2800 : F) * z^10 + (-2800 : F) * z^9 + (2128 : F) * z^8 + (-1288 : F) * z^7 + (616 : F) * z^6 + (-168 : F) * z^5

def h22 (z : F) : F := (-9 : F) * z^15 + (72 : F) * z^14 + (-168 : F) * z^13 + (166 : F) * z^12 + (-105 : F) * z^11 + (114 : F) * z^10 + (-109 : F) * z^9 + (-29 : F) * z^8 + (149 : F) * z^7 + (-139 : F) * z^6 + (125 : F) * z^5 + (-135 : F) * z^4 + (105 : F) * z^3 + (-47 : F) * z^2 + (12 : F) * z^1 + (-2 : F)

theorem minor22 (z : F) : a23 z*b22 z-b23 z*a22 z = (3360 : F)*z^11*h22 z := by
  simp [a23,b23,a22,b22,h22]; grind

def u2 (z : F) : F := (79885878603106022235 : F) * z^14 + (-921593039212870589835 : F) * z^13 + (1574021411668738978560 : F) * z^12 + (58076080926592912455 : F) * z^11 + (-1516330118520985404468 : F) * z^10 + (1228781084445852532579 : F) * z^9 + (-1671782265337253502662 : F) * z^8 + (3736707216839901678166 : F) * z^7 + (-3861386980527815797093 : F) * z^6 + (2296266622268701373324 : F) * z^5 + (-2038869164259572959310 : F) * z^4 + (1851423021719038629937 : F) * z^3 + (-1070982408567797599178 : F) * z^2 + (269884275465845267930 : F) * z^1 + (-56256655713981501188 : F)

def v2 (z : F) : F := (-4183722780582283920 : F) * z^5 + (8377637983867049322 : F) * z^4 + (-7043074255620984618 : F) * z^3 + (7945806576467601054 : F) * z^2 + (-7278716461757699322 : F) * z^1 + (6397572957876313338 : F)

def w2 (z : F) : F := (68465854006858179945 : F) * z^5 + (-137388779021911301325 : F) * z^4 + (114708922628825184855 : F) * z^3 + (-129612635645902022425 : F) * z^2 + (119788992182628240545 : F) * z^1 + (-103577702444601191800 : F)

theorem bezout2 (z : F) : u2 z*top z+v2 z*h21 z+w2 z*h22 z = 8 := by
  simp [u2,v2,w2,top,h21,h22]; grind

def a31 (z : F) : F := (-30 : F) * z^11 + (50 : F) * z^10 + (-30 : F) * z^9

def b31 (z : F) : F := (-168 : F) * z^20 + (448 : F) * z^19 + (-420 : F) * z^18 + (-168 : F) * z^17 + (476 : F) * z^16 + (-168 : F) * z^15 + (-420 : F) * z^14 + (448 : F) * z^13 + (-168 : F) * z^12

def a32 (z : F) : F := (-30 : F) * z^6 + (50 : F) * z^5 + (-30 : F) * z^4

def b32 (z : F) : F := (-168 : F) * z^12 + (448 : F) * z^11 + (-420 : F) * z^10 + (-168 : F) * z^9 + (476 : F) * z^8 + (-168 : F) * z^7 + (-420 : F) * z^6 + (448 : F) * z^5 + (-168 : F) * z^4

def h31 (z : F) : F := (-18 : F) * z^13 + (78 : F) * z^12 + (-143 : F) * z^11 + (123 : F) * z^10 + (-42 : F) * z^9 + (22 : F) * z^8 + (-69 : F) * z^7 + (69 : F) * z^6 + (-22 : F) * z^5 + (42 : F) * z^4 + (-123 : F) * z^3 + (143 : F) * z^2 + (-78 : F) * z^1 + (18 : F)

theorem minor31 (z : F) : a31 z*b32 z-b31 z*a32 z = (280 : F)*z^13*h31 z := by
  simp [a31,b31,a32,b32,h31]; grind

def a33 (z : F) : F := (20 : F) * z^11 + (-30 : F) * z^10 + (-30 : F) * z^8 + (30 : F) * z^7

def b33 (z : F) : F := (56 : F) * z^20 + (-168 : F) * z^19 + (112 : F) * z^17 + (252 : F) * z^16 + (-420 : F) * z^14 + (168 : F) * z^13 + (280 : F) * z^11 + (-420 : F) * z^10 + (-168 : F) * z^8 + (168 : F) * z^7

def h32 (z : F) : F := (6 : F) * z^14 + (-28 : F) * z^13 + (36 : F) * z^12 + (-18 : F) * z^11 + (57 : F) * z^10 + (-111 : F) * z^9 + (33 : F) * z^8 + (79 : F) * z^7 + (-45 : F) * z^6 + (9 : F) * z^5 + (-87 : F) * z^4 + (114 : F) * z^3 + (-18 : F) * z^2 + (-45 : F) * z^1 + (18 : F)

theorem minor32 (z : F) : a33 z*b32 z-b33 z*a32 z = (280 : F)*z^12*h32 z := by
  simp [a33,b33,a32,b32,h32]; grind

def u3 (z : F) : F := (113239062030174 : F) * z^13 + (-928754114120302 : F) * z^12 + (2186755958115720 : F) * z^11 + (-2875680840044099 : F) * z^10 + (2759689564443060 : F) * z^9 + (-1716327032497668 : F) * z^8 + (143811714365584 : F) * z^7 + (-127030772449763 : F) * z^6 + (1012845929521017 : F) * z^5 + (67151772865079 : F) * z^4 + (-662130285905076 : F) * z^3 + (-1445301219208617 : F) * z^2 + (2823888063783971 : F) * z^1 + (-1352157800900088 : F)

def v3 (z : F) : F := (-76753286887125 : F) * z^5 + (165663604371350 : F) * z^4 + (-150291756600000 : F) * z^3 + (151542859770000 : F) * z^2 + (-148369161655350 : F) * z^1 + (136726604072525 : F)

def w3 (z : F) : F := (-56619531015087 : F) * z^5 + (120878134368602 : F) * z^4 + (-102976701806184 : F) * z^3 + (107030656612296 : F) * z^2 + (-109173347089434 : F) * z^1 + (88633029410879 : F)

theorem bezout3 (z : F) : u3 z*top z+v3 z*h31 z+w3 z*h32 z = 1008 := by
  simp [u3,v3,w3,top,h31,h32]; grind

def a41 (z : F) : F := (-12 : F) * z^5 + (18 : F) * z^4 + (-12 : F) * z^3

def b41 (z : F) : F := (-840 : F) * z^17 + (2380 : F) * z^16 + (-3080 : F) * z^15 + (3360 : F) * z^14 + (-3976 : F) * z^13 + (4396 : F) * z^12 + (-1848 : F) * z^11 + (-168 : F) * z^9 + (476 : F) * z^8 + (-168 : F) * z^7 + (-168 : F) * z^5 + (196 : F) * z^4 + (-56 : F) * z^3

def a42 (z : F) : F := (-12 : F) * z^4 + (16 : F) * z^3 + (-6 : F) * z^2

def b42 (z : F) : F := (-840 : F) * z^16 + (2800 : F) * z^15 + (-3220 : F) * z^14 + (3360 : F) * z^13 + (-4368 : F) * z^12 + (4368 : F) * z^11 + (-2100 : F) * z^10 + (-56 : F) * z^8 + (176 : F) * z^7 + (-28 : F) * z^6 + (-168 : F) * z^4 + (112 : F) * z^3 + (-28 : F) * z^2

def h41 (z : F) : F := (-420 : F) * z^14 + (1190 : F) * z^13 + (-1750 : F) * z^12 + (1974 : F) * z^11 + (-2177 : F) * z^10 + (2492 : F) * z^9 + (-2142 : F) * z^8 + (798 : F) * z^7 + (330 : F) * z^6 + (-404 : F) * z^5 + (183 : F) * z^4 + (-42 : F) * z^3 + (42 : F) * z^2 + (-28 : F) * z^1 + (14 : F)

theorem minor41 (z : F) : a41 z*b42 z-b41 z*a42 z = (16 : F)*z^6*h41 z := by
  simp [a41,b41,a42,b42,h41]; grind

def a43 (z : F) : F := (-6 : F) * z^6 + (16 : F) * z^5 + (-12 : F) * z^4

def b43 (z : F) : F := (-420 : F) * z^18 + (1680 : F) * z^17 + (-2520 : F) * z^16 + (3360 : F) * z^15 + (-4508 : F) * z^14 + (5152 : F) * z^13 + (-2688 : F) * z^12 + (-28 : F) * z^10 + (176 : F) * z^9 + (-56 : F) * z^8 + (-420 : F) * z^6 + (448 : F) * z^5 + (-168 : F) * z^4

def h42 (z : F) : F := (70 : F) * z^14 + (490 : F) * z^13 + (-1890 : F) * z^12 + (3311 : F) * z^11 + (-3122 : F) * z^10 + (1743 : F) * z^9 + (-588 : F) * z^8 + (-183 : F) * z^7 + (404 : F) * z^6 + (-330 : F) * z^5 + (-168 : F) * z^4 + (567 : F) * z^3 + (-602 : F) * z^2 + (322 : F) * z^1 + (-84 : F)

theorem minor42 (z : F) : a43 z*b41 z-b43 z*a41 z = (16 : F)*z^7*h42 z := by
  simp [a43,b43,a41,b41,h42]; grind

def u4 (z : F) : F := (-136195350267428132125735642519675188693167540 : F) * z^13 + (434433913476462079033507737978125326356904160 : F) * z^12 + (-731464370144779906218504378055741017760296460 : F) * z^11 + (936963503413018999786430587950793907578188838 : F) * z^10 + (-847076089491834713463050968085780656261751778 : F) * z^9 + (715160026080339004354258376988142166034753822 : F) * z^8 + (-410647144462351587562120373738481051128212368 : F) * z^7 + (-35500562795222044435829935105749647409474684 : F) * z^6 + (181809215287893576874010878187731331418364119 : F) * z^5 + (-96864263608447547165606266158714578986444484 : F) * z^4 + (-33440931284746929882971161984943499670929670 : F) * z^3 + (87193421681917086300432468609148616721846275 : F) * z^2 + (-63435247703143037089406806162247222658038618 : F) * z^1 + (22545077930778146471385622192098613167672401 : F)

def v4 (z : F) : F := (-1078642553132700928179338737481383878522024 : F) * z^5 + (2118721911982068833253795445835769951850888 : F) * z^4 + (-1728168940806809485034476686852210662803688 : F) * z^3 + (2017293212054636321239530626980637816609896 : F) * z^2 + (-1831370233837989729692418033105104516313400 : F) * z^1 + (1565961758673018495642613557532751888955632 : F)

def w4 (z : F) : F := (-634911735906428477973076316902223755710678 : F) * z^5 + (1309857846938881065720088943488319241439442 : F) * z^4 + (-1156077908429436073101451145715621038821788 : F) * z^3 + (1240305040205829479868635082359625626968104 : F) * z^2 + (-1152906370867023572768700539299928809116534 : F) * z^1 + (1066174981116151170870874480735171023195191 : F)

theorem bezout4 (z : F) : u4 z*top z+v4 z*h41 z+w4 z*h42 z = 7 := by
  simp [u4,v4,w4,top,h41,h42]; grind


def rawSubtop (z : F) : F := (-420 : F) * z^14 + (1050 : F) * z^13 + (-1260 : F) * z^12 + (1260 : F) * z^11 + (-1260 : F) * z^10 + (1190 : F) * z^9 + (-420 : F) * z^8

theorem subtop_factor (z : F) : rawSubtop z = 70*z^8*(-2*top z+z*(1-z^4)) := by
  simp [rawSubtop,top]; grind

section FieldConsequences
variable {K : Type} [Field K]
private theorem mulNZ (x y : K) (hx : x ≠ 0) (hy : y ≠ 0) : x*y ≠ 0 := by
  intro h
  cases Field.of_mul_eq_zero h <;> contradiction
private theorem negNZ (x : K) (hx : x ≠ 0) : -x ≠ 0 := by grind

private theorem powNZ (x : K) (hx : x ≠ 0) (n : Nat) : x^n ≠ 0 := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact Ne.symm Field.zero_ne_one
  | succ n ih => rw [Semiring.pow_succ]; exact mulNZ _ _ ih hx

theorem subtop_nonzero (z : K) (hz : z ≠ 0) (hz4 : z^4 ≠ 1)
    (h2 : (2:K) ≠ 0) (h5 : (5:K) ≠ 0) (h7 : (7:K) ≠ 0)
    (ht : top z = 0) : rawSubtop z ≠ 0 := by
  rw [subtop_factor, ht]
  have he : -2 * (0 : K) + z * (1-z^4) = z*(1-z^4) := by grind
  rw [he]
  have h70 : (70:K) ≠ 0 := by
    have heq : (70:K) = 2*5*7 := by grind
    rw [heq]
    exact mulNZ _ _ (mulNZ _ _ h2 h5) h7
  have h : (1:K)-z^4 ≠ 0 := by grind
  exact mulNZ _ _ (mulNZ _ _ h70 (powNZ z hz 8)) (mulNZ _ _ hz h)

theorem top_zero (z : K) (hz : z ≠ 0) (h2 : (2:K) ≠ 0) (h5 : (5:K) ≠ 0) (h7 : (7:K) ≠ 0) (h : rawTop z = 0) : top z = 0 := by
  have he := top_factor z
  rw [h] at he
  have h560 : (-560 : K) ≠ 0 := by
    have heq : (-560 : K) = -(2 * 2 * 2 * 2 * 5 * 7) := by grind
    rw [heq]
    exact negNZ (2 * 2 * 2 * 2 * 5 * 7) (mulNZ (2 * 2 * 2 * 2 * 5) 7 (mulNZ (2 * 2 * 2 * 2) 5 (mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2) h5) h7)
  grind

theorem moment2_obstruction (z a h : K) (hz : z ≠ 0) (ha : a ≠ 0)
  (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) (h5 : (5:K) ≠ 0) (h7 : (7:K) ≠ 0)
  (ht : top z = 0)
  (he1 : h*a21 z = a*b21 z)
  (he2 : h*a22 z = a*b22 z)
  (he3 : h*a23 z = a*b23 z)
  : False := by
  have hprod1 : a * (a21 z*b22 z-b21 z*a22 z) = 0 := by grind
  have hm1 : a21 z*b22 z-b21 z*a22 z = 0 := by grind
  rw [minor21] at hm1
  have hf1 : (1680 : K) ≠ 0 := by
    have heq : (1680 : K) = 2 * 2 * 2 * 2 * 3 * 5 * 7 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2 * 2 * 3 * 5) 7 (mulNZ (2 * 2 * 2 * 2 * 3) 5 (mulNZ (2 * 2 * 2 * 2) 3 (mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2) h3) h5) h7
  have hh1 : h21 z = 0 := by grind
  have hprod2 : a * (a23 z*b22 z-b23 z*a22 z) = 0 := by grind
  have hm2 : a23 z*b22 z-b23 z*a22 z = 0 := by grind
  rw [minor22] at hm2
  have hf2 : (3360 : K) ≠ 0 := by
    have heq : (3360 : K) = 2 * 2 * 2 * 2 * 2 * 3 * 5 * 7 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2 * 2 * 2 * 3 * 5) 7 (mulNZ (2 * 2 * 2 * 2 * 2 * 3) 5 (mulNZ (2 * 2 * 2 * 2 * 2) 3 (mulNZ (2 * 2 * 2 * 2) 2 (mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2) h2) h3) h5) h7
  have hh2 : h22 z = 0 := by grind
  have hb := bezout2 z
  rw [ht,hh1,hh2] at hb
  have hc : (8 : K) ≠ 0 := by
    have heq : (8 : K) = 2 * 2 * 2 := by grind
    rw [heq]
    exact mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2
  grind

theorem moment3_obstruction (z a h : K) (hz : z ≠ 0) (ha : a ≠ 0)
  (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) (h5 : (5:K) ≠ 0) (h7 : (7:K) ≠ 0)
  (ht : top z = 0)
  (he1 : h*a31 z = a*b31 z)
  (he2 : h*a32 z = a*b32 z)
  (he3 : h*a33 z = a*b33 z)
  : False := by
  have hprod1 : a * (a31 z*b32 z-b31 z*a32 z) = 0 := by grind
  have hm1 : a31 z*b32 z-b31 z*a32 z = 0 := by grind
  rw [minor31] at hm1
  have hf1 : (280 : K) ≠ 0 := by
    have heq : (280 : K) = 2 * 2 * 2 * 5 * 7 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2 * 5) 7 (mulNZ (2 * 2 * 2) 5 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h5) h7
  have hh1 : h31 z = 0 := by grind
  have hprod2 : a * (a33 z*b32 z-b33 z*a32 z) = 0 := by grind
  have hm2 : a33 z*b32 z-b33 z*a32 z = 0 := by grind
  rw [minor32] at hm2
  have hf2 : (280 : K) ≠ 0 := by
    have heq : (280 : K) = 2 * 2 * 2 * 5 * 7 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2 * 5) 7 (mulNZ (2 * 2 * 2) 5 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h5) h7
  have hh2 : h32 z = 0 := by grind
  have hb := bezout3 z
  rw [ht,hh1,hh2] at hb
  have hc : (1008 : K) ≠ 0 := by
    have heq : (1008 : K) = 2 * 2 * 2 * 2 * 3 * 3 * 7 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2 * 2 * 3 * 3) 7 (mulNZ (2 * 2 * 2 * 2 * 3) 3 (mulNZ (2 * 2 * 2 * 2) 3 (mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2) h3) h3) h7
  grind

theorem moment4_obstruction (z a h : K) (hz : z ≠ 0) (ha : a ≠ 0)
  (h2 : (2:K) ≠ 0) (_h3 : (3:K) ≠ 0) (_h5 : (5:K) ≠ 0) (h7 : (7:K) ≠ 0)
  (ht : top z = 0)
  (he1 : h*a41 z = a*b41 z)
  (he2 : h*a42 z = a*b42 z)
  (he3 : h*a43 z = a*b43 z)
  : False := by
  have hprod1 : a * (a41 z*b42 z-b41 z*a42 z) = 0 := by grind
  have hm1 : a41 z*b42 z-b41 z*a42 z = 0 := by grind
  rw [minor41] at hm1
  have hf1 : (16 : K) ≠ 0 := by
    have heq : (16 : K) = 2 * 2 * 2 * 2 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2
  have hh1 : h41 z = 0 := by grind
  have hprod2 : a * (a43 z*b41 z-b43 z*a41 z) = 0 := by grind
  have hm2 : a43 z*b41 z-b43 z*a41 z = 0 := by grind
  rw [minor42] at hm2
  have hf2 : (16 : K) ≠ 0 := by
    have heq : (16 : K) = 2 * 2 * 2 * 2 := by grind
    rw [heq]
    exact mulNZ (2 * 2 * 2) 2 (mulNZ (2 * 2) 2 (mulNZ (2) 2 (h2) h2) h2) h2
  have hh2 : h42 z = 0 := by grind
  have hb := bezout4 z
  rw [ht,hh1,hh2] at hb
  have hc : (7 : K) ≠ 0 := by
    have heq : (7 : K) = 7 := by grind
    rw [heq]
    exact h7
  grind

end FieldConsequences

#print axioms subtop_factor
#print axioms subtop_nonzero
#print axioms top_factor
#print axioms top_zero
#print axioms minor21
#print axioms minor22
#print axioms bezout2
#print axioms moment2_obstruction
#print axioms minor31
#print axioms minor32
#print axioms bezout3
#print axioms moment3_obstruction
#print axioms minor41
#print axioms minor42
#print axioms bezout4
#print axioms moment4_obstruction
end SunTwistMoment4
