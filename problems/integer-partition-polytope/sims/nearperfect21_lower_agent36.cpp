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
constexpr int K=8,H=21,CAP=(1<<K)+H-1;
uint64_t nodes[K+1]={};int w[K];
map<pair<uint64_t,uint64_t>,set<pair<int,int>>> states;
map<int,int> count_h;
map<uint64_t,set<vector<int>>> special;
void dfs(int i,int sum,bitset<CAP+1> b){
    ++nodes[i];
    if(i==K){
        int h=sum+1-(1<<K);assert(h>=0&&h<=H);++count_h[h];
        uint64_t B=1,U=1,mask=(1ULL<<(H+1))-1;
        for(int j=0;j<K;j++)if(w[j]<=H){uint64_t old=B;B|=(old<<w[j]);if(2*w[j]<=H)B|=old<<(2*w[j]);B&=mask;for(int a=w[j];a<=H;a++)if((U>>(a-w[j]))&1u)U|=1ULL<<a;}
        int odd=0;for(int a:w)odd+=a%2;states[{B,U}].insert({h,min(odd,2)});
        if((B==4194295&&h<=11)||(B==4192199&&h<=12)||(B==4192181&&h<=12)||(B==4186005&&h<=14))special[B].insert(vector<int>(w,w+K));return;
    }
    for(int a=i?w[i-1]+1:1;sum+(K-i)*a+(K-i)*(K-i-1)/2<=CAP;a++){
        auto shift=b<<a;if((b&shift).any())continue;
        w[i]=a;dfs(i+1,sum+a,b|shift);
    }
}
int main(){bitset<CAP+1> b;b.set(0);dfs(0,0,b);
    for(auto [h,c]:count_h)cout<<"h "<<h<<" count "<<c<<"\n";
    cout<<"nodes ";for(auto a:nodes)cout<<a<<",";cout<<" states "<<states.size()<<"\n";
    assert(nodes[K]==927&&states.size()==61);
    map<uint64_t,set<vector<int>>> expected;
    for(int a:{128,132,133,134,135})expected[4194295].insert({1,4,6,8,16,32,64,a});
    expected[4192199].insert({1,6,8,12,16,32,64,128});
    expected[4192181].insert({2,5,8,12,16,32,64,128});
    expected[4186005].insert({2,7,8,12,16,32,64,128});
    assert(special==expected);
    set<vector<uint64_t>> transitions, wanted={{4186005,4194261,14,7,1,6},{4192181,4194293,12,5,1,6},{4192199,4194303,12,7,1,4},{4194295,4194303,9,5,2,3},{4194295,4194303,11,7,2,3}};
    int min_h=H+1,potential=0;
    for(auto &[key,hs]:states){auto [B,U]=key;auto reach=hs;
      for(int h=0;h<=H;h++)for(int odd=0;odd<=2;odd++)if(reach.count({h,odd}))for(int delta=0;h+delta<=H;delta++){
        int t=h-delta-1;if(t>=0&&((B>>t)&1u))continue;
        int no=min(2,odd+delta%2);reach.insert({h+delta,no});
        if(delta>0&&t>=0&&((U>>t)&1u)&&no!=1){transitions.insert({B,U,uint64_t(h),uint64_t(delta),uint64_t(odd),uint64_t(t)});++potential;min_h=min(min_h,h+delta);cout<<"potential h="<<h<<" delta="<<delta<<" odd="<<odd<<" new="<<no<<" t="<<t<<" B="<<B<<" U="<<U<<"\n";}
      }
    }
    assert(transitions==wanted&&potential==5);
    cout<<"potential count "<<potential<<" min_h "<<min_h<<"\n";
}
