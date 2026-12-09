#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>

// Exact parametric reverse certificate for beta in [-1,1].
// Coordinates 0..5 are defects at beta=-1; 6..11 at beta=1.
// Dominance at both endpoints is dominance of the affine functions everywhere.
using Vec=std::array<int,12>;
struct State { Vec d; uint64_t word; };
using Front=std::vector<State>;
using Groups=std::unordered_map<uint64_t,Front>;
constexpr int ai[6]={0,0,1,1,2,2};
constexpr int aj[6]={1,2,0,2,0,1};
constexpr int pairs[3][2]={{0,2},{1,4},{3,5}};
constexpr int cycles[2][3]={{0,3,4},{1,5,2}};

struct Rat {
    int n,d;
    Rat(int a=0,int b=1):n(a),d(b) {
        if(d<0){n=-n;d=-d;}
        int g=std::gcd(n,d);n/=g;d/=g;
    }
    std::string str()const{return std::to_string(n)+(d==1?"":"/"+std::to_string(d));}
};
bool operator<(Rat a,Rat b){return int64_t(a.n)*b.d<int64_t(b.n)*a.d;}
bool operator==(Rat a,Rat b){return a.n==b.n&&a.d==b.d;}
bool operator<=(Rat a,Rat b){return !(b<a);}
using Interval=std::pair<Rat,Rat>;
struct IntervalLess {
    bool operator()(const Interval&a,const Interval&b)const{
        if(a.first==b.first)return a.second<b.second;
        return a.first<b.first;
    }
};

uint64_t encode(int mask,const std::array<int,6>&u){
    uint64_t key=mask;
    for(int a=0;a<6;++a)key|=uint64_t(u[a])<<(3+6*a);
    return key;
}
void decode(uint64_t key,int&mask,std::array<int,6>&u){
    mask=key&7;
    for(int a=0;a<6;++a)u[a]=(key>>(3+6*a))&63;
}
bool dominates(const Vec&a,const Vec&b){
    for(int i=0;i<12;++i)if(a[i]>b[i])return false;
    return true;
}
std::string forward_word(uint64_t code,int k){
    std::string answer;
    for(int t=0;t<k;++t){answer.push_back('1'+code%3);code/=3;}
    return answer;
}
bool interval(const Vec&d,int mask,Interval&out){
    Rat lo(-1),hi(1);
    for(int a=0;a<6;++a){
        if(!(mask&(1<<aj[a])))continue;
        if(((d[a]+d[a+6])%2)||((d[a+6]-d[a])%2))std::abort();
        int ordinary=(d[a]+d[a+6])/2;
        int slope=(d[a+6]-d[a])/2;
        if(!slope){if(ordinary>0)return false;continue;}
        Rat cut(-ordinary,slope);
        if(slope>0){if(cut<hi)hi=cut;}
        else if(lo<cut)lo=cut;
        if(hi<lo)return false;
    }
    out={lo,hi};return true;
}

int main(int argc,char**argv){
    int max_m=argc>1?std::atoi(argv[1]):29;
    if(max_m<1||max_m>35)return 2; // base-3 word fits uint64 through length 35
    Groups states;states[0].push_back({{},0});
    auto start=std::chrono::steady_clock::now();
    for(int k=1;k<=max_m;++k){
        Groups candidates;candidates.reserve(states.size()*2);
        uint64_t raw=0;
        for(const auto&[key,front]:states){
            int mask;std::array<int,6>u;decode(key,mask,u);
            int seen=__builtin_popcount(unsigned(mask));
            for(int letter=0;letter<std::min(3,seen+1);++letter){
                int newmask=mask|(1<<letter);
                auto newu=u;Vec inc{};
                for(int a=0;a<6;++a){
                    if(letter==ai[a]){
                        inc[a]=-(k-1);inc[a+6]=-(k+1);
                        newu[a]=std::max(u[a]-1,0);
                    }else if(letter==aj[a]){
                        if(mask&(1<<letter)){
                            inc[a]=k-1;inc[a+6]=k+1;newu[a]=u[a]+1;
                        }
                    }else inc[a]=inc[a+6]=u[a];
                }
                uint64_t newkey=encode(newmask,newu);
                for(const State&s:front){
                    State next;next.word=s.word*3+letter;
                    for(int a=0;a<12;++a)next.d[a]=s.d[a]+inc[a];
                    bool reject=false;
                    for(auto&p:pairs){
                        int a=p[0],b=p[1];
                        if((newmask&(1<<ai[a]))&&(newmask&(1<<aj[a]))&&
                           next.d[a+6]+next.d[b+6]>0){reject=true;break;}
                    }
                    if(!reject&&newmask==7)for(auto&c:cycles){
                        if(next.d[c[0]+6]+next.d[c[1]+6]+next.d[c[2]+6]>0){reject=true;break;}
                    }
                    if(!reject){candidates[newkey].push_back(next);++raw;}
                }
            }
        }
        states.clear();states.reserve(candidates.size());
        uint64_t number=0,comparisons=0;size_t largest=0;
        std::map<Interval,uint64_t,IntervalLess>witnesses;
        for(auto&[key,v]:candidates){
            std::sort(v.begin(),v.end(),[](const State&a,const State&b){
                if(a.d!=b.d)return a.d<b.d;
                return a.word<b.word;
            });
            Front kept;
            for(const State&s:v){
                bool dominated=false;
                for(const State&t:kept){
                    ++comparisons;
                    if(dominates(t.d,s.d)){dominated=true;break;}
                }
                if(!dominated)kept.push_back(s);
            }
            number+=kept.size();largest=std::max(largest,kept.size());
            for(const State&s:kept){
                Interval allowed;
                if(interval(s.d,key&7,allowed)){
                    auto [it,inserted]=witnesses.emplace(allowed,s.word);
                    if(!inserted&&s.word<it->second)it->second=s.word;
                }
            }
            if(!kept.empty())states.emplace(key,std::move(kept));
        }
        std::vector<Interval>unions;
        for(const auto&[r,w]:witnesses){
            if(unions.empty()||unions.back().second<r.first)unions.push_back(r);
            else if(unions.back().second<r.second)unions.back().second=r.second;
        }
        double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
        std::cout<<"{\"m\":"<<k<<",\"groups\":"<<states.size()<<",\"states\":"<<number
                 <<",\"candidates\":"<<raw<<",\"max_group\":"<<largest
                 <<",\"comparisons\":"<<comparisons<<",\"seconds\":"<<sec<<",\"union\":[";
        for(size_t t=0;t<unions.size();++t){if(t)std::cout<<",";
            std::cout<<"[\""<<unions[t].first.str()<<"\",\""<<unions[t].second.str()<<"\"]";}
        std::cout<<"],\"witnesses\":[";bool first=true;
        for(const auto&[r,w]:witnesses){if(!first)std::cout<<",";first=false;
            std::cout<<"{\"interval\":[\""<<r.first.str()<<"\",\""<<r.second.str()
                     <<"\"],\"word\":\""<<forward_word(w,k)<<"\"}";}
        std::cout<<"]}"<<std::endl;
        if(states.empty())break;
    }
}
