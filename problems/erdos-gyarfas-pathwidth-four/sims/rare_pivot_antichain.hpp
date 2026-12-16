#pragma once
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <utility>
#include <vector>

namespace sniper_math {

class RarePivotAntichain {
public:
  using Signature = std::uint32_t;
  struct Entry {
    std::vector<Signature> profile;
    std::uint64_t sketch = 0;
    Signature pivot = 0;
    bool live = true;
  };

  explicit RarePivotAntichain(std::size_t universe_size)
      : contains_(universe_size), pivot_postings_(universe_size) {}

  bool insert(std::vector<Signature> profile) {
    normalizeAndCheck(profile);
    const std::uint64_t candidate_sketch = makeSketch(profile);
    const bool has_nonempty = profile.size() > 1;

    if (!has_nonempty) {
      for (std::size_t id = 0; id < entries_.size(); ++id)
        if (isSubsetCandidate(id, profile, candidate_sketch)) return false;
    } else {
      for (std::size_t id : zero_only_)
        if (isSubsetCandidate(id, profile, candidate_sketch)) return false;
      nextGeneration();
      for (std::size_t s = 1; s < profile.size(); ++s) {
        for (std::size_t id : pivot_postings_[profile[s]]) {
          if (id >= entries_.size() || seen_[id] == generation_) continue;
          seen_[id] = generation_;
          if (isSubsetCandidate(id, profile, candidate_sketch)) return false;
        }
      }
    }

    if (!has_nonempty) {
      for (auto& entry : entries_)
        if (entry.live && isSubset(profile, entry.profile)) entry.live = false;
    } else {
      Signature pivot = profile[1];
      for (std::size_t s = 2; s < profile.size(); ++s)
        if (contains_[profile[s]].size() < contains_[pivot].size())
          pivot = profile[s];
      for (std::size_t id : contains_[pivot]) {
        if (id < entries_.size() && entries_[id].live &&
            entries_[id].profile.size() >= profile.size() &&
            (candidate_sketch & ~entries_[id].sketch) == 0 &&
            isSubset(profile, entries_[id].profile))
          entries_[id].live = false;
      }
    }

    Entry entry;
    entry.profile = std::move(profile);
    entry.sketch = candidate_sketch;
    if (entry.profile.size() > 1) {
      entry.pivot = entry.profile[1];
      for (std::size_t s = 2; s < entry.profile.size(); ++s)
        if (contains_[entry.profile[s]].size() < contains_[entry.pivot].size())
          entry.pivot = entry.profile[s];
    }
    const std::size_t id = entries_.size();
    entries_.push_back(std::move(entry));
    if (entries_.back().profile.size() == 1) {
      zero_only_.push_back(id);
    } else {
      for (std::size_t s = 1; s < entries_.back().profile.size(); ++s)
        contains_[entries_.back().profile[s]].push_back(id);
      pivot_postings_[entries_.back().pivot].push_back(id);
    }
    if (seen_.size() < entries_.size()) seen_.resize(entries_.size(), 0);
    return true;
  }

  std::size_t liveSize() const {
    std::size_t count = 0;
    for (const auto& entry : entries_) count += entry.live;
    return count;
  }

  std::vector<std::vector<Signature>> liveProfiles() const {
    std::vector<std::vector<Signature>> result;
    for (const auto& entry : entries_)
      if (entry.live) result.push_back(entry.profile);
    std::sort(result.begin(), result.end());
    return result;
  }

private:
  static bool isSubset(const std::vector<Signature>& a,
                       const std::vector<Signature>& b) {
    return std::includes(b.begin(), b.end(), a.begin(), a.end());
  }

  static std::uint64_t mix(std::uint64_t x) {
    x ^= x >> 30; x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27; x *= 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
  }

  static std::uint64_t makeSketch(const std::vector<Signature>& profile) {
    std::uint64_t result = 0;
    for (Signature s : profile)
      result |= std::uint64_t(1) << (mix(s) % 64);
    return result;
  }

  void normalizeAndCheck(std::vector<Signature>& profile) const {
    std::sort(profile.begin(), profile.end());
    profile.erase(std::unique(profile.begin(), profile.end()), profile.end());
    assert(!profile.empty() && profile.front() == 0);
    for (Signature s : profile) assert(s < contains_.size());
  }

  bool isSubsetCandidate(std::size_t id,
                         const std::vector<Signature>& candidate,
                         std::uint64_t candidate_sketch) const {
    if (id >= entries_.size()) return false;
    const Entry& entry = entries_[id];
    if (!entry.live || entry.profile.size() > candidate.size() ||
        (entry.sketch & ~candidate_sketch) != 0) return false;
    return isSubset(entry.profile, candidate);
  }

  void nextGeneration() {
    ++generation_;
    if (generation_ == 0) {
      std::fill(seen_.begin(), seen_.end(), 0);
      generation_ = 1;
    }
  }

  std::vector<Entry> entries_;
  std::vector<std::vector<std::size_t>> contains_;
  std::vector<std::vector<std::size_t>> pivot_postings_;
  std::vector<std::size_t> zero_only_;
  std::vector<std::uint32_t> seen_;
  std::uint32_t generation_ = 0;
};

} // namespace sniper_math
