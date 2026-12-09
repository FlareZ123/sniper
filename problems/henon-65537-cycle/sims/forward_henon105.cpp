// Independent literal-forward orbit census and residual witness certificate.
// This does not walk alternating paths or use row XOR/sum recovery.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>
using U=std::uint64_t; using I=std::uint32_t;
static void req(bool b,const char* s){if(!b)throw std::runtime_error(s);}
int main(int argc,char** argv){
    req(argc==2,"usage: forward_henon105 p");
    U pp=std::stoull(argv[1]); req(pp==1009 || pp==65537,"expected calibrated or target modulus");
    I p=I(pp); U N=pp*pp;
    std::vector<I> c(p), sfix(p);
    for(U x=0;x<p;++x){c[x]=I((x*x+1)%p);sfix[x]=(c[x]+(c[x]&1u)*p)/2;}
    std::vector<unsigned char> usedR(p),usedS(p);
    std::map<U,U> hist;
    std::vector<std::pair<I,I>> maxreps;
    U total=0,best=0,cycles=0,symmetric=0;
    auto t0=std::chrono::steady_clock::now();
    auto record=[&](U len,std::pair<I,I> rep){req(len&&len<=N-total,"invalid length/overcoverage");total+=len;++cycles;++hist[len];if(len>best){best=len;maxreps.clear();}if(len==best)maxreps.push_back(rep);};
    // The full orbit contains the fixed incidence of the selected seed. Each
    // previous orbit marked EVERY fixed incidence it encountered, so no later
    // unmarked seed can belong to it. The duplicate tests are extra guards.
    auto symmetric_orbit=[&](I sx,I sy){
        I x=sx,y=sy; U len=0,inc=0;
        U least=U(x)*p+y;
        do{
            if(x==y){req(!usedR[x],"duplicate R incidence");usedR[x]=1;++inc;}
            if(y==sfix[x]){req(!usedS[x],"duplicate S incidence");usedS[x]=1;++inc;}
            U id=U(x)*p+y;if(id<least)least=id;
            I z=c[y]+p-x;if(z>=p)z-=p;x=y;y=z;
            ++len;req(len<=N,"no return by state count");
        }while(x!=sx || y!=sy);
        req(inc==2,"unexpected number of fixed incidences");
        record(len,{I(least/p),I(least%p)});++symmetric;
    };
    for(I x=0;x<p;++x)if(!usedR[x])symmetric_orbit(x,x);
    for(I x=0;x<p;++x)if(!usedS[x])symmetric_orbit(x,sfix[x]);
    req(std::all_of(usedR.begin(),usedR.end(),[](auto v){return v==1;}) && std::all_of(usedS.begin(),usedS.end(),[](auto v){return v==1;}),"missing fixed incidences");
    req(symmetric==p,"unexpected symmetric cycle count");
    std::cerr<<"symmetric cycles="<<symmetric<<" states="<<total<<" remainder="<<N-total<<" max="<<best<<"\n";
    // The candidate's residual representatives are untrusted witnesses only.
    // No presumed residual length, count, or histogram is used for acceptance.
    // Every forward orbit is checked to have no fixed incidence and every
    // visited residual state is globally distinct. Sum equality certifies full
    // coverage. At 1009 recover the tiny residual by direct search if necessary
    // in the companion bitmap program; the target certificate uses the 8 seeds.
    if(p==65537){
        constexpr std::array<std::pair<I,I>,8> seeds={{{3,12481},{3,53066},{1585,33477},{1585,53880},{7172,15767},{7172,40810},{11313,16083},{11313,39663}}};
        std::set<U> residual;
        for(auto [sx,sy]:seeds){
            req(sx<p && sy<p,"bad residual seed");
            I x=sx,y=sy;U len=0,least=U(x)*p+y;
            do{
                req(x!=y && y!=sfix[x],"residual intersects fixed-incidence orbit");
                U id=U(x)*p+y;
                req(residual.insert(id).second,"residual state repeated before first return");
                least=std::min(least,id);
                I z=c[y]+p-x;if(z>=p)z-=p;x=y;y=z;
                ++len;req(len<=N-total,"residual exceeds unvisited space");
            }while(x!=sx || y!=sy);
            record(len,{I(least/p),I(least%p)});
            std::cerr<<"residual seed=("<<sx<<","<<sy<<") period="<<len<<" least=("<<least/p<<","<<least%p<<")\n";
        }
        req(total==N,"incomplete coverage");
        U count=0,mass=0;for(auto [l,k]:hist){count+=k;mass+=l*k;std::cout<<l<<":"<<k<<"\n";}
        req(mass==N && count==cycles && hist.rbegin()->first==best && hist.at(best)==maxreps.size(),"histogram consistency");
    }
    std::cerr<<"p="<<p<<" total="<<total<<" cycles="<<cycles<<" distinct_periods="<<hist.size()<<" maximum="<<best<<" multiplicity="<<maxreps.size()<<"\n";
    for(auto [x,y]:maxreps)std::cerr<<"least maximum-cycle rep=("<<x<<","<<y<<")\n";
    std::cerr<<"elapsed_seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";
}
