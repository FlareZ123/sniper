#!/usr/bin/env python3
"""Replay Agent53's exact-pinned Rubei review certificates using standard Lean.

Run beside the four Lean sources with Lean 4.36.0-rc2 on PATH:
    python3 replay_review53.py
The original source is diagnostically replayed; its recorded compiler failure is
not a theorem failure. All three repaired/new sources must pass strict checking.
Use --skip-original to replay only the three accepted certificate sources.
No Mathlib, native_decide, external solver, or machine-specific transport is used.
"""
from pathlib import Path
import argparse, hashlib, json, os, re, subprocess, tempfile

HERE = Path(__file__).resolve().parent
MANIFEST = HERE / 'validation-review53.json'
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}


def digest(data):
    return {
        'sha256': hashlib.sha256(data).hexdigest(),
        'git_blob': hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest(),
    }


def run(lean, name, env, output=None):
    command = [lean, '--trust=0', '-DwarningAsError=true']
    if output is not None:
        command.extend(['-o', str(output)])
    command.append(name)
    process = subprocess.run(command, cwd=HERE, env=env, text=True, capture_output=True)
    declarations = {}
    for match in re.finditer(r"'([^']+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^]]*)\])", process.stdout):
        declarations[match[1]] = [] if match[2] is None else [x.strip() for x in match[2].split(',') if x.strip()]
    return {'file': name, 'command': command, 'exit_code': process.returncode,
            'declaration_axioms': declarations, 'stdout': process.stdout, 'stderr': process.stderr}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean', default='lean')
    parser.add_argument('--skip-original', action='store_true')
    args = parser.parse_args()
    manifest = json.loads(MANIFEST.read_text())
    for source in manifest['sources']:
        data = (HERE / source['file']).read_bytes()
        assert digest(data) == source['digest'], f"Source digest mismatch: {source['file']}"
    version = subprocess.run([args.lean, '--version'], check=True, text=True, capture_output=True).stdout.strip()
    assert 'version 4.36.0-rc2,' in version, f'Unexpected Lean version: {version}'
    records = []
    ok = True
    with tempfile.TemporaryDirectory(prefix='.review53-', dir=HERE) as temporary:
        build = Path(temporary)
        env = dict(os.environ)
        env['LEAN_PATH'] = str(build) + (os.pathsep + env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
        if not args.skip_original:
            record = run(args.lean, 'RankTwoRational88.lean', env)
            record['role'] = 'diagnostic-original-source'
            records.append(record)
        for name in ['RankTwoRational88Kernel53.lean', 'RankTwoFactorization53.lean', 'PriorSpecialization53.lean']:
            output = build / 'RankTwoRational88Kernel53.olean' if name == 'RankTwoRational88Kernel53.lean' else None
            record = run(args.lean, name, env, output)
            source = next(s for s in manifest['sources'] if s['file'] == name)
            record['role'] = 'required-certificate'
            observed = record['declaration_axioms']
            record['axiom_check'] = observed == source['declaration_axioms'] and all(set(v) <= ALLOWED_AXIOMS for v in observed.values())
            records.append(record)
            ok = ok and record['exit_code'] == 0 and record['axiom_check']
    print(json.dumps({'lean_version': version, 'required_certificates_pass': ok, 'runs': records}, indent=2))
    raise SystemExit(0 if ok else 1)


if __name__ == '__main__':
    main()
