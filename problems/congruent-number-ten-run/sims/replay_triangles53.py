#!/usr/bin/env python3
"""Strictly replay the pinned rational-triangle bridge and all 51 witnesses.

Requires a normal Lean 4.36.0-rc2 installation on PATH; no Mathlib or solver.
Run beside the three Lean sources and validation-triangles53.json.
Every source byte, theorem name, and transitive axiom set is checked.
"""
from pathlib import Path
import argparse, hashlib, json, os, re, subprocess, tempfile

HERE = Path(__file__).resolve().parent


def digests(data):
    return {'sha256': hashlib.sha256(data).hexdigest(),
            'git_blob': hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean', default='lean')
    args = parser.parse_args()
    manifest = json.loads((HERE / 'validation-triangles53.json').read_text())
    version = subprocess.run([args.lean, '--version'], text=True, capture_output=True, check=True).stdout.strip()
    commit = subprocess.run([args.lean, '--githash'], text=True, capture_output=True, check=True).stdout.strip()
    assert 'version 4.36.0-rc2,' in version, version
    assert commit == manifest['lean_commit'], commit
    for source in manifest['sources']:
        assert digests((HERE / source['file']).read_bytes()) == source['digest'], source['file']
    records = []
    ok = True
    with tempfile.TemporaryDirectory(prefix='.triangles53-', dir=HERE) as temporary:
        build = Path(temporary)
        env = dict(os.environ)
        env['LEAN_PATH'] = str(build) + (os.pathsep + env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
        for source in manifest['sources']:
            name = source['file']
            command = [args.lean, '--trust=0', '-DwarningAsError=true']
            if source['compile_module']:
                command += ['-o', str(build / Path(name).with_suffix('.olean'))]
            command += [name]
            result = subprocess.run(command, cwd=HERE, env=env, text=True, capture_output=True)
            observed = {}
            for match in re.finditer(r"'([^']+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^]]*)\])", result.stdout):
                observed[match[1]] = [] if match[2] is None else [x.strip() for x in match[2].split(',') if x.strip()]
            axiom_check = set(observed) == set(source['declarations']) and all(
                a == source['declaration_axioms'] for a in observed.values())
            ok = ok and result.returncode == 0 and axiom_check
            records.append({'file': name, 'exit_code': result.returncode,
                            'declaration_count': len(observed), 'axiom_check': axiom_check,
                            'stdout': result.stdout, 'stderr': result.stderr})
    print(json.dumps({'lean_version': version, 'lean_commit': commit,
                      'strict_flags': ['--trust=0', '-DwarningAsError=true'],
                      'pass': ok, 'runs': records}, indent=2))
    raise SystemExit(0 if ok else 1)


if __name__ == '__main__':
    main()
