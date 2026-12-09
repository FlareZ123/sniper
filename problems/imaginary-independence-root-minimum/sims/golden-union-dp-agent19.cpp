#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint64_t;using R=std::array<int,4>;constexpr int B=16384;constexpr U bias=U(B)*(1ull+(1ull<<16)+(1ull<<32)+(1ull<<48));
struct H{size_t operator()(U x)const{x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}};
U pack(R a){U k=0;for(int i=0;i<4;i++){assert(a[i]>=-B&&a[i]<B);k|=U(a[i]+B)<<(16*i);}return k;}
R unpack(U a){R r;for(int i=0;i<4;i++)r[i]=int(a>>(16*i)&65535)-B;return r;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):18;assert(N<=18);std::ifstream in("golden_full_lib.txt");assert(in);std::vector<U> v[11];int n;R r;U g;int count=0;while(in>>n>>r[0]>>r[1]>>r[2]>>r[3]>>g){assert(n>=1&&n<=10);r[0]--;v[n].push_back(pack(r));count++;}assert(count==8732);std::vector<U> d[19];d[0].push_back(pack({0,0,0,0}));std::unordered_set<U,H> seen;seen.insert(d[0][0]);U target=pack({-1,0,0,0});for(int k=1;k<=N;k++){std::unordered_set<U,H> layer;uint64_t ops=0;for(int j=1;j<=std::min(10,k);j++){for(U a:v[j])for(U b:d[k-j]){++ops;U c=a+b-bias;if(c==target){std::cout<<"WITNESS union order "<<k<<" via costs "<<j<<' '<<k-j<<'\n';return 0;}if(!seen.count(c))layer.insert(c);}}d[k].assign(layer.begin(),layer.end());std::sort(d[k].begin(),d[k].end());seen.insert(d[k].begin(),d[k].end());std::cout<<"layer "<<k<<" residues "<<d[k].size()<<" total "<<seen.size()<<" ops "<<ops<<'\n'<<std::flush;for(U c:d[k]){auto z=unpack(c);for(int i=0;i<4;i++)assert(z[i]>=-k*262&&z[i]<=k*262);R t{-1-z[0],-z[1],-z[2],-z[3]};U y=pack(t);for(int j=0;j<=std::min(k,26-k);j++)if(std::binary_search(d[j].begin(),d[j].end(),y)){std::cout<<"WITNESS pair orders "<<k<<' '<<j<<" residues ";for(int x:z)std::cout<<x<<' ';std::cout<<'\n';return 0;}}}
 std::cout<<"NO union through balanced split "<<N<<'\n';}
