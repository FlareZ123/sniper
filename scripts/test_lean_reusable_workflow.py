#!/usr/bin/env python3
"""Contract test for the shared replay's dispatch and reusable call interfaces."""
from pathlib import Path
import unittest
import yaml
from ci_push_scope import WorkflowLoader

ROOT = Path(__file__).resolve().parents[1]
WORKFLOW = ROOT / ".github/workflows/lean-replay.yml"


class ReusableLeanWorkflowTest(unittest.TestCase):
    def setUp(self):
        self.data = yaml.load(WORKFLOW.read_text(encoding="utf-8"), Loader=WorkflowLoader)

    def test_exact_input_parity(self):
        events = self.data["on"]
        dispatch = events["workflow_dispatch"]["inputs"]
        call = dict(events["workflow_call"]["inputs"])
        label = call.pop("artifact_label")
        self.assertEqual(call, dispatch)
        self.assertEqual(label["required"], "true")
        self.assertEqual(label["type"], "string")
        self.assertNotIn("default", label)
        self.assertNotIn("push", events)

    def test_shared_job_and_artifact_suffix(self):
        self.assertEqual(self.data["permissions"], {"contents": "read"})
        steps = self.data["jobs"]["replay"]["steps"]
        label = steps[0]
        self.assertEqual(label["id"], "artifact_label")
        self.assertEqual(label["env"]["LABEL"], "${{ inputs.artifact_label }}")
        uploads = [s for s in steps if s.get("uses") == "actions/upload-artifact@v4"]
        self.assertEqual(len(uploads), 3)
        suffix = "${{ steps.artifact_label.outputs.suffix }}"
        self.assertEqual(len({s["with"]["name"] for s in uploads}), 3)
        for step in uploads:
            self.assertTrue(step["with"]["name"].endswith(suffix))
            self.assertEqual(step["if"].split(" && ")[0], "always()")
        self.assertEqual(sum("python3 scripts/lean_ci_audit.py run" in s.get("run", "") for s in steps), 1)


if __name__ == "__main__":
    unittest.main()
