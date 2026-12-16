// Exact R_7 inducibility certificate: g++ -O3 -std=c++17 ... -o checkR7
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
constexpr int n=7,e=21,M=1<<e,s=5,er=10;
void req(bool v,const char* msg){if(!v)throw runtime_error(msg);}
int edge(int k,int a,int b){return a*(2*k-1-a)/2+b-a-1;}
int arc(int k,int m,int a,int b){req(a!=b,"loop");return a<b?((m>>edge(k,a,b))&1):1-((m>>edge(k,b,a))&1);}
struct Row{int m;cpp_int w;array<int,32> f{};};
struct H{int m,y;};
struct P{array<int,e> from;int inv=0;};
using Perm=array<int,s>;
struct Match{Perm p;const vector<int>* ids;};
vector<int> byType[1<<er];vector<Match> matches[1<<er];
vector<H> reps(){
 int carousel=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(v-u<=3)carousel|=1<<edge(n,u,v);
 array<int,n> p{};for(int u=0;u<n;u++)p[u]=u;vector<P> ps;
 do{P q{};int k=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,k++){
  int a=p[u],z=p[v];if(a>z){swap(a,z);q.inv|=1<<k;}q.from[k]=edge(n,a,z);
 }ps.push_back(q);}while(next_permutation(p.begin(),p.end()));
 auto relabel=[](int m,const P&q){int mm=q.inv;for(int k=0;k<e;k++)mm^=((m>>q.from[k])&1)<<k;return mm;};
 vector<uint8_t> isR(M),seen(M);for(auto&q:ps)isR[relabel(carousel,q)]=1;
 req(count(isR.begin(),isR.end(),uint8_t(1))==720,"R7 labelled count");
 req(isR[carousel^(M-1)],"reversal invariance R7");
 // R7 has no proper homogeneous subset of size 2..6; used only for weighted extension.
 for(int S=1;S<127;S++)if(__builtin_popcount(unsigned(S))>=2){bool hom=true;
  for(int v=0;v<n;v++)if(!(S>>v&1)){int first=-1;for(int u=0;u<n;u++)if(S>>u&1){int z=arc(n,carousel,u,v);if(first<0)first=z;else if(first!=z)hom=false;}}
  req(!hom,"R7 module");
 }
 vector<H> hs;int ct=0;
 for(int m=0;m<M;m++)if(!seen[m]){
  for(auto&q:ps){int mm=relabel(m,q);seen[mm]=seen[mm^(M-1)]=1;}
  hs.push_back({m,1-64*int(isR[m])});ct+=isR[m];
 }
 req(hs.size()==272&&ct==1,"representative counts");
 req(all_of(seen.begin(),seen.end(),[](int a){return a==1;}),"orbit coverage");return hs;
}
void prepareMatches(){
 Perm p{};for(int u=0;u<s;u++)p[u]=u;vector<Perm> allp;
 do{allp.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int rm=0;rm<(1<<er);rm++)for(auto&p:allp){
  int mm=0,k=0;for(int u=0;u<s;u++)for(int v=u+1;v<s;v++,k++)mm|=arc(s,rm,p[u],p[v])<<k;
  if(!byType[mm].empty())matches[rm].push_back({p,&byType[mm]});
 }
}
vector<int> coeff(const H&h,const vector<Row>&rs){
 vector<int>a(rs.size());
 for(int rev=0;rev<2;rev++){
  int m=h.m^(rev?(M-1):0);
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
   Perm root{};int z=0;for(int w=0;w<n;w++)if(w!=u&&w!=v)root[z++]=w;
   int rm=0,k=0;for(int i=0;i<s;i++)for(int j=i+1;j<s;j++,k++)rm|=arc(n,m,root[i],root[j])<<k;
   for(auto &mt:matches[rm]){int i=0,j=0;for(int w:mt.p){i=2*i+arc(n,m,root[w],u);j=2*j+arc(n,m,root[w],v);}
    for(int r:*mt.ids)a[r]+=2*rs[r].f[i]*rs[r].f[j];}
  }
 }
 return a;
}
int main(int argc,char**argv){try{
 ifstream f(argc>1?argv[1]:"carousel7_certificate_agent5.txt");req(bool(f),"open certificate");
 int k;cpp_int D;f>>k>>D;req(k==44&&D>0,"header");vector<Row> rs(k);const string alpha="0123456789ABCDEFGHIJKLMNOPQRSTUV";
 cpp_int bound=0;
 for(int i=0;i<k;i++){string a;f>>rs[i].m>>rs[i].w>>a;req(bool(f)&&rs[i].m>=0&&rs[i].m<1024&&rs[i].w>0&&a.size()%2==0,"row format");
  int mx=0;for(size_t j=0;j<a.size();j+=2){auto ix=alpha.find(a[j]);int v=int(a[j+1])-'i';req(ix<32&&v!=0&&v>=-8&&v<=8&&rs[i].f[ix]==0,"flag encoding");rs[i].f[ix]=v;mx=max(mx,abs(v));}
  byType[rs[i].m].push_back(i);bound+=rs[i].w*mx*mx;
 }
 auto hs=reps();prepareMatches();int tight=0;cpp_int mn=0;
 for(size_t j=0;j<hs.size();j++){auto a=coeff(hs[j],rs);cpp_int slack=D*hs[j].y;for(int i=0;i<k;i++)if(a[i])slack-=rs[i].w*a[i];
  if(slack<0){cerr<<"negative slack at representative "<<j<<" "<<slack<<'\n';return 1;}
  if(slack==0)tight++;if(j==0||slack<mn)mn=slack;
 }
 cout<<"PASS "<<hs.size()<<" representatives; all "<<M<<" orientation masks covered; R7 isomorphism and module checks PASS; "<<k<<" positive rational squares; tight "<<tight<<"; min slack "<<mn<<"\nD="<<D<<"\nsum weight*maxflag^2 numerator="<<bound<<'\n';
}catch(const exception&e){cerr<<e.what()<<'\n';return 1;}}
