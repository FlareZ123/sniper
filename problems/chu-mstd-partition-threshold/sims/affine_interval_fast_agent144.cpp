// Exact reachability by exhaustive SIMPLE paths, using only the active stack.
// A repeated state can be cut out of any successful walk, so cycle pruning is sound.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using State=std::array<uint64_t,4>;
struct Hash {
    static uint64_t mix(uint64_t x) {
        x^=x>>30;x*=0xbf58476d1ce4e5b9ull;
        x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);
    }
    size_t operator()(const State& a) const {
        return mix(a[0]+0x11111111ull)^mix(a[1]+0x22222222ull)^mix(a[2]+0x33333333ull)^mix(a[3]+0x44444444ull);
    }
};
static State shift_right(const State& a,int b) {
    State v{};int w=b/64;b%=64;
    for(int j=0;j+w<4;++j){v[j]=a[j+w]>>b;if(b&&j+w+1<4)v[j]|=a[j+w+1]<<(64-b);}return v;
}
static unsigned first_zero(const State& a) {
    for(unsigned j=0;j<4;++j)if(a[j]!=~uint64_t(0))return 64*j+__builtin_ctzll(~a[j]);
    throw std::logic_error("impossible full 256-bit window");
}
struct Frame { State state;uint64_t todo; };
int main(int argc,char** argv) {
    if(argc!=2 && argc!=4 && argc!=5){std::cerr<<"usage: dfs MAX_SCALE [ROOT_BEGIN ROOT_END [NODE_CAP]]\n";return 2;}
    int D=std::stoi(argv[1]);
    unsigned lo=argc>=4?std::stoul(argv[2]):0, hi=argc>=4?std::stoul(argv[3]):2*D;
    uint64_t cap=argc==5?std::stoull(argv[4]):~uint64_t(0);
    if(D<1||14*D>=256||cap==0||lo>=hi||hi>unsigned(2*D))return 2;
    std::vector<State> tiles;
    for(int d=1;d<=D;++d)for(int ref=0;ref<2;++ref){State t{};for(int x:{0,2,3,4,7,11,12,14}){int k=d*(ref?14-x:x);t[k/64]|=uint64_t(1)<<(k%64);}tiles.push_back(t);}
    // Precompute which tile types intersect each 16-bit chunk of the window.
    std::array<std::vector<uint64_t>,16> lut;
    for(int chunk=0;chunk<16;++chunk){
        std::array<uint64_t,16> single{};
        for(unsigned t=0;t<tiles.size();++t){
            uint16_t bits=tiles[t][chunk/4]>>(16*(chunk%4));
            for(int j=0;j<16;++j)if(bits>>j&1)single[j]|=uint64_t(1)<<t;
        }
        lut[chunk].resize(65536);
        for(unsigned x=1;x<65536;++x)lut[chunk][x]=lut[chunk][x&(x-1)]|single[__builtin_ctz(x)];
    }
    const uint64_t all=(uint64_t(1)<<tiles.size())-1;
    auto choices=[&](const State& a){uint64_t bad=0;
        for(int j=0;j<4;++j){uint64_t x=a[j];if(!x)continue;
            for(int i=0;i<4;++i){bad|=lut[j*4+i][uint16_t(x)];x>>=16;}
        }
        return all&~bad;
    };
    uint64_t root=((uint64_t(1)<<hi)-1)^((uint64_t(1)<<lo)-1);
    std::vector<Frame> stack{{State{},root}};std::unordered_set<State,Hash> active{State{}};
    uint64_t nodes=1,cycles=0,transitions=0,maxdepth=1;
    while(!stack.empty()) {
        auto& f=stack.back();
        if(!f.todo) {active.erase(f.state);stack.pop_back();continue;}
        unsigned tile=__builtin_ctzll(f.todo);f.todo&=f.todo-1;
        const State& t=tiles[tile];State b{};
        for(int j=0;j<4;++j){assert(!(f.state[j]&t[j]));b[j]=f.state[j]|t[j];}
        ++transitions;assert(b[0]&1);State next=shift_right(b,first_zero(b));
        if(next==State{}){std::cout<<"RETURN_TO_EMPTY D="<<D<<" nodes="<<nodes<<"\n";return 1;}
        if(!active.insert(next).second){++cycles;continue;}
        if(nodes>=cap){std::cout<<"INCOMPLETE_CAP D="<<D<<" nodes="<<nodes<<"\n";return 2;}
        stack.push_back({next,choices(next)});++nodes;if(stack.size()>maxdepth)maxdepth=stack.size();
        if(nodes%100000000ull==0)std::cerr<<"D="<<D<<" nodes="<<nodes<<" maxdepth="<<maxdepth<<" cycles="<<cycles<<"\n";
    }
    std::cout<<"EXHAUSTED D="<<D<<" roots=["<<lo<<","<<hi<<") nodes="<<nodes<<" transitions="<<transitions<<" cycles="<<cycles<<" maxdepth="<<maxdepth<<"\n";return 0;
}
