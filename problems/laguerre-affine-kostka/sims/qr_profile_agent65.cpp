#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <limits>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using Vec=array<int,6>;
struct Term { Vec b{}; int64_t v;};
struct Transition {Vec d{};vector<Term> terms;};
struct Edge{uint32_t dst;int64_t v;};
int w, N;
uint64_t code(const Vec &a){uint64_t x=0;for(int i=w-1;i>=0;i--)x=(x<<8)|a[i];return x;}
vector<Vec> states;
vector<uint32_t> layers;
unordered_map<uint64_t,uint32_t> idx;
void comp(Vec &a,int i,int left){if(i==w-1){a[i]=left;idx[code(a)]=states.size();states.push_back(a);return;}for(a[i]=0;a[i]<=left;a[i]++)comp(a,i+1,left-a[i]);}
int64_t C[256][7];
int main(int argc,char**argv){
 if(argc!=5){cerr<<"usage qr_cert W N TRANSITION_DIRECTORY empty|single|pairs\n";return 1;}
 w=stoi(argv[1]); string base=argv[3],mode=argv[4];int m=(mode=="empty"?0:mode=="single"?1:mode=="pairs"?2:-1);
 N=stoi(argv[2])+m; if(w<3||w>6||m<0||N>100||N<=m)throw runtime_error("invalid parameters");
 for(int n=0;n<256;n++){C[n][0]=1;for(int k=1;k<=6&&k<=n;k++)C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}
 Vec a{};for(int n=0;n<=N;n++){comp(a,0,n);layers.push_back(states.size());}
 vector<vector<Transition>> tr(w+1);
 for(int r=3;r<=w;r++){
  ifstream f(base+"/qr_"+to_string(w)+"_"+to_string(r)+".txt");int n;f>>n;if(!f)throw runtime_error("missing transitions");
  while(n--){Transition t;for(int i=0;i<w;i++)f>>t.d[i];int k;f>>k;while(k--){Term s;int sum=0;for(int i=0;i<w;i++){f>>s.b[i];if(s.b[i]<0||s.b[i]>r)throw runtime_error("bad derivative exponent");sum+=s.b[i];}f>>s.v;if(sum>r||!f)throw runtime_error("bad transition file");t.terms.push_back(s);}tr[r].push_back(t);}
 }
 // Store transitions in compressed sparse rows. Only states of size <=N-1 are needed.
 vector<vector<Edge>> ed(w+1);vector<vector<uint32_t>> off(w+1);
 for(int r=3;r<=w;r++){
  auto& E=ed[r];auto& O=off[r];O.reserve(layers[N-1]+1);
  for(uint32_t j=0;j<layers[N-1];j++){
   O.push_back(E.size());const auto &a=states[j];
   for(auto &t:tr[r]){
    __int128 v128=0;for(auto &s:t.terms){__int128 p=s.v;for(int i=0;i<w&&p;i++){if(s.b[i]>a[i]){p=0;break;}p*=C[a[i]][s.b[i]];}v128+=p;}
    if(v128< -(__int128)numeric_limits<int64_t>::max() || v128>numeric_limits<int64_t>::max())throw runtime_error("transition overflow");int64_t v=(int64_t)v128;
    if(v){Vec b{};for(int i=0;i<w;i++){b[i]=a[i]+t.d[i];if(b[i]<0)throw runtime_error("negative target exponent");}auto it=idx.find(code(b));if(it==idx.end())throw runtime_error("target outside basis");E.push_back({it->second,v});}
   }
  }O.push_back(E.size());cerr<<"Q"<<r<<" edges "<<E.size()<<"\n";
 }
 // All unordered profiles of high marks: vector indexed by multiplicities 3..w.
 vector<Vec> cores;
 if(m==0)cores.push_back(Vec{});
 if(m==1)for(int c=2;c<w;c++){Vec a{};a[c-1]++;cores.push_back(a);}
 if(m==2)for(int c=2;c<w;c++)for(int d=c;d<w;d++){Vec a{};a[c-1]++;a[d-1]++;cores.push_back(a);}
 for(auto initial:cores){cout<<"CORE";for(int i=0;i<w;i++)for(int j=0;j<initial[i];j++)cout<<" "<<i+1;cout<<endl;map<Vec,vector<cpp_int>> prev,cur;prev[Vec{}].resize(layers[m]);prev[Vec{}][idx.at(code(initial))]=1;
 auto start=chrono::steady_clock::now();uint64_t totalProfiles=0,totalSlots=0;
 for(int n=1;n<=N-m;n++){
  for(auto &kv:prev){auto &profile=kv.first;
   int min_r=3;while(min_r<w && profile[min_r-3]==0)min_r++;
   // Every nonempty profile appears from a unique predecessor: remove its smallest mark.
   for(int r=3;r<=min_r;r++){
    Vec p=profile;p[r-3]++;
    vector<cpp_int> f(layers[n+m]);auto &P=kv.second;
    for(uint32_t j=0;j<P.size();j++)if(P[j]!=0){auto& a=P[j];
      for(uint32_t i=off[r][j];i<off[r][j+1];i++){
       auto e=ed[r][i];if(e.dst>=f.size())throw runtime_error("degree bound");
       if(e.v==1)f[e.dst]+=a;else if(e.v==-1)f[e.dst]-=a;else if(e.v>0)f[e.dst]+=a*e.v;else f[e.dst]-=a*(-e.v);
      }
    }
    for(uint32_t j=0;j<f.size();j++)if(f[j]<0){cerr<<"FAIL profile";for(int i=0;i<w-2;i++)cerr<<" "<<p[i];cerr<<" state";for(int i=0;i<w;i++)cerr<<" "<<states[j][i];cerr<<" value "<<f[j]<<"\n";return 2;}
    if(!cur.emplace(p,std::move(f)).second)throw runtime_error("duplicate profile");
   }
  }
  prev.swap(cur);cur.clear();
  uint64_t expected=1;for(int j=1;j<=w-3;j++)expected=expected*(n+j)/j;
  if(prev.size()!=expected)throw runtime_error("missing profiles");
  totalProfiles+=prev.size();totalSlots+=prev.size()*layers[n+m];
  cout<<"PASS width "<<w<<" N "<<n<<" profiles "<<prev.size()<<" states "<<layers[n+m]<<" cumulative_profiles "<<totalProfiles<<" cumulative_slots "<<totalSlots<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 }
}
