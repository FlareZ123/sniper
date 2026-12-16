// Exact minimax, strict cumulative reveal convention, 1<=m<=7.
// g++ -O3 -std=c++17 chain-k1-minimax-agent47.cpp -o chain-minimax && ./chain-minimax 7
#include <iostream>
#include <unordered_map>
#include <cstdint>
#include <chrono>
#include <vector>
#include <algorithm>
#include <cstdlib>
using U=uint32_t;using Key=uint64_t;
struct Solver{
 int m,k,n;U full;std::vector<U> adj;std::unordered_map<Key,uint8_t> memo;
 Solver(int m_,int k_):m(m_),k(k_),n(4*m),full((1u<<n)-1),adj(n){for(int i=0;i<m;i++){for(int j=1;j<4;j++)edge(4*i,4*i+j);if(i+1<m)edge(4*i+1,4*(i+1));}}
 void edge(int x,int y){adj[x]|=1u<<y;adj[y]|=1u<<x;}
 U expand(U b){U res=b;while(b){int v=__builtin_ctz(b);b&=b-1;res|=adj[v];}return res;}
 Key canon(U b,U r){for(int i=0;i<m;i++){int p=4*i+2;int x=((b>>p)&1)*2+((r>>p)&1),y=((b>>(p+1))&1)*2+((r>>(p+1))&1);if(x>y){U mask=3u<<p; b=(b&~mask)|(((b>>p&1)<<1|(b>>(p+1)&1))<<p);r=(r&~mask)|(((r>>p&1)<<1|(r>>(p+1)&1))<<p);}}return (Key(r)<<32)|b;}
 int choose(U p,U pool,int current){if(!pool)return value(p,0);int best=100;for(U bits=pool;bits;bits&=bits-1){U s=bits&-bits;int x=value(p|s,pool^s);best=std::min(best,x);if(best<=current)break;}return best;}
 int value(U b,U r){if(b==full)return 0;r&=~b;Key key=canon(b,r);auto it=memo.find(key);if(it!=memo.end())return it->second;U p=expand(b);if(p==full){memo[key]=1;return 1;}r&=~p;U avail=full&~(p|r);int worst=0;
 if(__builtin_popcount(avail)<=k){worst=choose(p,r|avail,-1);}else if(k==1){for(U bits=avail;bits;bits&=bits-1){U s=bits&-bits;worst=std::max(worst,choose(p,r|s,worst));}}else if(k==2){for(U bits=avail;bits;bits&=bits-1){U s=bits&-bits;for(U oth=bits^s;oth;oth&=oth-1){U t=oth&-oth;worst=std::max(worst,choose(p,r|s|t,worst));}}}else abort();return memo[key]=worst+1;}
};
int main(int argc,char**argv){int maxm=argc>1?atoi(argv[1]):5;if(maxm<1||maxm>7)return 2;for(int m=1;m<=maxm;m++)for(int k=1;k<=2;k++){auto t=std::chrono::steady_clock::now();Solver s(m,k);int val=s.value(0,0);std::cout<<m<<" "<<k<<" "<<val<<" "<<s.memo.size()<<" "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;if(val!=(k==1?2*m+1:m+(m-1)/3+2))return 1;}}
