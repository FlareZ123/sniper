#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <map>
#include <set>
#include <string>
#include <cassert>
#include <cstdint>
using namespace std;using U=uint32_t;using V=uint64_t;constexpr int N=15,H=27,K=6;constexpr U ALL=(1u<<H)-1;
int A[H][H],D[H][H],neg[H],pw[3]={1,3,9};V p3[N];
int bpair[4][2]={{0,1},{2,2},{0,2},{1,1}};
struct Profile{array<int,N> g,b;};vector<Profile> profiles;
U shift(U m,int x){U r=0;while(m){int j=__builtin_ctz(m);m&=m-1;r|=1u<<A[j][x];}return r;}
void prep(){p3[0]=1;for(int i=1;i<N;i++)p3[i]=3*p3[i-1];for(int x=0;x<H;x++)for(int y=0;y<H;y++){int z=0,d=0;for(int p:pw)z+=p*((x/p+y/p)%3),d+=(x/p%3)*(y/p%3);A[x][y]=z;D[x][y]=d%3;}for(int x=0;x<H;x++)neg[x]=A[x][x];}
struct Orbit{array<int,K>a,lc;array<U,1<<K>hole;};vector<Orbit> orb;
void prepB(){set<array<int,K>> seen;long long norm=0;for(int x=1;x<H;x++)for(int y=x;y<H;y++)for(int z=y;z<H;z++){array<int,K>a={1,3,9,x,y,z};U S=1;bool ok=true;for(int w:a){U t=shift(S,w);if(t&1){ok=false;break;}S|=t;}if(!ok)continue;norm++;assert(S==ALL);array<int,K>lam;for(int i=0;i<K;i++){array<int,H> q{};q[0]=1;for(int j=0;j<K;j++)if(i!=j){auto r=q;for(int k=0;k<H;k++)r[A[k][a[j]]]=(r[A[k][a[j]]]-q[k]+3)%3;q=r;}assert(q[0]==1);lam[i]=0;for(int p:pw)lam[i]+=p*((q[p]+2)%3);for(int k=0;k<H;k++)assert(q[k]==(1+D[lam[i]][k])%3);assert(D[lam[i]][a[i]]==1);}
 bool found=false;for(int i=0;i<K&&!found;i++)for(int j=i+1;j<K&&!found;j++)for(int k=j+1;k<K&&!found;k++){array<int,H> inv;inv.fill(-1);bool good=true;for(int t=0;t<H;t++){int v=0;for(int u=0;u<t%3;u++)v=A[v][lam[i]];for(int u=0;u<t/3%3;u++)v=A[v][lam[j]];for(int u=0;u<t/9%3;u++)v=A[v][lam[k]];if(inv[v]>=0){good=false;break;}inv[v]=t;}if(!good)continue;found=true;Orbit o;for(int t=0;t<K;t++){o.lc[t]=inv[lam[t]];o.a[t]=D[lam[i]][a[t]]+3*D[lam[j]][a[t]]+9*D[lam[k]][a[t]];}array<int,K> key=o.a;sort(key.begin(),key.end());if(!seen.insert(key).second)continue;for(int mask=0;mask<(1<<K);mask++){U b=1;for(int t=0;t<K;t++)if(!(mask>>t&1))b|=shift(b,o.a[t]);o.hole[mask]=ALL^b;}orb.push_back(o);}
 assert(found);}cerr<<"B normalized "<<norm<<" dual-coordinate multisets "<<orb.size()<<endl;assert(norm==268&&orb.size()==46);}
void readprofiles(const char*path){ifstream f(path);int g,h,j,u,p,q,r;string dummy;while(f>>g>>h>>j>>u>>p>>q>>r){getline(f,dummy);profiles.push_back({{3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},{1,1,1,1,1,1,1,u,(4-u)%3,bpair[p][0],bpair[p][1],bpair[q][0],bpair[q][1],bpair[r][0],bpair[r][1]}});}assert(profiles.size()==31);}
struct Case{int profile;string ell;map<V,U> eligible;};vector<Case> cases;
V code(string s){assert(s.size()==N);V v=0;for(int i=0;i<N;i++)v+=(s[i]-'0')*p3[i];return v;}
void readcases(const char*path){ifstream f(path);string tag;while(f>>tag){if(tag=="SCALAR"){int p,e,a;string s,w;f>>p>>s>>w>>e>>w>>a;getline(f,w);cases.push_back({p-1,s,{}});for(int j=0;j<e;j++){U mask;f>>tag>>s>>mask;assert(tag=="LAMBDA");cases.back().eligible[code(s)]=mask;}}else{string w;getline(f,w);}}assert(cases.size()==67);}
struct Opt{int g,x,y;};struct Stats{long long triples=0,placements=0,single=0,arc=0,full=0,nodes=0;};Stats total;
struct Solver{Case& c;array<vector<U>,32> fibers;vector<V> elig;array<U,32>S;array<vector<Opt>,K> dom;const Orbit* o;array<int,1<<K> gx;array<U,1<<K> es;array<int,K> order;array<Opt,K> choice;Stats st;
Solver(Case& c):c(c){auto&p=profiles[c.profile];for(U m=0;m<(1u<<N);m++){int g=0,b=0,l=0;for(int i=0;i<N;i++)if(m>>i&1)g^=p.g[i],b+=p.b[i],l+=c.ell[i]-'0';if(!(b%3)&&!(l%3))fibers[g].push_back(m);}for(auto&[v,g]:c.eligible)elig.push_back(v);}
U allowed(int mask,int g){U holes=o->hole[mask],b=ALL;for(U s=S[g];s;s&=s-1){int z=__builtin_ctz(s);U v=0;for(U h=holes;h;h&=h-1)v|=1u<<neg[A[z][__builtin_ctz(h)]];b&=v;if(!b)break;}return b;}
bool compat(int i,Opt a,int j,Opt b){U h=allowed((1<<i)|(1<<j),a.g^b.g);return (h>>A[a.x][b.x]&1)&&(h>>A[a.x][b.y]&1)&&(h>>A[a.y][b.x]&1)&&(h>>A[a.y][b.y]&1);}
bool ac(){bool ch=true;while(ch){ch=false;for(int i=0;i<K;i++)for(int j=0;j<K;j++)if(i!=j){auto&v=dom[i];auto end=remove_if(v.begin(),v.end(),[&](Opt a){for(Opt b:dom[j])if(compat(i,a,j,b))return false;return true;});if(end!=v.end()){v.erase(end,v.end());if(v.empty())return false;ch=true;}}}return true;}
bool dfs(int depth,int mask){st.nodes++;if(depth==K)return true;int i=order[depth];for(Opt a:dom[i]){bool ok=true;for(int sub=mask;;sub=(sub-1)&mask){int k=sub|(1<<i);gx[k]=gx[sub]^a.g;U v=shift(es[sub],a.x)|shift(es[sub],a.y);if(v&~allowed(k,gx[k])){ok=false;break;}es[k]=v;if(!sub)break;}if(ok){choice[i]=a;if(dfs(depth+1,mask|(1<<i)))return true;}}return false;}
void run(){for(V a:elig)for(V b:elig)for(V c0:elig){st.triples++;array<int,N> v;for(int i=0;i<N;i++)v[i]=a/p3[i]%3+3*(b/p3[i]%3)+9*(c0/p3[i]%3);array<U,H> type{};for(int l=0;l<H;l++){V w=0;for(int i=0;i<N;i++)w+=p3[i]*D[l][v[i]];auto it=c.eligible.find(w);if(it!=c.eligible.end())type[l]=it->second;}bool built=false;for(auto& ob:orb){o=&ob;bool ok=true;for(int i=0;i<K;i++)if(!type[o->lc[i]]){ok=false;break;}if(!ok)continue;st.placements++;if(!built){built=true;S.fill(0);for(int g=0;g<32;g++)for(U m:fibers[g]){int z=0;for(U n=m;n;n&=n-1)z=A[z][v[__builtin_ctz(n)]];S[g]|=1u<<z;}}for(int i=0;i<K;i++){dom[i].clear();for(U t=type[o->lc[i]];t;t&=t-1){int g=__builtin_ctz(t);U h=allowed(1<<i,g);for(U q=h;q;q&=q-1){int x=__builtin_ctz(q),y=A[o->a[i]][neg[x]];if(x<=y&&(h>>y&1))dom[i].push_back({g,x,y});}}if(dom[i].empty()){ok=false;break;}}if(!ok)continue;st.single++;if(!ac())continue;st.arc++;for(int i=0;i<K;i++)order[i]=i;sort(order.begin(),order.end(),[&](int i,int j){return dom[i].size()<dom[j].size();});gx[0]=0;es[0]=1;if(!dfs(0,0))continue;st.full++;cerr<<"FULL witness profile "<<c.profile+1<<" ell "<<c.ell<<" C ";for(int x:v)cerr<<x<<",";cerr<<" B ";for(int x:o->a)cerr<<x<<",";cerr<<" splits ";for(auto a:choice)cerr<<a.g<<":"<<a.x<<":"<<a.y<<" ";cerr<<endl;}}}
};
int main(int argc,char**argv){assert(argc==3);prep();prepB();readprofiles(argv[1]);readcases(argv[2]);int id=0;for(auto&c:cases){Solver s(c);s.run();auto t=s.st;total.triples+=t.triples;total.placements+=t.placements;total.single+=t.single;total.arc+=t.arc;total.full+=t.full;total.nodes+=t.nodes;cout<<"case "<<++id<<" profile "<<c.profile+1<<" triples "<<t.triples<<" placements "<<t.placements<<" single "<<t.single<<" arc "<<t.arc<<" full "<<t.full<<" nodes "<<t.nodes<<endl;}cerr<<"TOTAL cases "<<id<<" triples "<<total.triples<<" placements "<<total.placements<<" single "<<total.single<<" arc "<<total.arc<<" full "<<total.full<<" nodes "<<total.nodes<<endl;assert(id==67&&total.triples==130287&&total.placements==4816770&&total.single==1700490&&total.arc==0&&total.full==0);}
