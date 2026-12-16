// Exact finite monoid proof for isolated genuine edges in odd palette classes.
// Build: g++ -O3 -std=c++17 palette_odd_isolated_pair74.cpp -o check
// Run: ./check
// All generator words are covered by closure; this is not a graph-size census.
#include <array>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <iostream>
#include <cstdint>
#include <cstdlib>
#include <algorithm>
using namespace std;
using Mask=uint64_t;
using State=uint64_t;
// Eight cosets of C={(x,y) in (Z8)^2: x,y even, x+y=0 mod4}.
array<int,64> coset{},pos{};
array<array<int,8>,8> elems{};
array<Mask,2048> decoded{};
vector<uint16_t> plusTable;
int pt(int x,int y){return 8*(x&7)+(y&7);}
int plusPt(int x,int y){return pt((x>>3)+(y>>3),(x&7)+(y&7));}
int encode(Mask m){
    if(!m){cerr<<"empty relation\n";exit(2);}
    int c=coset[__builtin_ctzll(m)],v=0;
    for(;m;m&=m-1){
        int q=__builtin_ctzll(m);
        if(coset[q]!=c){cerr<<"mixed coset\n";exit(2);}
        v|=1<<pos[q];
    }
    return 256*c+v;
}
void setup(){
    array<int,8> n{};
    for(int x=0;x<8;x++)for(int y=0;y<8;y++){
        int z=pt(x,y),c=4*(x&1)+2*(y&1)+(((x+y-(x&1)-(y&1))>>1)&1);
        coset[z]=c;pos[z]=n[c];elems[c][n[c]++]=z;
    }
    for(int c=0;c<8;c++)for(int m=1;m<256;m++)for(int i=0;i<8;i++)
        if(m>>i&1)decoded[256*c+m]|=1ull<<elems[c][i];
    plusTable.resize(2048*2048);
    for(int a=1;a<2048;a++)if(a%256)
        for(int b=a;b<2048;b++)if(b%256){
            Mask m=0;
            for(Mask x=decoded[a];x;x&=x-1){
                int p=__builtin_ctzll(x);
                for(Mask y=decoded[b];y;y&=y-1)
                    m|=1ull<<plusPt(p,__builtin_ctzll(y));
            }
            int z=encode(m);
            plusTable[a*2048+b]=plusTable[b*2048+a]=z;
        }
}
State pack(const array<Mask,4>&a){
    State s=0;for(int i=0;i<4;i++)s|=State(encode(a[i]))<<(11*i);return s;
}
State add(State a,State b){
    State s=0;
    for(int i=0;i<4;i++){
        int x=a&2047,y=b&2047;a>>=11;b>>=11;
        s|=State(plusTable[x*2048+y])<<(11*i);
    }
    return s;
}
Mask get(State s,int i){return decoded[(s>>(11*i))&2047];}
Mask group(int a,int b,int k,int da,int db){
    Mask m=0; // counts of unsafe +1 incidences; dangerous incidences forced -1
    for(int i=0;i<=a-da;i++)for(int j=0;j<=b-db;j++)
        if((i+j)%2==k)m|=1ull<<pt(2*i-a,2*j-b);
    return m;
}
struct Gen{State s;array<int,7> p;};
// p = a,b,k,dv0,dv1,du0,du1 for groups; a=0, b=type for direct pairs.
void show(const Gen&g){for(int i:g.p)cerr<<i<<",";cerr<<"\n";}
int main(){
    setup();
    vector<Gen> gs;unordered_set<State> seenG;
    for(auto ab: {array<int,2>{1,2},array<int,2>{2,1},array<int,2>{2,2}}){
        int a=ab[0],b=ab[1];
        for(int k=0;k<2;k++)for(int x0=0;x0<=a;x0++)
        for(int x1=0;x1<=a-x0;x1++)for(int y0=0;y0<=b;y0++)
        for(int y1=0;y1<=b-y0;y1++){
            auto s=pack({group(a,b,k,x0,0),group(a,b,k,x1,0),
                group(a,b,k^((a+b)&1),0,y0),
                group(a,b,k^((a+b)&1),0,y1)});
            if(seenG.insert(s).second)gs.push_back({s,{a,b,k,x0,x1,y0,y1}});
        }
    }
    int ng=gs.size();
    Mask P=(1ull<<pt(1,1))|(1ull<<pt(-1,-1)),
         N=(1ull<<pt(1,-1))|(1ull<<pt(-1,1)),
         safe=1ull<<pt(-1,-1);
    array<State,4> directs={pack({P,P,P,P}),pack({N,N,N,N}),
        pack({safe,P,safe,P}),pack({P,safe,P,safe})};
    for(int i=0;i<4;i++)gs.push_back({directs[i],{0,i,0,0,0,0,0}});
    vector<State> states;
    vector<array<int,2>> pred;
    unordered_map<State,int> seen;
    auto insert=[&](State s,int par,int gen){
        auto r=seen.emplace(s,states.size());
        if(r.second){states.push_back(s);pred.push_back({par,gen});}
    };
    // Mandatory genuine P and at least one free component.
    for(int i=0;i<ng;i++)insert(add(directs[0],gs[i].s),-1,i);
    long long transitions=0,eligible=0;int failures=0;
    for(size_t h=0;h<states.size();h++){
        State s=states[h];Mask m=get(s,0);
        int p=__builtin_ctzll(m),x=p>>3,y=p&7;
        if((x&1)&&(y&1)&&((x+y)&3)==2){
            eligible++;
            bool mixed=(((get(s,0)|get(s,2))>>pt(1,1))&1) ||
                       (((get(s,1)|get(s,3))>>pt(5,5))&1);
            bool same=(((get(s,0)|get(s,2))>>pt(1,5))&1) ||
                      (((get(s,1)|get(s,3))>>pt(5,1))&1);
            if(!mixed||!same){
                failures++;
                if(failures<=8){
                    cerr<<"FAIL state "<<h<<" mixed="<<mixed<<" same="<<same<<" masks ";
                    for(int i=0;i<4;i++)cerr<<hex<<get(s,i)<<" ";
                    cerr<<std::dec<<"\nword:\n";
                    int z=h;while(z>=0){show(gs[pred[z][1]]);z=pred[z][0];}
                    cerr<<"mandatory genuine P\n";
                }
            }
        }
        // Every generator is applied, even to ineligible intermediate states.
        for(int j=0;j<(int)gs.size();j++){
            insert(add(s,gs[j].s),h,j);transitions++;
        }
    }
    cout<<"CLOSURE groups "<<ng<<" states "<<states.size()<<" transitions "<<transitions
        <<" eligible "<<eligible<<" failures "<<failures<<"\n";
    // Optional diagnostic: extract the inclusion-minimal upward-closed invariant.
    // This is NOT used to prune the full closure above.
    array<vector<uint32_t>,4096> minima;
    sort(states.begin(),states.end(),[](State a,State b){
        int x=0,y=0;
        for(int i=0;i<4;i++){
            x+=__builtin_popcount((unsigned)(a&255));
            y+=__builtin_popcount((unsigned)(b&255));a>>=11;b>>=11;
        }
        return x<y;
    });
    for(State s:states){
        int c=0;uint32_t m=0;
        for(int i=0;i<4;i++){
            c|=((s>>8)&7)<<(3*i);m|=uint32_t(s&255)<<(8*i);s>>=11;
        }
        bool dominated=false;
        for(uint32_t t:minima[c])if((m&t)==t){dominated=true;break;}
        if(!dominated)minima[c].push_back(m);
    }
    size_t count=0;for(auto &v:minima)count+=v.size();
    cout<<"MINIMAL "<<count<<"\n";
    return failures?1:0;
}
