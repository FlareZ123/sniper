// Balanced high-multiplicity packing anchor, exact propagation, and exhaustive residual solver.
#define main pack_main
#include "pack30.cpp"
#undef main
#include <bitset>
#include <sstream>
#include <tuple>
#include <cstring>
using M=uint16_t;
constexpr M ALLT=1023;
struct Profile {int id,k,a;array<int,3> m;array<int,10> S,N;array<array<int,3>,10> t;array<M,3> allow{},sat{};array<int,10> clo{},chi{};};
array<array<int,3>,21> T;
array<array<int,5>,120> sv;
array<array<int,6>,100> vs;
array<array<array<int,4>,2>,30> trade;
struct State {array<uint8_t,100> v;array<M,120> s;array<M,100> req{};array<array<M,3>,100> need{},ban{};};
struct Anchor {U sel=0,H=0;vector<U> block;vector<array<int,3>> quota;array<int,100> owner;array<vector<pair<int,U>>,120> parts;};
uint64_t nodes2=0,rounds2=0,rootpass=0,cutoff2=0,roots2=0;bool stopped2=false;
int stage=0;array<uint64_t,10> fails{};
void init83(){setup();int i=0;for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++)T[i++]={a,b,5-a-b};for(int s=0;s<120;s++){int j=0;for(U x=view[s];x;x&=x-1)sv[s][j++]=lo(x);assert(j==5);}for(int v=0;v<100;v++){int j=0;for(U x=rows[v];x;x&=x-1)vs[v][j++]=lo(x);assert(j==6);}
 map<array<int,5>,int> keys;array<array<int,2>,30> n{};auto key=[&](int a,int b,int c,int d,int e){array<int,5> k{a,min(b,c),max(b,c),min(d,e),max(d,e)};if(!keys.count(k))keys[k]=keys.size();return keys[k];};for(int s=0;s<120;s++){auto[a,b,c,d,e]=P[s];int u=key(a,b,c,d,e),v=key(e,a,b,c,d);int par=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)par^=P[s][i]>P[s][j];if(par)swap(u,v);trade[u][0][n[u][0]++]=s;trade[v][1][n[v][1]++]=s;}assert(keys.size()==30);for(int j=0;j<30;j++){assert(n[j][0]==4&&n[j][1]==4);U a=0,b=0;for(int s:trade[j][0]){assert(!(a&view[s]));a|=view[s];}for(int s:trade[j][1]){assert(!(b&view[s]));b|=view[s];}assert(a==b);}}
Profile readp(istream& f){Profile p;f>>p.id>>p.k>>p.a;for(int&x:p.m)f>>x;for(int&x:p.S)f>>x;for(int&x:p.N)f>>x;if(!f)return p;array<int,3> d;for(int c=0;c<3;c++)d[c]=p.m[c]-p.k*T[p.S[p.a]][c];for(int j=0;j<10;j++){p.t[j]=T[p.S[j]];int u=0,l=0;for(int c=0;c<3;c++){int e=p.m[c]-p.N[j]*p.t[j][c];assert(e>=0);u+=min(d[c],e);l+=max(0,d[c]+e-p.m[c]);if(p.t[j][c])p.allow[c]|=1<<j;if(!e)p.sat[c]|=1<<j;}p.clo[j]=100-5*p.k-u;p.chi[j]=100-5*p.k-l;}return p;}
Anchor anchor83(U sel,const Profile&p){Anchor a;a.sel=sel;U cov=0;for(U z=sel;z;z&=z-1){int s=lo(z);assert(!(cov&view[s]));cov|=view[s];a.block.push_back(view[s]);a.quota.push_back(p.t[p.a]);}assert(pc(sel)==p.k);a.H=((U(1)<<100)-1)^cov;a.block.push_back(a.H);array<int,3>d{};for(int c=0;c<3;c++)d[c]=p.m[c]-p.k*p.t[p.a][c];a.quota.push_back(d);for(int i=0;i<(int)a.block.size();i++)for(U z=a.block[i];z;z&=z-1)a.owner[lo(z)]=i;for(int s=0;s<120;s++)for(int i=0;i<(int)a.block.size();i++)if(U x=view[s]&a.block[i])a.parts[s].push_back({i,x});return a;}
State initial(const Anchor&a,const Profile&p){State s;s.v.fill(7);s.s.fill(ALLT^(1<<p.a));for(U z=a.sel;z;z&=z-1)s.s[lo(z)]=1<<p.a;return s;}
bool reduce(M &x,M mask,bool&change){M y=x&mask;if(y!=x)x=y,change=true;return x!=0;}
bool reduce8(uint8_t &x,int mask,bool&change){int y=x&mask;if(y!=x)x=y,change=true;return x!=0;}
// Exact palette matching: add four dummy seats that consume only optional type slots.
// A real edge is supported iff it is in a perfect matching; alternating SCCs give all supports.
bool palette(const array<M,6>& sd,M allowed,M mandatory,array<M,6>&sup,M&must,M&poss){
 if(mandatory&~allowed||pc(allowed)<6||pc(mandatory)>6)return false;
 array<M,10>d{};for(int i=0;i<6;i++)if(!(d[i]=sd[i]&allowed))return false;for(int i=6;i<10;i++)d[i]=ALLT&~mandatory;
 array<int,10> ord{0,1,2,3,4,5,6,7,8,9},match;match.fill(-1);sort(ord.begin(),ord.end(),[&](int i,int j){return pc(d[i])<pc(d[j]);});
 for(int i:ord){M seen=0;auto aug=[&](auto&&self,int u)->bool{for(M x=d[u]&~seen;x;x&=x-1){M bit=x&-x;if(seen&bit)continue;seen|=bit;int j=lo(bit);if(match[j]<0||self(self,match[j])){match[j]=u;return true;}}return false;};if(!aug(aug,i))return false;}
 array<M,10> reach;for(int j=0;j<10;j++)reach[j]=d[match[j]];for(int k=0;k<10;k++)for(int j=0;j<10;j++)if(reach[j]>>k&1)reach[j]|=reach[k];
 poss=0;M dummy=0;for(int j=0;j<10;j++){M r=0;for(M x=d[match[j]];x;x&=x-1){int k=lo(x);if(reach[k]>>j&1)r|=1<<k;}assert(r);if(match[j]<6){sup[match[j]]=r;poss|=r;}else dummy|=r;}must=ALLT&~dummy;return true;
}
// Necessary support intervals for each seat, using exact quotas in every disjoint anchor block.
bool propagate(State&st,const Anchor&a,const Profile&p,int mode){bool changed=true;while(changed){changed=false;rounds2++;
 // Exact group colour cardinalities.
 vector<array<int,3>> f(a.block.size()),u(a.block.size());for(int i=0;i<(int)a.block.size();i++){for(U z=a.block[i];z;z&=z-1){int v=lo(z);for(int c=0;c<3;c++){f[i][c]+=st.v[v]==(1<<c);u[i][c]+=bool(st.v[v]&(1<<c));}}for(int c=0;c<3;c++){int q=a.quota[i][c];if(f[i][c]>q||u[i][c]<q){fails[0]++;return false;}if(f[i][c]==q||u[i][c]==q)for(U z=a.block[i];z;z&=z-1){int v=lo(z);if(st.v[v]==(1<<c)||!(st.v[v]&(1<<c)))continue;if(!reduce8(st.v[v],f[i][c]==q?7^(1<<c):1<<c,changed)){fails[0]++;return false;}}}}
 // Recompute group bounds after propagation, since the current domains changed.
 for(int i=0;i<(int)a.block.size();i++){f[i].fill(0);u[i].fill(0);for(U z=a.block[i];z;z&=z-1){int v=lo(z);for(int c=0;c<3;c++){f[i][c]+=st.v[v]==(1<<c);u[i][c]+=bool(st.v[v]&(1<<c));}}}
 for(int s=0;s<120;s++){
  array<int,3> L{},R{},fixed{},poss{};
  for(auto [i,z]:a.parts[s]){array<int,3> ff{},uu{};for(U x=z;x;x&=x-1){int v=lo(x);for(int c=0;c<3;c++){ff[c]+=st.v[v]==(1<<c);uu[c]+=bool(st.v[v]&(1<<c));}}for(int c=0;c<3;c++){fixed[c]+=ff[c];poss[c]+=uu[c];L[c]+=max(ff[c],a.quota[i][c]-u[i][c]+uu[c]);R[c]+=min(uu[c],a.quota[i][c]-f[i][c]+ff[c]);}}
  M ok=0;for(M z=st.s[s];z;z&=z-1){int j=lo(z);bool b=true;for(int c=0;c<3;c++)if(p.t[j][c]<L[c]||p.t[j][c]>R[c])b=false;if(b)ok|=1<<j;}
  if(!reduce(st.s[s],ok,changed)){fails[1]++;return false;}
  // Tentatively fix one view color. Local 3-color count bounds are necessary;
  // update only after all supports are computed from the same domain snapshot.
  array<int,5> support{};for(int i=0;i<5;i++){int v=sv[s][i],m=st.v[v];for(int c=0;c<3;c++)if(m&(1<<c)){array<int,3> l=fixed,r=poss;for(int b=0;b<3;b++){l[b]+=(b==c)-(m==(1<<b));r[b]+=(b==c)-bool(m&(1<<b));}for(M z=st.s[s];z;z&=z-1){int j=lo(z);bool b=true;for(int h=0;h<3;h++)if(p.t[j][h]<l[h]||p.t[j][h]>r[h])b=false;if(b){support[i]|=1<<c;break;}}}}
  for(int i=0;i<5;i++)if(!reduce8(st.v[sv[s][i]],support[i],changed)){fails[1]++;return false;}
 }
 // Local all-different matching with saturated and conditional mandatory types.
 array<array<M,3>,100> cv{},mv{};array<M,100> pv{};
 for(int v=0;v<100;v++){array<M,6> sd{},sup{};for(int i=0;i<6;i++)sd[i]=st.s[vs[v][i]];int colors=0;M must=ALLT;for(int c=0;c<3;c++)if(st.v[v]>>c&1){array<M,6> z{};M req=st.req[v]|st.need[v][c]|p.sat[c],allow=p.allow[c]&~st.ban[v][c];M m=0,q=0;if(palette(sd,allow,req,z,m,q)){colors|=1<<c;cv[v][c]=q;mv[v][c]=m;must&=m;pv[v]|=q;for(int i=0;i<6;i++)sup[i]|=z[i];}}
  if(!reduce8(st.v[v],colors,changed)){fails[2]++;return false;}if((st.req[v]|must)!=st.req[v])st.req[v]|=must,changed=true;for(int i=0;i<6;i++)if(!reduce(st.s[vs[v][i]],sup[i],changed)){fails[2]++;return false;}
 }
 // Global seat multiplicity and exact type coverage in each identity/endpoint group.
 for(int j=0;j<10;j++){M bit=1<<j;int f=0,u=0;for(M x:st.s){f+=x==bit;u+=bool(x&bit);}if(f>p.N[j]||u<p.N[j]){fails[3]++;return false;}if(f==p.N[j]||u==p.N[j])for(auto &x:st.s)if(x!=bit&&(x&bit))if(!reduce(x,f==p.N[j]?ALLT^bit:bit,changed)){fails[3]++;return false;}
  for(int g=0;g<8;g++){U z=g<7?groups[g]:a.H;int l=g<7?p.N[j]:p.clo[j],h=g<7?p.N[j]:p.chi[j],f=0,u=0;for(U x=z;x;x&=x-1){int v=lo(x);f+=bool(st.req[v]&bit);u+=bool(pv[v]&bit);}if(f>h||u<l){fails[4]++;return false;}if(f==h||u==l)for(U x=z;x;x&=x-1){int v=lo(x);if(st.req[v]&bit)continue;if(u==l&&(pv[v]&bit)){st.req[v]|=bit;changed=true;}if(f==h)for(int s:vs[v])if(!reduce(st.s[s],ALLT^bit,changed)){fails[4]++;return false;}}}
 }
 if(mode>=1){
 // For every type and color, covered/uncovered events have exact totals.
 // Bounds from local matchings can force or forbid conditional type membership.
 for(int j=0;j<10;j++)for(int c=0;c<3;c++)for(int out=0;out<2;out++){
   M bit=1<<j;int target=out?p.m[c]-p.N[j]*p.t[j][c]:p.N[j]*p.t[j][c];int l=0,u=0;U possible=0,mandatory=0;
   for(int v=0;v<100;v++)if(st.v[v]&(1<<c)){bool can=out?!(mv[v][c]&bit):bool(cv[v][c]&bit);bool must=out?!(cv[v][c]&bit):bool(mv[v][c]&bit);if(can){u++;possible|=U(1)<<v;}if(must&&st.v[v]==(1<<c)){l++;mandatory|=U(1)<<v;}}
   if(l>target||u<target){fails[5]++;return false;}
   if(u==target)for(U z=possible;z;z&=z-1){int v=lo(z);if(!reduce8(st.v[v],1<<c,changed)){fails[5]++;return false;}M &x=out?st.ban[v][c]:st.need[v][c];if(!(x&bit))x|=bit,changed=true;}
   if(l==target)for(int v=0;v<100;v++)if((st.v[v]&(1<<c))&&!(mandatory>>v&1)){M &x=out?st.need[v][c]:st.ban[v][c];if(!(x&bit))x|=bit,changed=true;}
 }
 }
 if(mode>=2){
 // Four-by-four trades: exact attainable two-coordinate sums on both sides.
 using B=bitset<1024>;auto conv=[&](B x,M d){B y;for(M z=d;z;z&=z-1){auto t=p.t[lo(z)];y|=x<<(32*t[0]+t[1]);}return y;};
 for(auto&tr:trade){array<B,2> sums;for(int k=0;k<2;k++){sums[k][0]=1;for(int s:tr[k])sums[k]=conv(sums[k],st.s[s]);}B both=sums[0]&sums[1];if(both.none()){fails[6]++;return false;}for(int k=0;k<2;k++)for(int i=0;i<4;i++){int s=tr[k][i];if(pc(st.s[s])==1)continue;B x;x[0]=1;for(int j=0;j<4;j++)if(j!=i)x=conv(x,st.s[tr[k][j]]);M ok=0;for(M z=st.s[s];z;z&=z-1){auto t=p.t[lo(z)];if(((x<<(32*t[0]+t[1]))&both).any())ok|=1<<lo(z);}if(!reduce(st.s[s],ok,changed)){fails[6]++;return false;}}}
 }
 }
 return true;}
bool literal(const State&st,const Profile&p){array<int,3> m{};array<int,10> n{};array<int,120> types{};for(int v=0;v<100;v++){if(pc(st.v[v])!=1)return false;m[lo(st.v[v])]++;}if(m!=p.m)return false;for(int s=0;s<120;s++){array<int,3>h{};for(int v:sv[s])h[lo(st.v[v])]++;int j=find(p.t.begin(),p.t.end(),h)-p.t.begin();if(j==10||!(st.s[s]>>j&1))return false;n[j]++;types[s]=j;}if(n!=p.N)return false;for(int v=0;v<100;v++){int mask=0;for(int s:vs[v])mask|=1<<types[s];if(pc(mask)!=6)return false;}return true;}
bool dfs83(State st,const Anchor&a,const Profile&p,int mode){if(cutoff2&&nodes2>=cutoff2){stopped2=true;return false;}nodes2++;if(!propagate(st,a,p,mode))return false;int best=11,idx=-1;bool seat=false;for(int s=0;s<120;s++){int k=pc(st.s[s]);if(k>1&&k<best)best=k,idx=s,seat=true;}for(int v=0;v<100;v++){int k=pc(st.v[v]);if(k>1&&k<best)best=k,idx=v,seat=false;}if(idx<0){if(!literal(st,p))return false;cout<<"WITNESS "<<p.id<<" ";for(int v=0;v<100;v++)cout<<lo(st.v[v]);cout<<"\n";return true;}M d=seat?st.s[idx]:st.v[idx];for(M z=d;z;z&=z-1){State q=st;if(seat)q.s[idx]=1<<lo(z);else q.v[idx]=1<<lo(z);if(dfs83(q,a,p,mode))return true;if(stopped2)return false;}return false;}
int main(int argc,char**argv){if(argc<7){cerr<<"usage high_anchor83 profiles id orbitfile lo hi mode [root-only=1] [nodecap=0]\n";return 2;}init83();ifstream f(argv[1]);int id=atoi(argv[2]);Profile p;while(f){p=readp(f);if(f&&p.id==id)break;}assert(f&&p.id==id);ifstream g(argv[3]);assert(g);int l=atoi(argv[4]),h=atoi(argv[5]),mode=atoi(argv[6]);bool rootonly=argc<8||atoi(argv[7]);if(argc>=9)cutoff2=atoll(argv[8]);string line;int i=0;uint64_t wins=0;while(getline(g,line)){int ii=i++;if(ii<l||ii>=h)continue;istringstream ss(line);int s;U sel=0;while(ss>>s)sel|=U(1)<<s;auto a=anchor83(sel,p);State st=initial(a,p);roots2++;nodes2++;if(!propagate(st,a,p,mode))continue;rootpass++;if(rootonly){cout<<"ROOT "<<p.id<<" "<<ii<<"\n";continue;}if(dfs83(st,a,p,mode)){wins++;break;}if(stopped2)break;}
 cout<<"id="<<id<<" k="<<p.k<<" range="<<l<<","<<h<<" roots="<<roots2<<" rootpass="<<rootpass<<" nodes="<<nodes2<<" rounds="<<rounds2<<" wins="<<wins<<" stopped="<<stopped2<<" fail=";for(auto x:fails)cout<<x<<",";cout<<"\n";return stopped2?3:wins?4:0;}
