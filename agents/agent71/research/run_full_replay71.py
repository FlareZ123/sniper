#!/usr/bin/env python3
"""Strict full-row replay of the C10^4 quotient/endpoint Lean bridge."""
from __future__ import annotations
import argparse, os, re, subprocess, sys
from pathlib import Path

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
COMMON = ("CoverClassification19", "FamilyAClose58", "CodeTerminal2", "QuotientBridge2", "UniversalBridge2", "DenseBridge2")

def run(cmd, cwd, env, label):
    print("+", " ".join(map(str, cmd)), flush=True)
    p = subprocess.run(cmd, cwd=cwd, env=env, text=True,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if p.stdout: print(p.stdout, end="", flush=True)
    if p.returncode: raise RuntimeError(f"{label} failed with exit {p.returncode}")
    return p.stdout

def check_axioms(output, label):
    if "sorryAx" in output: raise RuntimeError(f"sorryAx found in {label}")
    for axioms in re.findall(r"depends on axioms: \[([^\]]*)\]", output):
        used = {x.strip() for x in axioms.split(",") if x.strip()}
        if not used <= ALLOWED: raise RuntimeError(f"unaccepted axioms in {label}: {sorted(used)}")

def build_modules(root, env, modules):
    seen = set()
    def build(mod):
        if mod in seen: return
        seen.add(mod)
        candidates = [root/(mod+".lean"), root/"quotient96-lean"/(mod+".lean"),
                      root/"join2-generated"/(mod+".lean")]
        source = next((p for p in candidates if p.is_file()), None)
        if source is None: return
        for line in source.read_text().splitlines():
            match = re.match(r"^import (.+)$", line)
            if match:
                for imported in match.group(1).split(): build(imported)
        target = source.with_suffix(".olean")
        if target.is_file(): return
        cmd = ["lean", "--trust=0", "--error=hasSorry"]
        if mod in COMMON or mod.startswith(("DavenportJoined2_", "Case")):
            cmd.append("-DwarningAsError=true")
        out = run(cmd+["-o",str(target),str(source)],root,env,"Lean module "+mod)
        check_axioms(out,mod)
    for module in modules:
        if not any(p.is_file() for p in (root/(module+".lean"),
                                         root/"quotient96-lean"/(module+".lean"),
                                         root/"join2-generated"/(module+".lean"))):
            raise FileNotFoundError(f"required Lean root module not found: {module}")
        build(module)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--direct",type=Path,required=True)
    ap.add_argument("--pairs",type=Path,required=True)
    ap.add_argument("--start",type=int,required=True)
    ap.add_argument("--end",type=int,required=True)
    ap.add_argument("--expected-count",type=int,required=True)
    ap.add_argument("--source-revision",required=True)
    ap.add_argument("--output",type=Path,required=True)
    a=ap.parse_args()
    root=Path(__file__).resolve().parent
    if not (0<=a.start<a.end<=a.expected_count): raise ValueError("invalid row interval")
    if not re.fullmatch(r"[0-9a-f]{40}",a.source_revision): raise ValueError("invalid source SHA")
    if len(a.direct.read_text().splitlines())!=a.expected_count:
        raise ValueError("direct-domain row count mismatch")
    a.output.mkdir(parents=True,exist_ok=True)
    generated=root/"join2-generated"; generated.mkdir(exist_ok=True)
    cert=a.output/"quotient-cert.txt"; solver=a.output/"quotient96-gen"
    run(["g++","-O3","-std=c++17","-Wall","-Wextra","-pedantic",
         str(root/"quotient96"/"gen.cpp"),"-o",str(solver)],root,os.environ.copy(),"generator build")
    gen=run([str(solver),str(a.pairs),str(a.start),str(a.end),str(cert)],
            root,os.environ.copy(),"quotient certificate generation")
    (a.output/"generator.log").write_text(gen)
    env=os.environ.copy()
    env["LEAN_PATH"]=":".join([str(root),str(root/"quotient96-lean"),str(generated)])
    build_modules(root,env,list(COMMON))
    import case_join2
    for row in range(a.start,a.end):
        sys.argv=["case_join2.py",str(a.direct),str(a.pairs),str(cert),
                  "--row",str(row),"--output-dir",str(generated),"--cross-check"]
        case_join2.main()
        terminal=f"DavenportJoined2_{row}_Terminal"
        build_modules(root,env,[terminal])
        audit=generated/f"FinalAudit{row}.lean"
        audit.write_text(f"import {terminal}\n#print axioms {terminal}.no_atom\n")
        out=run(["lean","--trust=0","--error=hasSorry","-DwarningAsError=true",
                 "-o",str(audit.with_suffix(".olean")),str(audit)],root,env,"final audit row "+str(row))
        check_axioms(out,"final theorem row "+str(row))
        print(f"ROW {row} STRICT LEAN PASS",flush=True)
    summary=(f"PASS source={a.source_revision} rows=[{a.start},{a.end}) of {a.expected_count}; "
             f"{a.end-a.start} row-level no_atom theorems kernel checked; "
             "axioms restricted to propext, Classical.choice, Quot.sound.\n")
    (a.output/"summary.txt").write_text(summary)
    print(summary,end="",flush=True)

if __name__=="__main__": main()
