#pragma once
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <utility>
#include <vector>
namespace sniper_math {
class RarePivotMaximalAntichain {
public:
 using Signature=std::uint32_t;
 struct Entry{std::vector<Signature>profile;std::uint64_t sketch=0;Signature pivot=0;bool live=true;};
 explicit RarePivotMaximalAntichain(std::size_t n):contains_(n),pivot_postings_(n){}
 bool insert(std::vector<Signature>p){
  normalize(p);const auto sketch=makeSketch(p);
  if(p.size()==1){for(const auto&e:entries_)if(e.live)return false;}
  else{
   nextGeneration();Signature pivot=p[1];
   for(std::size_t k=2;k<p.size();++k)if(contains_[p[k]].size()<contains_[pivot].size())pivot=p[k];
   for(auto id:contains_[pivot]){if(id>=entries_.size()||seen_[id]==generation_)continue;seen_[id]=generation_;if(isSuperset(id,p,sketch))return false;}
   for(auto id:zero_only_)if(id<entries_.size()&&entries_[id].live)entries_[id].live=false;
   nextGeneration();
   for(std::size_t k=1;k<p.size();++k)for(auto id:pivot_postings_[p[k]]){if(id>=entries_.size()||seen_[id]==generation_)continue;seen_[id]=generation_;if(isSubset(id,p,sketch))entries_[id].live=false;}
  }
  Entry e;e.profile=std::move(p);e.sketch=sketch;
  if(e.profile.size()>1){e.pivot=e.profile[1];for(std::size_t k=2;k<e.profile.size();++k)if(contains_[e.profile[k]].size()<contains_[e.pivot].size())e.pivot=e.profile[k];}
  const auto id=entries_.size();entries_.push_back(std::move(e));
  if(entries_.back().profile.size()==1)zero_only_.push_back(id);
  else{for(std::size_t k=1;k<entries_.back().profile.size();++k)contains_[entries_.back().profile[k]].push_back(id);pivot_postings_[entries_.back().pivot].push_back(id);}
  if(seen_.size()<entries_.size())seen_.resize(entries_.size(),0);
  return true;
 }
 std::vector<std::vector<Signature>>liveProfiles()const{std::vector<std::vector<Signature>>o;for(const auto&e:entries_)if(e.live)o.push_back(e.profile);std::sort(o.begin(),o.end());return o;}
 std::size_t liveSize()const{std::size_t n=0;for(const auto&e:entries_)n+=e.live;return n;}
private:
 static bool sub(const std::vector<Signature>&a,const std::vector<Signature>&b){return std::includes(b.begin(),b.end(),a.begin(),a.end());}
 static std::uint64_t mix(std::uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 static std::uint64_t makeSketch(const std::vector<Signature>&p){std::uint64_t z=0;for(auto x:p)z|=std::uint64_t(1)<<(mix(x)%64);return z;}
 void normalize(std::vector<Signature>&p)const{std::sort(p.begin(),p.end());p.erase(std::unique(p.begin(),p.end()),p.end());assert(!p.empty()&&p.front()==0);for(auto x:p)assert(x<contains_.size());}
 bool isSuperset(std::size_t id,const std::vector<Signature>&p,std::uint64_t s)const{if(id>=entries_.size())return false;const auto&e=entries_[id];return e.live&&e.profile.size()>=p.size()&&(s&~e.sketch)==0&&sub(p,e.profile);}
 bool isSubset(std::size_t id,const std::vector<Signature>&p,std::uint64_t s)const{if(id>=entries_.size())return false;const auto&e=entries_[id];return e.live&&e.profile.size()<=p.size()&&(e.sketch&~s)==0&&sub(e.profile,p);}
 void nextGeneration(){++generation_;if(generation_==0){std::fill(seen_.begin(),seen_.end(),0);generation_=1;}}
 std::vector<Entry>entries_;std::vector<std::vector<std::size_t>>contains_,pivot_postings_;std::vector<std::size_t>zero_only_;std::vector<std::uint32_t>seen_;std::uint32_t generation_=0;
};
}
