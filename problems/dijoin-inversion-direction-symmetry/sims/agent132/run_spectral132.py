#!/usr/bin/env python3
"""Replay A6's complete marked census with A132's pointwise spectral cap."""
import argparse,hashlib,io,os,sys,tarfile,tempfile
from pathlib import Path
from functools import lru_cache as cache
from spectral132 import signed_bound

def helpers(sims,tmp):
    blob=b''.join((sims/("a143-radical-section-certificate.tar.gz.part%02d"%i)).read_bytes() for i in range(4))
    assert hashlib.sha256(blob).hexdigest()=="49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a"
    with tarfile.open(fileobj=io.BytesIO(blob),mode="r:gz") as ar:
        for member in ar.getmembers():
            if not member.isfile():continue
            if Path(member.name).suffix!=".py":continue
            target=Path(tmp)/Path(member.name).name
            if target.exists():raise ValueError("duplicate helper "+member.name)
            target.write_bytes(ar.extractfile(member).read())
    for directory in (Path(tmp),sims/"agent117"/"rank_refinement",sims/"agent117",sims/"agent49",sims/"agent6"):
        sys.path.insert(0,str(directory))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("n",type=int);p.add_argument("--g",type=int,default=2)
    p.add_argument("--first",type=int,default=2);p.add_argument("--last",type=int)
    p.add_argument("--threshold-factor",type=int,default=5000)
    p.add_argument("--max-l",type=int,default=48)
    p.add_argument("--zmax",type=int,default=24)
    p.add_argument("--spectral-first",type=int)
    p.add_argument("--output",type=Path);p.add_argument("--quiet",action="store_true")
    p.add_argument("--no-active",action="store_true")
    a=p.parse_args()
    sims=Path(__file__).resolve().parent.parent
    output=a.output
    if output is None and os.environ.get("SNIPER_REPLAY_OUT"):
        output=Path(os.environ["SNIPER_REPLAY_OUT"])/"certificate.json"
    if output is not None:output=output.resolve()
    with tempfile.TemporaryDirectory(prefix="spectral132-") as tmp:
        helpers(sims,tmp)
        if a.no_active:
            import run_joint6 as runner
        else:
            import run_joint_active6 as runner
        old=runner.cheap_weight
        threshold=a.spectral_first if a.spectral_first is not None else a.n+a.n//2
        @cache(None)
        def cheap(n,d,g,r,exact,lo,hi):
            v=old(n,d,g,r,exact,lo,hi)
            if v and d>=threshold:
                v=min(v,signed_bound(n,d,g,lo,hi))
            return v
        runner.cheap_weight=cheap
        runner.bound(a.n,a.g,a.first,a.last,a.max_l,a.threshold_factor,
                     not a.quiet,0,a.zmax,str(output) if output else None)

if __name__=="__main__":main()
