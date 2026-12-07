#include <cassert>
#include <cstdint>
#include <iostream>
#include <array>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int low(U x){return __builtin_ctz(x);}
struct Stats{int g=100,i=-1,p=-1;uint64_t opt=0;};
Stats check(const vector<U>& in){int n=in.size();U full=(1u<<n)-1;for(int v=0;v<n;v++){assert(in[v]&&!(in[v]>>v&1));}Stats o;vector<pair<U,U>> sets;
 for(U S=0;S<=full;S++){int k=pc(S);if(k>o.g)continue;U I=0,P=0,W=full^S;bool dom=true;for(U x=W;x;x&=x-1){int v=low(x);U t=in[v]&S;if(!t){dom=false;break;}if(!(t&(t-1)))P|=t;}if(!dom)continue;for(U x=S;x;x&=x-1){int v=low(x);if(in[v]&S)I|=1u<<v;}
 if(k<o.g){o.g=k;o.i=-1;o.p=-1;sets.clear();}o.p=max(o.p,pc(P));if(pc(I)>o.i){o.i=pc(I);sets.clear();}if(pc(I)==o.i)sets.push_back({S,P});}
 for(auto [S,P]:sets){assert(2*pc(P)>=o.g);for(U x=S&~P;x;x&=x-1){int r=low(x);assert(!(in[r]&S));bool found=false;for(U z=S;z;z&=z-1){int v=low(z);if((in[v]&S)==(1u<<r)){assert(P>>v&1);found=true;}}assert(found);}o.opt++;}return o;}
int main(){uint64_t total=0,opt=0;for(int n=0;n<=5;n++){uint64_t count=0;U m=1u<<(n*(n-1));for(U a=0;a<m;a++){vector<U> in(n);int b=0;for(int v=0;v<n;v++)for(int u=0;u<n;u++)if(u!=v){if(a>>b&1)in[v]|=1u<<u;b++;}if(any_of(in.begin(),in.end(),[](U x){return !x;}))continue;auto o=check(in);count++;opt+=o.opt;}total+=count;cout<<"n="<<n<<" source-free digraphs="<<count<<endl;}
 mt19937 rng(120782);uint64_t random=0;for(int n=6;n<=12;n++)for(int trial=0;trial<1000;trial++){vector<U>in(n);int d=1+rng()%(n-1);for(int v=0;v<n;v++){for(int u=0;u<n;u++)if(u!=v&&int(rng()%(n-1))<d)in[v]|=1u<<u;if(!in[v])in[v]|=1u<<((v+1+rng()%(n-1))%n);}auto o=check(in);random++;opt+=o.opt;}
 for(int k=1;k<=4;k++){vector<U>in(3*k);for(int i=0;i<k;i++)for(int j=0;j<3;j++)in[3*i+j]=1u<<(3*i+(j+2)%3);auto o=check(in);assert(o.g==2*k&&o.p==k);}
 cout<<"PASS "<<total<<" exhaustive + "<<random<<" random; "<<opt<<" internally maximal minimum sets; 4 sharp disjoint triangle examples"<<endl;}
