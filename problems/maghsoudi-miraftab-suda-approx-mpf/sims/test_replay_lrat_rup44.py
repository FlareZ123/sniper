"""Small acceptance/rejection fixtures for the deliberately restricted checker.

These exercise concrete soundness boundaries. They do not prove that the
checker implementation is correct or substitute for the large proof replays.
"""
from pathlib import Path
import json
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
UNSAT = 'p cnf 1 2\n1 0\n-1 0\n'
CASES = [
    ('valid_empty', UNSAT, '3 0 1 2 0\n', True),
    ('valid_deletion', 'p cnf 2 3\n1 0\n-1 0\n2 0\n',
     '4 1 0 1 0\n4 d 3 0\n5 0 4 2 0\n', True),
    ('valid_tautological_addition', UNSAT, '3 1 -1 0 0\n4 0 1 2 0\n', True),
    ('forged_sat_empty', 'p cnf 1 1\n1 0\n', '2 0 1 0\n', False),
    ('nonunit_hint', 'p cnf 2 3\n1 2 0\n-1 0\n-2 0\n', '4 0 1 2 3 0\n', False),
    ('satisfied_hint', 'p cnf 2 3\n1 0\n1 2 0\n-1 0\n', '4 0 1 2 3 0\n', False),
    ('deleted_hint', UNSAT, '2 d 1 0\n3 0 1 2 0\n', False),
    ('unknown_hint', UNSAT, '3 0 9 2 0\n', False),
    ('negative_rat_hint', UNSAT, '3 0 -1 2 0\n', False),
    ('undeclared_variable', UNSAT, '3 2 0 1 2 0\n', False),
    ('missing_terminator', UNSAT, '3 0 1 2\n', False),
    ('reused_identifier', UNSAT, '2 0 1 2 0\n', False),
    ('nonempty_final_addition', UNSAT, '3 1 0 1 0\n', False),
    ('deleted_final_empty', UNSAT, '3 0 1 2 0\n3 d 3 0\n', False),
    ('duplicate_deletion', UNSAT, '2 d 1 1 0\n3 0 1 2 0\n', False),
    ('hint_after_conflict', UNSAT, '3 0 1 2 1 0\n', False),
    ('cnf_count_mismatch', 'p cnf 1 2\n1 0\n', '3 0 1 0\n', False),
    ('unknown_deletion', UNSAT, '2 d 9 0\n3 0 1 2 0\n', False),
]

results = []
with tempfile.TemporaryDirectory(prefix='rup44-fixtures-', dir=ROOT) as td:
    temp = Path(td)
    for name, cnf, proof, expected in CASES:
        (temp/'input.cnf').write_text(cnf)
        (temp/'proof.lrat').write_text(proof)
        process = subprocess.run([str(ROOT/'replay_lrat_rup44'), str(temp/'input.cnf'),
                                  str(temp/'proof.lrat')], capture_output=True, text=True)
        result = json.loads(process.stdout)
        accepted = process.returncode == 0 and result['status'] == 'PASS_RUP_EMPTY'
        assert accepted == expected, (name, process.returncode, result)
        results.append({'case': name, 'expected_accept': expected, 'result': result,
                        'fixture_status': 'PASS'})
report = {'status': 'PASS', 'cases': len(results), 'acceptance_cases': 3,
          'rejection_cases': len(results)-3, 'results': results}
(ROOT/'replay_lrat_rup44-fixtures.json').write_text(json.dumps(report, indent=2)+'\n')
print(json.dumps({'status': 'PASS', 'cases': len(results), 'acceptance_cases': 3,
                  'rejection_cases': len(results)-3}))
