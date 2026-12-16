// Exhaustive certificate for Lemma 3 of adjugate-moment-agent30.md.
// g++ -std=c++17 -O3 adjugate_moments30.cpp -o check && ./check
// Form masks use lexicographic upper-triangle pairs (i,j), 0<=i<j<8.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <utility>
#include <vector>
using Word = uint32_t;
using Matrix = std::array<unsigned, 8>;
using Profile = std::array<int, 4>;
std::array<int,28> pairs;
std::array<int,256> index;

Matrix matrix(Word w) {
    Matrix a{};
    int k=0;
    for(int i=0;i<8;i++) for(int j=i+1;j<8;j++,k++)
        if(w>>k&1u) { a[i]|=1u<<j; a[j]|=1u<<i; }
    return a;
}
int rank(Word w) {
    Matrix a=matrix(w); int r=0;
    for(int i=0;i<8;i++) {
        int j=r;
        while(j<8 && !(a[j]>>i&1u)) ++j;
        if(j==8) continue;
        std::swap(a[r],a[j]);
        for(j=r+1;j<8;j++) if(a[j]>>i&1u) a[j]^=a[r];
        ++r;
    }
    return r;
}
Word cross(const std::array<int,4>& rows) {
    Word w=0;
    for(int i=0;i<4;i++) for(int j=0;j<4;j++)
        if(rows[i]>>j&1) w|=1u<<index[(1<<i)|(1<<(j+4))];
    return w;
}
// Coefficients of the volume-dual of the exterior product a*b*c.
// Characteristic two eliminates all signs, but overlapping factors vanish.
Word mixed(Word a,Word b,Word c) {
    std::array<int,256> p{};
    for(Word aa=a;aa;aa&=aa-1) for(Word bb=b;bb;bb&=bb-1) {
        int i=__builtin_ctz(aa),j=__builtin_ctz(bb);
        if(!(pairs[i]&pairs[j])) p[pairs[i]|pairs[j]]^=1;
    }
    Word out=0;
    for(int m=0;m<256;m++) if(p[m]) for(Word cc=c;cc;cc&=cc-1) {
        int i=__builtin_ctz(cc);
        if(!(m&pairs[i])) out^=1u<<index[255^(m|pairs[i])];
    }
    return out;
}
Word wedge(int x,int y) {
    Word w=0;
    for(int i=0;i<28;i++) {
        int j=__builtin_ctz(pairs[i]);
        int k=__builtin_ctz(pairs[i]&(pairs[i]-1));
        if(((x>>j&1)&(y>>k&1))^((x>>k&1)&(y>>j&1))) w|=1u<<i;
    }
    return w;
}
bool allBentCoset(Word x,Word c,Word d) {
    return rank(x)==8 && rank(x^c)==8 && rank(x^d)==8 && rank(x^c^d)==8;
}
int main() {
    int k=0;
    for(int i=0;i<8;i++) for(int j=i+1;j<8;j++) {
        pairs[k]=(1<<i)|(1<<j); index[pairs[k]]=k; ++k;
    }
    // One representative of each unordered plane {x,y,x+y}.
    std::vector<Word> decomposable;
    for(int x=1;x<256;x++) for(int y=x+1;y<256;y++)
        if((x^y)>y) decomposable.push_back(wedge(x,y));
    assert(decomposable.size()==10795);
    assert(std::all_of(decomposable.begin(),decomposable.end(),[](Word x){return rank(x)==2;}));
    auto distinct=decomposable;
    std::sort(distinct.begin(),distinct.end());
    assert(std::adjacent_find(distinct.begin(),distinct.end())==distinct.end());

    Word c=cross({1,2,4,8});
    // Three irreducible quartics; square of the irreducible quadratic;
    // finally two separate quadratic blocks.
    std::vector<std::array<int,4>> representatives;
    for(int polynomial:{0x13,0x19,0x1f,0x15}) {
        std::array<int,4> rows={0,1,2,4};
        for(int i=0;i<4;i++) if(polynomial>>i&1) rows[i]|=8;
        representatives.push_back(rows);
    }
    representatives.push_back({2,3,8,12});
    const std::map<Profile,long long> expected={
        {{2,1,3,9},1360},{{2,1,8,4},4080},{{2,1,10,2},8160},{{2,2,7,4},8160}};
    for(size_t type=0;type<representatives.size();type++) {
        Word d=cross(representatives[type]);
        assert(rank(c)==8 && rank(d)==8 && rank(c^d)==8);
        // Row reduction of L(x)=mixed(c,d,x), retaining preimages.
        std::array<Word,28> piv{},pre{};
        std::vector<Word> kernel;
        for(int i=0;i<28;i++) {
            Word a=mixed(c,d,1u<<i),b=1u<<i;
            while(a) {
                int j=31-__builtin_clz(a);
                if(!piv[j]) { piv[j]=a; pre[j]=b; break; }
                a^=piv[j]; b^=pre[j];
            }
            if(!a) kernel.push_back(b);
        }
        assert(mixed(c,d,c)==0 && mixed(c,d,d)==0);
        std::vector<Word> ks={0};
        for(Word v:kernel) {
            size_t n=ks.size();
            for(size_t i=0;i<n;i++) ks.push_back(ks[i]^v);
        }
        std::vector<std::pair<Word,Word>> good;
        long long images=0,tests=0;
        for(Word r:decomposable) {
            Word a=r,b=0;
            while(a) {
                int j=31-__builtin_clz(a);
                if(!piv[j]) break;
                a^=piv[j]; b^=pre[j];
            }
            if(a) continue;
            ++images;
            for(Word v:ks) {
                Word m=b^v;
                if(m>(m^c)||m>(m^d)||m>(m^c^d)) continue;
                ++tests;
                assert(mixed(c,d,m)==r);
                if(allBentCoset(m,c,d)) good.emplace_back(m,r);
            }
        }
        long long pairChecks=0,matches=0;
        std::map<Profile,long long> profiles;
        for(size_t i=0;i<good.size();i++) for(size_t j=0;j<i;j++) {
            auto [a,r]=good[i]; auto [b,s]=good[j];
            // Top Pfaffian polarization is one on a 4D all-bent space.
            if(!__builtin_parity(a&s)||!__builtin_parity(b&r)) continue;
            ++pairChecks;
            if(!allBentCoset(a^b,c,d)) continue;
            ++matches;
            const std::array<Word,4> basis={mixed(a,b,d),mixed(a,b,c),r,s};
            Profile profile{};
            std::vector<Word> invertible;
            for(int z=1;z<16;z++) {
                Word w=0;
                for(int l=0;l<4;l++) if(z>>l&1) w^=basis[l];
                int rr=rank(w);
                assert(rr>0 && rr%2==0);
                ++profile[rr/2-1];
                if(rr==8) invertible.push_back(w);
            }
            // Lemma 3 conclusions, including every triple (not only a
            // profile with >=6 invertible vectors).
            assert(profile[0]==2 && rank(r^s)==4);
            for(size_t x=0;x<invertible.size();x++)
                for(size_t y=0;y<x;y++) for(size_t z=0;z<y;z++) {
                    Word u=invertible[x],v=invertible[y],w=invertible[z];
                    if((u^v^w)!=(r^s)) continue;
                    assert(rank(u^v)!=8 || rank(u^w)!=8 || rank(v^w)!=8);
                }
            ++profiles[profile];
        }
        const size_t kernelDimensions[]={2,2,2,8,10};
        const long long imageCounts[]={2635,2635,2635,115,85};
        const long long testCounts[]={2635,2635,2635,7360,21760};
        const size_t goodCounts[]={1360,1360,1360,160,0};
        assert(kernel.size()==kernelDimensions[type]);
        assert(images==imageCounts[type] && tests==testCounts[type]);
        assert(good.size()==goodCounts[type]);
        assert(pairChecks==(type<3?505920:0) && matches==(type<3?21760:0));
        assert(type<3?profiles==expected:profiles.empty());
        std::printf("%zu: C=%07x D=%07x kernel=%zu images=%lld tests=%lld good=%zu pairChecks=%lld matches=%lld\n",
                    type+1,c,d,kernel.size(),images,tests,good.size(),pairChecks,matches);
        for(auto [p,n]:profiles) std::printf("  (%d,%d,%d,%d): %lld\n",p[0],p[1],p[2],p[3],n);
    }
    std::puts("PASS: all five types, both conclusions");
}
