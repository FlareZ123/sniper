// Exact rank-profile enumerator. Include after rank19sym-agent9.cpp.
#pragma once
namespace cp {
using V=array<uint8_t,a>;
struct Part{V v{};int p=0,d=0,f=0;uint16_t heavyMask=0;};
vector<Part> ep[6],dp[6],hp[12][6],sp[8][6];
struct Edge{int r,u,w;};
vector<Edge> toggles;V ev{};int edgeCount=0;
void edges(int i,int p){if(i==(int)toggles.size()){ep[p].push_back({ev,p,0,edgeCount,0});return;}auto e=toggles[i];edges(i+1,p);int c=abs(e.w);if(p+c>5)return;int v=e.w<0?-1:1;ev[e.r]+=v;ev[e.u]+=v;edgeCount+=v;edges(i+1,p+c);ev[e.r]-=v;ev[e.u]-=v;edgeCount-=v;}
void singles(int L,int r,int left,int p,V&v){if(r==a){if(!left)sp[L][p].push_back({v,p,0,0,0});return;}for(int k=0;k<=left&&p+r*k<=5;k++){v[r]=k;singles(L,r+1,left-k,p+r*k,v);}v[r]=0;}
void setupPatterns(){for(int r=0;r<a;r++)for(int u=r+1;u<a;u++){int w=r+u-5;if(w<0){ev[r]++;ev[u]++;edgeCount++;}if(abs(w)<=5)toggles.push_back({r,u,w});}edges(0,0);
 for(int mask=0;mask<(1<<a);mask++){Part d,h;int cnt=__builtin_popcount((unsigned)mask),sum=0;d.p=!(mask&1);d.d=cnt;h.heavyMask=mask;for(int r=0;r<a;r++)if(mask>>r&1){d.v[r]=h.v[r]=1;sum+=r;d.p+=max(0,r-1);}if(d.p<=5)dp[d.p].push_back(d);h.p=sum-C2(cnt);if(h.p<=5)hp[cnt][h.p].push_back(h);}
 for(int L=0;L<=7;L++){V v{};singles(L,0,L,0,v);}}
struct Profile{V h,k;uint16_t heavy;uint8_t d,f,p;};
vector<Profile> pattern[12][8];bool generated[12][8];
uint64_t encodeV(const V&v){uint64_t out=0;for(int r=0;r<a;r++)out|=uint64_t(v[r])<<(5*r);return out;}
struct PKey{uint64_t h,k;uint16_t hv;uint8_t d;bool operator==(const PKey&o)const{return h==o.h&&k==o.k&&hv==o.hv&&d==o.d;}};
struct PHash{size_t operator()(const PKey&x)const{return x.h*0x9e3779b97f4a7c15ULL ^ (x.k*0x85ebca77ULL) ^ (uint64_t(x.hv)<<17) ^ x.d;}};
const vector<Profile>& profilesFor(int h,int L){if(generated[h][L])return pattern[h][L];generated[h][L]=true;auto &out=pattern[h][L];unordered_set<PKey,PHash> seen;
 for(int ph=0;ph<=5;ph++)for(auto &H:hp[h][ph])for(int ps=0;ps+ph<=5;ps++)for(auto &K:sp[L][ps])for(int pd=0;pd+ps+ph<=5;pd++)for(auto &D:dp[pd])for(int pe=0;pe+pd+ps+ph<=5;pe++)for(auto &F:ep[pe]){V v{};bool ok=true;for(int r=0;r<a;r++){v[r]=H.v[r]+K.v[r]+D.v[r]+F.v[r];if(r&&v[r]>v[r-1]){ok=false;break;}if(r<h&&!v[r]){ok=false;break;}}if(!ok)continue;PKey key{encodeV(v),encodeV(K.v),H.heavyMask,(uint8_t)D.d};if(seen.insert(key).second)out.push_back({v,K.v,H.heavyMask,(uint8_t)D.d,(uint8_t)F.f,(uint8_t)(ph+ps+pd+pe)});}
 sort(out.begin(),out.end(),[](const Profile&x,const Profile&y){return x.p<y.p;});cerr<<"patterns h="<<h<<" L="<<L<<" count="<<out.size()<<'\n';return out;}
// All tuple choices from patterns meeting rank caps.  dp[d][f] is a
// six-bit mask of attainable undoubled penalties 0..5.
using State=array<array<uint8_t,56>,12>;
struct Triple{int d,f,p;};
vector<Triple> tuples[m];
vector<int> allowed[m];
State convolve(const State&in,const vector<Triple>&opts){State out{};for(auto q:opts)for(int d=0;d+q.d<=11;d++)for(int f=0;f+q.f<=55;f++)out[d+q.d][f+q.f]|=(in[d][f]<<q.p)&63;return out;}
bool profileTest(){fill(incoming,incoming+m,0);for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(z!=b&&(s[b]>>z&1))incoming[z]++;rankcaps();weights();project();State st{};st[0][0]=1;for(int z=0;z<m;z++){const auto &ps=profilesFor(heavy[z],incoming[z]);bool has[12][56][6]={};tuples[z].clear();allowed[z].clear();for(int i=0;i<(int)ps.size();i++){auto &p=ps[i];bool ok=true;for(int r=0;r<a;r++)if(p.h[r]>caps[z][r]){ok=false;break;}if(!ok)continue;allowed[z].push_back(i);if(!has[p.d][p.f][p.p]){has[p.d][p.f][p.p]=true;tuples[z].push_back({p.d,p.f,p.p});}}if(tuples[z].empty())return false;st=convolve(st,tuples[z]);}return st[11][55];}

}
namespace cp {
// Universal condition bitsets, indexed by (heavy bit, incoming singleton count,
// lower histogram count, required multiplicity at nonzero ranks).
constexpr int WMAX=128, HC=20;
using Bits=array<uint64_t,WMAX>;
struct Index{int W=0,L=0;vector<Bits> own,non;};
Index idx[12][8];bool indexed[12][8];
int sig(int hv,int k,int L){return hv*(L+1)+k;}
int ownkey(int hv,int k,int h,int L){return sig(hv,k,L)*HC+h;}
int nonkey(int hv,int k,int h,int multiplicity,int L){return (sig(hv,k,L)*HC+h)*a+multiplicity;}
void setbit(Bits&b,int j){b[j/64]|=1ULL<<(j%64);}
const Index& indexFor(int h,int L){auto&ix=idx[h][L];if(indexed[h][L])return ix;indexed[h][L]=true;const auto&ps=profilesFor(h,L);ix.L=L;ix.W=(ps.size()+63)/64;if(ix.W>WMAX)abort();ix.own.resize(2*(L+1)*HC);ix.non.resize(2*(L+1)*HC*a);
 for(int j=0;j<(int)ps.size();j++){auto&p=ps[j];int hv=p.heavy&1,k=p.k[0];for(int c=0;c<=p.h[0];c++)setbit(ix.own[ownkey(hv,k,c,L)],j);int cnt[16][HC]={};for(int r=1;r<a;r++)cnt[sig((p.heavy>>r)&1,p.k[r],L)][p.h[r]]++;for(int q=0;q<2*(L+1);q++){int sum=0;for(int c=HC-1;c>=0;c--){sum+=cnt[q][c];for(int t=1;t<=sum;t++)setbit(ix.non[(q*HC+c)*a+t],j);}}}
 return ix;}
const Index* ixz[m];const vector<Profile>* psz[m];Bits root[m],states[m+1][m];
int rootMin[m];
int first(const Bits&x,int W){for(int w=0;w<W;w++)if(x[w])return w*64+__builtin_ctzll(x[w]);return -1;}
int firstAnd(const Bits&x,const Bits&y,int W){for(int w=0;w<W;w++)if(x[w]&y[w])return w*64+__builtin_ctzll(x[w]&y[w]);return -1;}
void intersect(Bits&x,const Bits&y,int W){for(int w=0;w<W;w++)x[w]&=y[w];}
const Bits& ownerCondition(int z,int hv,int k,int h){return ixz[z]->own[ownkey(hv,k,h,ixz[z]->L)];}
const Bits& nonCondition(int z,int hv,int k,int h,int count){return ixz[z]->non[nonkey(hv,k,h,count,ixz[z]->L)];}
bool initialize(){if(!profileTest())return false;for(int z=0;z<m;z++){int h=heavy[z],L=incoming[z];ixz[z]=&indexFor(h,L);psz[z]=&profilesFor(h,L);root[z].fill(0);for(int j:allowed[z])setbit(root[z],j);states[0][z]=root[z];int j=first(root[z],ixz[z]->W);if(j<0)return false;rootMin[z]=(*psz[z])[j].p;}return true;}
// Check exact global diagonal/edge counts and regret on a filtered pattern family.
bool globalBound(int depth,int budget){State st{};st[0][0]=1;for(int z=0;z<m;z++){bool has[12][56][6]={};vector<Triple> tr;for(int w=0;w<ixz[z]->W;w++)for(uint64_t u=states[depth][z][w];u;u&=u-1){auto&p=(*psz[z])[w*64+__builtin_ctzll(u)];if(p.p<=budget&&!has[p.d][p.f][p.p]){has[p.d][p.f][p.p]=true;tr.push_back({p.d,p.f,p.p});}}if(tr.empty())return false;st=convolve(st,tr);}return st[11][55]&((1<<(budget+1))-1);}
}
