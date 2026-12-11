// Exhaustive reduced-core enumeration; Agent103, 2026-12-11.
// g++ -O3 -std=c++17 torsionall103.cpp -o torsionall103
// Run separately for N=6,7,8; optional second argument fixes E.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using L=long long;
int N=8,M=28,T=56; const int MAXN=8,MAXM=28,MAXT=56; int eid[MAXN][MAXN],tid[MAXN][MAXN][MAXN];array<int,3> tris[MAXT];array<int,2> edges[MAXM];U inc[MAXM],vinc[MAXN]; int te[MAXT][3];
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
vector<vector<pair<int,int>>> links={
{{0,1},{0,2},{1,2}},
{{0,1},{0,2},{1,3},{2,3}},
{{0,1},{0,2},{0,3},{1,2},{1,3}},
{{0,1},{0,4},{1,2},{2,3},{3,4}},
{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}},
{{0,1},{0,2},{0,3},{0,4},{1,4},{2,3}},
{{0,1},{0,3},{1,2},{1,3},{2,4},{3,4}},
{{0,2},{0,4},{1,2},{1,4},{2,3},{3,4}},
{{0,1},{0,5},{1,2},{2,3},{3,4},{4,5}},
{{0,2},{0,3},{1,4},{1,5},{2,3},{4,5}},
{{0,2},{0,4},{1,2},{1,4},{2,3},{2,4},{3,4}},
{{0,1},{0,4},{1,2},{1,3},{1,4},{2,3},{3,4}},
{{0,1},{0,2},{0,4},{1,2},{1,4},{2,3},{3,4}},
{{0,1},{0,2},{0,3},{0,4},{1,5},{2,3},{4,5}},
{{0,1},{0,4},{1,2},{1,4},{2,3},{3,5},{4,5}},
{{0,1},{0,4},{1,2},{1,3},{2,5},{3,4},{4,5}},
{{0,1},{0,3},{1,2},{1,4},{2,5},{3,4},{4,5}},
{{0,1},{0,2},{0,3},{1,4},{1,5},{2,3},{4,5}},
{{0,1},{0,6},{1,2},{2,3},{3,4},{4,5},{5,6}},
{{0,1},{0,4},{1,4},{2,3},{2,5},{3,6},{5,6}}};
// independent coverage check of the 20 link representatives
void check_links(){int ee[7][7]={},c=0;vector<pair<int,int>> pairlist;for(int a=0;a<7;a++)for(int b=a+1;b<7;b++){ee[a][b]=ee[b][a]=c++;pairlist.push_back({a,b});}vector<unsigned char> covered(1<<21);for(auto&ln:links){array<int,7> p={0,1,2,3,4,5,6};do{int mask=0;for(auto [a,b]:ln)mask|=1<<ee[p[a]][p[b]];covered[mask]=1;}while(next_permutation(p.begin(),p.end()));}int count=0;for(int mask=0;mask<(1<<21);mask++){int k=pc(mask);if(k<3||k>7)continue;int deg[7]={};for(U z=mask;z;z&=z-1){auto[a,b]=pairlist[low(z)];deg[a]++;deg[b]++;}int used=0;bool ok=true;for(int d:deg){if(d==1)ok=false;if(d)used++;}if(ok&&used>=3){if(!covered[mask])throw runtime_error("uncovered link");count++;}}cerr<<"link masks covered "<<count<<"\n";}
int par[MAXN];int root(int x){while(x!=par[x])x=par[x];return x;}
// Bareiss determinant, chord coordinates of an integral graph-cycle basis.
L det(U picked,U graph){int sz=pc(picked),row[MAXM];fill(row,row+MAXM,-1);iota(par,par+N,0);int r=0;for(U z=graph;z;z&=z-1){int e=low(z);auto[a,b]=edges[e];int ra=root(a),rb=root(b);if(ra!=rb)par[ra]=rb;else row[e]=r++;}if(r!=sz)throw runtime_error("wrong graph cycle rank");L A[21][21]={};int j=0;for(U z=picked;z;z&=z-1,j++){int t=low(z);for(int k=0;k<3;k++)if(row[te[t][k]]>=0)A[row[te[t][k]]][j]=k==1?-1:1;}L prev=1,sign=1;for(int k=0;k<sz-1;k++){int i=k;while(i<sz&&!A[i][k])i++;if(i==sz)return 0;if(i!=k){for(int j=k;j<sz;j++)swap(A[i][j],A[k][j]);sign=-sign;}L p=A[k][k];for(int i=k+1;i<sz;i++)for(int j=k+1;j<sz;j++){__int128 x=(__int128)A[i][j]*p-(__int128)A[i][k]*A[k][j];if(x%prev)throw runtime_error("nonexact Bareiss");x/=prev;if(x<LLONG_MIN||x>LLONG_MAX)throw runtime_error("integer overflow");A[i][j]=(L)x;}for(int i=k+1;i<sz;i++)A[i][k]=0;prev=p;}return sign*A[sz-1][sz-1];}
int nullity2(U picked,U graph){int sz=pc(picked),row[MAXM];fill(row,row+MAXM,-1);iota(par,par+N,0);int r=0;for(U z=graph;z;z&=z-1){int e=low(z);auto[a,b]=edges[e];int ra=root(a),rb=root(b);if(ra!=rb)par[ra]=rb;else row[e]=r++;}U basis[21]={};int rank=0;for(U z=picked;z;z&=z-1){int t=low(z);U x=0;for(int e:te[t])if(row[e]>=0)x^=bit(row[e]);while(x){int i=low(x);if(basis[i])x^=basis[i];else{basis[i]=x;rank++;break;}}}return sz-rank;}
map<int,L> h4;
U graph;int target; L calls=0,leaves=0;map<L,L> hist;int configMin=0;int linkDegree[MAXN];
void leaf(U picked){if(pc(picked)!=target)throw runtime_error("triangle count");for(U z=graph;z;z&=z-1)if(pc(inc[low(z)]&picked)<2)throw runtime_error("edge count");for(int v=0;v<N;v++)if(pc(vinc[v]&picked)<configMin)throw runtime_error("vertex minimum");leaves++; L d=llabs(det(picked,graph));hist[d]++; if(d==4)h4[nullity2(picked,graph)]++; if(d>=5){cout<<"large det "<<d<<" facets ";for(U z=picked;z;z&=z-1){for(int v:tris[low(z)])cout<<v+1;cout<<" ";}cout<<"\n";}}
void dfs(U picked,U avail){calls++;int remaining=target-pc(picked);if(remaining<0||pc(avail)<remaining)return;int deficit=0;U chosen=0;int need=0,best=INT_MAX;
for(U z=graph;z;z&=z-1){int e=low(z),have=pc(inc[e]&picked);if(have>=2)continue;int n=2-have;U a=inc[e]&avail;int m=pc(a);if(m<n)return;deficit+=n;int cost=(1<<m);if(n==1)cost-=1;else cost-=1+m;if(cost<best){best=cost;chosen=a;need=n;}}
if(deficit>3*remaining)return;
int vdef=0;for(int v=1;v<N;v++){int have=pc(vinc[v]&picked),need=max(0,configMin-have);if(need>pc(vinc[v]&avail))return;vdef+=need;}if(vdef>3*remaining)return;
// Every vertex has at least as many incident faces as the chosen minimum vertex.
// The minimum-incident-faces choice justifies this additional prune.
if(!chosen){if(remaining==0){leaf(picked);return;}int e=low(avail);U b=bit(e);dfs(picked|b,avail^b);dfs(picked,avail^b);return;}
if(remaining==0)return;U next=avail&~chosen;for(U s=chosen;;s=(s-1)&chosen){int k=pc(s);if(k>=need&&k<=remaining)dfs(picked|s,next);if(!s)break;}}
void config(U fixed,U g,int E){graph=g;target=E-N+1;configMin=pc(fixed);
iota(par,par+N,0);for(U z=g;z;z&=z-1){auto[a,b]=edges[low(z)];par[root(a)]=root(b);}for(int i=1;i<N;i++)if(root(i)!=root(0))return;U avail=0;for(int t=0;t<T;t++){auto[a,b,c]=tris[t];if(!a)continue;U all=bit(te[t][0])|bit(te[t][1])|bit(te[t][2]);if((all&g)==all)avail|=bit(t);}dfs(fixed,avail);}
void missing(U fixed,U base,U possible,int miss,int E){if(miss==0){config(fixed,base,E);return;}while(pc(possible)>=miss){U b=bit(low(possible));possible^=b;missing(fixed,base^b,possible,miss-1,E);}}
int main(int argc,char**argv){N=argc>1?atoi(argv[1]):8;if(N<6||N>8)return 2;M=N*(N-1)/2;T=N*(N-1)*(N-2)/6;int e0=argc>2?atoi(argv[2]):3*(N-1),e1=argc>2?e0:M;int p=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){eid[a][b]=eid[b][a]=p;edges[p++]={a,b};}p=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){tris[p]={a,b,c};tid[a][b][c]=p;te[p][0]=eid[a][b];te[p][1]=eid[a][c];te[p][2]=eid[b][c];for(int e:te[p])inc[e]|=bit(p);for(int v:tris[p])vinc[v]|=bit(p);p++;}check_links();U all=bit(M)-1;for(int i=0;i<(int)links.size();i++){bool ok=true;for(auto[a,b]:links[i])if(a>=N-1||b>=N-1)ok=false;if(!ok)continue;U fixed=0,linkEdges=0,used=0;for(auto[a,b]:links[i]){a++;b++;fixed|=bit(tid[0][a][b]);linkEdges|=bit(eid[a][b]);used|=bit(a)|bit(b);}U base=all;for(int v=1;v<N;v++)if(!(used&bit(v)))base^=bit(eid[0][v]);U possible=base&~(linkEdges|(bit(N-1)-1));for(int E=e0;E<=e1;E++){int miss=pc(base)-E;if(miss<0||miss>pc(possible)||N*pc(fixed)>3*(E-N+1))continue;L l0=leaves,c0=calls;auto h0=hist;missing(fixed,base,possible,miss,E);cerr<<"N "<<N<<" link "<<i<<" E "<<E<<" calls "<<calls-c0<<" leaves "<<leaves-l0<<" hist";for(auto[d,k]:hist)if(k!=h0[d])cerr<<" "<<d<<":"<<k-h0[d];cerr<<"\n";}}cerr<<"TOTAL N "<<N<<" calls "<<calls<<" leaves "<<leaves<<" hist ";for(auto[d,k]:hist)cerr<<d<<":"<<k<<" ";cerr<<"\n";for(auto [n,k]:h4)cerr<<"det4 nullity mod2 "<<n<<" count "<<k<<"\n";if(!hist.empty()&&hist.rbegin()->first>4)return 1;}
