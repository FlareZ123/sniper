// Exact certificate: independent 5 -> at most 4 replacement obstruction.
// Build: g++ -O3 -std=c++17 golden_four_replacement.cpp -o check && ./check
// No optimizer, floating point, network, or external data needed.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using U=uint32_t;
using I=int64_t;
using R=std::array<I,4>;
using Five=std::array<int,5>;
constexpr U ALL=(1u<<27)-1;
const std::array<U,27> A={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
const std::array<Five,9> expected_sets={{{0,14,18,20,24},{2,16,19,22,23},{2,16,21,22,23},{6,16,19,22,23},{6,16,21,22,23},{8,14,18,20,24},{11,14,18,20,24},{12,16,19,22,23},{12,16,21,22,23}}};
const std::array<R,9> expected_targets={{{-149,-139,-357,-438},{-221,-175,-530,-513},{-156,-157,-353,-473},{-247,-233,-606,-661},{-182,-215,-429,-621},{-141,-148,-330,-455},{16,-53,75,-217},{-84,-114,-197,-354},{-19,-96,-20,-314}}};
struct Step {R w;size_t before,after;I maximum,target_dot;};
const std::array<std::vector<Step>,9> cert={{
    {
        {{507,9195,0,-3898}, 223930, 48, 90029, 353676},
        {{-6024,7831,0,1543}, 48, 30, 92313, -866767},
        {{-2058,8271,1654,-4962}, 30, 0, 112079, 739851}
    },
    {
        {{-4151,8159,1800,-3600}, 131849, 5695, 114398, 382346},
        {{-4308,8287,1637,-3174}, 5695, 4279, 113843, 262495},
        {{-2226,8864,1094,-3908}, 4279, 1736, 106192, 365730},
        {{-4142,8127,1833,-3666}, 1736, 1569, 114583, 402325},
        {{-8662,3176,3578,-1444}, 1569, 1512, 129880, 202934},
        {{-10000,0,0,0}, 1512, 0, 120000, 2210000}
    },
    {
        {{-5020,7674,2111,-3383}, 138858, 1016, 117558, 433278},
        {{-5779,7901,1445,-1445}, 1016, 823, 128043, -165533},
        {{-9021,528,4009,-1504}, 823, 0, 108807, 620595}
    },
    {
        {{-5162,7544,2186,-3415}, 145769, 188, 117674, 449861},
        {{-7243,6402,2195,-1317}, 188, 144, 125114, -162278},
        {{-4174,8105,1838,-3676}, 144, 0, 114553, 458521}
    },
    {
        {{-5077,7628,2128,-3392}, 160422, 0, 117510, 477514}
    },
    {
        {{-2154,8920,1014,-3842}, 191480, 728, 107762, 397044},
        {{-6532,7493,1089,64}, 728, 562, 143206, -576442},
        {{-8832,-407,4279,-1879}, 562, 0, 102642, 748423}
    },
    {
        {{-1029,9150,572,-3858}, 193261, 473, 101325, 378672},
        {{-7455,5942,2511,-1674}, 473, 367, 133452, 117377},
        {{-8336,-3972,3838,0}, 367, 0, 71638, 364990}
    },
    {
        {{497,9199,0,-3891}, 126597, 3514, 88596, 286980},
        {{-1620,9166,660,-3595}, 3514, 2516, 100666, 233766},
        {{-8580,3431,3545,-1430}, 2516, 2364, 132108, 137441},
        {{-10000,0,0,0}, 2364, 0, 120000, 840000}
    },
    {
        {{378,9238,0,-3810}, 127313, 1983, 89064, 302310},
        {{-4322,8282,1631,-3173}, 1983, 1578, 113593, 250748},
        {{-1008,9104,617,-3965}, 1578, 150, 99451, 377838},
        {{-6694,6255,2834,-2834}, 150, 133, 126269, 359902},
        {{-9972,-745,0,0}, 133, 0, 1777, 260988}
    }
}};
R add(R a,const R&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R neg(R a){for(auto& x:a)x=-x;return a;}
R mulx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R divx(R a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
I dot(const R&a,const R&b){I t=0;for(int i=0;i<4;i++)t+=a[i]*b[i];return t;}
std::vector<Five> sets;
void independent(U s,Five& v,int depth){
    if(depth==5){sets.push_back(v);return;}
    while(s){int u=__builtin_ctz(s);s&=s-1;v[depth]=u;independent(s&~A[u],v,depth+1);}
}
std::array<I,28> clique_counts{};
void cliques(U s,int k){++clique_counts[k];while(s){int u=__builtin_ctz(s);s&=s-1;cliques(s&A[u],k+1);}}
int main(){
    for(int u=0;u<27;u++){
        assert((A[u]&~ALL)==0 && !(A[u]>>u&1));
        for(int v=0;v<27;v++)assert((A[u]>>v&1)==(A[v]>>u&1));
    }
    cliques(ALL,0);
    const std::array<I,28> expected={1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1};
    assert(clique_counts==expected);
    R power={1,0,0,0},total{};I bound=0;
    for(int k=0;k<=14;k++){
        for(int j=0;j<4;j++){total[j]+=clique_counts[k]*power[j];bound+=clique_counts[k]*(power[j]<0?-power[j]:power[j]);}
        power=mulx(power);
    }
    assert(total==R{});assert(bound<1000000000); // ensures all arithmetic below is safely in int64_t
    Five v{};independent(ALL,v,0);assert(sets.size()==expected_sets.size());
    assert(std::equal(sets.begin(),sets.end(),expected_sets.begin()));
    size_t steps=0;
    for(size_t b=0;b<sets.size();b++){
        std::vector<int> keep;for(int u=0;u<27;u++)if(std::find(sets[b].begin(),sets[b].end(),u)==sets[b].end())keep.push_back(u);
        assert(keep.size()==22);
        auto compress=[&](U s){U t=0;for(int j=0;j<22;j++)if(s>>keep[j]&1)t|=1u<<j;return t;};
        std::array<U,22> adj{};for(int j=0;j<22;j++)adj[j]=compress(A[keep[j]]);
        // Largest-vertex deletion recurrence; every operand has smaller mask.
        std::vector<R> f(1u<<22);f[0]={1,0,0,0};
        for(U s=1;s<f.size();s++){
            int u=31-__builtin_clz(s);U t=s^(1u<<u);
            f[s]=add(f[t],mulx(f[t&adj[u]]));
        }
        R target=divx(neg(f.back()));assert(target==expected_targets[b]);
        R originals{};for(int u:sets[b])originals=add(originals,f[compress(A[u])]);assert(originals==target);
        // No representative neighborhoods are needed for a negative certificate.
        std::sort(f.begin(),f.end());f.erase(std::unique(f.begin(),f.end()),f.end());
        std::cout<<"base "<<b<<": "<<f.size();
        for(const auto& step:cert[b]){
            assert(f.size()==step.before && !f.empty());
            I m=std::numeric_limits<I>::min();for(const auto&r:f)m=std::max(m,dot(step.w,r));
            I t=dot(step.w,target);assert(m==step.maximum && t==step.target_dot && m>=0);
            f.erase(std::remove_if(f.begin(),f.end(),[&](const R&r){return dot(step.w,r)<t-3*m;}),f.end());
            assert(f.size()==step.after);std::cout<<" -> "<<f.size();++steps;
        }
        assert(f.empty());std::cout<<"\n";
    }
    std::cout<<"PASS: "<<sets.size()<<" independent five-sets; "<<steps<<" exact support cuts; no replacement by 1, 2, 3 or 4 independent vertices.\n";
}
