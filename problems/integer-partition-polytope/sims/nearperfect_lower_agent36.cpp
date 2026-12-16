#include <cstdint>
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int K=7,H=16,CAP=(1<<K)+H-1;
uint64_t nodes[K+1]={};int w[K];
map<pair<unsigned,unsigned>,set<pair<int,int>>> states;
map<int,int> count_h;
set<vector<int>> special_base;
void dfs(int i,int sum,bitset<CAP+1> b){
    ++nodes[i];
    if(i==K){
        int h=sum+1-(1<<K);assert(h>=0&&h<=H);++count_h[h];
        uint64_t B=1,U=1,mask=(1ULL<<(H+1))-1;
        for(int j=0;j<K;j++)if(w[j]<=H){uint64_t old=B;B|=(old<<w[j])|(old<<(2*w[j]));B&=mask;for(int a=w[j];a<=H;a++)if((U>>(a-w[j]))&1u)U|=1u<<a;}
        int odd=0;for(int a:w)odd+=a%2;states[{B,U}].insert({h,min(odd,2)});
        if(B==131063&&h<=9)special_base.insert(vector<int>(w,w+K));return;
    }
    for(int a=i?w[i-1]+1:1;sum+(K-i)*a+(K-i)*(K-i-1)/2<=CAP;a++){
        auto shift=b<<a;if((b&shift).any())continue;
        w[i]=a;dfs(i+1,sum+a,b|shift);
    }
}
int main(){bitset<CAP+1> b;b.set(0);dfs(0,0,b);
    for(auto [h,c]:count_h)cout<<"h "<<h<<" count "<<c<<"\n";
    cout<<"nodes ";for(auto a:nodes)cout<<a<<",";cout<<" states "<<states.size()<<"\n";
    assert(nodes[K]==396&&states.size()==38);
    const set<vector<int>> expected={{1,4,6,8,16,32,64},{1,4,6,8,16,32,68},{1,4,6,8,16,32,69}};
    assert(special_base==expected);
    int min_h=H+1,potential=0;
    for(auto &[key,hs]:states){auto [B,U]=key;auto reach=hs;
      for(int h=0;h<=H;h++)for(int odd=0;odd<=2;odd++)if(reach.count({h,odd}))for(int delta=0;h+delta<=H;delta++){
        int t=h-delta-1;if(t>=0&&((B>>t)&1u))continue;
        int no=min(2,odd+delta%2);reach.insert({h+delta,no});
        if(delta>0&&t>=0&&((U>>t)&1u)&&no!=1){assert(B==131063&&U==131071&&h==9&&delta==5&&odd==2&&no==2&&t==3);++potential;min_h=min(min_h,h+delta);cout<<"potential h="<<h<<" delta="<<delta<<" odd="<<odd<<" new="<<no<<" t="<<t<<" B="<<B<<"\n";}
      }
    }
    assert(potential==1&&min_h==14);
    cout<<"potential count "<<potential<<" min_h "<<min_h<<"\n";
}
