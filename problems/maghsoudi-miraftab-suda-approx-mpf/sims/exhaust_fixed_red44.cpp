// Exhaust every blue factor for the fixed red graph F_4 on eight vertices.
// Every possible one-error pair is edge-disjoint, so the 19 remaining edges
// give exactly 2^19 possible C. Ordinary integer products and ordered errors
// are evaluated directly. This small census corroborates the analytic proof.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>

int main() {
    constexpr int n = 8, r = 4;
    std::array<unsigned,n> B{}, C{};
    auto add = [](auto& M,int i,int j){M[i]|=1u<<j;M[j]|=1u<<i;};
    for(int s=0;s<2;s++) for(int i=0;i<r;i++) for(int j=i+1;j<r;j++)
        if(j!=(i^1)) add(B,s*r+i,s*r+j);
    add(B,0,4);
    std::vector<std::pair<int,int>> choices;
    for(int i=0;i<n;i++) for(int j=i+1;j<n;j++)
        if(!(B[i]>>j&1u)) choices.emplace_back(i,j);
    assert(choices.size()==19);
    std::uint64_t total=std::uint64_t(1)<<choices.size();
    std::uint64_t missing=0,spurious=0,excess=0;
    int maximum_min_degree=-1;
    unsigned prevgray=0;
    for(unsigned a=0;a<total;a++) {
        unsigned gray=a^(a>>1);
        if(a) {
            int bit=__builtin_ctz(gray^prevgray);
            auto [i,j]=choices[bit]; C[i]^=1u<<j; C[j]^=1u<<i;
        }
        prevgray=gray;
        int ei=-1,ej=-1,p=0,q=0;
        std::array<int,n> deg{};
        bool bad=false;
        for(int i=0;i<n&&!bad;i++) for(int j=i+1;j<n;j++) {
            int x=__builtin_popcount(B[i]&C[j]);
            int y=__builtin_popcount(B[j]&C[i]);
            if(x==y && x<=1) {deg[i]+=x;deg[j]+=x;continue;}
            if(ei!=-1 || x==y || (x>=2&&y>=2)) {bad=true;break;}
            ei=i;ej=j;p=x;q=y;
        }
        if(bad||ei==-1) continue;
        for(int target=0;target<=1;target++) {
            if((p!=target)+(q!=target)!=1) continue;
            int md=n;
            for(int i=0;i<n;i++) md=std::min(md,deg[i]+target*(i==ei||i==ej));
            maximum_min_degree=std::max(maximum_min_degree,md);
            assert(md==0);
            if(target==0) {spurious++;assert(p+q==1);}
            else if(p==0||q==0) {missing++;assert(p+q==1);}
            else {excess++;assert(false);}
        }
    }
    assert(missing>0 && spurious>0 && excess==0 && maximum_min_degree==0);
    std::cout << "{\"status\":\"PASS\",\"n\":8,\"blue_factors\":" << total
              << ",\"missing_representations\":" << missing
              << ",\"spurious_representations\":" << spurious
              << ",\"excess_representations\":" << excess
              << ",\"maximum_minimum_degree\":" << maximum_min_degree << "}\n";
}
