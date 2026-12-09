#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>

// Independent model replay: enumerate observer rankings, not the author's
// construction code. Other agents can rank goods chronologically, so exactly
// the observer's own picks must be right-to-left strict record scores.
int walk_defect(const std::vector<int>& w, int h) {
    int b=std::count(w.begin(),w.end(),1), retained=std::max(0,b-h), seen=0, z=0;
    std::vector<int> H;
    for(int x:w) { if(x==0)--z; if(x==1 && ++seen<=retained)++z; H.push_back(z); }
    int suffix=H.back(), ans=0;
    for(int t=int(w.size())-1;t>=0;--t) {
        suffix=std::max(suffix,H[t]); ans+=(w[t]==2?suffix:H[t]);
    }
    return ans;
}

int main(int argc,char** argv) {
    int last=argc>1?std::stoi(argv[1]):8;
    assert(1<=last && last<=9);
    std::uint64_t total_cases=0,total_rankings=0,total_feasible=0;
    for(int m=1;m<=last;++m) {
        int N=1<<m, words=1; std::vector<int> power(m);
        for(int t=0;t<m;++t){power[t]=words; words*=3;}
        std::vector<int> ternary(N,0),pop(N,0);
        for(int mask=1;mask<N;++mask){int bit=__builtin_ctz(unsigned(mask));
            ternary[mask]=ternary[mask&(mask-1)]+power[bit];
            pop[mask]=pop[mask&(mask-1)]+1;
        }
        std::vector<std::array<int,10>> best(words);
        for(auto& row:best) row.fill(-1000000);
        std::vector<int> score(m); std::iota(score.begin(),score.end(),1);
        std::uint64_t rankings=0,feasible=0;
        do {
            ++rankings; int records=0,high=0;
            for(int t=m-1;t>=0;--t) if(score[t]>high){high=score[t];records|=1<<t;}
            std::vector<int> sums(N,0),values(N,0);
            for(int mask=1;mask<N;++mask){int bit=__builtin_ctz(unsigned(mask));
                sums[mask]=sums[mask&(mask-1)]+score[bit];
                values[mask]=values[mask&(mask-1)]|(1<<(score[bit]-1));
            }
            for(int own=records;;own=(own-1)&records) {
                int rest=(N-1)^own;
                for(int target=rest;target;target=(target-1)&rest) {
                    ++feasible;
                    int code=2*ternary[N-1]-2*ternary[own]-ternary[target];
                    int val=sums[target]-sums[own],v=values[target];
                    best[code][0]=std::max(best[code][0],val);
                    for(int h=1;h<=pop[target];++h) {
                        int bit=__builtin_ctz(unsigned(v));v&=v-1;val-=bit+1;
                        best[code][h]=std::max(best[code][h],val);
                    }
                }
                if(!own)break;
            }
        } while(std::next_permutation(score.begin(),score.end()));
        std::uint64_t cases=0;
        for(int code=0;code<words;++code){int v=code;std::vector<int>w(m);
            for(int t=0;t<m;++t){w[t]=v%3;v/=3;}
            int b=std::count(w.begin(),w.end(),1);if(!b)continue;
            for(int h=0;h<=b;++h){++cases;
                if(best[code][h]!=walk_defect(w,h)){
                    std::cerr<<"FAIL m="<<m<<" code="<<code<<" h="<<h
                             <<" true="<<best[code][h]<<" walk="<<walk_defect(w,h)<<'\n';return 1;
                }
            }
        }
        std::cout<<"m="<<m<<" rankings="<<rankings<<" feasible="<<feasible
                 <<" word_budget_cases="<<cases<<" PASS\n";
        total_cases+=cases;total_rankings+=rankings;total_feasible+=feasible;
    }
    std::cout<<"TOTAL rankings="<<total_rankings<<" feasible="<<total_feasible
             <<" word_budget_cases="<<total_cases<<" PASS\n";
}
