// A17 tight-deletion projected quotient cover; generated M=1,2,3 variants of A142.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
#include <chrono>
#include <unordered_map>
#include <set>
#define main a142_main
#include "sharp_core_deletion142.cpp"
#undef main
namespace one {
#define main one_main
#include "cover1s.hpp"
#undef main
}
namespace two {
#define main two_main
#include "cover2s.hpp"
#undef main
}
namespace three {
#define main three_main
#include "cover3s.hpp"
#undef main
}
struct Reduced {int m,n,D,sz;vector<vector<unsigned char>> f,must;vector<int>qmap;long long states;};
template<int M,class C,class AO> Reduced create(const string&rows,int slack){int n=rows.size();array<U,M> z{};for(int i=0;i<n;i++)for(int k=0;k<M;k++)if((rows[i]-'0')>>k&1)z[k]|=1u<<i;C c(n,z,slack);AO ao(c,10000000);ao.run();return {M,n,c.D,c.sz,move(c.f),move(c.must),move(c.qmap),c.states};}
unordered_map<string,Reduced> cache;
Reduced& getred(int m,string rows,int slack){string key=to_string(slack)+":"+rows;auto it=cache.find(key);if(it!=cache.end()){assert(it->second.m==m);return it->second;}if(m==1)return cache.emplace(key,create<1,one::Cover,one::AllOrders>(rows,slack)).first->second;if(m==2)return cache.emplace(key,create<2,two::Cover,two::AllOrders>(rows,slack)).first->second;assert(m==3);return cache.emplace(key,create<3,three::Cover,three::AllOrders>(rows,slack)).first->second;}
vector<pair<int,int>> subspaces(){set<pair<int,int>> all;for(int a=1;a<16;a++){int h=(1<<0)|(1<<a);all.insert({1,h});for(int b=a+1;b<16;b++){int h2=h|(1<<b)|(1<<(a^b));all.insert({2,h2});for(int c=b+1;c<16;c++)if(!(h2>>c&1)){int h3=h2;for(int x=0;x<16;x++)if(h2>>x&1)h3|=1<<(x^c);all.insert({3,h3});}}}return {all.begin(),all.end()};}
struct TightStats{int subs=0;long long forbids=0,norms=0,states=0;};
TightStats tight(Cover&c,int maxSlack){TightStats s;int rows[17]={};for(int i=0;i<c.n;i++)for(int k=0;k<4;k++)rows[i]|=((c.z[k]>>i)&1)<<k;vector<U> lifts(c.sz);for(int x=0;x<c.sz;x++){int k=0;for(int j=0;j<c.n;j++)if(c.freeMask>>j&1){lifts[x]|=((x>>k)&1)<<j;k++;}}
 for(auto [m,h]:subspaces()){vector<int> R;for(int i=0;i<c.n;i++)if(h>>rows[i]&1)R.push_back(i);int slack=c.n-(int)R.size()+2*m-8;if(slack<0||slack>maxSlack)continue;Basis a;vector<int> ab;string row;for(int i:R){int x=rows[i],y=a.solve(x);if(y<0){y=1<<ab.size();a.add(x,y);ab.push_back(x);}row+='0'+y;}assert((int)ab.size()==m);s.subs++;auto&red=getred(m,row,slack);s.states+=red.states;
 vector<int> project(c.sz);for(int x=0;x<c.sz;x++){U y=0;for(int j=0;j<(int)R.size();j++)y|=((lifts[x]>>R[j])&1)<<j;project[x]=red.qmap[y];}
 for(int l=1;l<(1<<m);l++){int ql=0;for(int k=0;k<m;k++)if(l>>k&1)ql^=ab[k];for(int x=0;x<c.sz;x++){int y=project[x];if(red.f[l][y]){if(!c.f[ql][x]){s.forbids++;if(c.add(ql,x))return s;}}else if(red.must[l][y]&&!c.f[ql][x]){int add=red.must[l][y]&~c.must[ql][x];if(add){s.norms+=__builtin_popcount((unsigned)add);if(c.require(ql,x,add))return s;}}}}
 }
 return s;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"shapes16.txt";int start=argc>2?atoi(argv[2]):0,inc=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):999999,secs=argc>5?atoi(argv[5]):10;long long cap=argc>6?atoll(argv[6]):10000000;int maxSlack=argc>7?atoi(argv[7]):1;bool fullParent=argc>8?atoi(argv[8]):false;assert(inc>0&&maxSlack>=0&&maxSlack<=3);ifstream f(file);assert(f);int id,t;string lens,rows;while(f>>id>>t>>lens>>rows){if(id<start||id>=limit||(id-start)%inc)continue;int n=rows.size();array<U,4> z{};for(int i=0;i<n;i++){int x=rows[i]<='9'?rows[i]-'0':rows[i]-'a'+10;for(int k=0;k<4;k++)if(x>>k&1)z[k]|=1u<<i;}auto tm=chrono::steady_clock::now();Cover c(n,z);if(fullParent){AllOrders ao(c,cap);ao.run();}vector<int>u;TightStats s;if(!c.complete)s=tight(c,maxSlack);int r=c.complete?20:avoid(c,secs,u);cout<<id<<" "<<r<<" states="<<c.states<<" tight="<<s.subs<<" redstates="<<s.states<<" newforbids="<<s.forbids<<" newnorms="<<s.norms<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<" U=";for(int x:u)cout<<x<<",";cout<<"\n";cout.flush();}}
