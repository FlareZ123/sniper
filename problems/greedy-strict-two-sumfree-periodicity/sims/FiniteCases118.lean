import FiniteGreedy118

namespace FiniteCases118
open GreedyPeriodic118 FiniteGreedy118
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 5000

private def seed_1_2 : Nat := 0x16
private def bits_1_2 : Nat := 0x12496
private def sums_1_2 : Nat := 0x2496db68
theorem case_1_2 : Greedy 1 2 (member seed_1_2 3 3) := by
  apply checked_greedy 1 2 3 3 seed_1_2 bits_1_2 sums_1_2 (by decide) <;> decide
theorem periodic_1_2 : ∀ S : Nat → Prop, Greedy 1 2 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=3) (t:=3) (by decide) (by decide) (by decide) hs case_1_2 (member_periodic seed_1_2 3 3)
#print axioms periodic_1_2

private def seed_1_4 : Nat := 0x52952
private def bits_1_4 : Nat := 0x12852852852852952
private def sums_1_4 : Nat := 0x295ad5ad5ad5ad7ad7ad7ad7ad7ad6a0
theorem case_1_4 : Greedy 1 4 (member seed_1_4 9 12) := by
  apply checked_greedy 1 4 12 9 seed_1_4 bits_1_4 sums_1_4 (by decide) <;> decide
theorem periodic_1_4 : ∀ S : Nat → Prop, Greedy 1 4 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=12) (t:=9) (by decide) (by decide) (by decide) hs case_1_4 (member_periodic seed_1_4 9 12)
#print axioms periodic_1_4

private def seed_1_6 : Nat := 0xa9542
private def bits_1_6 : Nat := 0x10a8542a150a9542
private def sums_1_6 : Nat := 0xa956ab55aad5eaf57abd5eaf56a80
theorem case_1_6 : Greedy 1 6 (member seed_1_6 13 9) := by
  apply checked_greedy 1 6 9 13 seed_1_6 bits_1_6 sums_1_6 (by decide) <;> decide
theorem periodic_1_6 : ∀ S : Nat → Prop, Greedy 1 6 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=9) (t:=13) (by decide) (by decide) (by decide) hs case_1_6 (member_periodic seed_1_6 13 9)
#print axioms periodic_1_6

private def seed_2_4 : Nat := 0x34
private def bits_2_4 : Nat := 0x124934
private def sums_2_4 : Nat := 0x24936db6c0
theorem case_2_4 : Greedy 2 4 (member seed_2_4 5 3) := by
  apply checked_greedy 2 4 3 5 seed_2_4 bits_2_4 sums_2_4 (by decide) <;> decide
theorem periodic_2_4 : ∀ S : Nat → Prop, Greedy 2 4 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=3) (t:=5) (by decide) (by decide) (by decide) hs case_2_4 (member_periodic seed_2_4 5 3)
#print axioms periodic_2_4

private def seed_2_5 : Nat := 0x1322664
private def bits_2_5 : Nat := 0x32226444c889911322664
private def sums_2_5 : Nat := 0x2666eccdd99bb33766eecddd9bbb37766eecdd980
theorem case_2_5 : Greedy 2 5 (member seed_2_5 11 15) := by
  apply checked_greedy 2 5 15 11 seed_2_5 bits_2_5 sums_2_5 (by decide) <;> decide
theorem periodic_2_5 : ∀ S : Nat → Prop, Greedy 2 5 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=15) (t:=11) (by decide) (by decide) (by decide) hs case_2_5 (member_periodic seed_2_5 11 15)
#print axioms periodic_2_5

private def seed_2_6 : Nat := 0x19888ccc4
private def bits_2_6 : Nat := 0x18888cc444662223311119888ccc4
private def sums_2_6 : Nat := 0x8cccee66677333bb999ddccceee6777733bbb99dddcceeee67773300
theorem case_2_6 : Greedy 2 6 (member seed_2_6 15 21) := by
  apply checked_greedy 2 6 21 15 seed_2_6 bits_2_6 sums_2_6 (by decide) <;> decide
theorem periodic_2_6 : ∀ S : Nat → Prop, Greedy 2 6 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=21) (t:=15) (by decide) (by decide) (by decide) hs case_2_6 (member_periodic seed_2_6 15 21)
#print axioms periodic_2_6

private def seed_2_7 : Nat := 0x4631984
private def bits_2_7 : Nat := 0x63108c62118c4231884631984
private def sums_2_7 : Nat := 0x8e6339ce6739cce7399ce77b9cef739dee73bdce77b9ce600
theorem case_2_7 : Greedy 2 7 (member seed_2_7 12 19) := by
  apply checked_greedy 2 7 19 12 seed_2_7 bits_2_7 sums_2_7 (by decide) <;> decide
theorem periodic_2_7 : ∀ S : Nat → Prop, Greedy 2 7 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=19) (t:=12) (by decide) (by decide) (by decide) hs case_2_7 (member_periodic seed_2_7 12 19)
#print axioms periodic_2_7

private def seed_2_8 : Nat := 0x93304
private def bits_2_8 : Nat := 0x48912244893304
private def sums_2_8 : Nat := 0x224c993264ddbb76eddbb76cc00
theorem case_2_8 : Greedy 2 8 (member seed_2_8 14 7) := by
  apply checked_greedy 2 8 7 14 seed_2_8 bits_2_8 sums_2_8 (by decide) <;> decide
theorem periodic_2_8 : ∀ S : Nat → Prop, Greedy 2 8 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=7) (t:=14) (by decide) (by decide) (by decide) hs case_2_8 (member_periodic seed_2_8 14 7)
#print axioms periodic_2_8

private def seed_2_11 : Nat := 0xc44223199804
private def bits_2_11 : Nat := 0x4223118884462311088c462211188c44223199804
private def sums_2_11 : Nat := 0x88c66333998cce6733999cce6733399cce6773bbddcee777bb9dceef773b9ddeee773bbddce66000
theorem case_2_11 : Greedy 2 11 (member seed_2_11 20 31) := by
  apply checked_greedy 2 11 31 20 seed_2_11 bits_2_11 sums_2_11 (by decide) <;> decide
theorem periodic_2_11 : ∀ S : Nat → Prop, Greedy 2 11 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=31) (t:=20) (by decide) (by decide) (by decide) hs case_2_11 (member_periodic seed_2_11 20 31)
#print axioms periodic_2_11

private def seed_2_12 : Nat := 0x26440889333004
private def bits_2_12 : Nat := 0x40889132204448991022244c88111226440889333004
private def sums_2_12 : Nat := 0x22244c999b32666ccd9bb33666cdd99b3366ecdd9bbf776ecddfbbb766efdddbb377eeedd9bbf776ccc000
theorem case_2_12 : Greedy 2 12 (member seed_2_12 22 33) := by
  apply checked_greedy 2 12 33 22 seed_2_12 bits_2_12 sums_2_12 (by decide) <;> decide
theorem periodic_2_12 : ∀ S : Nat → Prop, Greedy 2 12 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=33) (t:=22) (by decide) (by decide) (by decide) hs case_2_12 (member_periodic seed_2_12 22 33)
#print axioms periodic_2_12

private def seed_3_6 : Nat := 0x2311c8
private def bits_3_6 : Nat := 0x3108c423108c42311c8
private def sums_3_6 : Nat := 0x2319cc67319cc6733dcef73bdcef73bdcee00
theorem case_3_6 : Greedy 3 6 (member seed_3_6 9 14) := by
  apply checked_greedy 3 6 14 9 seed_3_6 bits_3_6 sums_3_6 (by decide) <;> decide
theorem periodic_3_6 : ∀ S : Nat → Prop, Greedy 3 6 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=14) (t:=9) (by decide) (by decide) (by decide) hs case_3_6 (member_periodic seed_3_6 9 14)
#print axioms periodic_3_6

private def seed_3_7 : Nat := 0x10c6388
private def bits_3_7 : Nat := 0xc610c610c610c610c6388
private def sums_3_7 : Nat := 0x238c739c739c739c739ef39ef39ef39ef39ef39c00
theorem case_3_7 : Greedy 3 7 (member seed_3_7 10 16) := by
  apply checked_greedy 3 7 16 10 seed_3_7 bits_3_7 sums_3_7 (by decide) <;> decide
theorem periodic_3_7 : ∀ S : Nat → Prop, Greedy 3 7 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=16) (t:=10) (by decide) (by decide) (by decide) hs case_3_7 (member_periodic seed_3_7 10 16)
#print axioms periodic_3_7

private def seed_3_9 : Nat := 0xc38e08
private def bits_3_9 : Nat := 0x60c3061830c1860c38e08
private def sums_3_9 : Nat := 0x838e1c78e3c71e38f3e79f3cf9e7cf3e79f3c7000
theorem case_3_9 : Greedy 3 9 (member seed_3_9 16 13) := by
  apply checked_greedy 3 9 13 16 seed_3_9 bits_3_9 sums_3_9 (by decide) <;> decide
theorem periodic_3_9 : ∀ S : Nat → Prop, Greedy 3 9 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=13) (t:=16) (by decide) (by decide) (by decide) hs case_3_9 (member_periodic seed_3_9 16 13)
#print axioms periodic_3_9

private def seed_3_10 : Nat := 0x71c08
private def bits_3_10 : Nat := 0x183060c183071c08
private def sums_3_10 : Nat := 0x83870e1c3879f3e7cf9f3e7cf8e000
theorem case_3_10 : Greedy 3 10 (member seed_3_10 17 7) := by
  apply checked_greedy 3 10 7 17 seed_3_10 bits_3_10 sums_3_10 (by decide) <;> decide
theorem periodic_3_10 : ∀ S : Nat → Prop, Greedy 3 10 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=7) (t:=17) (by decide) (by decide) (by decide) hs case_3_10 (member_periodic seed_3_10 17 7)
#print axioms periodic_3_10

private def seed_3_11 : Nat := 0xc0e3808
private def bits_3_11 : Nat := 0x60c0c181830306060c0e3808
private def sums_3_11 : Nat := 0x8383870f0e1e1c3c387cf9f9f3f3e7e7cfcf9f9f3f1c000
theorem case_3_11 : Greedy 3 11 (member seed_3_11 18 15) := by
  apply checked_greedy 3 11 15 18 seed_3_11 bits_3_11 sums_3_11 (by decide) <;> decide
theorem periodic_3_11 : ∀ S : Nat → Prop, Greedy 3 11 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=15) (t:=18) (by decide) (by decide) (by decide) hs case_3_11 (member_periodic seed_3_11 18 15)
#print axioms periodic_3_11

private def seed_3_12 : Nat := 0x100c200c310c2008311c7008
private def bits_3_12 : Nat := 0xc300c300c300c300c300c300c300c300c200c310c2008311c7008
private def sums_3_12 : Nat := 0x21c271c771c771c771c771c771c771c771c771cf71cf71cff3cff3cff3cff3cff3cff3cff3cff3cff3cff3dff3cef3dff7cee38000
theorem case_3_12 : Greedy 3 12 (member seed_3_12 77 16) := by
  apply checked_greedy 3 12 16 77 seed_3_12 bits_3_12 sums_3_12 (by decide) <;> decide
theorem periodic_3_12 : ∀ S : Nat → Prop, Greedy 3 12 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=16) (t:=77) (by decide) (by decide) (by decide) hs case_3_12 (member_periodic seed_3_12 77 16)
#print axioms periodic_3_12

private def seed_3_13 : Nat := 0x4218410c318610420c638e008
private def bits_3_13 : Nat := 0x218610c308618430c218610c308618430c218410c318610420c638e008
private def sums_3_13 : Nat := 0x30c718e38e71c738e39c71ce38e71c738e39c71ce39e71cf38e7bcf3de79ef3cf79e7bcf3de79ef3cf79e7bcf3de7bef3ce79efbdf39c70000
theorem case_3_13 : Greedy 3 13 (member seed_3_13 82 17) := by
  apply checked_greedy 3 13 17 82 seed_3_13 bits_3_13 sums_3_13 (by decide) <;> decide
theorem periodic_3_13 : ∀ S : Nat → Prop, Greedy 3 13 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=17) (t:=82) (by decide) (by decide) (by decide) hs case_3_13 (member_periodic seed_3_13 82 17)
#print axioms periodic_3_13

private def seed_3_16 : Nat := 0x70c102083071c70008
private def bits_3_16 : Nat := 0x102083061c3040820c1870c102083061c3040820c1870c102083071c70008
private def sums_3_16 : Nat := 0x2083061c38e3c78e3c71e38f1e7cf1c78e3c79f3c71e38f1e7cf1e78f3efdf7cf9e3cfbf7df3e78f3efdf7cf9e3cfbf7df3e78f3efdf7cf8e380000
theorem case_3_16 : Greedy 3 16 (member seed_3_16 29 46) := by
  apply checked_greedy 3 16 46 29 seed_3_16 bits_3_16 sums_3_16 (by decide) <;> decide
theorem periodic_3_16 : ∀ S : Nat → Prop, Greedy 3 16 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=46) (t:=29) (by decide) (by decide) (by decide) hs case_3_16 (member_periodic seed_3_16 29 46)
#print axioms periodic_3_16

private def seed_3_18 : Nat := 0x4200c30c000c300030c300430c000c208030c3000308000830c450c2000208311c71c0008
private def bits_3_18 : Nat := 0xc010c300030c200c30c000c300030c300430c000c308030c300030c000c30c010c300030c200c30c000c300030c300430c000c308030c300030c000c30c010c300030c200c30c000c300030c300430c000c208030c3000308000830c450c2000208311c71c0008
private def sums_3_18 : Nat := 0x200c71cc31c739c71cf71c71dc71c73dc71c771c71de71c73dc71c771c71df71c71dc71c779c71cf71c71dc71c77dc71c771c71de71c73dc71c771c71df71c71dc71c779c71cf71c71dc71c77dc71c771c71de71c73dc71c771c71df73c77fcf1cfffcf3fff3cf3fef3cfffcf3dff3cf3fff3cfffcf3cffbcf3fff3cf7fcf3cfffcf3fff3cf3fef3cfffcf3dff3cf3fff3cfffcf3cffbcf3fff3cf7fcf3cfffcf3fff3cf3fef3cfffcf3dff3cf3fff3cfffcf3cffbcf3fff3df7fcf3cfffcf7fff7cf3baf3dfffdf7cee38e00000
theorem case_3_18 : Greedy 3 18 (member seed_3_18 169 122) := by
  apply checked_greedy 3 18 122 169 seed_3_18 bits_3_18 sums_3_18 (by decide) <;> decide
theorem periodic_3_18 : ∀ S : Nat → Prop, Greedy 3 18 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=122) (t:=169) (by decide) (by decide) (by decide) hs case_3_18 (member_periodic seed_3_18 169 122)
#print axioms periodic_3_18

private def seed_3_24 : Nat := 0x104308200410c208410c3082004308200410c308400c3082004308300410c308000c208200430c310000c208000820c310450c2000008208311c71c7000008
private def bits_3_24 : Nat := 0x3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082104308200410c208410c3082004308200410c308400c3082004308300410c308000c208200430c310000c208000820c310450c2000008208311c71c7000008
private def sums_3_24 : Nat := 0x218630c718630c31c618c31c718e31c718630c71c638c31c718e31c718630c71c638c71c718e31c718630c71c638c71c718e31c718630c71c638c71c718e31c718630c71c638c71c718e31c718630c71c638c71c718e31c718630c71c638c71c718e31c718630c71c738e71c718e31c71c738e71c738e71c71ce39c71c738e71c738e71c71cf39ef3cf79ef3cf3df7bef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7defbcf7dffbef3df7bef3cf7dffbcf7dffbef3cf7bff3cf7dffbcf7cffbef3cf7fff3df7dffbcf3ceffff3df7fff7df3cefbaf3dfffff7df7cee38e38000000
theorem case_3_24 : Greedy 3 24 (member seed_3_24 405 96) := by
  apply checked_greedy 3 24 96 405 seed_3_24 bits_3_24 sums_3_24 (by decide) <;> decide
theorem periodic_3_24 : ∀ S : Nat → Prop, Greedy 3 24 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=96) (t:=405) (by decide) (by decide) (by decide) hs case_3_24 (member_periodic seed_3_24 405 96)
#print axioms periodic_3_24

private def seed_4_8 : Nat := 0x30c10f10
private def bits_4_8 : Nat := 0xc1061820c3041860830c10f10
private def sums_4_8 : Nat := 0x20c38e1871c38e3871c70e7cf3ef9e7df3cfbe79f7cf3ef000
theorem case_4_8 : Greedy 4 8 (member seed_4_8 12 19) := by
  apply checked_greedy 4 8 19 12 seed_4_8 bits_4_8 sums_4_8 (by decide) <;> decide
theorem periodic_4_8 : ∀ S : Nat → Prop, Greedy 4 8 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=19) (t:=12) (by decide) (by decide) (by decide) hs case_4_8 (member_periodic seed_4_8 12 19)
#print axioms periodic_4_8

private def seed_4_9 : Nat := 0x61e10
private def bits_4_9 : Nat := 0x3060c183061e10
private def sums_4_9 : Nat := 0x20e1c3870e3e7cf9f3e7cf9e000
theorem case_4_9 : Greedy 4 9 (member seed_4_9 13 7) := by
  apply checked_greedy 4 9 7 13 seed_4_9 bits_4_9 sums_4_9 (by decide) <;> decide
theorem periodic_4_9 : ∀ S : Nat → Prop, Greedy 4 9 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=7) (t:=13) (by decide) (by decide) (by decide) hs case_4_9 (member_periodic seed_4_9 13 7)
#print axioms periodic_4_9

private def seed_4_16 : Nat := 0x2060838300080c10f0f0010
private def bits_4_16 : Nat := 0x60608383000c0c1070600181820e0c00303041c18006060838300080c10f0f0010
private def sums_4_16 : Nat := 0x81c38f0f1e387879e1e3cf8f0f3c3c79f1e1e7878f3e3c3cf0f1e7c787be3e7ff9f9f7c7cfff3f3ef8f9ffe7e7df1f3ffcfcfbe3e7ff9f9f7c7cfff7f3ef0f00000
theorem case_4_16 : Greedy 4 16 (member seed_4_16 47 43) := by
  apply checked_greedy 4 16 43 47 seed_4_16 bits_4_16 sums_4_16 (by decide) <;> decide
theorem periodic_4_16 : ∀ S : Nat → Prop, Greedy 4 16 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=43) (t:=47) (by decide) (by decide) (by decide) hs case_4_16 (member_periodic seed_4_16 47 43)
#print axioms periodic_4_16

private def seed_4_24 : Nat := 0x2040c0c18103060600081818302060c0c001030306041c1818002060608083830300040c0c101070606001818182020e0c08003030304041c180000406060858383000008080c10f0f0f000010
private def bits_4_24 : Nat := 0x604081818302060c0c081030306040c181810206060c081830302040c0c18103060604081818302060c0c081030306040c181810206060c081830302040c0c18103060604081818302060c0c081030306040c181810206060c081830302040c0c18103060600081818302060c0c001030306041c1818002060608083830300040c0c101070606001818182020e0c08003030304041c180000406060858383000008080c10f0f0f000010
private def sums_4_24 : Nat := 0x818307070e0c1c383870f0e1e1c38387870e1e1c3c3870f0f0e1c3c387870e1e1e1c387870f0e1c3c3c3870f0e1e1c38787870e1e1c3c3870f0f0e1c3c387870e1e1e1c387870f0e1c3c3c3870f0e1e1c38787870e1e1c3c3870f0f0e1c3c387870e1e1e1c387870f0e1c3c3c3870f0e1e1c387878f1e1e3c3c78f0f0f1e3c3c7878f1e1e1e3c7878f0f1e3c3c3c78f0f1e1e3c787878f1e1e3c3c79f1f2f7e7cfcf9fbf3e3e7efcf9f9fbf7e7e7cfdf9f3f3f7efcfcf9fbf3e7e7efdf9f9f3f7e7cfcfdfbf3f3e7efcf9f9fbf7e7e7cfdf9f3f3f7efcfcf9fbf3e7e7efdf9f9f3f7e7cfcfdfbf3f3e7efcf9f9fbf7e7e7cfdf9f3f3f7efcfcf9fbf3e7e7efdf9f9f3f7e7cfcfdfbf3f3e7efcf9f9fff7e7e7cfdf9f3f3ffefcfcf9fbe3e7e7ffdf9f9f7f7c7cfcfffbf3f3efef8f9f9ffe7e7e7dfdf1f3f7ffcfcfcfbfbe3e7ffffbf9f9f7a7c7cfffff7f7f3ef0f0f0000000
theorem case_4_24 : Greedy 4 24 (member seed_4_24 547 67) := by
  apply checked_greedy 4 24 67 547 seed_4_24 bits_4_24 sums_4_24 (by decide) <;> decide
theorem periodic_4_24 : ∀ S : Nat → Prop, Greedy 4 24 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=67) (t:=547) (by decide) (by decide) (by decide) hs case_4_24 (member_periodic seed_4_24 547 67)
#print axioms periodic_4_24

private def seed_4_32 : Nat := 0x8103030606040c0818181020206060c0c0818303030004040c0c18101070606060008181818202020e0c0c080030303030404041c1810000040406060818583830000000808080c10f0f0f0f00000010
private def bits_4_32 : Nat := 0xc0818183030206040c0c0818103030606040c0818181030206060c0c0818103030206040c0c1818103020606040c0818183030206040c0c0818103030606040c0818181030206060c0c0818103030206040c0c1818103020606040c0818183030206040c0c0818103030606040c0818181020206060c0c0818303030004040c0c18101070606060008181818202020e0c0c080030303030404041c1810000040406060818583830000000808080c10f0f0f0f00000010
private def sums_4_32 : Nat := 0x2060e0e1c1c3838387070e0e1e1c1c38387870f0e0e1c1c3c38387070f0e1e1c1c3838787070e0e1e1c3c38387070f0e0e1c1c3c38787070e0e1e1c1c38387870f0e0e1c1c3c38387070f0e1e1c1c3838787070e0e1e1c3c38387070f0e0e1c1c3c38787070e0e1e1c1c38387870f0e0e1c1c3c38387070f0e1e1c3c38787870f0e1e1e3c3c7878f0f0f1e1e3c3c3c7878f0f1e1e1e3c3c787878f0f1e1e3c3c3c7878f0f3f3e7e7cfcf8f9f9f3f3e7e7efcfdf9f9fbf3f7e7e7cfcfdf9fbf3f3f7e7efcfcf9f9fbf3f7e7e7efcfdf9f9f3f3f7e7efcfcfdf9fbf3f3e7e7efcfdf9f9fbf3f7e7e7cfcfdf9fbf3f3f7e7efcfcf9f9fbf3f7e7e7efcfdf9f9f3f3f7e7efcfcfdf9fbf3f3e7e7efcfdf9f9fbf3f7e7e7cfcfdf9fbf3f3f7e7efcfcf9f9fbf3f7e7e7efdfdf9f9f3f3f7e7cfcfcfffbfbf3f3e7efef8f9f9f9fff7e7e7e7dfdfdf1f3f3f7ffcfcfcfcfbfbfbe3e7efffffbfbf9f9f7e7a7c7cfffffff7f7f7f3ef0f0f0f000000000
theorem case_4_32 : Greedy 4 32 (member seed_4_32 549 91) := by
  apply checked_greedy 4 32 91 549 seed_4_32 bits_4_32 sums_4_32 (by decide) <;> decide
theorem periodic_4_32 : ∀ S : Nat → Prop, Greedy 4 32 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=91) (t:=549) (by decide) (by decide) (by decide) hs case_4_32 (member_periodic seed_4_32 549 91)
#print axioms periodic_4_32

private def seed_4_40 : Nat := 0x810302020606040c0c08181830303020604040c0c08181010303060606040c08181818002020206060c0c08083830303030004040c0c0c1010101070606060400181818181820202020e0c08080800303030303040c04041c18101000004040406060818185838300000000080808080c10f0f0f0f0f0000000010
private def bits_4_40 : Nat := 0x8181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810303020606040c0c08181810302020606040c0c08181830303020604040c0c08181010303060606040c08181818002020206060c0c08083830303030004040c0c0c1010101070606060400181818181820202020e0c08080800303030303040c04041c18101000004040406060818185838300000000080808080c10f0f0f0f0f0000000010
private def sums_4_40 : Nat := 0xc0c1c18383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c1c383838707070e0e0e1c1c3c3838787070f0e0e1e1c1c3c3838787070f0e0e1e1c1c3c3838787070f0e0e1e3c3c3c787878f0f0f1e1e1e3c3c3c787878f0f0f1e1e1e3c3c3c787878f0f0f1e1e1e3c3c3c787878f0f0f1e1e1e3c3c3c787878f0f0f1e3e7e7c7cfcf8f9f9f1f3f3e3e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfcfdf9f9fbf3f3f7e7e7efcfdfdf9f9fbf3f3f7e7e7cfcfcfdf9fbfbf3f3f7e7efefcfcf9f9f9fbf3f7e7e7e7ffdfdfdf9f9f3f3f7f7c7cfcfcfcfffbfbf3f3f3efefefef8f9f9f9fbffe7e7e7e7e7dfdfdfdf1f3f7f7f7ffcfcfcfcfcfbf3fbfbe3e7efefffffbfbfbf9f9f7e7e7a7c7cfffffffff7f7f7f7f3ef0f0f0f0f00000000000
theorem case_4_40 : Greedy 4 40 (member seed_4_40 961 23) := by
  apply checked_greedy 4 40 23 961 seed_4_40 bits_4_40 sums_4_40 (by decide) <;> decide
theorem periodic_4_40 : ∀ S : Nat → Prop, Greedy 4 40 S → EventuallyPeriodic S := by
  intro S hs
  exact certified_periodic (p:=23) (t:=961) (by decide) (by decide) (by decide) hs case_4_40 (member_periodic seed_4_40 961 23)
#print axioms periodic_4_40

end FiniteCases118
