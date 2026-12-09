// Independent binary product-line certificate and residual enumeration for R_vm(5).
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using U=uint32_t; using V=std::vector<U>;
inline int wt(U x){return __builtin_popcount(x);} inline int par(U x){return __builtin_parity(x);} inline int first(U x){assert(x);return __builtin_ctz(x);}
V graph6(const std::string&s){int n=s[0]-63;assert(n<16);V a(n);int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(((s[1+k/6]-63)>>(5-k%6))&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
V ax_table(const V&a){V ax(1u<<a.size());for(U x=1;x<ax.size();x++)ax[x]=ax[x&(x-1)]^a[first(x)];return ax;}
// Every line selection is a choice of one homogeneous equation per coordinate.
// A row already in the current span dominates the other two choices.
struct LineSearch{
 int n,limit; V a; std::array<U,16> basis{}; std::array<int,16> choice{}; U solS=0,solD=0; uint64_t nodes=0;
 explicit LineSearch(V g,int target):n(g.size()),limit(n-target),a(std::move(g)){}
 U reduce(U r) const {while(r){int p=first(r);if(!basis[p])return r;r^=basis[p];}return 0;}
 std::array<U,3> rows(int i)const{return {1u<<i,a[i],a[i]^(1u<<i)};}
 bool dfs(U left,int rank){++nodes;if(!left){solS=solD=0;for(int i=0;i<n;i++){if(choice[i])solS|=1u<<i;if(choice[i]==2)solD|=1u<<i;}return true;}
  // Restrict to free choices whenever available; choosing one free row changes no subspace.
  int pivot=-1;std::array<U,3> pr{};int score=-1;
  for(U x=left;x;x&=x-1){int i=first(x);auto r=rows(i);for(int j=0;j<3;j++){r[j]=reduce(r[j]);if(!r[j]){choice[i]=j;return dfs(left^(1u<<i),rank);}}
   // Prefer equations whose reduced support is small (heuristic only).
   int s=48-wt(r[0])-wt(r[1])-wt(r[2]);if(s>score){score=s;pivot=i;pr=r;}
  }
  if(rank==limit)return false;
  assert(pivot>=0);
  for(int j=0;j<3;j++){int p=first(pr[j]);assert(!basis[p]);basis[p]=pr[j];choice[pivot]=j;if(dfs(left^(1u<<pivot),rank+1))return true;basis[p]=0;}
  return false;
 }
 bool solve(){return dfs((1u<<n)-1,0);}
 // Independent verifier: count the vectors satisfying all three-line equations,
 // using a direct complete matrix-vector table. No reliance on search basis.
 unsigned verify()const{auto ax=ax_table(a);unsigned count=0;for(U x=0;x<ax.size();x++)if(!(x&~solS)&&!((ax[x]^(x&solD))&solS))count++;return count;}
};
// Generate all exact kernel vector sets by transposing the enumeration: each
// codeword contributes to every product-line selection compatible with it.
void distribute(U x,U z,int i,int h,int pos,int p,std::vector<V>& kernels){if(i==h){kernels[pos].push_back(x);return;}bool xb=(x>>i)&1,zb=(z>>i)&1;if(!xb&&!zb){for(int j=0;j<3;j++)distribute(x,z,i+1,h,pos+j*p,p*3,kernels);}else{int line=!xb?0:!zb?1:2;distribute(x,z,i+1,h,pos+line*p,p*3,kernels);}}
struct Core{
 V a,ax;int h,N;std::vector<std::vector<unsigned char>> compat;V low;std::vector<int> weights;
 Core(V g):a(std::move(g)),ax(ax_table(a)),h(a.size()),N(1<<h),compat(N,std::vector<unsigned char>(N,1)){
  int num=1;for(int i=0;i<h;i++)num*=3;std::vector<V> ks(num);for(U x=1;x<(U)N;x++)distribute(x,ax[x],0,h,0,1,ks);
  std::set<V> kernels;for(auto&k:ks){assert(k.size()<=7);if(k.size()==7)kernels.insert(k);}std::vector<int> sig(N);
  for(const auto&k:kernels){V orth;for(int m=0;m<N;m++)if(std::none_of(k.begin(),k.end(),[&](U x){return par(x&m);})) {orth.push_back(m);sig[m]++;}assert(orth.size()==(1u<<(h-3)));for(U m:orth)for(U q:orth)compat[m][q]=0;}
  int edges=0,maxdeg=0;for(int i=0;i<N;i++){int deg=0;for(int j=0;j<N;j++)if(i!=j&&compat[i][j])deg++;edges+=deg;maxdeg=std::max(maxdeg,deg);}std::cout<<"h "<<h<<" kernels "<<kernels.size()<<" empty-signatures "<<std::count(sig.begin(),sig.end(),0)<<" edges "<<edges/2<<" max-degree "<<maxdeg<<"\n";
  for(U x=1;x<(U)N;x++){int w=wt(x|ax[x]);if(w<6){assert(w>=3);low.push_back(x);weights.push_back(w);}}
 }
};
struct Residual{
 Core &c; std::array<U,5> masks{}; std::vector<std::vector<U>> shortx; std::array<std::array<U,32>,512> boardParity{}; std::array<V,512> boards{};
 // allowed[T][core contribution h][core parity p] encodes allowed BT patterns.
 std::array<std::array<std::array<U,32>,6>,32> allowed{};
 uint64_t tuples=0,both=0,sets=0,resid=0,totalnodes=0,directchecks=0; U digest=2166136261u;
 Residual(Core&cc):c(cc),shortx(512){assert(c.h==9);for(U s=0;s<512;s++)for(U x=0;x<512;x++)if(wt(x|(c.ax[x]^s))<5)shortx[s].push_back(x);
  for(int B=0;B<512;B++){boards[B]=V(5);int k=0;for(int j=1;j<5;j++)for(int i=0;i<j;i++){bool edge=k!=0&&((B>>(k-1))&1);if(edge){boards[B][i]|=1u<<j;boards[B][j]|=1u<<i;}k++;}for(U T=0;T<32;T++){U p=0;for(int i=0;i<5;i++)if(par(boards[B][i]&T))p|=1u<<i;boardParity[B][T]=p;}}
  for(U T=1;T<32;T++)for(int h=0;h<=5;h++)for(U p=0;p<32;p++)for(U q=0;q<32;q++){bool ok=true;for(int b=0;b<=1;b++){int w=h+wt(T)+(b||(wt(T)%2))+wt((p^q^(b?31u:0u))&(~T&31u));if(w<6){ok=false;break;}}if(ok)allowed[T][h][p]|=1u<<q;}
 }
 V make_graph(int B)const{V a=c.a;a.resize(15);for(int j=0;j<5;j++){for(int i=0;i<9;i++)if(masks[j]>>i&1){a[i]|=1u<<(9+j);a[9+j]|=1u<<i;}a[9+j]|=boards[B][j]<<9;a[9+j]|=1u<<14;a[14]|=1u<<(9+j);}return a;}
 void board_check(int B){auto a=make_graph(B);auto ax=ax_table(a);for(U x=1;x<ax.size();x++)assert(wt(x|ax[x])>=6);directchecks++;LineSearch s(a,5);assert(s.solve());assert(s.verify()>=32);totalnodes+=s.nodes;resid++;for(U m:masks)digest=(digest^m)*16777619u;digest=(digest^B)*16777619u;digest=(digest^s.solS)*16777619u;digest=(digest^s.solD)*16777619u;}
 void leaf(){tuples++;std::array<U,512> p{};for(U x=1;x<512;x++){int bit=first(x);U v=0;for(int j=0;j<5;j++)if(masks[j]>>bit&1)v|=1u<<j;p[x]=p[x&(x-1)]^v;}
  // Direct formula for the two input bits at v, no board-dependent restriction when T=0.
  for(U x=0;x<512;x++){int w=wt(x|c.ax[x]);if(w+1+5-wt(p[x])<6)return;}
  both++;std::array<U,32> sums{},good{};std::vector<int> order;for(U T=1;T<32;T++){
   sums[T]=sums[T&(T-1)]^masks[first(T)];U ok=~0u;int t=wt(T),o=t&1;for(U x:shortx[sums[T]]){int h=wt(x|(c.ax[x]^sums[T]));if(h+t+o>=6)continue;ok&=allowed[T][h][p[x]];if(!ok)return;}good[T]=ok;if(ok!=~0u)order.push_back(T);
  }
  std::sort(order.begin(),order.end(),[&](int a,int b){return wt(good[a])<wt(good[b]);});bool any=false;
  // Enumerate all boards as scalar IDs; no 512-board bitset intersection.
  for(int B=0;B<512;B++){bool ok=true;for(int T:order)if(!(good[T]&(1u<<boardParity[B][T]))){ok=false;break;}if(ok){any=true;board_check(B);}}if(any)sets++;
 }
 // At final size five, a low-weight core word of weight w permits at most w-1
 // selected masks orthogonal to it. Once w zeros have been selected, reject.
 void enumerate(int depth,const V& candidates,std::vector<unsigned char>&zero){if(depth==5){leaf();return;}if(candidates.size()<5u-depth)return;for(size_t j=0;j+5-depth<=candidates.size();j++){U m=candidates[j];bool ok=true;size_t processed=0;for(;processed<c.low.size();processed++){if(!par(c.low[processed]&m)){zero[processed]++;if(zero[processed]>=c.weights[processed]){processed++;ok=false;break;}}}if(ok){masks[depth]=m;V next;for(size_t k=j+1;k<candidates.size();k++)if(c.compat[m][candidates[k]])next.push_back(candidates[k]);enumerate(depth+1,next,zero);}for(size_t k=0;k<processed;k++)if(!par(c.low[k]&m))zero[k]--;}}
 void run(){V cand(512);std::iota(cand.begin(),cand.end(),0);std::vector<unsigned char>zero(c.low.size());enumerate(0,cand,zero);std::cout<<"low words "<<c.low.size()<<" tuples "<<tuples<<" both "<<both<<" sets "<<sets<<" boards "<<resid<<" direct distance checks "<<directchecks<<" line search nodes "<<totalnodes<<" witness digest "<<digest<<"\n";}
};
int main(){
 V lower(14);for(int i=0;i<14;i++)for(int j=0;j<14;j++){int d=std::min((i-j+14)%14,(j-i+14)%14);if(d==1||d==3||d==4)lower[i]|=1u<<j;}
 LineSearch neg(lower,5);assert(!neg.solve());LineSearch pos(lower,4);assert(pos.solve()&&pos.verify()>=16);std::cout<<"lower witness negative nodes "<<neg.nodes<<" positive intersection "<<pos.verify()<<"\n";
 Core c10(graph6("I_Chb}}~w"));for(int i=0;i<1024;i++)assert(!c10.compat[i][i]);for(int i=0;i<1024;i++){int d=0;for(int j=0;j<1024;j++)d+=i!=j&&c10.compat[i][j];assert(d<=2);} // no four-clique
 Core c9a(graph6("H_Chb}}"));Residual ra(c9a);ra.run();assert(ra.tuples==0&&ra.both==0&&ra.resid==0);
 Core c9b(graph6("HAgrCnM"));Residual rb(c9b);rb.run();assert(rb.tuples==406134&&rb.both==221076&&rb.sets==2481&&rb.resid==2634);
 std::cout<<"PASS: all normalized order-15 cases excluded with independent exact nullity certificates\n";
}
