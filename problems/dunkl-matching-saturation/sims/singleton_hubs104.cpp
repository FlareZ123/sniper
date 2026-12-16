// Independent diagnostic of the analytic good-hub lemma (not a proof premise).
// C++17: g++ -O3 -std=c++17 singleton_hubs104.cpp -o /tmp/hubs && /tmp/hubs
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Adj = array<unsigned,7>;
unsigned reach(const Adj& a,unsigned m,unsigned start){
    unsigned seen=start;
    for(;;){unsigned old=seen; for(int i=0;i<7;i++) if(seen>>i&1) seen|=a[i]&m;
        if(seen==old) return seen;
    }
}
vector<unsigned> components(const Adj& a,unsigned m){
    vector<unsigned> out; while(m){unsigned c=reach(a,m,m&-m); out.push_back(c);m^=c;}return out;
}
void edge(Adj& a,int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
void erase(Adj& a,int i,int j){a[i]&=~(1u<<j);a[j]&=~(1u<<i);}
int pc(unsigned m){return __builtin_popcount(m);}
int main(){
    uint64_t checked=0;map<pair<int,int>,uint64_t> pattern;
    uint64_t no_cross=0,both_bad_cycle=0,good_cover_checks=0;
    for(unsigned mask=0;mask<(1u<<15);mask++){
        Adj g{};int bit=0;
        for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,bit++)if(mask>>bit&1)edge(g,i,j);
        bool two=true;
        for(int i=0;i<6;i++)if(components(g,63^(1u<<i)).size()!=1){two=false;break;}
        if(!two)continue;
        array<vector<unsigned>,6> hubs;unsigned good=0,crossfree=0;
        for(int k=0;k<6;k++){
            unsigned side=k<3?7:56;
            if(!(g[k]&(63^side)))crossfree|=1u<<k;
            unsigned p=side^(1u<<k);int i=__builtin_ctz(p);int j=__builtin_ctz(p^(1u<<i));
            Adj h=g;erase(h,i,j);hubs[k]=components(h,63^(1u<<k));
            assert(hubs[k].size()==1||hubs[k].size()==2);
            if(hubs[k].size()==1)good|=1u<<k;
        }
        unsigned bad=63^good;
        assert(pc(bad&7)<=2 && pc(bad&56)<=2);
        if(!crossfree && (bad&7) && (bad&56)){
            assert(pc(bad&7)==1 && pc(bad&56)==1);
            for(int i=0;i<6;i++)assert(pc(g[i])==2);
        }
        for(unsigned N=0;N<64;N++)if(pc(N)>=4){
            Adj H=g;for(int i=0;i<6;i++)if(N>>i&1)edge(H,i,6);
            bool three=true;for(int i=0;i<6&&three;i++)for(int j=i+1;j<6;j++)
                if(components(H,127^(1u<<i)^(1u<<j)).size()!=1){three=false;break;}
            if(!three)continue;
            checked++;pattern[{pc(bad&7),pc(bad&56)}]++;
            if(crossfree)no_cross++;
            if(!crossfree&&(bad&7)&&(bad&56)){both_bad_cycle++;assert(N==63);}
            assert((N&good)!=0);
            for(int k=0;k<6;k++)if((N&bad)>>k&1){
                for(unsigned X:hubs[k]){good_cover_checks++;assert(X&N&good);}
            }
        }
    }
    cout<<"eligible="<<checked<<" cross_free="<<no_cross<<" no_cross_free_both_bad_C6="<<both_bad_cycle<<" good_cover_components="<<good_cover_checks<<'\n';
    for(auto [p,c]:pattern)cout<<p.first<<','<<p.second<<": "<<c<<'\n';
}
