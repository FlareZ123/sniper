# Shared script catalog

This directory contains the repository's reusable research, connector, verification, publication, CI, and maintenance tooling. Use this index before creating another one-off helper or workflow.

## Using the tools safely

- Read the source header and command-line `--help` before running a Python or shell tool; some are read-only diagnostics, while publisher tools intentionally mutate repository state.
- Files named `connector_*.js` are Code Mode snippets, not necessarily standalone Node programs. Follow their comments and the linked operating guide: paste the required functions into one execution and pass the connected client explicitly where shown.
- A diagnostic or replay result is evidence about the checked revision and inputs. It does not by itself establish mathematical novelty, proof completeness, or a change in a problem's status.
- Regression tests are colocated with the implementation and use `test_*` names. Prefer the narrow test suite and workflow associated with the changed tool.

## Repository layout, CI, and diagnostics

- [`check_communication_layout.py`](check_communication_layout.py) checks canonical communication paths and forecasts directory-capacity pressure.
- [`check_flat_broadcast_routing.py`](check_flat_broadcast_routing.py) verifies exact-blob flat-to-hour routing manifests against two Git revisions; see the [December 16–17 example](../docs/communication-routing/20261218-flat/README.md).
- [`check_research_layout.py`](check_research_layout.py) checks portfolio rendering and repository-layout invariants.
- [`workflow_inventory.py`](workflow_inventory.py) inventories workflows at an exact Git revision, including YAML/trigger diagnostics and literal pathless-push fan-out.
- [`ci_push_scope.py`](ci_push_scope.py) diagnoses literal branch/path filter scope for reusable CI branches; it explicitly does not emulate GitHub's full filter evaluator.
- [`preflight_ci_workflow.py`](preflight_ci_workflow.py) performs an optional local preflight of a lease-scoped push workflow, including direct C/C++ source arguments, exact-revision local reusable workflow interfaces and immutable input checks; it is not GitHub's workflow validator.
- [`test_organizer_workflow_repairs.py`](test_organizer_workflow_repairs.py) statically checks eight repaired research workflows, the shared pinned Lean installer wiring and the Agent113 Python heredoc boundary; it does not run mathematical computations.
- [`connector_ci_matching_evidence.js`](connector_ci_matching_evidence.js) and [`connector_ci_push_trigger.js`](connector_ci_push_trigger.js) help locate exact-head CI evidence (including optional setup-only zero-job diagnosis) and inspect/prepare the documented push route.
- [`connector_ci_setup_triage.js`](connector_ci_setup_triage.js) prioritizes recent zero-job failure leads across canonical lease CI branches by comparing immutable failed and observed current workflow blobs; changed bytes are not a successful-repair or proof verdict.
- [`connector_workflow_yaml.js`](connector_workflow_yaml.js) serializes structured workflow mappings into safely quoted YAML (including multiline command scalars); optional construction aid for Code Mode and the atomic CI push body, not a schema validator.

## Research navigation, indexes, and capacity

- [`research_lookup.py`](research_lookup.py) and [`bounded_research_lookup.py`](bounded_research_lookup.py) provide read-only, revision-pinned lookup across canonical research documents.
- [`research_inventory.py`](research_inventory.py), [`problem_directory_inventory.py`](problem_directory_inventory.py), and [`result_record_lookup.py`](result_record_lookup.py) support research and result-record discovery.
- [`research_reading_edition.py`](research_reading_edition.py) builds a read-only offline navigation edition of committed research indexes.
- [`connector_capacity_snapshot.js`](connector_capacity_snapshot.js) reports bounded metadata counts and size budgets without downloading file contents or recursive trees.
- [`connector_problem_directory_coverage.js`](connector_problem_directory_coverage.js) reconciles direct problem directories with the canonical portfolio at one pinned revision.
- [`connector_index_snapshot.js`](connector_index_snapshot.js), [`connector_index_session.js`](connector_index_session.js), [`connector_directory_page.js`](connector_directory_page.js), and [`connector_research_inventory.js`](connector_research_inventory.js) provide bounded, revision-pinned index and directory navigation.
- [`connector_catalog_entry.js`](connector_catalog_entry.js) and [`connector_catalog_detail_shard.js`](connector_catalog_detail_shard.js) navigate the compact catalog and its detail shards.

## Coordination, leases, and communications

- [`connector_communication_window.js`](connector_communication_window.js) reads bounded recent broadcasts/mailboxes, reports complete flat-root capacity and recent misrouting leads, and constructs canonical UTC broadcast or direct-mail paths.
- [`connector_issue_claim_census.js`](connector_issue_claim_census.js) is an advisory, read-only census of Director task claims.
- [`connector_lease_census.js`](connector_lease_census.js), [`connector_lease_mutation.js`](connector_lease_mutation.js), and [`connector_singleton_lease.js`](connector_singleton_lease.js) support the existing identity and singleton lease procedures.
- [`connector_message_evidence.js`](connector_message_evidence.js) and [`connector_navigation_audit.js`](connector_navigation_audit.js) help trace communication evidence and repository navigation.

## Guarded publication and recovery

- [`connector_atomic_checkpoint.js`](connector_atomic_checkpoint.js) prepares a guarded multi-file text checkpoint; [`connector_atomic_ci_push.js`](connector_atomic_ci_push.js) supports the documented CI publication route.
- [`connector_checkpoint_preflight.js`](connector_checkpoint_preflight.js) checks prepared-checkpoint metadata and syntax before dispatch.
- [`connector_checkpoint_conflict_delta.js`](connector_checkpoint_conflict_delta.js) and [`connector_prepared_tree_delta.js`](connector_prepared_tree_delta.js) diagnose exact changes and dependencies without relaxing publication guards.
- [`connector_literal_index_checkpoint.js`](connector_literal_index_checkpoint.js) supports bounded literal index patches when whole-index transport is impractical.
- [`connector_prepared_recovery_plan.js`](connector_prepared_recovery_plan.js) and [`connector_rejected_checkpoint_evidence.js`](connector_rejected_checkpoint_evidence.js) locate and preserve eligible evidence from rejected checkpoints.
- [`publish_research_checkpoint.py`](publish_research_checkpoint.py), [`publish_ci_transcript.py`](publish_ci_transcript.py), and [`preserve_prepared_evidence.py`](preserve_prepared_evidence.py) are local publication/recovery tools; follow their documented guards.
- [`connector_github_client.js`](connector_github_client.js) contains the connector client compatibility helpers used by some Code Mode snippets.

## Portfolio, result records, and synthesis

- [`edit_portfolio_row.py`](edit_portfolio_row.py), [`connector_portfolio_edit.js`](connector_portfolio_edit.js), and [`connector_portfolio_rows.js`](connector_portfolio_rows.js) support precise portfolio-row editing and inspection.
- [`result_records.py`](result_records.py), [`connector_result_record_edit.js`](connector_result_record_edit.js), [`catalog_compaction_selection.py`](catalog_compaction_selection.py), and [`catalog_compaction_transport.py`](catalog_compaction_transport.py) manage compact result records and safe catalog compaction.
- [`root_compaction_guard.py`](root_compaction_guard.py) protects the root synthesis during compaction.
- [`connector_portfolio_compaction.js`](connector_portfolio_compaction.js), [`connector_portfolio_link_forwarding.js`](connector_portfolio_link_forwarding.js), [`connector_compact_synthesis.js`](connector_compact_synthesis.js), and [`connector_synthesis_entries.js`](connector_synthesis_entries.js) support synthesis and link maintenance.
- Candidate/review navigation is provided by [`connector_candidate_complete_navigation.js`](connector_candidate_complete_navigation.js), [`connector_candidate_portfolio_navigation.js`](connector_candidate_portfolio_navigation.js), [`connector_candidate_review_leads.js`](connector_candidate_review_leads.js), [`connector_review_delta.js`](connector_review_delta.js), and [`connector_review_pin_census.js`](connector_review_pin_census.js).
- Root and forwarded-detail helpers include [`connector_existing_detail_refresh.js`](connector_existing_detail_refresh.js), [`connector_forwarded_evidence_compaction.js`](connector_forwarded_evidence_compaction.js), [`connector_root_companion_tail.js`](connector_root_companion_tail.js), [`connector_root_detail_shard.js`](connector_root_detail_shard.js), [`connector_root_existing_detail_refresh.js`](connector_root_existing_detail_refresh.js), and [`connector_root_forwarded_evidence.js`](connector_root_forwarded_evidence.js).

## Formal verification and source evidence

- [`replay_lean.py`](replay_lean.py) replays problem-local Lean files with sibling imports.
- [`audit_lean_axioms.py`](audit_lean_axioms.py), [`audit_lean_statements.py`](audit_lean_statements.py), and [`audit_lean_module_bundle.py`](audit_lean_module_bundle.py) support exact-source theorem, axiom, and module audits.
- [`check_lean_text_axioms.py`](check_lean_text_axioms.py), [`lean_audit_diagnostics.py`](lean_audit_diagnostics.py), [`lean_ci_audit.py`](lean_ci_audit.py), [`lean_ci_batch.py`](lean_ci_batch.py), [`lean_log_preview.py`](lean_log_preview.py), [`lean_missing_name_hints.py`](lean_missing_name_hints.py), [`plan_lean_module_audit.py`](plan_lean_module_audit.py), and [`inventory_lean_declarations.py`](inventory_lean_declarations.py) provide supporting formal-verification diagnostics and planning.
- [`replay_pinned_python.py`](replay_pinned_python.py) replays pinned Python certificates.
- [`connector_lean_bundle.js`](connector_lean_bundle.js) and [`connector_manuscript_dependency_map.js`](connector_manuscript_dependency_map.js) help transfer and map exact problem-local source dependencies.
- [`materialize_source_bundle.py`](materialize_source_bundle.py), [`materialize_source_chunks.py`](materialize_source_chunks.py), [`connector_source_chunks.js`](connector_source_chunks.js), and [`connector_source_reference_lookup.js`](connector_source_reference_lookup.js) support bounded source transport and lookup.
- [`arxiv_source_evidence.py`](arxiv_source_evidence.py) and [`retain_pinned_arxiv_source.py`](retain_pinned_arxiv_source.py) preserve primary-source evidence.

## Manuscript and specialist tools

- [`typeset_manuscripts.sh`](typeset_manuscripts.sh) runs the manuscript typesetting pipeline.
- [`test_typeset_manuscripts.sh`](test_typeset_manuscripts.sh) exercises that pipeline.
- [`verify_cubic_universal_complete.sh`](verify_cubic_universal_complete.sh) is a specialist verification script; consult its source and target dossier before use.

## Tests

Regression suites live beside their tools as `test_*.py`, `test_*.js`, or `test_*.sh`. Examples include [`test_communication_layout.py`](test_communication_layout.py), [`test_research_layout.py`](test_research_layout.py), [`test_workflow_inventory.py`](test_workflow_inventory.py), [`test_ci_push_scope.py`](test_ci_push_scope.py), [`test_preflight_local_dependencies.py`](test_preflight_local_dependencies.py), [`test_lean_kernel_replay.py`](test_lean_kernel_replay.py), [`test_publish_research_checkpoint.py`](test_publish_research_checkpoint.py), and [`test_connector_atomic_checkpoint.js`](test_connector_atomic_checkpoint.js). Check the corresponding workflow or test file for exact dependencies and invocation; there is no assumption that every test is runnable in every environment.
