import FanoBellmanAgent17.Chunk00
import FanoBellmanAgent17.Chunk01
import FanoBellmanAgent17.Chunk02
import FanoBellmanAgent17.Chunk03
import FanoBellmanAgent17.Chunk04
import FanoBellmanAgent17.Chunk05
import FanoBellmanAgent17.Chunk06
import FanoBellmanAgent17.Chunk07
import FanoBellmanAgent17.Chunk08
import FanoBellmanAgent17.Chunk09
import FanoBellmanAgent17.Chunk10
import FanoBellmanAgent17.Chunk11
import FanoBellmanAgent17.Chunk12
import FanoBellmanAgent17.Chunk13
import FanoBellmanAgent17.Chunk14
import FanoBellmanAgent17.Chunk15

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

def AllBellmanRows : Prop :=
  (checkChunk 0 128 = true) ∧
  (checkChunk 128 128 = true) ∧
  (checkChunk 256 128 = true) ∧
  (checkChunk 384 128 = true) ∧
  (checkChunk 512 128 = true) ∧
  (checkChunk 640 128 = true) ∧
  (checkChunk 768 128 = true) ∧
  (checkChunk 896 128 = true) ∧
  (checkChunk 1024 128 = true) ∧
  (checkChunk 1152 128 = true) ∧
  (checkChunk 1280 128 = true) ∧
  (checkChunk 1408 128 = true) ∧
  (checkChunk 1536 128 = true) ∧
  (checkChunk 1664 128 = true) ∧
  (checkChunk 1792 128 = true) ∧
  (checkChunk 1920 128 = true) ∧
  (checkChunk 2048 128 = true) ∧
  (checkChunk 2176 128 = true) ∧
  (checkChunk 2304 128 = true) ∧
  (checkChunk 2432 128 = true) ∧
  (checkChunk 2560 128 = true) ∧
  (checkChunk 2688 128 = true) ∧
  (checkChunk 2816 128 = true) ∧
  (checkChunk 2944 128 = true) ∧
  (checkChunk 3072 128 = true) ∧
  (checkChunk 3200 128 = true) ∧
  (checkChunk 3328 128 = true) ∧
  (checkChunk 3456 128 = true) ∧
  (checkChunk 3584 128 = true) ∧
  (checkChunk 3712 128 = true) ∧
  (checkChunk 3840 128 = true) ∧
  (checkChunk 3968 128 = true) ∧
  (checkChunk 4096 128 = true) ∧
  (checkChunk 4224 128 = true) ∧
  (checkChunk 4352 128 = true) ∧
  (checkChunk 4480 128 = true) ∧
  (checkChunk 4608 128 = true) ∧
  (checkChunk 4736 128 = true) ∧
  (checkChunk 4864 128 = true) ∧
  (checkChunk 4992 128 = true) ∧
  (checkChunk 5120 128 = true) ∧
  (checkChunk 5248 128 = true) ∧
  (checkChunk 5376 128 = true) ∧
  (checkChunk 5504 128 = true) ∧
  (checkChunk 5632 128 = true) ∧
  (checkChunk 5760 128 = true) ∧
  (checkChunk 5888 128 = true) ∧
  (checkChunk 6016 128 = true) ∧
  (checkChunk 6144 128 = true) ∧
  (checkChunk 6272 128 = true) ∧
  (checkChunk 6400 128 = true) ∧
  (checkChunk 6528 128 = true) ∧
  (checkChunk 6656 128 = true) ∧
  (checkChunk 6784 128 = true) ∧
  (checkChunk 6912 128 = true) ∧
  (checkChunk 7040 128 = true) ∧
  (checkChunk 7168 128 = true) ∧
  (checkChunk 7296 128 = true) ∧
  (checkChunk 7424 128 = true) ∧
  (checkChunk 7552 128 = true) ∧
  (checkChunk 7680 128 = true) ∧
  (checkChunk 7808 128 = true) ∧
  (checkChunk 7936 128 = true) ∧
  (checkChunk 8064 128 = true) ∧
  (checkChunk 8192 128 = true) ∧
  (checkChunk 8320 128 = true) ∧
  (checkChunk 8448 128 = true) ∧
  (checkChunk 8576 128 = true) ∧
  (checkChunk 8704 128 = true) ∧
  (checkChunk 8832 128 = true) ∧
  (checkChunk 8960 128 = true) ∧
  (checkChunk 9088 128 = true) ∧
  (checkChunk 9216 128 = true) ∧
  (checkChunk 9344 128 = true) ∧
  (checkChunk 9472 128 = true) ∧
  (checkChunk 9600 128 = true) ∧
  (checkChunk 9728 128 = true) ∧
  (checkChunk 9856 128 = true) ∧
  (checkChunk 9984 128 = true) ∧
  (checkChunk 10112 128 = true) ∧
  (checkChunk 10240 128 = true) ∧
  (checkChunk 10368 128 = true) ∧
  (checkChunk 10496 128 = true) ∧
  (checkChunk 10624 128 = true) ∧
  (checkChunk 10752 128 = true) ∧
  (checkChunk 10880 128 = true) ∧
  (checkChunk 11008 128 = true) ∧
  (checkChunk 11136 128 = true) ∧
  (checkChunk 11264 128 = true) ∧
  (checkChunk 11392 128 = true) ∧
  (checkChunk 11520 128 = true) ∧
  (checkChunk 11648 128 = true) ∧
  (checkChunk 11776 128 = true) ∧
  (checkChunk 11904 128 = true) ∧
  (checkChunk 12032 128 = true) ∧
  (checkChunk 12160 128 = true) ∧
  (checkChunk 12288 128 = true) ∧
  (checkChunk 12416 128 = true) ∧
  (checkChunk 12544 128 = true) ∧
  (checkChunk 12672 128 = true) ∧
  (checkChunk 12800 128 = true) ∧
  (checkChunk 12928 128 = true) ∧
  (checkChunk 13056 128 = true) ∧
  (checkChunk 13184 128 = true) ∧
  (checkChunk 13312 128 = true) ∧
  (checkChunk 13440 128 = true) ∧
  (checkChunk 13568 128 = true) ∧
  (checkChunk 13696 128 = true) ∧
  (checkChunk 13824 128 = true) ∧
  (checkChunk 13952 128 = true) ∧
  (checkChunk 14080 128 = true) ∧
  (checkChunk 14208 128 = true) ∧
  (checkChunk 14336 128 = true) ∧
  (checkChunk 14464 128 = true) ∧
  (checkChunk 14592 128 = true) ∧
  (checkChunk 14720 128 = true) ∧
  (checkChunk 14848 128 = true) ∧
  (checkChunk 14976 128 = true) ∧
  (checkChunk 15104 128 = true) ∧
  (checkChunk 15232 128 = true) ∧
  (checkChunk 15360 128 = true) ∧
  (checkChunk 15488 128 = true) ∧
  (checkChunk 15616 128 = true) ∧
  (checkChunk 15744 128 = true) ∧
  (checkChunk 15872 128 = true) ∧
  (checkChunk 16000 128 = true) ∧
  (checkChunk 16128 128 = true) ∧
  (checkChunk 16256 128 = true)

theorem all_bellman_rows : AllBellmanRows :=
  (And.intro chunk_000 (And.intro chunk_001 (And.intro chunk_002 (And.intro chunk_003 (And.intro chunk_004 (And.intro chunk_005 (And.intro chunk_006 (And.intro chunk_007 (And.intro chunk_008 (And.intro chunk_009 (And.intro chunk_010 (And.intro chunk_011 (And.intro chunk_012 (And.intro chunk_013 (And.intro chunk_014 (And.intro chunk_015 (And.intro chunk_016 (And.intro chunk_017 (And.intro chunk_018 (And.intro chunk_019 (And.intro chunk_020 (And.intro chunk_021 (And.intro chunk_022 (And.intro chunk_023 (And.intro chunk_024 (And.intro chunk_025 (And.intro chunk_026 (And.intro chunk_027 (And.intro chunk_028 (And.intro chunk_029 (And.intro chunk_030 (And.intro chunk_031 (And.intro chunk_032 (And.intro chunk_033 (And.intro chunk_034 (And.intro chunk_035 (And.intro chunk_036 (And.intro chunk_037 (And.intro chunk_038 (And.intro chunk_039 (And.intro chunk_040 (And.intro chunk_041 (And.intro chunk_042 (And.intro chunk_043 (And.intro chunk_044 (And.intro chunk_045 (And.intro chunk_046 (And.intro chunk_047 (And.intro chunk_048 (And.intro chunk_049 (And.intro chunk_050 (And.intro chunk_051 (And.intro chunk_052 (And.intro chunk_053 (And.intro chunk_054 (And.intro chunk_055 (And.intro chunk_056 (And.intro chunk_057 (And.intro chunk_058 (And.intro chunk_059 (And.intro chunk_060 (And.intro chunk_061 (And.intro chunk_062 (And.intro chunk_063 (And.intro chunk_064 (And.intro chunk_065 (And.intro chunk_066 (And.intro chunk_067 (And.intro chunk_068 (And.intro chunk_069 (And.intro chunk_070 (And.intro chunk_071 (And.intro chunk_072 (And.intro chunk_073 (And.intro chunk_074 (And.intro chunk_075 (And.intro chunk_076 (And.intro chunk_077 (And.intro chunk_078 (And.intro chunk_079 (And.intro chunk_080 (And.intro chunk_081 (And.intro chunk_082 (And.intro chunk_083 (And.intro chunk_084 (And.intro chunk_085 (And.intro chunk_086 (And.intro chunk_087 (And.intro chunk_088 (And.intro chunk_089 (And.intro chunk_090 (And.intro chunk_091 (And.intro chunk_092 (And.intro chunk_093 (And.intro chunk_094 (And.intro chunk_095 (And.intro chunk_096 (And.intro chunk_097 (And.intro chunk_098 (And.intro chunk_099 (And.intro chunk_100 (And.intro chunk_101 (And.intro chunk_102 (And.intro chunk_103 (And.intro chunk_104 (And.intro chunk_105 (And.intro chunk_106 (And.intro chunk_107 (And.intro chunk_108 (And.intro chunk_109 (And.intro chunk_110 (And.intro chunk_111 (And.intro chunk_112 (And.intro chunk_113 (And.intro chunk_114 (And.intro chunk_115 (And.intro chunk_116 (And.intro chunk_117 (And.intro chunk_118 (And.intro chunk_119 (And.intro chunk_120 (And.intro chunk_121 (And.intro chunk_122 (And.intro chunk_123 (And.intro chunk_124 (And.intro chunk_125 (And.intro chunk_126 chunk_127)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem empty_value : value 0 = 0 := by decide +kernel
theorem full_value : value 16383 = 8 := by decide +kernel

theorem minimum_circuit_value : value 414 = 5 := by decide +kernel
theorem flag_cycle_value : value 3891 = 6 := by decide +kernel
theorem star_complement_value : value 3963 = 7 := by decide +kernel

#print axioms exact_closed_neighborhoods
#print axioms all_bellman_rows
#print axioms empty_value
#print axioms full_value
#print axioms minimum_circuit_value
#print axioms flag_cycle_value
#print axioms star_complement_value

end FanoGameCertificateAgent17
