import PrimitiveIncidence85
namespace Central39Rows85
open PrimitiveIncidence85
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Constant conditional sums, with only modular row witnesses required.
theorem row_transport_mod_const (d : Nat) (M C : Int)
    (D : Nat → Nat → Int) (v w S : Nat → Int)
    (hrows : ∀ x < d, sumN d (fun y => v y * D y x) % M = w x % M)
    (hv : sumN d v % M = 0)
    (hc : ∀ y < d, sumN d (fun x => D y x * S x) % M = C % M) :
    sumN d (fun x => w x * S x) % M = 0 := by
  have h1 : sumN d (fun y => v y * sumN d (fun x => D y x * S x)) =
      sumN d (fun x => S x * sumN d (fun y => v y * D y x)) := by
    calc
      _ = sumN d (fun y => sumN d (fun x => v y * (D y x * S x))) := by
        apply sumN_congr
        intro y _
        rw [sumN_mul]
      _ = sumN d (fun x => sumN d (fun y => v y * (D y x * S x))) := sumN_swap _ _ _
      _ = _ := by
        apply sumN_congr
        intro x _
        rw [← sumN_mul]
        apply sumN_congr
        intro y _
        ac_rfl
  have h2 : sumN d (fun y => v y * sumN d (fun x => D y x * S x)) % M = 0 := by
    calc
      _ = sumN d (fun y => v y * C) % M := by
        apply sumN_mod_congr
        intro y hy
        rw [Int.mul_emod, Int.mul_emod (v y) C, hc y hy]
      _ = (C * sumN d v) % M := by
        rw [← sumN_mul]
        apply congrArg (fun x : Int => x % M)
        apply sumN_congr
        intro y _
        ac_rfl
      _ = 0 := by rw [Int.mul_emod, hv, Int.mul_zero, Int.zero_emod]
  rw [h1] at h2
  calc
    _ = sumN d (fun x => S x * sumN d (fun y => v y * D y x)) % M := by
      apply sumN_mod_congr
      intro x hx
      rw [Int.mul_comm (w x), Int.mul_emod, Int.mul_emod (S x), hrows x hx]
    _ = 0 := h2

-- Exact cyclic Kronecker encoding: 80 bits per residue; at most 78 indices.
-- Every coefficient is <2^78, so each packed addition and deletion has no
-- carries/borrows across residue slots.  Rotation implements addition mod d.
def d : Nat := 44
def r : Nat := 39
def b : Nat := 80
def rotPack (x a : Nat) : Nat :=
  let shift := b * (x % d)
  ((a <<< shift) &&& ((1 <<< (b*d))-1)) + (a >>> (b*d-shift))
def digit (a y : Nat) : Nat := (a >>> (b*y)) &&& ((1 <<< b)-1)
def labels (ns : List Nat) : List Nat :=
  (List.range d).flatMap (fun x => List.replicate (ns.getD x 0) x)
def step (F : List Nat) (x : Nat) : List Nat :=
  List.zipWith Nat.add F (0 :: F.map (rotPack x))
def packDP (ns : List Nat) : List Nat :=
  (labels ns).foldl step (1 :: List.replicate r 0)
def deleted (F : List Nat) (x : Nat) : Nat :=
  (F.take r).foldl (fun prev curr => curr - rotPack x prev) 0
def columns (ns : List Nat) : List Nat :=
  let F := packDP ns
  (List.range d).map (fun x => rotPack x (deleted F x))

def N : Nat := 27217014869199032015600
def uniform (ns : List Nat) : Bool :=
  let layer := (packDP ns).getD r 0
  (List.range d).all (fun y => digit layer y == N/d)
def ns : List Nat := [2,1,2,2,2,1,2,1,2,2,2,1,2,2,2,1,3,1,2,2,2,1,3,2,2,1,2,1,3,2,2,1,2,2,2,1,2,2,2,1,2,1,2,2]
def T0 : List Nat := [1,25,41]
def Ts : List (List Nat) := [[7,25,35],[11,21,35],[11,25,31],[15,21,31]]
def decode (q c i : Nat) : Nat := c / (q^i) % q
def diff (s t : List Nat) (i : Nat) : Int := (if s.contains i then 1 else 0) - (if t.contains i then 1 else 0)
def rowCheck (cs : List Nat) (q : Nat) (t : List Nat) (code : Nat) : Bool :=
  ((sumN d (fun y => decode q code y) % (q:Int)) == 0) &&
  (List.range d).all (fun x =>
    (sumN d (fun y => (decode q code y : Int) * (digit (cs.getD x 0) y : Int))) % (q:Int) ==
      (diff t T0 x) % (q:Int))
def check (q : Nat) (codes : List Nat) : Bool :=
  let cs := columns ns
  (List.zip Ts codes).all (fun (t,c) => rowCheck cs q t c)

theorem exceptional_choices : ((ns.sum == 78) && ((T0::Ts).length == 5) && (T0::Ts).Nodup &&
    (T0::Ts).all (fun t => t.length == 3 && t.Nodup && t.all (fun x => x<d && ns.getD x 0 == 1) && t.sum % d == 23)) = true := by decide +kernel

theorem five_into_four (a c e f g : Fin 4) : a=c ∨ a=e ∨ a=f ∨ a=g ∨ c=e ∨ c=f ∨ c=g ∨ e=f ∨ e=g ∨ f=g := by
  omega

theorem exceptional_uniform : uniform ns = true := by decide +kernel
theorem rows25 : check 25 [32356299411080892920494082435632473, 3367533870083830436527729037564568349, 30038837573380743492901325229417657874, 3310118193050249582171440126076203569] = true := by decide +kernel
theorem rows49 : check 49 [109438091287588588832297374727069096441082619500, 57548337286496271100130450520171976701313128299, 167254280302415539336555665820821850494618396300, 159787071005319469931312314723462396781716327451] = true := by decide +kernel
theorem rows23 : check 23 [4186116025971667292853439216999013262, 103687455690231207697499655555576011, 4593105632338814544537596579591889688, 2025389280251494624459091166730498516] = true := by decide +kernel
theorem rows41 : check 41 [5434078633808372034014700053019629616802169, 22601352432730712632581915067841782979022693, 5966440085519947084824779380789104709215370, 17161003352969901416926907004489200703502372] = true := by decide +kernel
theorem rows43 : check 43 [85396760008838990170296220777555618365817958, 86478481753036497618835594602619673906771532, 114050626895760544972169902916168489954401758, 4107682663963028798435538547939568538767477] = true := by decide +kernel
theorem rows47 : check 47 [63269115411166003589785903294022981161716199296, 51011546987149655667865025668748744414132258832, 37498434673168374756677548603268296236367684895, 53650402988965633839837122342022709871971698384] = true := by decide +kernel
theorem rows53 : check 53 [341134569495330979998407668083537302121927249473, 1402466266046882622183048947659620525406837524179, 1706213478312567442875994494148805204914667646227, 1097258026049112571197035907836193604673682242322] = true := by decide +kernel
theorem rows59 : check 59 [29110948414390480745402168459155475121259549847339, 31043335954547816517377286487849721823983353220819, 8472829134374632493943824336607547150350762514139, 2593707167372240377186490566490168751446926359000] = true := by decide +kernel
theorem rows61 : check 61 [30507736159204450208707328758850167921412352256572, 5514242661787682756870101147439357345107344767651, 44188821547624645241473349614536198287485636591571, 72584722995151117758471169506480657796668747049510] = true := by decide +kernel
theorem rows67 : check 67 [598326536299959838248114233940626322665072414741495, 1023246411014344955138932196329132519033634916065303, 1065330921136973485121070457609630466875416831403728, 425224726869463755572539459717942918175026626723647] = true := by decide +kernel
theorem rows71 : check 71 [2501284108571929737422132613428667378079844539307711, 1982323144859392287204980919127338699501962481556991, 6108639294161429507122499872740361701918953979441000, 6421564694889205110059198955716226471342519998392992] = true := by decide +kernel
theorem rows73 : check 73 [13722507228648684074331629822294395812584642913744060, 8012047670087741752280796395612756517463859571852684, 1835739740072894495146765048569061099433840503592529, 9187326292562026328096170481116442003997561860852795] = true := by decide +kernel

#print axioms row_transport_mod_const
#print axioms five_into_four
#print axioms exceptional_choices
#print axioms exceptional_uniform
#print axioms rows25
#print axioms rows49
#print axioms rows23
#print axioms rows41
#print axioms rows43
#print axioms rows47
#print axioms rows53
#print axioms rows59
#print axioms rows61
#print axioms rows67
#print axioms rows71
#print axioms rows73
end Central39Rows85
