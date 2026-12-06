// Exact deletion + two-core-column reconstruction certificate, Agent92.
// g++ -O3 -std=c++17 golden_two_columns_agent92.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t; using L=int64_t; using H=uint64_t;
struct V { L a=0,b=0,c=0,d=0;
 V operator+(V v)const{return {a+v.a,b+v.b,c+v.c,d+v.d};}
 V operator-(V v)const{return {a-v.a,b-v.b,c-v.c,d-v.d};}
 bool operator==(V v)const{return a==v.a&&b==v.b&&c==v.c&&d==v.d;}
 V x()const{return {-d,a,b-3*d,c};}
 V invx()const{return {b,c-3*a,d,-a};}
};
constexpr H K0=0x9e3779b97f4a7c15ULL,K1=0xbf58476d1ce4e5b9ULL,K2=0x94d049bb133111ebULL,K3=0xd6e8feb86659fd93ULL;
H linear(V v){return H(v.a)*K0+H(v.b)*K1+H(v.c)*K2+H(v.d)*K3;}
H mix(H a){a^=a>>30;a*=K1;a^=a>>27;a*=K2;return a^(a>>31);}
int pc(U x){return __builtin_popcount(x);}
V B[28][28];
const array<U,27> A={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
bool clique(U s){for(int i=0;i<27;i++)if(s>>i&1)if((s&~(1u<<i)&~A[i])!=0)return false;return true;}
struct Stats{H cases=0,queries=0,probes=0,hash_hits=0,exact_hits=0;};
bool check_pair(int del,int i,int j,Stats &st){
 vector<int> ext,core;for(int u=0;u<27;u++)if(u!=del&&u!=i&&u!=j)(u<14?core:ext).push_back(u);
 U N=1u<<ext.size(),cap=N*4,mask=cap-1;vector<V> p(N),xp(N);vector<H> keys(N),need(N);vector<int> table(cap,-1);
 for(U s=0;s<N;s++){U t=0;for(U k=0;k<ext.size();k++)if(s>>k&1)t|=1u<<ext[k];if(!clique(t))continue;int d=0;for(int k:core)if((A[k]&t)==t)d++;p[s]=B[pc(s)][d];}
 for(U b=1;b<N;b<<=1)for(U s=0;s<N;s++)if(s&b)p[s]=p[s]+p[s^b];
 V target=(V{}-p.back()).invx();
 for(U s=0;s<N;s++){keys[s]=linear(p[s]);xp[s]=p[s].x();need[s]=linear(target)-linear(xp[s]);U h=mix(keys[s])&mask;while(table[h]>=0)h=(h+1)&mask;table[h]=s;}
 st.cases++;
 for(U a=0;a<N;a++)for(U c=a;;c=(c-1)&a){H k=need[c]-keys[a];U h=mix(k)&mask;st.queries++;
  while(table[h]>=0){U b=table[h];st.probes++;if(keys[b]==k){st.hash_hits++;if((a&b)==c&&a<=b&&p[a]+p[b]+xp[c]==target){st.exact_hits++;cerr<<"witness "<<del<<" "<<i<<" "<<j<<" "<<a<<" "<<b<<"\n";return false;}}h=(h+1)&mask;}if(!c)break;}
 return true;
}
int main(int argc,char **argv){
 B[0][0]={1,0,0,0};for(int p=1;p<28;p++)B[0][p]=B[0][p-1]+B[0][p-1].x();for(int j=1;j<28;j++)for(int p=0;p+j<28;p++)B[j][p]=B[j-1][p].x();
 for(int i=0;i<27;i++){assert(!(A[i]>>i&1));assert(A[i]<(1u<<27));for(int j=0;j<27;j++)assert((A[i]>>j&1)==(A[j]>>i&1));}assert(clique((1u<<14)-1));
 int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):27;assert(0<=start&&start<=end&&end<=27);Stats st;
 for(int d=start;d<end;d++)for(int i=0;i<14;i++)if(i!=d)for(int j=i+1;j<14;j++)if(j!=d)if(!check_pair(d,i,j,st))return 1;
 cout<<"EXHAUST PASS cases="<<st.cases<<" queries="<<st.queries<<" probes="<<st.probes<<" hash_hits="<<st.hash_hits<<" exact_hits="<<st.exact_hits<<"\n";
 if(start==0&&end==27)assert(st.cases==2275&&st.queries==2369695419ULL&&st.hash_hits==0&&st.exact_hits==0);
}
