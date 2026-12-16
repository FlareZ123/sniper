#include <bits/stdc++.h>
using namespace std;using u32=uint32_t;using u64=uint64_t;using u16=uint16_t;
constexpr int M=5,A=10,N=1<<M,Q=1<<A;
// Matrix bits are row-major; alternating coordinates are pairs (i,j), i<j, lexicographic.
int hi(u32 x){return 31-__builtin_clz(x);}int rankmat(u32 t){int b[M]={};int d=0;for(int i=0;i<M;i++){int x=(t>>(i*M))&(N-1);while(x){int j=hi(x);if(b[j])x^=b[j];else{b[j]=x;d++;break;}}}return d;}
// Congruence by a cyclic permutation and the elementary change e_1 <- e_1+e_0.
// These generate GL(5,2); the orbit counts independently sum to its known order.
u32 cyc(u32 t){u32 r=0;for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(t>>(i*M+j)&1)r|=1u<<(((i+1)%M)*M+((j+1)%M));return r;}
u32 transv(u32 t){t^=(t&31)<<5;u32 mask=0;for(int i=0;i<M;i++)if(t>>(M*i)&1)mask|=1u<<(M*i+1);return t^mask;}
vector<u32> reps(){vector<bool> vis(1<<25);vector<u32> rs;u64 total=0;for(u32 t=0;t<(1u<<25);t++)if(!vis[t]&&rankmat(t)==M){vector<u32> orbit{t};vis[t]=true;for(size_t i=0;i<orbit.size();i++)for(u32 y:{cyc(orbit[i]),transv(orbit[i])})if(!vis[y]){assert(rankmat(y)==M);vis[y]=true;orbit.push_back(y);}rs.push_back(t);total+=orbit.size();cout<<"T "<<t<<" orbit "<<orbit.size()<<endl;}assert(total==9999360 && rs.size()==13);return rs;}
u32 diagmat(int a){u32 t=0;for(int i=0;i<M;i++)if(a>>i&1)t|=1u<<(i*M+i);return t;}
u32 altmat(int a){u32 t=0;int b=0;for(int i=0;i<M;i++)for(int j=i+1;j<M;j++,b++)if(a>>b&1)t|=(1u<<(i*M+j))|(1u<<(j*M+i));return t;}
struct B{array<u16,A>b{};int d=0;u16 reduce(u16 x)const{for(int j=A-1;j>=0;j--)if(x>>j&1)x^=b[j];return x;}bool add(u16 x){x=reduce(x);if(!x)return false;int j=hi(x);for(int i=j+1;i<A;i++)if(b[i]>>j&1)b[i]^=x;b[j]=x;d++;return true;}vector<u16> rows()const{vector<u16>r;for(int i=A-1;i>=0;i--)if(b[i])r.push_back(b[i]);return r;}bool operator==(const B&o)const{return b==o.b;}};
struct BH{size_t operator()(B const&b)const{u64 h=0x9e3779b97f4a7c15ull;for(int i=0;i<A;i++)if(b.b[i]){h^=u64(b.b[i])*0x9e3779b97f4a7c15ull;h=rotl(h,23)*0xc2b2ae3d27d4eb4full;}return h;}};
struct Search{
 u32 t;int h;bool good[N][Q];vector<u16> diag_good[N];u64 total=0,allcos=0,sol=0,checked=0;u64 cn[6]={};u64 nod=0;u64 cap=0;bool stopfirst=false;int verbose=0;int chosen[5]={};u32 basisM[15];
 Search(u32 t,int h):t(t),h(h){for(int d=0;d<N;d++){for(int a=0;a<Q;a++){good[d][a]=(rankmat(t^diagmat(d)^altmat(a))==(d?M-1:M));if(good[d][a])diag_good[d].push_back(a);}cout<<diag_good[d].size()<<(d==31?'\n':' ');}assert(good[0][0]);}
 // The chosen diagonal representatives are indexed by standard diagonal unit vectors.
 // Order is adaptively chosen; each added unit doubles the partial diagonal subspace.
 vector<u16> cand[N];bool ok[N][Q];int cur[N]={};
 bool checkeval(const B &H){ // actual E_x surjective; use only for exact dimension, not pruning smaller subspaces
  vector<u32> matrices;for(auto a:H.rows())matrices.push_back(altmat(a));for(int i=0;i<M;i++)matrices.push_back(diagmat(1<<i)^altmat(chosen[i]));
  for(int x=1;x<N;x++){int b[M]={};int d=0;for(u32 t:matrices){int y=0;for(int i=0;i<M;i++)if(__builtin_parity((t>>(i*M))&x))y|=1<<i;while(y){int j=hi(y);if(b[j])y^=b[j];else{b[j]=y;d++;break;}}}if(d!=M)return false;}return true;
 }
 // Test every possible new alternating coset. If none extends an 8-space,
 // no higher-dimensional good space can contain it.
 bool checkextend(const B&H){vector<int> span{0};for(auto a:H.rows()){int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^a);}for(int a=1;a<Q;a++)if(H.reduce(a)==a){bool pass=true;for(int d=0;d<N&&pass;d++)for(int b:span)if(!good[d][cur[d]^b^a]){pass=false;break;}if(pass)return true;}return false;}
 u64 evsol=0,extsol=0;
 void dfsdiag(const B &H,int mask,vector<int>&span){if(stopfirst&&sol)return;cn[__builtin_popcount((unsigned)mask)]++;if(mask==31){sol++;bool ev=checkeval(H);evsol+=ev;bool ext=checkextend(H);extsol+=ext;if(verbose||ev||ext){cout<<"SOL T "<<t<<" h "<<h<<" ev "<<ev<<" ext "<<ext<<" H";for(auto x:H.rows())cout<<" "<<x;cout<<" L";for(auto x:chosen)cout<<" "<<x;cout<<endl;}return;}
  vector<int> best;int idx=-1;for(int i=0;i<M;i++)if(!(mask>>i&1)){vector<int> b;for(auto x:cand[1<<i]){bool pass=true;for(int d:span)if(!ok[d^(1<<i)][cur[d]^x]){pass=false;break;}if(pass)b.push_back(x);if(idx>=0&&b.size()>=best.size())break;}if(b.empty())return;if(idx<0||b.size()<best.size()){idx=i;best=move(b);if(best.size()==1)break;}}
  int bit=1<<idx;int len=span.size();for(int x:best){chosen[idx]=x;for(int j=0;j<len;j++){int d=span[j];span.push_back(d^bit);cur[d^bit]=cur[d]^x;}dfsdiag(H,mask|bit,span);span.resize(len);if(stopfirst&&sol)return;}
 }
 void test(const B &H,const vector<u16>&span){total++;if(cap&&total>cap)return;if(total%100000==0)cerr<<"T "<<t<<" h "<<h<<" total "<<total<<" allcos "<<allcos<<" sol "<<sol<<" ev "<<evsol<<endl;
  memset(ok,0,sizeof(ok));for(int d=1;d<N;d++){cand[d].clear();for(auto a:diag_good[d]){if(H.reduce(a)!=a)continue;bool pass=true;for(auto s:span)if(!good[d][a^s]){pass=false;break;}if(pass){cand[d].push_back(a);ok[d][a]=true;}}if(cand[d].empty())return;}
  allcos++;vector<int> dsp{0};cur[0]=0;dfsdiag(H,0,dsp);
 }
 void enumH(B R,vector<u16>&span,int maxpivot){if(stopfirst&&sol)return;if(cap&&total>=cap)return;if(R.d==h){test(R,span);return;}int left=h-R.d;for(int p=left-1;p<maxpivot;p++){// choose smallest pivot first; subsequent pivots larger
  // actually choose largest pivot first and remaining smaller. New row reduced by existing pivots (all larger).
  for(int a=(1<<p);a<(1<<(p+1));a++){if(R.reduce(a)!=a)continue;bool pass=true;for(auto r:span)if(!good[0][r^a]){pass=false;break;}if(!pass)continue;
   // Descending-pivot construction has to ensure old rows have zero in new pivot to avoid duplicates.
   bool clear=true;for(int j=p+1;j<A;j++)if(R.b[j]>>p&1){clear=false;break;}if(!clear)continue;
   B S=R;assert(S.add(a));int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^a);enumH(S,span,p);span.resize(n);if((stopfirst&&sol)||(cap&&total>=cap))return;
  }}
 }
 void run(){cout<<"START T "<<t<<" h "<<h<<endl;vector<u16>sp{0};enumH(B{},sp,A);cout<<"DONE T "<<t<<" h "<<h<<" H "<<total<<" allcos "<<allcos<<" sol "<<sol<<" evsol "<<evsol<<" extsol "<<extsol<<" diag";for(auto x:cn)cout<<" "<<x;cout<<endl;}
};
int main(int argc,char**argv){if(argc>1){u32 t=stoul(argv[1]);int h=argc>2?atoi(argv[2]):3;Search s(t,h);s.verbose=1;s.run();return 0;}auto ts=reps();u64 sol=0;for(auto t:ts){Search s(t,3);s.verbose=1;s.run();assert(s.evsol==0 && s.extsol==0);sol+=s.sol;}assert(sol==16);cout<<"PASS: all rank-valid 8-spaces fail evaluation and extension; count "<<sol<<endl;}
