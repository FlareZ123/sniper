// Exact proof of gamma(C(271;1,13)) = 57. C++17, no external libraries.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr uint32_t MASK=(1u<<26)-1;
constexpr int N=271,L=30,K=4,REM=N-L,MAXC=9;
struct Item {uint32_t s; uint8_t c;};
int sum4(uint32_t s){return (s&1)+((s>>12)&1)+((s>>13)&1)+((s>>14)&1);}
int revsum4(uint32_t s){return ((s>>25)&1)+((s>>11)&1)+((s>>12)&1)+((s>>13)&1);}
uint32_t next(uint32_t s,int b){return (s>>1)|(uint32_t(b)<<25);}
uint32_t prev(uint32_t s,int b){return ((s<<1)&MASK)|uint32_t(b);}
vector<uint8_t> costs(1u<<26,255);
vector<Item> step(const vector<Item>&v,bool rev){
    vector<Item> out;
    for(auto a:v){
        int z=rev?revsum4(a.s):sum4(a.s);
        for(int b=0;b<=1;b++){
            int c=int(a.c)+z+b-1;
            if(z+b<1||c>K) continue;
            uint32_t t=rev?prev(a.s,b):next(a.s,b);
            if(costs[t]==255) out.push_back({t,0});
            if(c<costs[t]) costs[t]=uint8_t(c);
        }
    }
    for(auto&a:out){a.c=costs[a.s];costs[a.s]=255;}
    return out;
}
int main(){
    bool covered[N]={}; int d=0;
    for(int i=0;i<N;i++) if(i%5==0||i==4||i==9){
        ++d; for(int j:{0,1,-1,13,-13}) covered[(i+j+N)%N]=true;
    }
    if(d!=57||!all_of(covered,covered+N,[](bool b){return b;})) return 1;
    vector<pair<uint32_t,uint32_t>> keep;
    for(uint32_t s=0;s<=MASK;s++){
        uint32_t t=s; int l=0;
        for(;l<L;l++){int a=sum4(t);if(a>1)break;t=next(t,1-a);}
        if(l==L)keep.push_back({s,t});
    }
    printf("zero-run pairs %zu\n",keep.size()); fflush(stdout);
    unsigned long long totalF=0,totalB=0,totalEdges=0;size_t maxLayer=0;int idx=0;
    for(auto [s,t]:keep){
        ++idx;
        vector<vector<Item>> forward(REM+1);
        forward[0]={{t,0}};totalF++;
        for(int l=1;l<=REM;l++){
            forward[l]=step(forward[l-1],false);
            totalF+=forward[l].size();maxLayer=max(maxLayer,forward[l].size());
        }
        // If a remaining path stays under budget K entirely, detect it here.
        for(auto a:forward[REM])if(a.s==s){printf("FAIL direct %d\n",idx);return 2;}
        vector<Item> back={{s,0}};
        for(int r=0;r<REM;r++){
            totalB+=back.size();maxLayer=max(maxLayer,back.size());
            if(back.empty()) break;
            for(auto a:back){assert(costs[a.s]==255);costs[a.s]=a.c;}
            for(auto a:forward[REM-r-1]){
                int z=sum4(a.s);
                for(int b=0;b<=1;b++)if(z+b>=1){
                    totalEdges++;
                    uint32_t w=next(a.s,b);int c=costs[w];
                    if(c!=255&&a.c+z+b-1+c<=MAXC){printf("FAIL bridge %d %d %u %u %d\n",idx,r,a.s,w,a.c+z+b-1+c);return 3;}
                }
            }
            for(auto a:back)costs[a.s]=255;
            back=step(back,true);
        }
        if(idx%100==0){printf("checked %d, forward %llu, backward %llu, max-layer %zu\n",idx,totalF,totalB,maxLayer);fflush(stdout);}
    }
    printf("PASS %d pairs, forward %llu, backward %llu, bridge edges %llu, max-layer %zu; gamma=57\n",idx,totalF,totalB,totalEdges,maxLayer);
}
