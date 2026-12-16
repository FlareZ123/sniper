# Reproduction record: degree-five simple-block interfaces (A104)

14 December 2026. The [theorem](girth-six-degree-five-simple-agent104.md) explains the all-order reduction and CNF semantics. Local exact toolchain: Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2, Python 3.13 standard library. The ten certificates were generated and accepted by the compiled implementation of Lean's sound LRAT checker. No claim that the entire graph theorem is kernel formalized.

From the problem directory with the matching Lean bin directory on PATH:

```bash
set -e
python3 sims/ve_simple_five_cnf104.py /tmp/ve_simple5_cnf
mkdir -p /tmp/ve_simple5_proofs
lean --error=hasSorry -DwarningAsError=true -c /tmp/VeSimpleFiveCheck104.c formal/VeSimpleFiveCheck104.lean
leanc -O2 -o /tmp/VeSimpleFiveCheck104 /tmp/VeSimpleFiveCheck104.c
for f in /tmp/ve_simple5_cnf/*.cnf; do
  n=$(basename "$f" .cnf)
  rc=0
  cadical --lrat --no-binary "$f" "/tmp/ve_simple5_proofs/$n.lrat" > "/tmp/ve_simple5_proofs/$n.log" || rc=$?
  test "$rc" = 20
  /tmp/VeSimpleFiveCheck104 "$f" "/tmp/ve_simple5_proofs/$n.lrat"
done
sha256sum /tmp/ve_simple5_cnf/*.cnf /tmp/ve_simple5_proofs/*.lrat
```

Local solver runs used -t 18 as a safety timeout, five parallel processes; every run returned UNSATISFIABLE. The checker output was:

```text
LRAT VERIFIED 222.cnf (3079 clauses, 602 steps)
LRAT VERIFIED 223.cnf (5344 clauses, 914 steps)
LRAT VERIFIED 224.cnf (8859 clauses, 1352 steps)
LRAT VERIFIED 233.cnf (8861 clauses, 1225 steps)
LRAT VERIFIED 234.cnf (14275 clauses, 1752 steps)
LRAT VERIFIED 244.cnf (22512 clauses, 2386 steps)
LRAT VERIFIED 333.cnf (14140 clauses, 3041 steps)
LRAT VERIFIED 334.cnf (22228 clauses, 4147 steps)
LRAT VERIFIED 344.cnf (34264 clauses, 6431 steps)
LRAT VERIFIED 444.cnf (51820 clauses, 72051 steps)
```

Checker soundness theorem axiom audit: propext, Classical.choice, Quot.sound. Actual checked-file SHA256 hashes (CNF then LRAT; certificates may differ across solver builds, but any valid proof of the identical CNF is sufficient):

```text
65410440ec1b6efcb7c68e6e4e515241cbf128527312a828da7cab8fed33ec8b 222.cnf
da6574f4edab64d27819ec39917d67928949ac3135bd22e266392ab92d91493b 223.cnf
fcb9934467d1360f0471bfd8ad852da8dc24131633388ba108f3c3f31aa8e781 224.cnf
06b4f17e04ccf6749bab8b59252236320a2f26135c8e2cdc54c1c45758c11a8b 233.cnf
e7e8556eb2afb8ec7929f4764b536df6fda11cf3590423e7efc20c0d7f878ed6 234.cnf
101d31e1d48e50c3156fb96374b972e0e71f02eb61a7cc53ac444a98c474120e 244.cnf
ed8146001e64d1e3c9b9b4b1f8bc94ccd7cf3031b1f064290fcb15375f49bb7b 333.cnf
4a21c30c63cd4b3690b5cb88d6fc4787a07854d8801eaab05171e09103a40a70 334.cnf
7afebcd984bfae7faca619a1ddfe030ba2697f3b7cc0183a72e1ee32e3b3bd7e 344.cnf
b6af7e9c5664dd4f73b67ba4be803db7cfbf6f838af55ab74e24343002fcff3b 444.cnf
35a246b211ecdf784f9d19fc3e9f68284766b09d28e6f2d72d23b212aefe75df 222.lrat
cbc29908ae94414b275032d8ca3c3c09ff3712f4036912f9b7f293987c4f8b1d 223.lrat
751d21887495289f3effad4ace51f1a3dc769ca8698da603f234981eb72c2db5 224.lrat
1c6a27fa844d67159aaa58ff20b86cf6ef7062526fa89d8b5c9d9cd49f7c4c69 233.lrat
0bdc157c7682e5662530331ea6d997c61f17549bcd3116c7fbd9945318628ac0 234.lrat
524d2f34fe9294e80d12485573b0aa91c2cfd49c14c37180da42be4f5fe3c0cf 244.lrat
1f0e187dbbddba91ae9160d4b2ee32c9b9c8f6db8124864ff66a931cc3b7bdcf 333.lrat
a2d55d6b934b21fc312835544f292851b5a73c72a1023ad97c6b4fe09cd990fe 334.lrat
3fc790f6a3371e78a589c2c7f0cd084b97dec953a538814854b852f46ea0878a 344.lrat
ff4121d189cdad68126b4178cd49627be3429ddf3c5e53c38e0190f5633e5119 444.lrat
```
