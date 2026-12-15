#pragma once
// Hierarchical exact support for nonnegative residual capacities.
// Rank intervals are colex subtrees; only empty subtrees are pruned.
struct CreditSupport121 {
    size_t n; std::vector<std::vector<uint64_t>> bits;
    template<class V> explicit CreditSupport121(const V& cap):n(cap.size()) {
        bits.emplace_back((n+63)/64,0);
        for(size_t i=0;i<n;++i) if(cap[i]!=0) bits[0][i/64]|=uint64_t(1)<<(i%64);
        while(bits.back().size()>1){const auto& a=bits.back();std::vector<uint64_t> b((a.size()+63)/64,0);for(size_t i=0;i<a.size();++i)if(a[i])b[i/64]|=uint64_t(1)<<(i%64);bits.push_back(std::move(b));}
    }
    size_t next(unsigned level,size_t i) const {
        const auto& a=bits[level];size_t w=i/64;if(w>=a.size())return SIZE_MAX;
        uint64_t z=a[w]&(~uint64_t(0)<<(i%64));if(z)return w*64+__builtin_ctzll(z);
        if(level+1==bits.size())return SIZE_MAX;
        size_t j=next(level+1,w+1);if(j==SIZE_MAX||j>=a.size())return SIZE_MAX;
        return j*64+__builtin_ctzll(a[j]);
    }
    bool any(size_t lo,size_t hi) const {return lo<hi&&next(0,lo)<hi;}
    void erase(size_t i){for(auto& a:bits){size_t w=i/64;uint64_t bit=uint64_t(1)<<(i%64);assert(w<a.size()&&(a[w]&bit));a[w]&=~bit;if(a[w])break;i=w;}}
};
