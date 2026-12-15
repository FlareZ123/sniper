"""Parse generated YAML with the runner's independent YAML library; never execute proof commands."""
import json
from pathlib import Path
import subprocess
import unittest
import yaml


class WorkflowYamlRoundTrip(unittest.TestCase):
    def test_exact_structured_values(self):
        rows = json.loads(subprocess.check_output([
            'node', str(Path(__file__).with_suffix('.js')), '--fixtures'
        ], text=True))
        self.assertEqual(len(rows), 84)
        for index, row in enumerate(rows):
            with self.subTest(fixture=index):
                self.assertEqual(json.dumps(yaml.safe_load(row['yaml']), sort_keys=True),
                                 json.dumps(row['mapping'], sort_keys=True))
        # Concrete failure shapes: no accidental extra text in the filter, no glued step.
        ternary = yaml.safe_load(rows[0]['yaml'])
        self.assertEqual(len(ternary['jobs']['replay']['steps']), 3)
        self.assertTrue(any(p.endswith('/TernaryGluing72.lean') for p in ternary['on']['push']['paths']))
        cap22 = yaml.safe_load(rows[1]['yaml'])
        self.assertEqual(len(cap22['on']['push']['paths']), 3)
        self.assertTrue(cap22['jobs']['exact-audit']['steps'][2]['env']['PYTHONPATH'].endswith('/cap22_agent109'))


if __name__ == '__main__':
    unittest.main()
