// Exact single-color rank profiles, bounded total signed regret.
#pragma once
#ifndef CP_MAXS
#define CP_MAXS 6
#endif
namespace cx {
constexpr int K=CP_MAXS, HC=20, WMAX=512;
using V=array<uint8_t,a>;
struct Part{V v{};int p=0,d=0,f=0;uint16_t heavyMask=0;};
vector<Part> ep[K+1],dp[K+1],hp[12][K+1],sp[8][K+1];
struct Edge{int r,u,w;};vector<Edge> toggles;V ev{};int edgeCount=0;
void edges(int i,int p){if(i==(int)toggles.size()){ep[p].push_back({ev,p,0,edgeCount,0});return;}auto e=toggles[i];edges(i+1,p);int c=abs(e.w);if(p+c>K)return;int v=e.w<0?-1:1;ev[e.r]+=v;ev[e.u]+=v;edgeCount+=v;edges(i+1,p+c);ev[e.r]-=v;ev[e.u]-=v;edgeCount-=v;}
void singles(int L,int r,int left,int p,V&v){if(r==a){if(!left)sp[L][p].push_back({v,p,0,0,0});return;}for(int k=0;k<=left&&p+r*k<=K;k++){v[r]=k;singles(L,r+1,left-k,p+r*k,v);}v[r]=0;}
void setupPatterns(){for(int r=0;r<a;r++)for(int u=r+1;u<a;u++){int w=r+u-5;if(w<0){ev[r]++;ev[u]++;edgeCount++;}if(abs(w)<=K)toggles.push_back({r,u,w});}edges(0,0);
 for(int mask=0;mask<(1<<a);mask++){Part d,h;int cnt=__builtin_popcount((unsigned)mask),sum=0;d.p=!(mask&1);d.d=cnt;h.heavyMask=mask;for(int r=0;r<a;r++)if(mask>>r&1){d.v[r]=h.v[r]=1;sum+=r;d.p+=max(0,r-1);}if(d.p<=K)dp[d.p].push_back(d);h.p=sum-C2(cnt);if(h.p<=K)hp[cnt][h.p].push_back(h);}
 for(int L=0;L<=7;L++){V v{};singles(L,0,L,0,v);}}
struct Profile{V h,k;uint16_t heavy;uint8_t d,f,p;array<uint8_t,HC> load{};};
vector<Profile> pattern[12][8];bool generated[12][8];
uint64_t encodeV(const V&v){uint64_t out=0;for(int r=0;r<a;r++)out|=uint64_t(v[r])<<(5*r);return out;}
struct PKey{uint64_t h,k;uint16_t hv;uint8_t d;bool operator==(const PKey&o)const{return h==o.h&&k==o.k&&hv==o.hv&&d==o.d;}};
struct PHash{size_t operator()(const PKey&x)const{return x.h*0x9e3779b97f4a7c15ULL ^ (x.k*0x85ebca77ULL) ^ (uint64_t(x.hv)<<17) ^ x.d;}};
const vector<Profile>& profilesFor(int h,int L){if(generated[h][L])return pattern[h][L];generated[h][L]=true;auto &out=pattern[h][L];unordered_set<PKey,PHash> seen;
 for(int ph=0;ph<=K;ph++)for(auto &H:hp[h][ph])for(int ps=0;ps+ph<=K;ps++)for(auto &J:sp[L][ps])for(int pd=0;pd+ps+ph<=K;pd++)for(auto &D:dp[pd])for(int pe=0;pe+pd+ps+ph<=K;pe++)for(auto &F:ep[pe]){V v{};bool ok=true;for(int r=0;r<a;r++){v[r]=H.v[r]+J.v[r]+D.v[r]+F.v[r];if(r&&v[r]>v[r-1]){ok=false;break;}if(r<h&&!v[r]){ok=false;break;}}if(!ok)continue;PKey key{encodeV(v),encodeV(J.v),H.heavyMask,(uint8_t)D.d};if(seen.insert(key).second)out.push_back({v,J.v,H.heavyMask,(uint8_t)D.d,(uint8_t)F.f,(uint8_t)(ph+ps+pd+pe)});}
 for(auto &p:out)for(int H=0;H<HC;H++){int t=0;for(int r=0;r<a;r++)t+=min(H,int(p.h[r]));p.load[H]=t;}sort(out.begin(),out.end(),[](const Profile&x,const Profile&y){return x.p<y.p;});cerr<<"patterns h="<<h<<" L="<<L<<" count="<<out.size()<<'\n';return out;}
// dp[d][p] has bit f set iff f offdiagonal edges are attainable.
using State=array<array<uint64_t,K+1>,12>;
struct Triple{int d,f,p;};
State convolve(const State&in,const vector<Triple>&opts,int budget){State out{};for(auto q:opts)for(int d=0;d+q.d<=11;d++)for(int p=0;p+q.p<=budget;p++)out[d+q.d][p+q.p]|=in[d][p]<<q.f;return out;}
bool accept(const State&st,int budget){for(int p=0;p<=budget;p++)if(st[11][p]>>55&1)return true;return false;}
using Bits=array<uint64_t,WMAX>;
struct Index{int W=0,L=0;vector<uint64_t> own,non;};Index idx[12][8];bool indexed[12][8];
int sig(int hv,int k,int H,int L){return (hv*(L+1)+k)*HC+H;}
void setbit(Bits&b,int j){b[j/64]|=1ULL<<(j%64);}
const Index& indexFor(int h,int L){auto&ix=idx[h][L];if(indexed[h][L])return ix;indexed[h][L]=true;const auto&ps=profilesFor(h,L);ix.L=L;ix.W=(ps.size()+63)/64;if(ix.W>WMAX)abort();int N=2*(L+1)*HC;ix.own.resize(N*ix.W);ix.non.resize(N*a*ix.W);
 for(int j=0;j<(int)ps.size();j++){auto&p=ps[j];int q=sig(p.heavy&1,p.k[0],p.h[0],L);ix.own[q*ix.W+j/64]|=1ULL<<(j%64);int cnt[320]={};for(int r=1;r<a;r++){q=sig((p.heavy>>r)&1,p.k[r],p.h[r],L);int k=++cnt[q];ix.non[(q*a+k)*ix.W+j/64]|=1ULL<<(j%64);}}
 return ix;}
const Index* ixz[m];const vector<Profile>* psz[m];Bits root[m],states[a+1][m];int rootMin[m];
int first(const Bits&x,int W){for(int w=0;w<W;w++)if(x[w])return w*64+__builtin_ctzll(x[w]);return -1;}
int firstAnd(const Bits&x,const uint64_t*y,int W){for(int w=0;w<W;w++)if(x[w]&y[w])return w*64+__builtin_ctzll(x[w]&y[w]);return -1;}
void intersect(Bits&x,const uint64_t*y,int W){for(int w=0;w<W;w++)x[w]&=y[w];}
const uint64_t* ownerCondition(int z,int q){return &ixz[z]->own[q*ixz[z]->W];}
const uint64_t* nonCondition(int z,int q,int count){return &ixz[z]->non[(q*a+count)*ixz[z]->W];}
vector<Triple> getTuples(int z,const Bits&bits,int budget){bool has[12][56]={};vector<Triple> tr;for(int w=0;w<ixz[z]->W;w++)for(uint64_t u=bits[w];u;u&=u-1){auto&p=(*psz[z])[w*64+__builtin_ctzll(u)];if(p.p>budget)return tr;if(!has[p.d][p.f]){has[p.d][p.f]=true;tr.push_back({p.d,p.f,p.p});}}return tr;}
bool globalBound(int depth,int budget){State st{};st[0][0]=1;for(int z=0;z<m;z++){auto tr=getTuples(z,states[depth][z],budget);if(tr.empty())return false;st=convolve(st,tr,budget);}return accept(st,budget);}
bool initialize(int budget){fill(incoming,incoming+m,0);for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(z!=b&&(s[b]>>z&1))incoming[z]++;rankcaps();weights();project();State st{};st[0][0]=1;for(int z=0;z<m;z++){int h=heavy[z],L=incoming[z];ixz[z]=&indexFor(h,L);psz[z]=&profilesFor(h,L);root[z].fill(0);for(int j=0;j<(int)psz[z]->size();j++){auto&p=(*psz[z])[j];if(p.p>budget)break;bool ok=true;for(int r=0;r<a;r++)if(p.h[r]>caps[z][r]){ok=false;break;}if(ok)setbit(root[z],j);}states[0][z]=root[z];int j=first(root[z],ixz[z]->W);if(j<0)return false;rootMin[z]=(*psz[z])[j].p;auto tr=getTuples(z,root[z],budget);if(tr.empty())return false;st=convolve(st,tr,budget);}if(!accept(st,budget))return false;
 // Exact root tuple support: remove a tuple only if the other seven colors cannot complete it.
 vector<Triple> tr[m];for(int z=0;z<m;z++)tr[z]=getTuples(z,root[z],budget);
 for(int z=0;z<m;z++){State other{};other[0][0]=1;for(int w=0;w<m;w++)if(w!=z)other=convolve(other,tr[w],budget);bool ok[12][56][K+1]={};for(int d=0;d<=11;d++)for(int f=0;f<=55;f++)for(int p=0;p<=budget;p++){bool yes=false;for(int q=0;q+p<=budget;q++)if(other[11-d][q]>>(55-f)&1){yes=true;break;}ok[d][f][p]=yes;}for(int w=0;w<ixz[z]->W;w++)for(uint64_t u=root[z][w];u;u&=u-1){int j=w*64+__builtin_ctzll(u);auto&p=(*psz[z])[j];if(!ok[p.d][p.f][p.p])root[z][w]&=~(1ULL<<(j%64));}states[0][z]=root[z];int j=first(root[z],ixz[z]->W);if(j<0)return false;rootMin[z]=(*psz[z])[j].p;}
 return true;}
}
