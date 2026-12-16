// Exact pattern CSP for a fixed ten-type profile and high packing anchor.
// Depends on pack30.cpp solely for literal geometry and canonical packing enumeration.
#define main pack_main
#include "pack30.cpp"
#undef main
#include <bitset>
#include <cstring>
#include <sstream>
#include <tuple>
using M=uint16_t;
constexpr M ALLT=1023;
struct B {
 uint64_t x[4]{};
 bool any()const{return x[0]|x[1]|x[2]|x[3];}
 int count()const{return __builtin_popcountll(x[0])+__builtin_popcountll(x[1])+__builtin_popcountll(x[2])+__builtin_popcountll(x[3]);}
 void set(int i){x[i>>6]|=1ull<<(i&63);}
 B operator&(const B&b)const{return {{x[0]&b.x[0],x[1]&b.x[1],x[2]&b.x[2],x[3]&b.x[3]}};}
 B operator|(const B&b)const{return {{x[0]|b.x[0],x[1]|b.x[1],x[2]|b.x[2],x[3]|b.x[3]}};}
 B operator~()const{return {{~x[0],~x[1],~x[2],~x[3]}};}
 B& operator|=(const B&b){for(int i=0;i<4;i++)x[i]|=b.x[i];return *this;}
 bool operator==(const B&b)const{return x[0]==b.x[0]&&x[1]==b.x[1]&&x[2]==b.x[2]&&x[3]==b.x[3];}
};
struct Profile {int id,k,a;array<int,3> m;array<int,10> S,N;array<array<int,3>,10> t;array<M,3> allow{},sat{};array<int,10> clo{},chi{};B all;array<B,10> tm;};
array<array<int,3>,21> T;array<array<int,5>,120> sv;int pos[120][100];array<array<int,6>,100> vs;array<array<int,5>,243> words;array<array<int,3>,243> ht;
B hm[21],cm[5][3],pm[5][5][3][3],holemask[32][3][6];
int wordtype[243];
struct Edge{int s,t,a,b,c,d;}; vector<Edge> edges;
struct Star {bool cycle;array<int,6> s,p,l,r;};Star star[100];
vector<pair<vector<int>,vector<int>>> trades;
struct State{array<B,120> d;array<uint8_t,100> v;array<M,100> req{};array<array<M,3>,100> need{},ban{};};
struct Anchor{U sel=0,H=0;array<int,3> q;array<int,120> hp{};};
uint64_t nodes2=0,rounds2=0,roots2=0,rootpass=0,cutoff2=0,cyclechecks=0,cycleshrink=0;bool stopped2=false;array<uint64_t,12> fail{};
int histindex(array<int,3> t){int j=find(T.begin(),T.end(),t)-T.begin();assert(j<21);return j;}
void init15(){setup();int i=0;for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++)T[i++]={a,b,5-a-b};memset(pos,-1,sizeof(pos));
 for(int s=0;s<120;s++){int j=0;for(U x=view[s];x;x&=x-1){int v=lo(x);pos[s][v]=j;sv[s][j++]=v;}assert(j==5);}for(int v=0;v<100;v++){int j=0;for(U x=rows[v];x;x&=x-1)vs[v][j++]=lo(x);assert(j==6);}
 for(int w=0;w<243;w++){int q=w;for(int p=0;p<5;p++){int c=q%3;q/=3;words[w][p]=c;ht[w][c]++;cm[p][c].set(w);}hm[histindex(ht[w])].set(w);for(int a=0;a<5;a++)for(int b=0;b<5;b++)pm[a][b][words[w][a]][words[w][b]].set(w);for(int m=0;m<32;m++){int h[3]={};for(int i=0;i<5;i++)if(m>>i&1)h[words[w][i]]++;for(int c=0;c<3;c++)holemask[m][c][h[c]].set(w);}}
 for(int s=0;s<120;s++)for(int t=s+1;t<120;t++){U sh=view[s]&view[t];assert(pc(sh)<=2);if(pc(sh)==2){int v=lo(sh),w=lo(sh&(sh-1));edges.push_back({s,t,pos[s][v],pos[s][w],pos[t][v],pos[t][w]});}}assert(edges.size()==240);
 for(int v=0;v<100;v++){auto &a=star[v];a.cycle=V[v][0]>=0&&V[v][2]>=0;int q[6][6];memset(q,-1,sizeof(q));for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j){U x=(view[vs[v][i]]&view[vs[v][j]])&~(U(1)<<v);assert(pc(x)<=1);if(x)q[i][j]=lo(x);}for(int i=0;i<6;i++){int n=0;for(int j=0;j<6;j++)n+=q[i][j]>=0;assert(n==(a.cycle?2:1));}
  int ix[6]={};bool used[6]={};if(a.cycle){ix[0]=0;used[0]=1;for(int i=1;i<6;i++){int j=0;while(j<6&&(used[j]||q[ix[i-1]][j]<0))j++;assert(j<6);ix[i]=j;used[j]=1;}assert(q[ix[5]][ix[0]]>=0);}else{for(int i=0;i<6;i+=2){int j=0;while(used[j])j++;ix[i]=j;used[j]=1;int k=0;while(k<6&&q[j][k]<0)k++;assert(k<6&&!used[k]);ix[i+1]=k;used[k]=1;}}
  for(int i=0;i<6;i++){int s=vs[v][ix[i]];a.s[i]=s;a.p[i]=pos[s][v];int l=q[ix[i]][ix[(i+5)%6]],r=q[ix[i]][ix[(i+1)%6]];a.l[i]=l<0?-1:pos[s][l];a.r[i]=r<0?-1:pos[s][r];assert((a.l[i]>=0)+(a.r[i]>=0)==(a.cycle?2:1));}}
 // All 4- and 6-side incidence trades from equal-view seeds.
 auto orb=[&](const vector<string>&A,const vector<string>&C,int expected){set<pair<vector<int>,vector<int>>> all;for(auto p:P)for(int rev=0;rev<2;rev++){vector<int>a,b;for(int k=0;k<2;k++)for(string w:k?C:A){if(rev)reverse(w.begin(),w.end());array<int,5> t;for(int i=0;i<5;i++)t[i]=p[w[i]-'0'];int s=lower_bound(P.begin(),P.end(),t)-P.begin();assert(s<120);(k?b:a).push_back(s);}sort(a.begin(),a.end());sort(b.begin(),b.end());if(b<a)swap(a,b);all.insert({a,b});}assert((int)all.size()==expected);for(auto tr:all){int diff[100]={};for(int s:tr.first)for(int v:sv[s])diff[v]++;for(int s:tr.second)for(int v:sv[s])diff[v]--;for(int d:diff)assert(!d);trades.push_back(tr);}};
 orb({"02341","10243","12034","20431"},{"02431","10234","12043","20341"},30);
 orb({"03142","04231","13240","14032","23041","24130"},{"03241","04132","13042","14230","23140","24031"},10);
}
Profile readp(istream&f){Profile p;f>>p.id>>p.k>>p.a;for(int&x:p.m)f>>x;for(int&x:p.S)f>>x;for(int&x:p.N)f>>x;if(!f)return p;array<int,3>d;for(int c=0;c<3;c++)d[c]=p.m[c]-p.k*T[p.S[p.a]][c];for(int j=0;j<10;j++){p.t[j]=T[p.S[j]];p.tm[j]=hm[p.S[j]];p.all|=p.tm[j];for(int w=0;w<243;w++)if(ht[w]==p.t[j])wordtype[w]=j;int u=0,l=0;for(int c=0;c<3;c++){int e=p.m[c]-p.N[j]*p.t[j][c];assert(e>=0);u+=min(d[c],e);l+=max(0,d[c]+e-p.m[c]);if(p.t[j][c])p.allow[c]|=1<<j;if(!e)p.sat[c]|=1<<j;}p.clo[j]=100-5*p.k-u;p.chi[j]=100-5*p.k-l;}return p;}
Anchor anchor15(U sel,const Profile&p){Anchor a;a.sel=sel;U cov=0;for(U x=sel;x;x&=x-1){int s=lo(x);assert(!(cov&view[s]));cov|=view[s];}assert(pc(sel)==p.k);a.H=((U(1)<<100)-1)^cov;for(int c=0;c<3;c++)a.q[c]=p.m[c]-p.k*p.t[p.a][c];for(int s=0;s<120;s++)for(int i=0;i<5;i++)if(a.H>>sv[s][i]&1)a.hp[s]|=1<<i;return a;}
State initial(const Anchor&a,const Profile&p){State s;s.v.fill(7);s.d.fill(p.all&~p.tm[p.a]);for(U z=a.sel;z;z&=z-1)s.d[lo(z)]=p.tm[p.a];return s;}
bool reduce(B&x,B mask,bool&change){B y=x&mask;if(!(x==y))x=y,change=true;return x.any();}
bool reduce8(uint8_t&x,int m,bool&change){int y=x&m;if(y!=x)x=y,change=true;return y!=0;}
M types(B d,const Profile&p){M t=0;for(int j=0;j<10;j++)if((d&p.tm[j]).any())t|=1<<j;return t;}
B masktypes(M t,const Profile&p){B b;for(M x=t;x;x&=x-1)b|=p.tm[lo(x)];return b;}
int colors(B d,int a){int r=0;for(int c=0;c<3;c++)if((d&cm[a][c]).any())r|=1<<c;return r;}
B maskcolors(int m,int a){B b;for(int c=0;c<3;c++)if(m>>c&1)b|=cm[a][c];return b;}
// Exact clique all-different matching with mandatory type slots (A83 matching method).
bool palette(const array<M,6>& sd,M allowed,M mandatory,array<M,6>&sup,M&must,M&poss){
 if(mandatory&~allowed||pc(allowed)<6||pc(mandatory)>6)return false;array<M,10>d{};for(int i=0;i<6;i++)if(!(d[i]=sd[i]&allowed))return false;for(int i=6;i<10;i++)d[i]=ALLT&~mandatory;
 array<int,10> ord{0,1,2,3,4,5,6,7,8,9},match;match.fill(-1);sort(ord.begin(),ord.end(),[&](int i,int j){return pc(d[i])<pc(d[j]);});
 for(int i:ord){M seen=0;auto aug=[&](auto&&self,int u)->bool{for(M x=d[u]&~seen;x;x&=x-1){M bit=x&-x;if(seen&bit)continue;seen|=bit;int j=lo(bit);if(match[j]<0||self(self,match[j])){match[j]=u;return true;}}return false;};if(!aug(aug,i))return false;}
 array<M,10> reach;for(int j=0;j<10;j++)reach[j]=d[match[j]];for(int k=0;k<10;k++)for(int j=0;j<10;j++)if(reach[j]>>k&1)reach[j]|=reach[k];
 poss=0;M dummy=0;for(int j=0;j<10;j++){M r=0;for(M x=d[match[j]];x;x&=x-1){int k=lo(x);if(reach[k]>>j&1)r|=1<<k;}assert(r);if(match[j]<6){sup[match[j]]=r;poss|=r;}else dummy|=r;}must=ALLT&~dummy;return true;
}
// Exact double-overlap arc consistency, with cached fixed-point domains.
int singletonType(B d,const Profile&p){assert(d.any());int w=0;while(!d.x[w])w++;int j=wordtype[64*w+__builtin_ctzll(d.x[w])];return (d&~p.tm[j]).any()?-1:j;}
struct EdgeCache{B a,b;bool ready=false;};
bool pairarc(State&st,const Profile&p,bool&changed,vector<EdgeCache>&cache){for(size_t i=0;i<edges.size();i++){auto e=edges[i];B A=st.d[e.s],D=st.d[e.t];auto &q=cache[i];if(q.ready&&A==q.a&&D==q.b)continue;B aa,bb;for(int c=0;c<3;c++)for(int d=0;d<3;d++){B a=A&pm[e.a][e.b][c][d],b=D&pm[e.c][e.d][c][d];if(!a.any()||!b.any())continue;int ta=singletonType(a,p),tb=singletonType(b,p);if(tb>=0)a=a&~p.tm[tb];if(ta>=0)b=b&~p.tm[ta];aa|=a;bb|=b;}if(!reduce(st.d[e.s],aa,changed)||!reduce(st.d[e.t],bb,changed))return false;q={st.d[e.s],st.d[e.t],true};}return true;}
// Full local star: exact six distinct types, central colour and repeated-neighbour
// colours. The repeat graph is a 6-cycle or three disjoint edges. Use 3 dummy
// colours across gaps in the matching case; any gap colour is unconstrained.
// DP state = (row, used type set, entering shared colour). Terminal needs all
// mandatory types and closes the starting colour. Reachability marks supports.
bool starfull(State&st,const Profile&p,int v,bool&changed){auto&a=star[v];array<B,6> sup{};int cs=0;M allmust=ALLT;cycleshrink+=0;
 for(int c=0;c<3;c++)if(st.v[v]>>c&1){M mandatory=st.req[v]|st.need[v][c]|p.sat[c],allowed=p.allow[c]&~st.ban[v][c];if(mandatory&~allowed||pc(mandatory)>6)continue;
  M d[6][3][3]{};B Pm[6][3][3];for(int i=0;i<6;i++)for(int l=0;l<3;l++)for(int r=0;r<3;r++){B b=st.d[a.s[i]]&cm[a.p[i]][c];if(a.l[i]>=0)b=b&cm[a.l[i]][l];if(a.r[i]>=0)b=b&cm[a.r[i]][r];d[i][l][r]=types(b,p)&allowed;Pm[i][l][r]=b;}
  M supported[6][3][3]{};M must=ALLT,poss=0;bool any=false;
  for(int first=0;first<3;first++){int8_t memo[7][1024][3];memset(memo,-1,sizeof(memo));
   auto can=[&](auto&& self,int i,M used,int l)->bool{int8_t &ans=memo[i][used][l];if(ans>=0)return ans;if(pc(mandatory&~used)>6-i)return ans=0;if(i==6)return ans=(l==first&&!(mandatory&~used));for(int r=0;r<3;r++)for(M z=d[i][l][r]&~used;z;z&=z-1)if(self(self,i+1,used|(z&-z),r))return ans=1;return ans=0;};
   if(!can(can,0,0,first))continue;any=true;bool seen[7][1024][3]{};
   auto visit=[&](auto&& self,int i,M used,int l)->void{if(seen[i][used][l])return;seen[i][used][l]=true;if(i==6){must&=used;poss|=used;return;}for(int r=0;r<3;r++)for(M z=d[i][l][r]&~used;z;z&=z-1){M b=z&-z;if(can(can,i+1,used|b,r)){supported[i][l][r]|=b;self(self,i+1,used|b,r);}}};visit(visit,0,0,first);
  }
  if(any){cs|=1<<c;allmust&=must;for(int i=0;i<6;i++)for(int l=0;l<3;l++)for(int r=0;r<3;r++)sup[i]|=Pm[i][l][r]&masktypes(supported[i][l][r],p);}
 }
 if(!reduce8(st.v[v],cs,changed))return false;if((st.req[v]|allmust)!=st.req[v])st.req[v]|=allmust,changed=true;for(int i=0;i<6;i++)if(!reduce(st.d[a.s[i]],sup[i],changed))return false;return true;
}
// Hole count: exact cardinality bounds, and exact extension of each row's
// assignments on its hole intersection. With three colours, the subset Hall
// conditions are exactly singleton lower/upper bounds.
bool hole(State&st,const Anchor&a,const Profile&p,bool&changed){int f[3]={},u[3]={};for(U z=a.H;z;z&=z-1){int v=lo(z);for(int c=0;c<3;c++){f[c]+=st.v[v]==(1<<c);u[c]+=bool(st.v[v]>>c&1);}}for(int c=0;c<3;c++){if(f[c]>a.q[c]||u[c]<a.q[c])return false;if(f[c]==a.q[c]||u[c]==a.q[c])for(U z=a.H;z;z&=z-1){int v=lo(z);if(st.v[v]==(1<<c)||!(st.v[v]>>c&1))continue;if(!reduce8(st.v[v],f[c]==a.q[c]?7^(1<<c):1<<c,changed))return false;}}
 memset(f,0,sizeof(f));memset(u,0,sizeof(u));for(U z=a.H;z;z&=z-1){int v=lo(z);for(int c=0;c<3;c++){f[c]+=st.v[v]==(1<<c);u[c]+=bool(st.v[v]>>c&1);}}
 for(int s=0;s<120;s++)if(a.hp[s]){int l[3],r[3];copy(f,f+3,l);copy(u,u+3,r);for(U z=a.H&view[s];z;z&=z-1){int v=lo(z);for(int c=0;c<3;c++){l[c]-=st.v[v]==(1<<c);r[c]-=bool(st.v[v]>>c&1);}}B support=st.d[s];for(int c=0;c<3;c++){B b;for(int k=max(0,a.q[c]-r[c]);k<=min(5,a.q[c]-l[c]);k++)b|=holemask[a.hp[s]][c][k];support=support&b;}if(!reduce(st.d[s],support,changed))return false;}return true;}
struct CliqueCache{bool ready=false;array<B,6> ds;uint8_t v;M req;array<M,3> need,ban,cv,mv;M pv;};
bool propagate(State&st,const Anchor&a,const Profile&p,int mode){vector<EdgeCache> ec(edges.size());array<CliqueCache,100> cc;bool changed=true;while(changed){changed=false;rounds2++;
 // Shared-colour consensus and exact hole block.
 for(int v=0;v<100;v++){int m=st.v[v];for(int s:vs[v])m&=colors(st.d[s],pos[s][v]);if(!reduce8(st.v[v],m,changed)){fail[0]++;return false;}for(int s:vs[v])if(!reduce(st.d[s],maskcolors(m,pos[s][v]),changed)){fail[0]++;return false;}}
 if(!hole(st,a,p,changed)){fail[1]++;return false;}
 if(!pairarc(st,p,changed,ec)){fail[2]++;return false;}
 // Exact matching support of type AND colour, with mandatory/forbidden events.
 array<array<M,3>,100> cv{},mv{};array<M,100> pv{};
 for(int v=0;v<100;v++){auto&q=cc[v];bool same=q.ready&&q.v==st.v[v]&&q.req==st.req[v]&&q.need==st.need[v]&&q.ban==st.ban[v];for(int i=0;i<6&&same;i++)same=q.ds[i]==st.d[vs[v][i]];if(same){cv[v]=q.cv;mv[v]=q.mv;pv[v]=q.pv;continue;}array<B,6> sup{};int cs=0;M must=ALLT;for(int c=0;c<3;c++)if(st.v[v]>>c&1){array<M,6> sd{},z{};for(int i=0;i<6;i++){int s=vs[v][i];sd[i]=types(st.d[s]&cm[pos[s][v]][c],p);}M req=st.req[v]|st.need[v][c]|p.sat[c],allow=p.allow[c]&~st.ban[v][c],m=0,q=0;if(palette(sd,allow,req,z,m,q)){cs|=1<<c;cv[v][c]=q;mv[v][c]=m;must&=m;pv[v]|=q;for(int i=0;i<6;i++){int s=vs[v][i];sup[i]|=masktypes(z[i],p)&cm[pos[s][v]][c];}}}
  if(!reduce8(st.v[v],cs,changed)){fail[3]++;return false;}if((st.req[v]|must)!=st.req[v])st.req[v]|=must,changed=true;for(int i=0;i<6;i++)if(!reduce(st.d[vs[v][i]],sup[i],changed)){fail[3]++;return false;}
  q.ready=true;q.v=st.v[v];q.req=st.req[v];q.need=st.need[v];q.ban=st.ban[v];q.cv=cv[v];q.mv=mv[v];q.pv=pv[v];for(int i=0;i<6;i++)q.ds[i]=st.d[vs[v][i]];
 }
 // Type multiplicity and group coverage, including hole-intersection bounds.
 M td[120];for(int s=0;s<120;s++)td[s]=types(st.d[s],p);
 for(int j=0;j<10;j++){M bit=1<<j;int f=0,u=0;for(M x:td){f+=x==bit;u+=bool(x&bit);}if(f>p.N[j]||u<p.N[j]){fail[4]++;return false;}if(f==p.N[j]||u==p.N[j])for(int s=0;s<120;s++)if(td[s]!=bit&&(td[s]&bit))if(!reduce(st.d[s],f==p.N[j]?~p.tm[j]:p.tm[j],changed)){fail[4]++;return false;}
  for(int g=0;g<8;g++){U z=g<7?groups[g]:a.H;int l=g<7?p.N[j]:p.clo[j],h=g<7?p.N[j]:p.chi[j],f=0,u=0;for(U x=z;x;x&=x-1){int v=lo(x);f+=bool(st.req[v]&bit);u+=bool(pv[v]&bit);}if(f>h||u<l){fail[5]++;return false;}if(f==h||u==l)for(U x=z;x;x&=x-1){int v=lo(x);if(st.req[v]&bit)continue;if(u==l&&(pv[v]&bit)){st.req[v]|=bit;changed=true;}if(f==h)for(int s:vs[v])if(!reduce(st.d[s],~p.tm[j],changed)){fail[5]++;return false;}}}
 }
 for(int j=0;j<10;j++)for(int c=0;c<3;c++)for(int out=0;out<2;out++){M bit=1<<j;int target=out?p.m[c]-p.N[j]*p.t[j][c]:p.N[j]*p.t[j][c];int l=0,u=0;U possible=0,mandatory=0;for(int v=0;v<100;v++)if(st.v[v]&(1<<c)){bool can=out?!(mv[v][c]&bit):bool(cv[v][c]&bit);bool must=out?!(cv[v][c]&bit):bool(mv[v][c]&bit);if(can){u++;possible|=U(1)<<v;}if(must&&st.v[v]==(1<<c)){l++;mandatory|=U(1)<<v;}}
  if(l>target||u<target){fail[6]++;return false;}if(u==target)for(U z=possible;z;z&=z-1){int v=lo(z);if(!reduce8(st.v[v],1<<c,changed)){fail[6]++;return false;}M &x=out?st.ban[v][c]:st.need[v][c];if(!(x&bit))x|=bit,changed=true;}if(l==target)for(int v=0;v<100;v++)if((st.v[v]&(1<<c))&&!(mandatory>>v&1)){M &x=out?st.need[v][c]:st.ban[v][c];if(!(x&bit))x|=bit,changed=true;}
 }
 // Exact possible trade sums on both sides, using 5-coordinate bound 30.
 if(mode>=1){using Q=bitset<1024>;auto conv=[&](Q x,M d){Q y;for(M z=d;z;z&=z-1){auto t=p.t[lo(z)];y|=x<<(32*t[0]+t[1]);}return y;};for(auto&tr:trades){array<Q,2> sums;for(int k=0;k<2;k++){sums[k][0]=1;for(int s:k?tr.second:tr.first)sums[k]=conv(sums[k],types(st.d[s],p));}Q both=sums[0]&sums[1];if(both.none()){fail[7]++;return false;}for(int k=0;k<2;k++)for(int s:k?tr.second:tr.first){M ts=types(st.d[s],p);if(pc(ts)==1)continue;Q x;x[0]=1;for(int t:k?tr.second:tr.first)if(t!=s)x=conv(x,types(st.d[t],p));M ok=0;for(M z=ts;z;z&=z-1){auto t=p.t[lo(z)];if(((x<<(32*t[0]+t[1]))&both).any())ok|=1<<lo(z);}if(!reduce(st.d[s],masktypes(ok,p),changed)){fail[7]++;return false;}}}}
 // The expensive exact star DP is run only when cheaper rules have stabilized.
 if(mode>=2&&!changed){cyclechecks++;for(int v=0;v<100;v++){if(!starfull(st,p,v,changed)){fail[8]++;return false;}}if(changed)cycleshrink++;}
 }return true;}
bool literal(const State&st,const Profile&p){array<int,3>m{};array<int,10>n{};array<int,120>ts{};for(int v=0;v<100;v++){if(pc(st.v[v])!=1)return false;m[lo(st.v[v])]++;}if(m!=p.m)return false;for(int s=0;s<120;s++){array<int,3>h{};for(int v:sv[s])h[lo(st.v[v])]++;int j=find(p.t.begin(),p.t.end(),h)-p.t.begin();if(j==10||!(types(st.d[s],p)>>j&1))return false;n[j]++;ts[s]=j;}if(n!=p.N)return false;for(int v=0;v<100;v++){int mask=0;for(int s:vs[v])mask|=1<<ts[s];if(pc(mask)!=6)return false;}return true;}
int branchmode=0;
bool dfs15(State st,const Anchor&a,const Profile&p,int mode){if(cutoff2&&nodes2>=cutoff2){stopped2=true;return false;}nodes2++;if(!propagate(st,a,p,mode))return false;int best=11,idx=-1,kind=-1,extra=-1,score=-1;M td[120];for(int s=0;s<120;s++)td[s]=types(st.d[s],p);auto offer=[&](int k,int sc,int ki,int ix,int ex=-1){if(k>1&&(k<best||(k==best&&sc>score))){best=k;score=sc;kind=ki;idx=ix;extra=ex;}};
 for(int s=0;s<120;s++){int k=pc(td[s]);int sc=0;if(branchmode){for(int v:sv[s])sc+=12-pc(st.v[v]);for(int v:sv[s])sc+=pc(st.req[v]);sc+=243-st.d[s].count();}offer(k,sc,0,s);}
 for(int v=0;v<100;v++){int k=pc(st.v[v]),sc=0;if(branchmode){for(int s:vs[v])sc+=243-st.d[s].count();sc+=50*pc(st.req[v]);if(a.H>>v&1)sc+=branchmode>=2?2000:100;}offer(k,sc,1,v);}
 if(branchmode>=3)for(int v=0;v<100;v++){M req=st.req[v];if(pc(st.v[v])==1)req|=st.need[v][lo(st.v[v])]|p.sat[lo(st.v[v])];for(M z=req;z;z&=z-1){int j=lo(z),k=0,sc=0;for(int s:vs[v])if(td[s]>>j&1){k++;sc+=243-st.d[s].count();}offer(k,2000+sc,2,v,j);}}
 if(idx<0){if(!literal(st,p))return false;cout<<"WITNESS "<<p.id<<" ";for(int v=0;v<100;v++)cout<<lo(st.v[v]);cout<<"\n";return true;}
 if(kind==2){for(int s:vs[idx])if(td[s]>>extra&1){State q=st;q.d[s]=q.d[s]&p.tm[extra];if(dfs15(q,a,p,mode))return true;if(stopped2)return false;}}
 else{M d=kind==0?td[idx]:st.v[idx];for(M z=d;z;z&=z-1){State q=st;if(kind==0)q.d[idx]=q.d[idx]&p.tm[lo(z)];else q.v[idx]=1<<lo(z);if(dfs15(q,a,p,mode))return true;if(stopped2)return false;}}return false;}
int main(int argc,char**argv){if(argc<7){cerr<<"usage pattern15 profiles id orbitfile lo hi mode [root-only=1] [nodecap=0]\n";return 2;}init15();ifstream f(argv[1]);int id=atoi(argv[2]);Profile p;while(f){p=readp(f);if(f&&p.id==id)break;}assert(f&&p.id==id);ifstream g(argv[3]);assert(g);int l=atoi(argv[4]),h=atoi(argv[5]),mode=atoi(argv[6]);bool rootonly=argc<8||atoi(argv[7]);if(argc>=9)cutoff2=atoll(argv[8]);if(argc>=10)branchmode=atoi(argv[9]);string line;int i=0;uint64_t wins=0;while(getline(g,line)){int ii=i++;if(ii<l||ii>=h)continue;istringstream ss(line);int s;U sel=0;while(ss>>s)sel|=U(1)<<s;auto a=anchor15(sel,p);State st=initial(a,p);roots2++;nodes2++;if(!propagate(st,a,p,mode))continue;rootpass++;if(rootonly){cout<<"ROOT "<<p.id<<" "<<ii<<" ";for(auto x:st.v)cout<<int(x);cout<<" ";for(auto x:st.d)cout<<types(x,p)<<",";cout<<"\n";continue;}if(dfs15(st,a,p,mode)){wins++;break;}if(stopped2)break;}
 cout<<"id="<<id<<" k="<<p.k<<" range="<<l<<","<<h<<" roots="<<roots2<<" rootpass="<<rootpass<<" nodes="<<nodes2<<" rounds="<<rounds2<<" cycles="<<cyclechecks<<","<<cycleshrink<<" wins="<<wins<<" stopped="<<stopped2<<" fail=";for(auto x:fail)cout<<x<<",";cout<<"\n";return stopped2?3:wins?4:0;}
