// Exhaustive signed lifts; unsigned hash is only a necessary filter.
// All matching masks are checked by exact integer coefficient sums.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <sstream>
#include <string>
#include <vector>
using namespace std; using U=uint64_t;
struct Item{U value; uint32_t mask;};
vector<Item> sums(const vector<U>& h){
 size_t n=size_t(1)<<h.size();vector<Item> a(n);U cur=0;for(U x:h)cur+=x;a[0]={cur,0};
 for(size_t m=1;m<n;m++){int j=__builtin_ctzll(m);uint32_t g=uint32_t(m^(m>>1));if(g>>j&1)cur-=2*h[j];else cur+=2*h[j];a[m]={cur,g};}return a;
}
struct Stat{uint64_t pairs=0,assignments=0,hashhits=0,solutions=0,nonsep=0;};
int main(int argc,char**argv){
 assert(argc>=2);U pow[64];pow[0]=1;for(int e=1;e<64;e++)pow[e]=pow[e-1]*U(0x9e3779b97f4a7c15ULL);
 map<int,Stat> stats;int lastk=0;
 for(int fi=1;fi<argc;fi++){
 ifstream f(argv[fi]);assert(f);string line;
 while(getline(f,line)){if(line.empty()||line[0]!='C')continue;istringstream ss(line);char c;int k;U um,vm;ss>>c>>k>>um>>vm;assert(um&&vm&&!(um&vm)&&um<vm&&vm<(U(1)<<k));int L=k+1;auto& st=stats[k];st.pairs++;
 if(__builtin_popcountll(um)>__builtin_popcountll(vm))swap(um,vm);
 vector<int>I,J;for(int i=1;i<=k;i++){if(um>>(i-1)&1)I.push_back(i);if(vm>>(i-1)&1)J.push_back(i);}int a=I.size(),b=J.size();assert(a<=b);
 vector<vector<U>> H(a,vector<U>(b));
 for(int i=0;i<a;i++)for(int j=0;j<b;j++){int x=min(I[i],J[j]),y=max(I[i],J[j]);H[i][j]=pow[y-x]+pow[y+1]-pow[x+y]-pow[x+y+1]-pow[L-x]-pow[L+1]+pow[L+x]+pow[L+x+1];}
 vector<U> col(b);for(int i=0;i<a;i++)for(int j=0;j<b;j++)col[j]+=H[i][j];
 uint32_t ug=0;for(uint32_t s=0;s<(1u<<(a-1));s++){
 if(s){int i=1+__builtin_ctz(s);ug=s^(s>>1);for(int j=0;j<b;j++)if(ug>>(i-1)&1)col[j]-=2*H[i][j];else col[j]+=2*H[i][j];}
 st.assignments++;
 int n=(b-1)/2;vector<U> h1(col.begin()+1,col.begin()+1+n),h2(col.begin()+1+n,col.end());auto A=sums(h1),B=sums(h2);
 sort(A.begin(),A.end(),[](auto x,auto y){return x.value<y.value;});
 for(auto rb:B){U target=U(0)-col[0]-rb.value;auto it=lower_bound(A.begin(),A.end(),target,[](const Item& x,U y){return x.value<y;});for(;it!=A.end()&&it->value==target;++it){
 st.hashhits++;uint32_t vg=it->mask|(rb.mask<<n);array<int,64> W{},K{};
 for(int i=0;i<a;i++)for(int j=0;j<b;j++){int sign=(i&&((ug>>(i-1))&1)?-1:1)*(j&&((vg>>(j-1))&1)?-1:1);int x=min(I[i],J[j]),y=max(I[i],J[j]);W[y-x]+=sign;W[y+1]+=sign;W[x+y]-=sign;W[x+y+1]-=sign;W[L-x]-=sign;W[L+1]-=sign;W[L+x]+=sign;W[L+x+1]+=sign;K[y]+=sign;K[x+y]-=sign;K[L]-=sign;K[L+x]+=sign;}
 if(any_of(W.begin(),W.end(),[](int z){return z!=0;}))continue;st.solutions++;
 if(any_of(K.begin(),K.end(),[](int z){return z!=0;})){st.nonsep++;if(st.nonsep<=10)cout<<"N "<<k<<" "<<um<<" "<<vm<<" "<<ug<<" "<<vg<<"\n";}
 }}
 }
 }
 }
 for(auto [k,s]:stats)cout<<"S "<<k<<" pairs="<<s.pairs<<" assignments="<<s.assignments<<" hashhits="<<s.hashhits<<" solutions="<<s.solutions<<" nonsep="<<s.nonsep<<"\n";
}
