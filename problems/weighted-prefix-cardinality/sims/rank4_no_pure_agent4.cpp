#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
// Binary word encoding: leading sentinel 1, a=0, b=1.
constexpr int WMAX=512, RMAX=256, MAXN=256;
int len[WMAX], ac[WMAX], bc[WMAX], revw[WMAX], dif[WMAX][WMAX];
int enc(string s){int w=1;for(char c:s)w=2*w+(c=='b');return w;}
string dec(int w){string s;while(w>1){s+=((w&1)?'b':'a');w>>=1;}reverse(s.begin(),s.end());return s;}
struct Bits{
 array<uint64_t,4> v{};
 bool has(int i)const{return (v[i/64]>>(i%64))&1;}
 void set(int i){v[i/64]|=1ull<<(i%64);}
 void del(int i){v[i/64]&=~(1ull<<(i%64));}
 bool any()const{return v[0]||v[1]||v[2]||v[3];}
 int first()const{for(int j=0;j<4;j++)if(v[j])return 64*j+__builtin_ctzll(v[j]);return -1;}
 int pop(){int i=first();if(i>=0)del(i);return i;}
 Bits operator&(const Bits& o)const{Bits r;for(int j=0;j<4;j++)r.v[j]=v[j]&o.v[j];return r;}
 void minus(const Bits& o){for(int j=0;j<4;j++)v[j]&=~o.v[j];}
 int size()const{return __builtin_popcountll(v[0])+__builtin_popcountll(v[1])+__builtin_popcountll(v[2])+__builtin_popcountll(v[3]);}
};
void init(){
 for(int w=1;w<WMAX;w++){string s=dec(w);len[w]=s.size();ac[w]=count(s.begin(),s.end(),'a');bc[w]=len[w]-ac[w];reverse(s.begin(),s.end());revw[w]=enc(s);}
 for(int u=1;u<WMAX;u++)for(int v=1;v<WMAX;v++){
  int x=u,y=v;if(len[x]>len[y])swap(x,y);
  int d=len[y]-len[x];if((y>>d)==x)dif[u][v]=(1<<d)|(y&((1<<d)-1));
 }
}
struct State{vector<int> C;Bits reach;};
uint64_t spcalls=0;
bool add(const State& from,int w,State& to){
 ++spcalls;to=from;
 Bits fresh;
 auto see=[&](int r)->bool{
  if(!r)return true;
  if(r==1)return false;
  assert(r<RMAX);if(!to.reach.has(r)){to.reach.set(r);fresh.set(r);}return true;
 };
 // A new initial residual comes from comparing w with an existing codeword.
 for(int v:from.C)if(!see(dif[w][v]))return false;
 // Old residuals may gain transitions via w.
 for(Bits old=from.reach;old.any();)if(!see(dif[w][old.pop()]))return false;
 to.C.push_back(w);
 // New residuals may use every transition from the enlarged code.
 while(fresh.any()){
  int r=fresh.pop();for(int v:to.C)if(!see(dif[r][v]))return false;
 }
 return true;
}
vector<int> pool(int B){vector<int>P;for(int w=2;w<WMAX;w++)if(bc[w]==B&&ac[w]>=1&&ac[w]<=4)P.push_back(w);return P;}
// Signed-tail score, direct recurrence: singleton b and no pure-a.
int score(const vector<int>& C,int S,int j){
 int v[5][5]={},u[4][5]={},h[5]={};u[0][0]=1;
 for(int w:C)if(ac[w]&&bc[w]<=S)v[ac[w]][bc[w]]++;
 for(int i=1;i<=3;i++)for(int s=0;s<=S;s++)u[i][s]=(s?u[i][s-1]:0)+u[i-1][s]-v[i][s];
 for(int s=0;s<=S;s++)h[s]=(s?3*h[s-1]:0)+u[3][s]-v[4][s];
 return j==4?h[S]:h[S]-(S?h[S-1]:0)+v[4][S];
}
struct Solver{
 vector<int> B,weights;vector<Bits> adj;int threshold;bool exact,found=false;uint64_t calls=0,prune=0;vector<int>witness;
 void rec(Bits P,int val,const State& st){
  ++calls;
  if(val>threshold){found=true;witness=st.C;return;}
  vector<int> order, bounds;int total=0;
  // greedy partition of P into independent sets in compatibility graph
  Bits U=P;
  while(U.any()){
   Bits T=U;int color=0;
   while(T.any()){
    int i=T.pop();U.del(i);T.minus(adj[i]);color=max(color,weights[i]);order.push_back(i);bounds.push_back(total+color);
   }
   total+=color;
  }
  for(int z=int(order.size())-1;z>=0;--z){
   if(val+bounds[z]<=threshold){++prune;return;}
   int i=order[z];State child;
   bool ok=true;if(exact)ok=add(st,B[i],child);else{child=st;child.C.push_back(B[i]);}
   if(ok){rec(P&adj[i],val+weights[i],child);if(found)return;}
   P.del(i);
  }
 }
 bool prove(const State& base,const vector<int>& candidates,const vector<int>& w,int bound,bool use_sp=true){
  B=candidates;weights=w;threshold=bound;exact=use_sp;adj.assign(B.size(),{});found=false;witness.clear();calls=prune=0;
  assert(B.size()<=MAXN);
  vector<State> single(B.size());Bits all;
  for(int i=0;i<int(B.size());i++){
   assert(add(base,B[i],single[i]));if(weights[i]>0)all.set(i);
   for(int j=0;j<i;j++){State child;if(add(single[i],B[j],child)){adj[i].set(j);adj[j].set(i);}}
  }
  rec(all,0,base);return !found;
 }
};
int main(int argc,char**argv){
 init();int S=argc>1?stoi(argv[1]):3;int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):1000000;
 auto P=pool(1);vector<int>Q;for(int s=2;s<=S;s++){auto R=pool(s);Q.insert(Q.end(),R.begin(),R.end());}
 State root;root.C={enc("b")};int basecount=0,allUD=0;uint64_t calls=0,prunes=0,cand=0;int checked=0;auto begin=chrono::steady_clock::now();
 for(int mask=0;mask<(1<<int(P.size()));mask++){
  State base=root;bool ok=true;
  for(int i=0;i<int(P.size());i++)if(mask>>i&1){State next;if(!add(base,P[i],next)){ok=false;break;}base=move(next);}
  if(!ok)continue;
  ++allUD;
  vector<int> A=base.C,R=A;for(int&w:R)w=revw[w];sort(A.begin(),A.end());sort(R.begin(),R.end());if(A>R)continue;
  int idx=basecount++;if(idx<start||idx>=end)continue;
  ++checked;vector<int>B;for(int w:Q){State child;if(add(base,w,child))B.push_back(w);}
  cand+=B.size();
  for(int j:{3,4}){
   int b=score(base.C,S,j);vector<int>w;
   for(int x:B){auto C=base.C;C.push_back(x);w.push_back(b-score(C,S,j));}
   assert(all_of(w.begin(),w.end(),[](int x){return x>=0;}));
   // first two degrees prove h_1,h_2 >= 2 and H3 >= 2; S>=3 prove nonnegative.
   int target=(S==2&&j==4?6:(S<=2?2:0));Solver solver;
   if(b<target||!solver.prove(base,B,w,b-target,S>=2)){
    cout<<"FAIL S="<<S<<" idx="<<idx<<" j="<<j<<" base="<<b<<" target="<<target<<"\n";for(int x:solver.witness)cout<<dec(x)<<" ";cout<<"\n";return 1;
   }
   calls+=solver.calls;prunes+=solver.prune;
  }
  if(checked%20==0)cerr<<"progress "<<idx<<" calls "<<calls<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cout<<"PASS S="<<S<<" allUD="<<allUD<<" bases="<<basecount<<" checked="<<checked<<" candidates="<<cand<<" calls="<<calls<<" prunes="<<prunes<<" SP="<<spcalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
