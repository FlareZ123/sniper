// Select disjoint pure/near anchors from the prior no-high-anchor file,
// excluding every profile assigned by select47 (including unsearched lanes).
#include <array>
#include <vector>
#include <fstream>
#include <set>
#include <map>
#include <algorithm>
#include <tuple>
#include <iostream>
#include <cassert>
using namespace std;using ull=unsigned long long;using A=array<int,3>;
ull choose(int n,int k){if(k<0||k>n)return 0;ull a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
int main(int argc,char**argv){assert(argc==5);vector<A>T;for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});set<int>closed;ifstream s(argv[2]);assert(s);int id,k,z,d,c,idx;A m;int S[11],N[11];while(s>>id>>k>>z>>d>>c>>idx){int x;for(int j=0;j<25;j++)s>>x;assert(s);closed.insert(id);}assert(s.eof());ifstream f(argv[1]);ofstream p(argv[3]),n(argv[4]);assert(f&&p&&n);ull pn=0,nn=0,rest=0;map<tuple<int,int,int>,ull>cnt;
 auto emit=[&](ostream&o,int a,int k,int d,int c,int i){o<<id<<' '<<k<<' '<<a<<' '<<d<<' '<<c<<' '<<i;for(int x:m)o<<' '<<x;for(int x:S)o<<' '<<x;for(int x:N)o<<' '<<x;o<<'\n';cnt[{a,k,d}]++;};
 while(f>>id>>k>>z>>d>>c>>idx){for(int&i:m)f>>i;for(int&i:S)f>>i;for(int&i:N)f>>i;assert(f);if(closed.count(id))continue;tuple<ull,int,int,int,int>pure{~0ull,99,99,99,99};bool has=false;
 for(int i=0;i<11;i++){int c=max_element(T[S[i]].begin(),T[S[i]].end())-T[S[i]].begin();if(T[S[i]][c]!=5)continue;int k=N[i],d=m[c]-5*k;assert(d>=0);if(k>8||d>4)continue;ull est=choose(120,k)/240*choose(100-5*k,d);has=true;pure=min(pure,tuple{est,k,d,c,i});}if(has){auto[est,k,d,c,i]=pure;emit(p,5,k,d,c,i);pn++;continue;}
 tuple<long double,int,int,int,int,int>near{1e100L,99,99,99,99,99};for(int i=0;i<11;i++)for(int c=0;c<3;c++){int a=T[S[i]][c];if(a<3||a>4)continue;int k=N[i],d=m[c]-a*k;assert(d>=0);if(k>12||d>3)continue;long double est=choose(120,k)/240.L*choose(100-5*k,d);for(int j=0;j<k;j++)est*=choose(5,a);has=true;near=min(near,tuple{est,-a,k,d,c,i});}if(has){auto[est,aa,k,d,c,i]=near;emit(n,-aa,k,d,c,i);nn++;}else rest++;}
 assert(f.eof());for(auto[key,v]:cnt){auto[a,k,d]=key;cout<<"a="<<a<<" k="<<k<<" d="<<d<<" n="<<v<<'\n';}cout<<"pure="<<pn<<" near="<<nn<<" rest="<<rest<<'\n';assert(pn==169701&&nn==1465589&&rest==3907);}
