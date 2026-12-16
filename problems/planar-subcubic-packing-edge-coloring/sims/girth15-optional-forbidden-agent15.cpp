// Agent 15, 2026-12-01. Exact forbidden-vertex optional path certificate.
// g++ -O3 -std=c++17 girth15-optional-forbidden-agent15.cpp -o check && ./check
#include <array>
#include <cassert>
#include <vector>
#include <map>
#include <iostream>
#include <cstdint>
#include <algorithm>
using namespace std;
using M=array<int,4>;
M mul(M a,M b){M c{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a[i]>>j&1)c[i]|=b[j];return c;}
M I{1,2,4,8}, A{8,4,1,2}, B{6,9,8,4}, R{0,0,1,2};
vector<M> mon;vector<string> words;map<M,int> id;int mt[102][102];uint32_t masks[102][8];uint32_t ALL;
int n; vector<int> w;uint32_t acc[1<<15][8];
long long tested=0,bad=0,unsolved=0,obligations=0;int maxslots=0;long long cnt[8]{};
void init(){
    mon={I};words={""};id[I]=0;
    for(size_t i=0;i<mon.size();i++)for(auto [m,ch]:vector<pair<M,char>>{{A,'1'},{B,'2'}}){
        auto z=mul(mon[i],m);
        if(!id.count(z)){id[z]=mon.size();mon.push_back(z);words.push_back(words[i]+ch);}
    }
    int tails=mon.size();assert(tails==29);ALL=(1u<<tails)-1;
    for(size_t i=0;i<mon.size();i++)for(auto [m,ch]:vector<pair<M,char>>{{A,'1'},{B,'2'},{R,'R'}}){
        auto z=mul(mon[i],m);
        if(!id.count(z)){id[z]=mon.size();mon.push_back(z);words.push_back(words[i]+ch);}
    }
    assert(mon.size()==102);
    for(size_t i=0;i<mon.size();i++)for(size_t j=0;j<mon.size();j++)mt[i][j]=id.at(mul(mon[i],mon[j]));
    for(size_t i=0;i<mon.size();i++)for(int j=0;j<tails;j++){
        auto z=mon[mt[i][j]];
        for(int r=0;r<2;r++)for(int q=0;q<4;q++)if(z[2*r]>>q&1)masks[i][4*r+q]|=1u<<j;
    }
}
uint32_t need;int slots,forbid;
using Sub=vector<int>;using Mask=array<uint32_t,8>;
// Each vector of choices is all 2^k choices for one subset of optional slots.
// works[e] is union over subsets of intersection over member choices, for endpoint e.
void check(vector<Sub> subsets,Mask works,int last,int depth){
    uint32_t v=need;for(auto x:works)v&=x;
    if(v){need&=~v;maxslots=max(maxslots,depth);cnt[depth]+=__builtin_popcount(v);}
    if(depth==slots||!need)return;
    for(int a=last+1;a<n-1;a++)if(a!=forbid)
      for(int b=a+1;b<n;b++)if(b!=forbid){
        vector<Sub> c=subsets;Mask m=works;
        for(auto &ss:subsets){
            Sub z;Mask mm;mm.fill(need);
            for(int x:ss){
                int x1=x|(1<<a),x2=x|(1<<b);z.push_back(x1);z.push_back(x2);
                for(int e=0;e<8;e++)mm[e]&=acc[x1][e]&acc[x2][e];
            }
            for(int e=0;e<8;e++)m[e]|=mm[e];c.push_back(move(z));
        }
        check(move(c),m,b,depth+1);if(!need)return;
    }
}
void test(){
    n=w.size();tested++;assert(n<=15);
    int a=id.at(A),b=id.at(B),r=id.at(R);
    for(int m=0;m<(1<<n);m+=2){
        int z=0;
        for(int i=0;i<n;i++){
            z=mt[z][w[i]==1?a:b];
            if(i<n-1&&(m>>(i+1)&1))z=mt[z][r];
        }
        for(int e=0;e<8;e++)acc[m][e]=masks[z][e];
    }
    for(forbid=1;forbid<n;forbid++){
        obligations+=29;need=ALL;Mask base;copy(acc[0],acc[0]+8,base.begin());
        for(slots=0;slots<=min(4,(n-1)/2);slots++){
            check({{0}},base,0,0);if(!need)break;
        }
        if(need){bad++;unsolved+=__builtin_popcount(need);}
    }
}
int target;
void go(int sum){if(sum>=target){test();return;}for(int x=1;x<=2;x++){w.push_back(x);go(sum+x);w.pop_back();}}
int main(){
    init();target=15;go(0);
    cout<<"prefixes "<<tested<<"; all-state obligations "<<obligations<<"; failing prefix/position pairs "<<bad<<"; failed obligations "<<unsolved<<"; max slots "<<maxslots<<"\n";
    long long total=0;for(int k=0;k<=4;k++){cout<<k<<" slots: "<<cnt[k]<<"\n";total+=cnt[k];}
    assert(tested==1597&&obligations==466987&&bad==0&&unsolved==0&&total==obligations);
    return bad?1:0;
}
