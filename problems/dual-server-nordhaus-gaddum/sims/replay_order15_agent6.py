#!/usr/bin/env python3
"""Regenerate the eleven order-15 threshold CNFs and check fresh binary LRAT proofs."""
import argparse
import hashlib
import pathlib
import subprocess
import sys

ROWS = """
9 5 0 cc25d24759de381fdc4cf721e82c5e611a1855037a6083bc4547615bb0c32b71 8156ea91df1094949cf12b8ce287990ee0ef8fbaba8081a032eb57fcbef74370
9 5 1 4f5a913e4bb8cc4f4fb3a6cb9ee66c99826617c89a229043cdc00b80d22757cf 126d2694251209cf1c9435c1bcada3a7cb38ac0420af22a88af8c2d7ca9cee30
9 5 2 85ec9abbeac776291022c2d9c6399bf3a5af71d093ba76b6508d88e066546090 e3b3dab80251ff9279f31fb56271eabd87d36ed042e0df19ccf2e97c88de9548
9 5 3 8bec812a7830f23a3656b800e51d8a7e4b78a9fae5729d6be471b2df79a38768 27716b6e6fe50b7cdd3a47a3d2c18a225be01415c2eebc9afba11f228a3a49b5
9 5 4 75a372f45bf84884c26a3ed3d5f08c1ae0bf5488ce15eed1964d05ad8647c19b ce0b76d662bd666600161f48757a2c62eaec196e63129a0b7f962e97abca00f4
9 5 5 430684061d4b6dc7dadcdec117dacb5b50e2aa1f9bb42d8c35657d8a367289ba a25ed9eaa25296d8a8272f8c0fcc9eeab0360954e7d75f78261122d26351e2fe
11 4 0 1646100aa8a0c3db3b372b594dc124f58d61a790b490fad454b9b9ba02912352 60a6a002437b72de444445aca82f5b1fb3ebc4d5a2b0cfbaca1315596f73b6a4
11 4 1 0521024c35ee7749c94485b752955b74f80c3b50b1b5fd7fe0556517dadf336d 3d6b426b58edb353dd05134ac3e51402cff8fff845622cc2f60e39e5855ce934
11 4 2 b1a4a30a6e1ecb7fd1b3e0c9145434eb98e646b353f3b8bfaaddce1b4704550e 3d0f18310c4e7f712345bf19fd647390924cd4725d0f811bef3c5ca959abc3a0
11 4 3 f286be97814ddc56a0db95952812cc3315aca317fbbb38fca817751429e64cba 8c78323087919ab0093ffd1883d450603e971d123e04fae5e0b8e56fdb12f214
11 4 4 46711236f8e92b6252404222425dbdb19d0d2b676364d14ca472ef32189b675e b8dbc0e895d74cb2ccc80477ab627a1f6c0cd4805759c3cdf6c01711a6ba44a4
""".strip()
def digest(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for buf in iter(lambda: f.read(1 << 20), b""):
            h.update(buf)
    return h.hexdigest()
def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cube", nargs=3, type=int, metavar=("A", "B", "D"))
    parser.add_argument("--workdir", default="order15-replay")
    parser.add_argument("--cadical", default="cadical")
    parser.add_argument("--lean", default="lean")
    args = parser.parse_args()
    base = pathlib.Path(__file__).resolve().parent
    work = pathlib.Path(args.workdir).resolve()
    work.mkdir(parents=True, exist_ok=True)
    found = False
    for row in ROWS.splitlines():
        a,b,d,cnf_hash,old_proof = row.split()
        if args.cube and args.cube != [int(a),int(b),int(d)]:
            continue
        found = True
        stem = f"a{a}b{b}d{d}"
        cnf,proof = work/(stem+".cnf"),work/(stem+".lratb")
        command = [sys.executable, str(base/"ng_exact_agent6.py"), a,b,d,str(cnf)]
        if a=="11" and d in ("1","2"):
            command += ["--extra",str(base/f"order15_b4d{d}_agent6.extra.gz")]
        subprocess.run(command,check=True)
        if digest(cnf)!=cnf_hash:
            raise RuntimeError(f"{stem}: wrong CNF hash")
        ret=subprocess.run([args.cadical,"--lrat","--binary",str(cnf),str(proof)])
        if ret.returncode!=20:
            raise RuntimeError(f"{stem}: CaDiCaL exit {ret.returncode}, expected 20")
        ret=subprocess.run([args.lean,"--run",str(base/"CheckNGCNF53.lean"),str(cnf),str(proof)],capture_output=True,text=True)
        print(ret.stdout,ret.stderr,flush=True)
        if ret.returncode!=0 or "true" not in ret.stdout.split():
            raise RuntimeError(f"{stem}: Lean did not accept proof")
        print(f"{stem}: PASS; original LRAT SHA256 {old_proof}; regenerated {digest(proof)}",flush=True)
    if not found:
        raise ValueError("unknown cube")
if __name__=="__main__":
    main()
