"""Deterministic bounded exact cover using integer incidence bitsets.

This is a finite search engine, not a proof of a problem's encoding.
A cover consists of disjoint nonempty input masks with union (1 << n) - 1.
Optional point signatures give an XOR lower bound; no heuristic pruning.
"""

class ExactCover:
    def __init__(self, n, masks, point_signatures=None):
        if type(n) is not int or n < 0:
            raise ValueError('n must be a nonnegative integer')
        self.full = (1 << n) - 1
        original = list(masks)
        if any(type(m) is not int or m <= 0 or m & ~self.full for m in original):
            raise ValueError('box masks must be nonempty subsets of the universe')
        # Equal boxes cannot both occur in a disjoint cover. Preserve first index.
        first = {}
        for i, mask in enumerate(original):
            first.setdefault(mask, i)
        self.masks = sorted(first, key=lambda m: (-m.bit_count(), first[m]))
        self.indices = [first[m] for m in self.masks]
        self.sizes = [m.bit_count() for m in self.masks]
        self.incidence = [0] * n
        self.conflicts = []
        self.fail = {}
        self.nodes = 0
        for i, mask in enumerate(self.masks):
            while mask:
                x = mask & -mask
                mask ^= x
                self.incidence[x.bit_length() - 1] |= 1 << i
        for mask in self.masks:
            conflict = 0
            while mask:
                x = mask & -mask
                mask ^= x
                conflict |= self.incidence[x.bit_length() - 1]
            self.conflicts.append(conflict)
        self.all_boxes = (1 << len(self.masks)) - 1
        if point_signatures is None:
            point_signatures = [0] * n
        else:
            point_signatures = list(point_signatures)
        if len(point_signatures) != n or any(type(s) is not int or s < 0 for s in point_signatures):
            raise ValueError('one nonnegative integer signature per point is required')
        def signature(mask):
            sig = 0
            while mask:
                x = mask & -mask
                mask ^= x
                sig ^= point_signatures[x.bit_length() - 1]
            return sig
        self.signature = signature(self.full)
        self.box_signatures = [signature(mask) for mask in self.masks]
        self.signature_max = max((s.bit_count() for s in self.box_signatures), default=0)

    def solve(self, budget):
        """Return original input indices for a cover of size <= budget, or None."""
        if type(budget) is not int or budget < 0:
            raise ValueError('budget must be a nonnegative integer')
        result = self._search(self.full, self.all_boxes, self.signature, budget)
        return None if result is None else [self.indices[i] for i in result]

    def _search(self, residual, eligible, sig, k):
        self.nodes += 1
        if not residual:
            return []
        if k <= 0 or not eligible or sig.bit_count() > k * self.signature_max:
            return None
        # All eligible boxes are subsets of residual, and their global order
        # is decreasing volume; its first set bit is an exact maximum size.
        if residual.bit_count() > k * self.sizes[(eligible & -eligible).bit_length() - 1]:
            return None
        if self.fail.get(residual, -1) >= k:
            return None
        todo = residual
        best = 0
        best_count = len(self.masks) + 1
        while todo:
            x = todo & -todo
            todo ^= x
            choices = self.incidence[x.bit_length() - 1] & eligible
            count = choices.bit_count()
            if count == 0:
                return None
            if count < best_count:
                best, best_count = choices, count
                if count == 1:
                    break  # forced choice; any other uncovered point is checked recursively
        while best:
            bit = best & -best
            best ^= bit
            i = bit.bit_length() - 1
            ans = self._search(residual ^ self.masks[i], eligible & ~self.conflicts[i],
                               sig ^ self.box_signatures[i], k - 1)
            if ans is not None:
                return [i] + ans
        # Eligibility and signature depend only on residual, so this is a
        # valid monotone cache across branches and successive budgets.
        self.fail[residual] = max(k, self.fail.get(residual, -1))
        return None
