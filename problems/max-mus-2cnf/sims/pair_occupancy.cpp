#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int M=20,W=1<<(M-6); int TOTAL;
array<vector<int>,10> types; array<int,10> occ;
array<pair<int,int>,10> pairs;
array<int,10> pw;
int pairindex(int a,int b){if(a>b)swap(a,b);for(int i=0;i<10;i++)if(pairs[i]==pair{a,b})return i;abort();}
int typeindex(int k,int bits){for(int i=0;i<(int)types[k].size();i++)if(types[k][i]==bits)return i;abort();}
array<int,10> decode(int v){array<int,10>d{};for(int i=0;i<10;i++){d[i]=v%types[i].size();v/=types[i].size();}return d;}
void init(string pat){assert(pat.size()==10); int k=0;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)pairs[k++]={a,b};for(int i=0;i<10;i++){occ[i]=pat[i]-'0';for(int mask=0;mask<16;mask++)if(popcount((unsigned)mask)==occ[i])types[i].push_back(mask);}assert(accumulate(occ.begin(),occ.end(),0)==20);pw[0]=1;for(int i=1;i<10;i++)pw[i]=types[i-1].size()*pw[i-1];TOTAL=pw[9]*types[9].size();}
int score(int id){
    auto d=decode(id);static array<uint64_t,W> sat,mus;sat.fill(0);
    for(int a=0;a<32;a++){
        int sm=0,pos=0;
        for(int k=0;k<10;k++){
            auto [u,v]=pairs[k];int mask=types[k][d[k]];
            for(int sign=0;sign<4;sign++)if(mask>>sign&1){
                bool fals=(((a>>u)&1)==(sign>>1))&&(((a>>v)&1)==(sign&1));
                if(!fals)sm|=1<<pos;pos++;
            }
        }
        sat[sm>>6]|=1ull<<(sm&63);
    }
    constexpr array<uint64_t,6> hi={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};
    for(int i=0;i<6;i++)for(int j=0;j<W;j++)sat[j]|=(sat[j]&hi[i])>>(1<<i);
    for(int b=1;b<W;b*=2)for(int j=0;j<W;j+=2*b)for(int k=0;k<b;k++)sat[j+k]|=sat[j+b+k];
    for(int j=0;j<W;j++)mus[j]=~sat[j];
    for(int i=0;i<6;i++)for(int j=0;j<W;j++)mus[j]&=(~hi[i])|(sat[j]<<(1<<i));
    for(int b=1;b<W;b*=2)for(int j=0;j<W;j+=2*b)for(int k=0;k<b;k++)mus[j+b+k]&=sat[j+k];
    int count=0;for(auto u:mus)count+=popcount(u);return count;
}
void orbits(string path){
    vector<array<int,60>> g;array<int,5> p{0,1,2,3,4};do{bool ok=true;for(int i=0;i<10;i++){auto [u,v]=pairs[i];if(occ[i]!=occ[pairindex(p[u],p[v])])ok=false;}if(!ok)continue;for(int f=0;f<32;f++){
        array<int,60> a{};
        for(int i=0;i<10;i++){
            auto [u,v]=pairs[i];int dest=pairindex(p[u],p[v]);
            for(int t=0;t<(int)types[i].size();t++){
                int bits=0;
                for(int s=0;s<4;s++)if(types[i][t]>>s&1){int x=(s>>1)^((f>>u)&1),y=(s&1)^((f>>v)&1);if(p[u]>p[v])swap(x,y);bits|=1<<(2*x+y);}
                a[6*i+t]=typeindex(dest,bits)*pw[dest];
            }
        }g.push_back(a);
    }}while(next_permutation(p.begin(),p.end()));cout<<"group "<<g.size()<<" total "<<TOTAL<<endl;
    vector<uint8_t> seen(TOTAL);ofstream out(path);int count=0;long long covered=0;
    for(int id=0;id<TOTAL;id++)if(!seen[id]){
        auto d=decode(id);int size=0;for(const auto &a:g){int dest=0;for(int i=0;i<10;i++)dest+=a[6*i+d[i]];if(!seen[dest]){seen[dest]=1;size++;}}
        assert(size>0&&seen[id]);covered+=size;count++;out<<id<<' '<<size<<'\n';
    }
    assert(covered==TOTAL);cout<<"orbits "<<count<<" covered "<<covered<<endl;
}
void print(int id){auto d=decode(id);for(int i=0;i<10;i++){auto [u,v]=pairs[i];for(int s=0;s<4;s++)if(types[i][d[i]]>>s&1)cout<<'('<<2*u+(s>>1)<<','<<2*v+(s&1)<<") ";}cout<<endl;}
int main(int argc,char**argv){if(argc<4)return 1;init(argv[1]);string mode=argv[2];if(mode=="orbits")orbits(argv[3]);else if(mode=="score"){
    if(argc!=6)return 1;
    ifstream in(argv[3]);int start=stoi(argv[4]),end=stoi(argv[5]),id,size,index=0,best=-1,bid=-1;long long count=0,ext=0;
    while(in>>id>>size){if(index>=end)break;if(index++<start)continue;int v=score(id);count+=size;if(v>best){best=v;bid=id;ext=size;}else if(v==best)ext+=size;}
    cout<<"range "<<start<<' '<<end<<" processed "<<index<<" labeled "<<count<<" best "<<best<<" id "<<bid<<" extremal labeled "<<ext<<endl;if(bid>=0)print(bid);
}}
