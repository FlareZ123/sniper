#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=__uint128_t;
constexpr int N=102,V=204,K=19;
const int A[10]={0,1,4,43,54,71,74,85,98,100},B[10]={0,2,10,22,34,40,47,55,66,89};
struct Bits{uint64_t w[4]{};void set(int x){w[x/64]|=1ull<<(x%64);}void reset(int x){w[x/64]&=~(1ull<<(x%64));}bool any()const{return w[0]||w[1]||w[2]||w[3];}int pop(){for(int j=0;j<4;j++)if(w[j]){int k=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+k;}return -1;}int cnt()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}Bits operator&(const Bits& b)const{Bits a;for(int j=0;j<4;j++)a.w[j]=w[j]&b.w[j];return a;}Bits operator|(const Bits& b)const{Bits a;for(int j=0;j<4;j++)a.w[j]=w[j]|b.w[j];return a;}Bits operator-(const Bits& b)const{Bits a;for(int j=0;j<4;j++)a.w[j]=w[j]&~b.w[j];return a;}Bits operator^(const Bits& b)const{Bits a;for(int j=0;j<4;j++)a.w[j]=w[j]^b.w[j];return a;}};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
Bits adj[V],cover[N],all;U mask[V]{};int st[K],T=16;int pts[V][10];uint64_t nodes=0,prE=0,prM=0,leaves=0,eligible=0,prInc=0,repnodes=0,found=0;int minDef=999;
int cost[20][103]; // minimum bit incidence for c distinct r-bit signatures
void init(){for(int s=0;s<V;s++){all.set(s);for(int j=0;j<10;j++){int x=((s<N?A[j]:B[j])+s)%N;pts[s][j]=x;mask[s]|=U(1)<<x;cover[x].set(s);}}for(int i=0;i<V;i++)for(int j=0;j<V;j++)if(i!=j&&pc(mask[i]&mask[j])<=1)adj[i].set(j);for(int r=0;r<=19;r++){int k=0,tot=0;uint64_t b=1;for(int t=0;t<=r&&k<102;t++){for(uint64_t j=0;j<b&&k<102;j++)cost[r][++k]=(tot+=t);b=b*(r-t)/(t+1);}for(;k<102;)cost[r][++k]=1000000;}}
vector<Bits> req;
// Exact set-cover decision. A previously selected candidate hits no
// remaining obligation, so choosing it again cannot be necessary.
bool repair(Bits avail, const vector<int>& left,int r){repnodes++;if(left.empty()){cout<<"FOUND core";for(int i=0;i<T;i++)cout<<" "<<st[i];cout<<" added";for(int i=T;i<K-r;i++)cout<<" "<<st[i];cout<<endl;found++;return true;}if(r==0||avail.cnt()<1)return false;
 int minc=V+1;Bits piv;int n=left.size();
 // A greedy packing of disjoint candidate-support obligations.
 Bits used;int pack=0;vector<pair<int,int>> sortidx;sortidx.reserve(n);
 for(int j:left){Bits q=req[j]&avail;int c=q.cnt();if(!c)return false;if(c<minc){minc=c;piv=q;}sortidx.emplace_back(c,j);}
 if(r==1){Bits q=avail;for(int j:left)q=q&req[j];if(!q.any())return false;st[K-r]=q.pop();vector<int> empty;return repair(avail,empty,0);}
 sort(sortidx.begin(),sortidx.end());for(auto [c,j]:sortidx){Bits q=req[j]&avail;if(!(q&used).any()){used=used|q;if(++pack>r)return false;}}
 // Branch over pivot coverers, excluding prior alternatives in siblings.
 while(piv.any()){int v=piv.pop();avail.reset(v);vector<int> next;next.reserve(n);for(int j:left)if(!(req[j].w[v/64]>>(v%64)&1))next.push_back(j);st[K-r]=v;if(repair(avail,next,r-1))return true;}
 return false;
}
void check(U once,U twice,int E,int M){leaves++;minDef=min(minDef,E+M);if(E+M>7)return;eligible++;int r=K-T;U singles=once&~twice;int c0=N-pc(once);int need=cost[r][c0];for(int i=0;i<T;i++)need+=cost[r][pc(mask[st[i]]&singles)];if(need>10*r){prInc++;return;}
 // Linear core: only singleton and zero classes can have multiplicity >1.
 uint32_t sig[N]{};Bits avail=all;for(int i=0;i<T;i++){avail.reset(st[i]);for(int x:pts[st[i]])sig[x]|=1u<<i;}
 req.clear();for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)if(sig[x]==sig[y])req.push_back(cover[x]^cover[y]);vector<int> left(req.size());for(int j=0;j<(int)left.size();j++)left[j]=j;
 if(repair(avail,left,r))exit(0);
}
void dfs(Bits P,int d,U once,U twice,int E){nodes++;if(d+P.cnt()<T)return;int v[V],c[V],n=0;Bits r=P;int color=0;while(r.any()){color++;Bits q=r;while(q.any()){int x=q.pop();r.reset(x);q=q-adj[x];v[n]=x;c[n++]=color;}}for(int i=n-1;i>=0;i--){if(d+c[i]<T)return;int x=v[i];st[d]=x;U a=mask[x];int e=E+pc(a&twice);if(e>7){prE++;P.reset(x);continue;}U o=once|a,t=twice|(once&a),s=o&~t;int m=0;for(int j=0;j<=d;j++)m+=(mask[st[j]]&s)==0;if(e+m>7){prM++;P.reset(x);continue;}if(d+1==T)check(o,t,e,m);else {Bits nxt=P&adj[x];if(nxt.any())dfs(nxt,d+1,o,t,e);}P.reset(x);}}
int main(int argc,char**argv){T=argc>1?atoi(argv[1]):16;assert(T>=1&&T<=K);init();for(int i:{0,N}){st[0]=i;dfs(adj[i],1,mask[i],0,0);}cout<<"UNSAT T="<<T<<" nodes="<<nodes<<" prE="<<prE<<" prM="<<prM<<" eligible="<<eligible<<" incidence_prune="<<prInc<<" repairnodes="<<repnodes<<" minEligibleDef="<<minDef<<endl;}
