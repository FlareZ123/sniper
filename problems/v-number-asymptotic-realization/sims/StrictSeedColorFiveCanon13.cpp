#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint32_t;using B=uint64_t;
int main(int argc,char**argv){vector<U>M;int id[32]{};for(U m=0;m<32;++m)if(__builtin_popcount(m)>=2){id[m]=M.size();M.push_back(m);}vector<array<U,26>> trans;array<int,5>p={0,1,2,3,4};do{array<U,26> t;for(int i=0;i<26;++i){U s=0;for(int j=0;j<5;++j)if(M[i]>>j&1)s|=1u<<p[j];t[i]=1u<<id[s];}trans.push_back(t);}while(next_permutation(p.begin(),p.end()));unordered_set<B> seen;long long n=0;for(int i=1;i<argc;++i){ifstream in(argv[i]);string a,b;while(in>>a>>b){auto cv=[&](string s){U x=0;replace(s.begin(),s.end(),',',' ');istringstream ss(s);int z;while(ss>>z)x|=1u<<id[z];return x;};U x=cv(a),y=cv(b);B mn=~B(0);for(auto&t:trans){U u=0,v=0;for(U z=x;z;z&=z-1)u|=t[__builtin_ctz(z)];for(U z=y;z;z&=z-1)v|=t[__builtin_ctz(z)];if(u>v)swap(u,v);mn=min(mn,B(u)<<26|v);}seen.insert(mn);++n;}}
 vector<B>keys(seen.begin(),seen.end());sort(keys.begin(),keys.end());for(B key:keys){for(U z=key>>26;z;z&=z-1)cout<<M[__builtin_ctz(z)]<<',';cout<<' ';for(U z=key&((1u<<26)-1);z;z&=z-1)cout<<M[__builtin_ctz(z)]<<',';cout<<'\n';}cerr<<"inputs="<<n<<" orbits="<<keys.size()<<'\n';}
