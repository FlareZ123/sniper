#!/usr/bin/env python3
"""Exact rational implementation of Agent17's strict-Fisher majority strategy.

Input: a validated point-by-block incidence matrix of a symmetric
2-(v,k,lambda) design with lambda>=2 and k-lambda>=3.
Vertices 0..v-1 are points; v..2v-1 are blocks. No candidate-residual
rank calculation is performed. Kernel columns are maintained only by
coordinate restrictions. Python standard library only.
"""
from collections import Counter
from fractions import Fraction
import argparse
import json
from pathlib import Path


def set_bits(mask):
    while mask:
        bit = mask & -mask
        mask -= bit
        yield bit.bit_length()-1


def validate_incidence(incidence):
    if not isinstance(incidence, list) or len(incidence) < 3:
        raise ValueError('Incidence must be a square binary matrix of order at least 3.')
    v = len(incidence)
    if any(not isinstance(row, list) or len(row) != v for row in incidence):
        raise ValueError('Incidence matrix must be square.')
    if any(type(x) is not int or x not in (0, 1) for row in incidence for x in row):
        raise ValueError('Incidence entries must be integers 0 or 1.')
    a = tuple(tuple(row) for row in incidence)
    k = sum(a[0])
    if not (1 < k < v-1):
        raise ValueError('The design must be nontrivial: 1 < k < v-1.')
    if any(sum(row) != k for row in a) or any(sum(a[p][b] for p in range(v)) != k for b in range(v)):
        raise ValueError('All point and block degrees must equal k.')
    lam = sum(a[0][b]*a[1][b] for b in range(v))
    if any(sum(a[p][b]*a[q][b] for b in range(v)) != lam for p in range(v) for q in range(p+1, v)):
        raise ValueError('Distinct point pairs must have constant intersection lambda.')
    if any(sum(a[p][b]*a[p][c] for p in range(v)) != lam for b in range(v) for c in range(b+1, v)):
        raise ValueError('Distinct block pairs must have constant intersection lambda.')
    if k*(k-1) != lam*(v-1):
        raise ValueError('Design parameter identity fails.')
    s = k-lam
    if lam < 2 or s < 3:
        raise ValueError('This strategy theorem requires lambda>=2 and k-lambda>=3.')
    return a, {'v': v, 'k': k, 'lambda': lam, 's': s}


class SymmetricDesignStrategy:
    def __init__(self, incidence):
        self.incidence, self.parameters = validate_incidence(incidence)
        self.v = self.parameters['v']
        self.n = 2*self.v
        self.neighborhoods = [1 << x for x in range(self.n)]
        for p in range(self.v):
            for b in range(self.v):
                if self.incidence[p][b]:
                    self.neighborhoods[p] |= 1 << (self.v+b)
                    self.neighborhoods[self.v+b] |= 1 << p
        self.active_mask = (1 << self.n)-1
        # b=e_j-e_0 and a=-A*b give an explicit full-state relation basis.
        self.basis = []
        for j in range(1, self.v):
            col = [Fraction(self.incidence[p][0]-self.incidence[p][j]) for p in range(self.v)]
            col += [Fraction(int(b == j)-int(b == 0)) for b in range(self.v)]
            self.basis.append(col)
        self.active_counts = [mask.bit_count() for mask in self.neighborhoods]
        self.active_xors = []
        for mask in self.neighborhoods:
            value = 0
            for x in set_bits(mask):
                value ^= x
            self.active_xors.append(value)
        self.singleton_witness_counts = [0]*self.n
        for y in range(self.n):
            if self.active_counts[y] == 1:
                self.singleton_witness_counts[self.active_xors[y]] += 1
        self.pivot_deletions = 0
        self.max_numerator = 1
        self.max_denominator = 1
        self.selected = []
        self.pending = None
        self.last_rule = None
        self.last_support_counts = None
        self.trace = []

    @property
    def kernel_dimension(self):
        return len(self.basis)

    @property
    def rank(self):
        return self.active_mask.bit_count()-self.kernel_dimension

    @property
    def finished(self):
        return self.active_mask == 0

    def relation_support(self):
        support = [False]*self.n
        for col in self.basis:
            for x, value in enumerate(col):
                if value:
                    support[x] = True
        points = [x for x in range(self.v) if support[x]]
        blocks = [x for x in range(self.v, self.n) if support[x]]
        return points, blocks

    def indicate(self):
        if self.finished:
            raise ValueError('The game is already finished.')
        if self.pending is not None:
            return self.pending
        points, blocks = self.relation_support()
        self.last_support_counts = [len(points), len(blocks)]
        if self.kernel_dimension:
            assert points or blocks
            if len(points) > len(blocks):
                chosen = points[0]
            elif len(blocks) > len(points):
                chosen = blocks[0]
            else:
                chosen = min(points+blocks)
            self.last_rule = 'dependent_majority_support'
        else:
            candidates = [x for x in set_bits(self.active_mask) if self.singleton_witness_counts[x] == 0]
            if candidates:
                chosen = candidates[0]
                self.last_rule = 'independent_no_singleton_witness'
            else:
                chosen = next(set_bits(self.active_mask))
                self.last_rule = 'independent_singleton_complete'
        assert self.active_mask >> chosen & 1
        self.pending = chosen
        return chosen

    def legal_replies(self):
        if self.pending is None:
            raise ValueError('Call indicate() before requesting replies.')
        replies = list(set_bits(self.neighborhoods[self.pending]))
        assert not any(x in self.selected for x in replies)
        return replies

    def _restrict_kernel(self, x):
        pivot = next((j for j, col in enumerate(self.basis) if col[x]), None)
        if pivot is None:
            return
        pivot_col = self.basis[pivot]
        denominator = pivot_col[x]
        new_basis = []
        for j, col in enumerate(self.basis):
            if j == pivot:
                continue
            ratio = col[x]/denominator
            if ratio:
                updated = [value-ratio*p for value, p in zip(col, pivot_col)]
                for value in updated:
                    self.max_numerator = max(self.max_numerator, abs(value.numerator))
                    self.max_denominator = max(self.max_denominator, value.denominator)
            else:
                updated = col
            assert not updated[x]
            new_basis.append(updated)
        self.basis = new_basis
        self.pivot_deletions += 1
        assert self.pivot_deletions+self.kernel_dimension == self.v-1

    def _delete_vertex(self, x):
        assert self.active_mask >> x & 1
        self._restrict_kernel(x)
        # Only response neighborhoods containing x change singleton status.
        for y in set_bits(self.neighborhoods[x]):
            if self.active_counts[y] == 1:
                self.singleton_witness_counts[self.active_xors[y]] -= 1
            self.active_counts[y] -= 1
            self.active_xors[y] ^= x
            if self.active_counts[y] == 1:
                self.singleton_witness_counts[self.active_xors[y]] += 1
        self.active_mask &= ~(1 << x)
        assert self.singleton_witness_counts[x] == 0

    def apply_reply(self, reply):
        if self.pending is None:
            raise ValueError('Call indicate() before applying a reply.')
        if type(reply) is not int or not (0 <= reply < self.n) or not (self.neighborhoods[self.pending] >> reply & 1):
            raise ValueError('Reply is not in the indicated vertex\'s closed neighborhood.')
        if reply in self.selected:
            raise ValueError('The reply has already been selected.')
        indicated = self.pending
        before_rank = self.rank
        before_dimension = self.kernel_dimension
        before_pivots = self.pivot_deletions
        deleted = list(set_bits(self.active_mask & self.neighborhoods[reply]))
        assert indicated in deleted
        for x in deleted:
            self._delete_vertex(x)
        self.selected.append(reply)
        self.pending = None
        event = {'turn': len(self.selected), 'rule': self.last_rule,
                 'support_counts': self.last_support_counts, 'indicated': indicated,
                 'reply': reply, 'deleted': deleted, 'rank_before': before_rank,
                 'rank_after': self.rank, 'kernel_before': before_dimension,
                 'kernel_after': self.kernel_dimension,
                 'pivot_deletions_this_turn': self.pivot_deletions-before_pivots}
        assert before_rank-self.rank >= 1
        self.trace.append(event)
        return event

    def state(self, include_basis=False):
        points, blocks = self.relation_support()
        result = {'parameters': dict(self.parameters), 'active_vertices': list(set_bits(self.active_mask)),
                  'rank': self.rank, 'kernel_dimension': self.kernel_dimension,
                  'supported_points': points, 'supported_blocks': blocks,
                  'singleton_witness_counts': {str(x): self.singleton_witness_counts[x] for x in set_bits(self.active_mask)},
                  'pivot_deletions': self.pivot_deletions, 'selected_responses': self.selected.copy(),
                  'pending_indication': self.pending, 'finished': self.finished}
        if include_basis:
            result['relation_basis_columns'] = [[str(value) for value in col] for col in self.basis]
        return result


def paley11():
    residues = {1, 3, 4, 5, 9}
    return [[int((p-b) % 11 in residues) for b in range(11)] for p in range(11)]


def choose_reply(strategy, policy):
    replies = strategy.legal_replies()
    if policy == 'point_only':
        return min(x for x in replies if x < strategy.v)
    if policy == 'block_only':
        return min(x for x in replies if x >= strategy.v)
    if policy == 'minimum_gain':
        return min(replies, key=lambda x: (strategy.active_counts[x], x))
    if policy == 'maximum_gain':
        return min(replies, key=lambda x: (-strategy.active_counts[x], x))
    if policy == 'alternating_sides':
        prefer_point = len(strategy.selected) % 2 == 0
        preferred = [x for x in replies if (x < strategy.v) == prefer_point]
        return min(preferred or replies, key=lambda x: (strategy.active_counts[x], x))
    if policy == 'largest_label':
        return max(replies)
    raise ValueError('Unknown policy: '+policy)


POLICIES = ['point_only', 'block_only', 'minimum_gain', 'maximum_gain', 'alternating_sides', 'largest_label']


def demonstration(incidence, name, policy, include_trace=False):
    strategy = SymmetricDesignStrategy(incidence)
    while not strategy.finished:
        strategy.indicate()
        strategy.apply_reply(choose_reply(strategy, policy))
    assert len(strategy.selected) <= strategy.v
    assert strategy.pivot_deletions <= strategy.v-1
    assert strategy.kernel_dimension == 0
    if policy in ('point_only', 'block_only'):
        assert len(strategy.selected) == strategy.v
    result = {'design': name, 'parameters': strategy.parameters, 'reply_policy': policy,
              'selected_response_count': len(strategy.selected),
              'nonzero_pivot_deletions': strategy.pivot_deletions,
              'reply_bound_v': strategy.v, 'pivot_bound_v_minus_one': strategy.v-1,
              'rank_drops': [t['rank_before']-t['rank_after'] for t in strategy.trace],
              'rules_used': dict(Counter(t['rule'] for t in strategy.trace)),
              'maximum_fraction_numerator_abs': strategy.max_numerator,
              'maximum_fraction_denominator': strategy.max_denominator,
              'indications': [t['indicated'] for t in strategy.trace], 'replies': strategy.selected,
              'finished': strategy.finished}
    if include_trace:
        result['trace'] = strategy.trace
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--incidence', type=Path, help='JSON binary square matrix, or object with an incidence field.')
    parser.add_argument('--policy', choices=POLICIES)
    parser.add_argument('--trace', action='store_true')
    args = parser.parse_args()
    if args.incidence:
        payload = json.loads(args.incidence.read_text())
        incidence = payload['incidence'] if isinstance(payload, dict) else payload
        name = payload.get('name', args.incidence.stem) if isinstance(payload, dict) else args.incidence.stem
        designs = [(name, incidence)]
    else:
        a = paley11()
        designs = [('Paley(11,5,2)', a), ('complement_Paley(11,6,3)', [[1-x for x in row] for row in a])]
    results = [demonstration(a, name, policy, args.trace) for name, a in designs for policy in ([args.policy] if args.policy else POLICIES)]
    print(json.dumps({'arithmetic': 'fractions.Fraction; no floating point',
                      'kernel_update': 'coordinate restriction only; no candidate-residual rank scans',
                      'scope': 'implementation checks on two designs and deterministic replies; not a replacement for the analytic proof',
                      'runs': results}, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
