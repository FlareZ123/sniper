#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t; using W=__uint128_t;
constexpr U SCALE=1ULL<<60;
struct Group {int p,d; cpp_int c; vector<int> h; vector<U> low;};
bool prime(int x){if(x<2)return false;for(int y=2;y*y<=x;y++)if(x%y==0)return false;return true;}
int inv(int a,int p){for(int i=1;i<p;i++)if(a*i%p==1)return i;abort();}
int mod(const cpp_int& x,int p){return (x%p).convert_to<int>();}
cpp_int lcm_to(int n){cpp_int L=1;for(int p=2;p<=n;p++)if(prime(p)){int v=p;while(v<=n/p)v*=p;L*=v;}return L;}
int small_lcm(int n){int d=1;for(int i=2;i<=n;i++)d=lcm(d,i);return d;}
vector<Group> groups(int n,const cpp_int& L){vector<Group> g;for(int p=n;p*p>n;p--)if(prime(p)){int d=small_lcm(n/p);if(d>n)continue;cpp_int c=L/(p*d);int ci=inv(mod(c,p),p);vector<int> ds(p,INT_MAX);priority_queue<pair<int,int>,vector<pair<int,int>>,greater<pair<int,int>>> H;ds[0]=0;H.push({0,0});while(!H.empty()){auto [dist,a]=H.top();H.pop();if(dist!=ds[a])continue;for(int j=1;j<=n/p;j++){int w=d/j,b=(a+w)%p;if(dist+w<ds[b]){ds[b]=dist+w;H.push({dist+w,b});}}}Group G{p,d,c,vector<int>(p),vector<U>(p)};for(int r=0;r<p;r++){G.h[r]=ds[(p-(r*ci)%p)%p];assert(G.h[r]!=INT_MAX);G.low[r]=(W(SCALE)*G.h[r])/(p*d);}g.push_back(move(G));}return g;}
void shift_or(vector<U>& bits,U shift,U D){U words=shift/64,sh=shift%64;for(U i=bits.size();i-->words;){U x=bits[i-words]<<sh;if(sh&&i>words)x|=bits[i-words-1]>>(64-sh);bits[i]|=x;}if(D%64)bits.back()&=(1ULL<<(D%64))-1;}
vector<U> smooth_bits(int n,U D,const vector<Group>& gs){vector<U> a((D+63)/64);a[0]=1;for(int x=2;x<=n;x++){bool smooth=true;for(auto& G:gs)if(x%G.p==0){smooth=false;break;}if(!smooth)continue;assert(D%x==0);for(U w=D/x;w<D;w*=2){shift_or(a,w,D);if(w>=(D+1)/2)break;}}return a;}
struct Entry {U r,low;};
void rec(const vector<Group>& gs,const vector<int>& ids,int at,U r,U M,U low,U thresh,U upper,vector<Entry>& out){if(at==(int)ids.size()){out.push_back({r,low});return;}auto& G=gs[ids[at]];int p=G.p,mi=inv(M%p,p);for(int a=0;a<p;a++){U v=low+G.low[a];if(v>thresh)continue;int k=((a+p-r%p)*mi)%p;U nr=r+M*k;if(nr>upper)continue;rec(gs,ids,at+1,nr,M*p,v,thresh,upper,out);}}
struct Answer {U r, tested, survivors;};
// All feasible residues have total rounded-down cost <= SCALE. In any partition
// of selected groups into K blocks, at least one block has cost <= floor(SCALE/K).
// Enumerate exactly those CRT classes for each block, scan their arithmetic
// progressions, reject only if complete lower bound exceeds SCALE or exact
// smooth reachability fails. Union of the blocks contains every feasible r.
Answer find_deficit(int n,U upper,int K,int use){cpp_int L=lcm_to(n),P=1;auto gs=groups(n,L);for(auto& G:gs)P*=G.p;U D=(L/P).convert_to<U>();assert(cpp_int(D)==L/P);auto bits=smooth_bits(n,D,gs);if(use==0){for(auto& g:gs)if(g.p*2>n)use++;}assert(K>=1&&use>=K&&use<=(int)gs.size());vector<vector<int>> blocks(K);for(int j=0;j<use;j++)blocks[j%K].push_back(j);U best=upper+1,checked=0,surv=0;cerr<<"n="<<n<<" groups="<<gs.size()<<" D="<<D<<" K="<<K<<" use="<<use<<" upper="<<upper<<endl;
for(int k=0;k<K;k++){auto& ids=blocks[k];U M=1;vector<char> in(gs.size());for(int j:ids){assert(M<=numeric_limits<U>::max()/gs[j].p);M*=gs[j].p;in[j]=1;}vector<Entry> wheel;rec(gs,ids,0,0,1,0,SCALE/K,best-1,wheel);sort(wheel.begin(),wheel.end(),[](auto a,auto b){return a.r<b.r;});vector<int> rest;for(int j=0;j<(int)gs.size();j++)if(!in[j])rest.push_back(j);cerr<<"block "<<k<<" M="<<M<<" entries="<<wheel.size()<<" best="<<best<<endl;
U bc=0,bs=0;bool found=false;for(U base=0;base<best&&!found;){for(auto e:wheel){if(e.r>=best-base)break;U r=base+e.r;if(!r)continue;bc++;U low=e.low;bool ok=true;for(int j:rest){auto& G=gs[j];low+=G.low[r%G.p];if(low>SCALE){ok=false;break;}}if(!ok)continue;bs++;cpp_int T=L-r;for(auto& G:gs){T-=G.c*G.h[r%G.p];if(T<0){ok=false;break;}}if(!ok)continue;assert(T%P==0);U q=(T/P).convert_to<U>();assert(q<D);if((bits[q/64]>>(q%64))&1){best=r;found=true;break;}}if(M>=best-base)break;base+=M;}checked+=bc;surv+=bs;cerr<<"block "<<k<<" checked="<<bc<<" survivors="<<bs<<" best="<<best<<endl;
}return {best<=upper?best:0,checked,surv};}
int main(int argc,char**argv){if(argc<6){cerr<<"usage start_n end_n prev_raw_deficit partition_count selected_group_count(0=isolated) [max_deficit]\n";return 2;}int start=atoi(argv[1]),end=atoi(argv[2]),K=atoi(argv[4]),use=atoi(argv[5]);U prev=stoull(argv[3]),cap=argc>6?stoull(argv[6]):numeric_limits<U>::max()-1;cpp_int prevL=lcm_to(start-1);for(int n=start;n<=end;n++){cpp_int L=lcm_to(n),up=(L/prevL)*prev;U upper=up>cap?cap:up.convert_to<U>();auto a=find_deficit(n,upper,K,use);cout<<n<<" "<<L<<" "<<a.r<<" "<<a.tested<<" "<<a.survivors<<endl;if(!a.r)return 1;prev=a.r;prevL=L;}}
