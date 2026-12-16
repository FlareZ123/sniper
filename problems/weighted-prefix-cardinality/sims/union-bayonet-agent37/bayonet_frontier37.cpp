#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std; using U=unsigned __int128; using LL=long long;
U power(U a,int n){U z=1;while(n--)z*=a;return z;}
// Exact comparison of a*b and c*d, with a,c 128-bit and b,d 64-bit.
pair<U,U> mul192(U a,uint64_t b){U lo=U(uint64_t(a))*b,hi=(a>>64)*b,r=lo+(hi<<64);return {(hi>>64)+(r<lo),r};}
bool product_less(U a,uint64_t b,U c,uint64_t d){return mul192(a,b)<mul192(c,d);}
bool ud(const vector<string>&C){set<string> active,seen;
 for(const auto&x:C)for(const auto&y:C)if(x!=y&&y.rfind(x,0)==0)active.insert(y.substr(x.size()));
 while(!active.empty()){if(active.count(""))return false;for(const auto&s:seen)active.erase(s);if(active.empty())return true;seen.insert(active.begin(),active.end());set<string>next;
  for(const auto&v:active)for(const auto&w:C){if(v.rfind(w,0)==0)next.insert(v.substr(w.size()));if(w.rfind(v,0)==0)next.insert(w.substr(v.size()));}active.swap(next);}
 return true;
}
int encode(const string&s){int x=1;for(char c:s)x=2*x+(c=='b');return x;}
string decode(int x){string s;while(x>1){s.push_back(x&1?'b':'a');x>>=1;}reverse(s.begin(),s.end());return s;}
struct SPState {vector<int>C,R;};
struct IncrementalSP {
 vector<unsigned> cm,rm;unsigned stamp=0;
 IncrementalSP():cm(1<<18),rm(1<<18){}
 static int length(int x){return 31-__builtin_clz(unsigned(x));}
 static int quotient(int u,int v){int a=length(u),b=length(v);if(a>b||(v>>(b-a))!=u)return 0;int d=b-a;return (1<<d)|(v&((1<<d)-1));}
 bool extend(const SPState&old,int w,SPState&out){
  if(++stamp==0){fill(cm.begin(),cm.end(),0);fill(rm.begin(),rm.end(),0);++stamp;}
  for(int c:old.C)cm[c]=stamp;if(cm[w]==stamp)return false;cm[w]=stamp;
  for(int r:old.R)rm[r]=stamp;if(rm[w]==stamp)return false;
  out.C=old.C;out.C.push_back(w);out.R=old.R;
  auto add=[&](int r){if(!r)return true;if(r==1||cm[r]==stamp)return false;if(rm[r]!=stamp){rm[r]=stamp;out.R.push_back(r);}return true;};
  for(int c:old.C)if(!add(quotient(c,w))||!add(quotient(w,c)))return false;
  for(int r:old.R)if(!add(quotient(r,w))||!add(quotient(w,r)))return false;
  for(size_t i=old.R.size();i<out.R.size();i++){int r=out.R[i];for(int c:out.C)if(!add(quotient(r,c))||!add(quotient(c,r)))return false;}
  return true;
 }
};
struct Counts {LL events=0,fixed=0,nodes=0,fast=0,scalar=0,sp=0;};
constexpr int NF=16;
const array<pair<int,int>,NF> FAST={{{1,2},{1,3},{3,4},{4,5},{9,10},{19,20},{31,32},{63,64},{127,128},{2,5},{3,5},{7,10},{3,10},{1,10},{15,16},{5,6}}};
struct Census {
 int g,k,K,L,R,h,hmin,hmax;bool smallcut,canonicalgap;Counts count;array<int,20>m{},c{};array<LL,20>p3{},W{};
 array<array<U,20>,NF>V{},pure{},low{};array<array<int,20>,NF>mins{};array<U,NF>maxes{};
 vector<pair<int,int>> biases;vector<string> survivor;
 IncrementalSP spengine;
 Census(int gg,bool cut,int hlo=0,int hhi=17,bool gap=false):g(gg),hmin(hlo),hmax(hhi),smallcut(cut),canonicalgap(gap){p3[0]=1;for(int j=1;j<20;j++)p3[j]=p3[j-1]*3;
  for(int d:{4,5,7,10,16,32,64,128})for(int a=1;a<d;a++)if(gcd(a,d)==1)biases.push_back({a,d});}
 void tables(){K=max(k,g);for(int j=2;j<=k;j++)W[j]=(1LL<<(j-1))*p3[k-j];
  for(int i=0;i<NF;i++){auto[a,d]=FAST[i];int b=d-a;maxes[i]=power(d,K)-(g?power(b,g)*power(d,K-g):0);
   for(int j=0;j<=k;j++)pure[i][j]=power(a,j)*power(d,K-j);
   for(int j=1;j<=k;j++)low[i][j]=U(a)*power(b,j-1)*power(d,K-j);
   for(int j=2;j<=k;j++){V[i][j]=power(a,j-1)*b*power(d,K-j);mins[i][j]=j==2?2:(3*a>=2*d?3:j);}}}
 bool allbias(){for(auto[a,d]:biases){int b=d-a;U mass=(h?power(a,h)*power(d,K-h):0)+(g?power(b,g)*power(d,K-g):0),cap=power(d,K);
   for(int j=2;j<=k;j++)mass+=(U(m[j])*a*power(b,j-1)+U(c[j])*power(a,j-1)*b)*power(d,K-j);
   if(mass>cap)return false;}return true;}
 LL choose(int n,int r){LL z=1;for(int i=1;i<=r;i++)z=z*(n-i+1)/i;return z;}
 bool literal(){SPState initial;if(g)initial.C.push_back(encode(string(g,'b')));if(h)initial.C.push_back(encode(string(h,'a')));
  vector<pair<int,vector<int>>>groups;
  for(int j=2;j<=k;j++){if(m[j]){vector<int>pool;for(int i=0;i<j;i++)pool.push_back(encode(string(i,'b')+"a"+string(j-1-i,'b')));groups.push_back({m[j],pool});}
   if(c[j]){vector<int>pool;for(int i=0;i<j;i++)pool.push_back(encode(string(i,'a')+"b"+string(j-1-i,'a')));groups.push_back({c[j],pool});}}
  stable_sort(groups.begin(),groups.end(),[&](const auto&a,const auto&b){auto ka=pair(choose(a.second.size(),a.first),a.second.size()),kb=pair(choose(b.second.size(),b.first),b.second.size());return ka<kb;});
  function<bool(int,const SPState&)>dfs=[&](int gi,const SPState&state){if(gi==int(groups.size())){for(int w:state.C)survivor.push_back(decode(w));return true;}auto&[n,pool]=groups[gi];
   function<bool(int,int,const SPState&)>comb=[&](int start,int left,const SPState&cur){if(!left)return dfs(gi+1,cur);
    for(int q=start;q<=int(pool.size())-left;q++){count.sp++;SPState next;if(spengine.extend(cur,pool[q],next)&&comb(q+1,left-1,next))return true;}return false;};
   return comb(0,n,state);};return dfs(0,initial);}
 bool high(int j,LL t,const array<U,NF>&budgets,int cap){count.nodes++;
  if(j<3){if(t!=0)return false;count.fast++;if(!allbias())return false;count.scalar++;return literal();}
  if(t<0||cap<0)return false;uint64_t total=t*p3[k-j];
  for(int i=0;i<NF;i++){int ell=mins[i][j];if(product_less(budgets[i],W[ell],V[i][ell],total))return false;}
  LL v=1LL<<(j-1);int top=min({j,int(t/v),cap});for(int i=0;i<NF;i++){U z=budgets[i]/V[i][j];if(z<U(top))top=int(z);}
  int inv=(j-1)%2?2:1,first=(t*inv)%3;
  for(int n=first;n<=top;n+=3){c[j]=n;array<U,NF>next;for(int i=0;i<NF;i++)next[i]=budgets[i]-U(n)*V[i][j];if(high(j-1,(t-v*n)/3,next,cap-n))return true;}c[j]=0;return false;
 }
 bool fixed(){if(m[2]>2)return false;int cap=h?h-m[2]-int(g==1):k*(k+1)/2;if(cap<0)return false;
  LL t=p3[k]-R-(g&&g<=k?p3[k-g]:0)-(h?(1LL<<h)*p3[k-h]:0);for(int j=2;j<=k;j++)t-=2*m[j]*p3[k-j];if(t<0||t%4)return false;
  array<U,NF> budgets;for(int i=0;i<NF;i++){U v=h?pure[i][h]:0;for(int j=2;j<=k;j++)v+=U(m[j])*low[i][j];if(v>maxes[i])return false;budgets[i]=maxes[i]-v;}
  count.fixed++;return high(k,t,budgets,cap);}
 bool lows(int start,int left){if(!left)return fixed();for(int j=start;j<=k;j++){if(m[j]>=j)continue;m[j]++;if(lows(j,left-1))return true;m[j]--;}return false;}
 bool profiles(){for(h=hmin;h<=min(k,hmax);h++){if((canonicalgap||(smallcut&&k>=12))&&h>=1&&h<=4)continue;int n=L-int(h==1);if(n<0)continue;m.fill(0);c.fill(0);if(lows(2,n))return true;}return false;}
 bool excluded_event(){
  if(canonicalgap){const U num=38990111641600000ULL,den=U(1353418335936570773ULL)*10000+9691;if(U(R)*den<U(p3[k])*num)return true;}
  if(!g||k<g)return false;U r=R,v=p3[k],pg=p3[g];if(U(g*(g-L))*v>r*81*(pg-1)*(pg-1))return true;
  if((g==2||g==3||g==5||g==7||g==11||g==13)&&v>r*162*(pg-1))return true;
  if(L==0&&v>r*2916)return true;if(L*L<g&&v>r*6*power(3,L*L+8))return true;return false;}
 void report(string status,double secs){cout<<"{\"status\":\""<<status<<"\",\"g\":"<<g<<",\"k\":"<<k<<",\"hmin\":"<<hmin<<",\"hmax\":"<<hmax<<",\"small_h_cut\":"<<(smallcut?"true":"false")<<",\"canonical_gap\":"<<(canonicalgap?"true":"false")<<",\"events\":"<<count.events<<",\"fixed\":"<<count.fixed<<",\"nodes\":"<<count.nodes<<",\"fast\":"<<count.fast<<",\"scalar\":"<<count.scalar<<",\"SP\":"<<count.sp<<",\"seconds\":"<<secs;
  if(!survivor.empty()){cout<<",\"words\":[";for(size_t i=0;i<survivor.size();i++){if(i)cout<<',';cout<<'"'<<survivor[i]<<'"';}cout<<']';}cout<<'}'<<endl;if(!cout)exit(3);}
 bool run(int end){auto begin=chrono::steady_clock::now();for(k=2;k<=end;k++){tables();int lim=g?min(g,k):k;for(L=0;L<max(0,lim-1);L++){int U0=lim-L,u0=!g||k<g;for(int T=U0%2;T<U0;T+=2){R=u0+2*T;if(!R||(g&&k>=g&&T==0)||excluded_event())continue;count.events++;if(profiles()){report("SURVIVOR",chrono::duration<double>(chrono::steady_clock::now()-begin).count());return false;}}}report("depth",chrono::duration<double>(chrono::steady_clock::now()-begin).count());}
  k=end;report("EXCLUDED",chrono::duration<double>(chrono::steady_clock::now()-begin).count());return true;}
};
int main(int argc,char**argv){
 if(argc>1&&string(argv[1])=="--check-sp") {IncrementalSP inc;mt19937 rng(37004);int trials=0;
  for(int z=0;z<10000;z++){SPState cur;vector<string>C;for(int j=0;j<20;j++){int n=1+rng()%8,w=(1<<n)+(rng()%(1<<n));string s=decode(w);if(find(C.begin(),C.end(),s)!=C.end())continue;vector<string>D=C;D.push_back(s);SPState next;bool a=inc.extend(cur,w,next),b=ud(D);if(a!=b){cerr<<"SP mismatch"<<endl;return 3;}trials++;if(a){cur=next;C=D;}}}
  cout<<"{\"incremental_SP_crosschecks\":"<<trials<<",\"status\":\"PASS\"}"<<endl;return 0;}
 int g=argc>1?atoi(argv[1]):8,kmax=argc>2?atoi(argv[2]):16;bool cut=argc<=3||string(argv[3])!="--no-small-h-cut";int hlo=argc>4?atoi(argv[4]):0,hhi=argc>5?atoi(argv[5]):17;bool gap=argc>6&&string(argv[6])=="--canonical-gap";if(g<0||g>17||kmax>17||kmax<2||hlo<0||hhi>17||hlo>hhi||(gap&&g>0&&g<8))return 2;Census c(g,cut,hlo,hhi,gap);return c.run(kmax)?0:1;}
