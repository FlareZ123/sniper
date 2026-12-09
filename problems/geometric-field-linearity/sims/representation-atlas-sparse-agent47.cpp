#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <random>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
// Exact enumeration of normalized defining subspaces from the finite projective
// support itself. GF(2^n), binary base; target E-linear examples generated below.
int n,Q,N,poly,d,m,k,b; vector<int> inv,E,basis,vals;
vector<uint32_t> logs,exps; vector<char> inL; vector<int> Lf;
uint64_t nodes[64]={},leaves=0,matched=0,mixed=0,targets=0; int targetClosure;
mt19937_64 rng(0x47c10a5eULL);
int rawmul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&Q)a^=poly;}return c;}
int mul(int a,int b){if(!a||!b)return 0;return exps[logs[a]+logs[b]];}
int smul(int a,int v){return mul(a,v&(Q-1))|(mul(a,v>>n)<<n);}
int slope(int v){int x=v&(Q-1),y=v>>n;return y?mul(x,inv[y]):Q;}
vector<int> binary_span(const vector<int>&bs){vector<int> res{0};for(int v:bs){int z=res.size();for(int i=0;i<z;i++)res.push_back(res[i]^v);}sort(res.begin(),res.end());res.erase(unique(res.begin(),res.end()),res.end());return res;}
void printvec(int v){cout<<"("<<(v&(Q-1))<<","<<(v>>n)<<")";}
vector<int> extend_allowed(const vector<int>&a,int v){vector<int> r;r.reserve(a.size());for(int x:a)if(binary_search(a.begin(),a.end(),x^v))r.push_back(x);return r;}
vector<int> build_candidates(){vector<int> s{0};
 for(int x:Lf)for(int y:Lf)if(x!=y){int den=inv[x^y];s.push_back(mul(x,den)|(den<<n));}
 for(int l:Lf)if(l){int c=inv[l];for(int x:Lf)s.push_back(mul(c,x));}
 sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());return s;
}
void inspect(const vector<int>&a,const vector<int>&wb){
 ++leaves;vector<char> found(Q+1,0);int num=0;for(int u:vals)if(u){int p=slope(u);assert(inL[p]);if(!found[p]){found[p]=1;++num;}}
 if(num!=(int)Lf.size()+1)return;++matched;
 int s=a.size();assert(has_single_bit((unsigned)s));
 if(s!=targetClosure){++mixed;cout<<"MIXED n="<<n<<" d="<<d<<" m="<<m<<" b="<<b<<" L size="<<Lf.size()+1<<" targetC="<<targetClosure<<" Csize="<<s<<" W basis=";for(int v:wb){printvec(v);cout<<" ";}cout<<" U basis=";for(int v:basis){printvec(v);cout<<" ";}cout<<"\nL=";for(int i:Lf)cout<<i<<",";cout<<Q<<"\n";cout.flush();exit(10);}
}
void dfs(const vector<int>&a,int last,int ored,const vector<int>&wb){
 int rank=basis.size();++nodes[rank];if(rank==k){inspect(a,wb);return;}
 if((int)a.size()<(1<<k))return;
 int pmax=2*n-(k-rank);
 for(int v:a){if(!v)continue;int p=countr_zero((unsigned)v);if(p<=last||p>pmax||(ored&(1<<p)))continue;
  auto aa=extend_allowed(a,v);if((int)aa.size()<(1<<k))continue;
  basis.push_back(v);int z=vals.size();for(int i=0;i<z;i++)vals.push_back(vals[i]^v);
  dfs(aa,p,ored|v,wb);vals.resize(z);basis.pop_back();
 }
}
void initfield(){
 int prim=0;logs.assign(Q,0);exps.resize(2*(Q-1));
 for(int g=2;g<Q;g++){int a=1,j=0;do{exps[j++]=a;a=rawmul(a,g);}while(a!=1&&a&&j<Q-1);if(j==Q-1&&a==1){prim=g;break;}}
 assert(prim);for(int j=0;j<Q-1;j++){logs[exps[j]]=j;exps[j+Q-1]=exps[j];}
 inv.assign(Q,0);for(int a=1;a<Q;a++)inv[a]=exps[Q-1-logs[a]];
 int fieldsize=1<<d;E={0};for(int j=0;j<fieldsize-1;j++)E.push_back(exps[j*((Q-1)/(fieldsize-1))]);assert((Q-1)%(fieldsize-1)==0);
}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):10;d=argc>2?atoi(argv[2]):2;m=argc>3?atoi(argv[3]):3;int trials=argc>4?atoi(argv[4]):1000;assert(n>=3&&n<=15&&d>=1&&n%d==0&&m>=2&&d*m<31);Q=1<<n;N=Q*Q;int polys[]={0,3,7,11,19,37,67,131,285,529,1033,2053,4179,8219,17475,32771,65581};poly=polys[n];initfield();
 set<vector<int>> seen;
 for(int trial=0;trial<trials;trial++){
  vector<int> wb{1,1<<n};for(int i=2;i<m;i++)wb.push_back(rng()%N);
  vector<int> bs;
  int eg=E.size()>2?E[2]:1;for(int v:wb){int s=1;for(int j=0;j<d;j++){bs.push_back(smul(s,v));s=mul(s,eg);}}
  auto ws=binary_span(bs);if(ws.size()!=(1ull<<(d*m)))continue;
  inL.assign(Q+1,0);for(int w:ws)if(w)inL[slope(w)]=1;
  Lf.clear();for(int x=0;x<Q;x++)if(inL[x])Lf.push_back(x);assert(inL[Q]&&inL[0]);
  if(Lf.size()+1==Q+1)continue;
  if(!seen.insert(Lf).second)continue;++targets;
  b=bit_width((unsigned)Lf.size()+1)-1;k=b+1;
  if(k>=31)continue;
  auto candidates=build_candidates();auto wa=candidates;for(int v:bs)wa=extend_allowed(wa,v);targetClosure=wa.size();assert(targetClosure>=ws.size()&&has_single_bit((unsigned)targetClosure));
  uint64_t l0=leaves,m0=matched;auto a=extend_allowed(candidates,1);basis={1};vals={0,1};auto t=chrono::steady_clock::now();dfs(a,0,1,wb);double dt=chrono::duration<double>(chrono::steady_clock::now()-t).count();
  cout<<"target="<<targets<<" trial="<<trial<<" L="<<Lf.size()+1<<" candidates="<<candidates.size()<<" initial="<<a.size()<<" C="<<targetClosure<<" leaves="<<leaves-l0<<" exact="<<matched-m0<<" sec="<<dt<<"\n";cout.flush();
 }
 cout<<"PASS targets="<<targets<<" leaves="<<leaves<<" exact="<<matched<<" mixed="<<mixed<<" nodes=";for(int j=1;j<=k;j++)cout<<nodes[j]<<",";cout<<"\n";
}
