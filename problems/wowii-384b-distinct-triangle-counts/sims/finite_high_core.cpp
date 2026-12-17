// Exact bounded high-core proof for WOWII 384b, distinct counts <=12.
// C++20; no external graph census or solver. All arithmetic is integer.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <unordered_set>
#include <cstdlib>
using namespace std;
using U=uint64_t;
constexpr int MAX=10;
int h,k,F;array<int,MAX>A,deg,t,ext,pet;int edges[MAX][MAX];
vector<pair<int,int>>opts;
long long roots[11]{},nodes[11]{},cuts[11]{},crit[11]{},filtered[11]{};
U extend(int n,U m,int w){U z=0;int b0=0,b1=0;for(int u=0;u<n+1;u++)for(int v=u+1;v<n+1;v++,b1++){if(v==n){if(w>>u&1)z|=1ull<<b1;}else{if(m>>b0&1)z|=1ull<<b1;b0++;}}return z;}
// Canonical labeling: isomorphism-invariant equitable color refinement,
// followed by every permutation inside each stable color class.
U canon(int n,U m){array<int,MAX>B{},C{},p{};int b=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,b++)if(m>>b&1){B[u]|=1<<v;B[v]|=1<<u;}for(int u=0;u<n;u++){C[u]=popcount((unsigned)B[u]);p[u]=u;}
for(;;){array<U,MAX>sig{};for(int u=0;u<n;u++){sig[u]=U(C[u])<<48;for(int R=B[u];R;R&=R-1){int v=countr_zero((unsigned)R);sig[u]+=1ull<<(4*C[v]);}}sort(p.begin(),p.begin()+n,[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});array<int,MAX>newC{};int c=0;for(int i=1;i<n;i++){if(sig[p[i]]!=sig[p[i-1]])c++;newC[p[i]]=c;}if(newC==C)break;C=newC;}
vector<pair<int,int>>parts;for(int i=0;i<n;){int j=i+1;while(j<n&&C[p[j]]==C[p[i]])j++;if(j-i>1)parts.push_back({i,j});i=j;}U best=~0ull;
while(true){U z=0;int b=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,b++)if(B[p[u]]>>p[v]&1)z|=1ull<<b;best=min(best,z);int i=0;for(;i<(int)parts.size();i++){auto[l,r]=parts[i];if(next_permutation(p.begin()+l,p.begin()+r))break;}if(i==(int)parts.size())break;}return best;}
void reset(){ext.fill(0);pet.fill(0);for(int i=0;i<h;i++)for(int j=0;j<h;j++)edges[i][j]=0;opts.clear();}
void init(int n,U m){h=n;F=(1<<h)-1;k=(h+3)/2;A.fill(0);int b=0;for(int u=0;u<h;u++)for(int v=u+1;v<h;v++,b++)if(m>>b&1){A[u]|=1<<v;A[v]|=1<<u;}for(int u=0;u<h;u++){deg[u]=popcount((unsigned)A[u]);t[u]=0;for(int R=A[u];R;R&=R-1)t[u]+=popcount((unsigned)(A[u]&A[countr_zero((unsigned)R)]));t[u]/=2;}reset();}
// For selected high subset S, all triangle/subdivision vertices adjacent to S
// must remain outside. Hence each selected high vertex gets every external
// neighbor; min guaranteed external support is max(3-degH,explicit support).
// All compatible single subdivision vertices can be selected; every compatible
// petal contributes exactly one of its two degree-two vertices.
bool feasible(int low){for(int S=0;S<=F;S++){int n=popcount((unsigned)S);if(n+low<k)continue;bool good=true;for(int R=S;R;R&=R-1){int u=countr_zero((unsigned)R);if(popcount((unsigned)(A[u]&~S))+max(ext[u],3-deg[u])<2){good=false;break;}}if(!good)continue;for(int u=0;u<h;u++)if(!(S>>u&1)){n+=pet[u];for(int v=u+1;v<h;v++)if(!(S>>v&1))n+=edges[u][v];}if(n>=k)return true;}return false;}
void fail(int used){cerr<<"POTENTIAL h="<<h<<" used="<<used<<" t=";for(int i=0;i<h;i++)cerr<<t[i]<<",";cerr<<" H=";for(int i=0;i<h;i++)cerr<<A[i]<<",";cerr<<" petals=";for(int i=0;i<h;i++)cerr<<pet[i]<<",";cerr<<" edges=";for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)if(edges[i][j])cerr<<i<<","<<j<<":"<<edges[i][j]<<";";cerr<<"\n";exit(1);}
// Odd h=2k-3: high counts must be distinct and >=2; count 1 comes
// from a degree-two triangle vertex. Low vertices <= h+1. Enumerate all
// triangle attachments as a multiset; ignore other low vertices as forced.
void oddrec(int start,int used){nodes[h]++;if(feasible(used)){cuts[h]++;return;}
U vals=0;for(int i=0;i<h;i++)if(t[i]>=2)vals|=1ull<<t[i];int distinct=popcount(vals);if(distinct==h&&used>0){crit[h]++;fail(used);}if(used>=h+1)return;if(distinct+2*(h+1-used)<h)return;
for(int q=start;q<(int)opts.size();q++){auto[u,v]=opts[q];if(u==v){if(used+2>h+1)continue;pet[u]++;ext[u]+=2;t[u]++;oddrec(q,used+2);pet[u]--;ext[u]-=2;t[u]--;}
else{edges[u][v]++;ext[u]++;ext[v]++;t[u]++;t[v]++;oddrec(q,used+1);edges[u][v]--;ext[u]--;ext[v]--;t[u]--;t[v]--;}}}
// Even h=2k-2: low degree-two vertices encode a matching of high endpoints.
// Each high triangle count can grow by at most one. At least h-1 distinct
// high values >=2 are necessary. This union bound is only a safe prune.
bool poss(int unused){U vals=0;for(int u=0;u<h;u++){vals|=1ull<<t[u];if(unused>>u&1)vals|=1ull<<(t[u]+1);}return popcount(vals&~3ull)>=h-1;}
void evenrec(int unused,int used,int one){nodes[h]++;if(!poss(unused))return;if(feasible(used)){cuts[h]++;return;}if(!unused){U vals=1;if(one)vals|=2;for(int u=0;u<h;u++)vals|=1ull<<t[u];if(popcount(vals)>=h+1){crit[h]++;fail(used);}return;}
int u=countr_zero((unsigned)unused),R=unused^(1<<u);evenrec(R,used,one);for(int M=R;M;M&=M-1){int v=countr_zero((unsigned)M),tr=(A[u]>>v)&1;edges[u][v]=1;ext[u]=ext[v]=1;t[u]+=tr;t[v]+=tr;evenrec(R^(1<<v),used+1,one||tr);t[u]-=tr;t[v]-=tr;ext[u]=ext[v]=0;edges[u][v]=0;}}
void check(){roots[h]++;if(h%2){for(int u=0;u<h;u++)for(int v=u+1;v<h;v++)if(A[u]>>v&1)opts.push_back({u,v});for(int u=0;u<h;u++)opts.push_back({u,u});oddrec(0,0);}else if(poss(F)){filtered[h]++;evenrec(F,0,0);}}
int main(){vector<U> cur{0};const int expected[]={0,1,2,4,11,34,156,1044,12346,274668};for(int n=1;n<=9;n++){
if((int)cur.size()!=expected[n]){cerr<<"graph count mismatch n="<<n<<"\n";return 2;}cerr<<"canonical graphs n="<<n<<": "<<cur.size()<<"\n";
if(n>=3)for(U m:cur){init(n,m);check();}
if(n==9)break;unordered_set<U> seen;for(U m:cur)for(int w=0;w<(1<<n);w++)seen.insert(canon(n+1,extend(n,m,w)));cur.assign(seen.begin(),seen.end());sort(cur.begin(),cur.end());}
// Every 10-vertex graph has a minimum-degree vertex; remove one, identify
// the remainder with its canonical 9-vertex representative, and reattach.
// It suffices to add vertices whose final degree is minimum, no canonical
// labeling at order ten is needed. Compute triangle counts incrementally.
h=10;F=1023;k=6;for(U m:cur){array<int,9>B{},d{},q{};int b=0;for(int u=0;u<9;u++)for(int v=u+1;v<9;v++,b++)if(m>>b&1){B[u]|=1<<v;B[v]|=1<<u;}for(int u=0;u<9;u++){d[u]=popcount((unsigned)B[u]);for(int R=B[u];R;R&=R-1)q[u]+=popcount((unsigned)(B[u]&B[countr_zero((unsigned)R)]));q[u]/=2;}
for(int w=0;w<512;w++){int dd=popcount((unsigned)w);bool ok=true;for(int u=0;u<9;u++)if(d[u]+((w>>u)&1)<dd){ok=false;break;}if(!ok)continue;int tq=0;for(int u=0;u<9;u++){int v=(w>>u)&1;A[u]=B[u]|(v<<9);deg[u]=d[u]+v;int x=v*popcount((unsigned)(B[u]&w));t[u]=q[u]+x;tq+=x;}A[9]=w;deg[9]=dd;t[9]=tq/2;roots[h]++;if(!poss(F))continue;filtered[h]++;reset();evenrec(F,0,0);}}
for(int i=3;i<=10;i++)cout<<"h="<<i<<" roots="<<roots[i]<<" potential="<<filtered[i]<<" nodes="<<nodes[i]<<" pruned="<<cuts[i]<<" critical="<<crit[i]<<"\n";
cout<<"PASS: every high-core case h<=10, hence |T|<=12.\n";}
