#include <array>
#include <set>
#include <algorithm>
#include <vector>
#include <iostream>
#include <map>
#include <cstdint>
#include <unordered_set>
#include <unordered_map>
#include <functional>
#include <cassert>
using namespace std;
constexpr int K=18;
int mu[4]={1,4,16,13},inv[17],rot[16][4],val[72][K],h4[72][5];
struct Tri{array<unsigned char,3> id; unsigned char e1[K],e2[K],e3[K],h[5]; uint32_t cover[4];};
vector<Tri> ts;int starts[73];
int fourth(int x){x=(x%17+17)%17;return x*x%17*x%17*x%17;}
bool canonical(const Tri&a,const Tri&b){
 int mask=0,last=-1;unsigned active=15;
 for(int i=0;i<6;++i){int id=i<3?a.id[i]:b.id[i-3],t=id/4;
  if(t!=last&&last!=-1){if(mask==15)return false;unsigned next=0;for(int r=0;r<4;++r)if((active>>r)&1){int m=rot[mask][r];if(m<mask)return false;if(m==mask)next|=1u<<r;}active=next;mask=0;}
  mask|=1<<(id%4);last=t;
 }
 if(mask==15)return false;for(int r=0;r<4;++r)if((active>>r)&1)if(rot[mask][r]<mask)return false;
 return true;
}
using Prof=array<unsigned char,6>;using V4=array<int,5>;using V8=array<int,9>;using V12=array<int,13>;
int mod(int x){x%=17;return x<0?x+17:x;}
int mon(int t,int d,int j){if(t==17)return j==d;int x=1;for(int k=0;k<j;++k)x=x*t%17;return x;}
template<size_t N> array<int,N> moment(const Prof&p,int k){array<int,N> v{};for(int id:p){int t=id/4,c=1;for(int j=0;j<k;++j)c=c*mu[id%4]%17;for(int j=0;j<(int)N;++j)v[j]=(v[j]+c*mon(t,N-1,j))%17;}return v;}
using Weights=vector<vector<int>>;
Weights weights(const vector<int>&nodes,int d){int n=d+1;assert((int)nodes.size()==n);vector<vector<int>> a(n,vector<int>(2*n));for(int i=0;i<n;++i){for(int j=0;j<n;++j)a[i][j]=mon(nodes[i],d,j);a[i][i+n]=1;}for(int j=0;j<n;++j){int i=j;while(i<n&&!a[i][j])++i;assert(i<n);swap(a[i],a[j]);int z=inv[a[j][j]];for(int &x:a[j])x=x*z%17;for(i=0;i<n;++i)if(i!=j){z=a[i][j];for(int k=0;k<2*n;++k)a[i][k]=mod(a[i][k]-z*a[j][k]);}}Weights w(18,vector<int>(n));for(int t=0;t<18;++t)for(int i=0;i<n;++i)for(int j=0;j<n;++j)w[t][i]=(w[t][i]+mon(t,d,j)*a[j][n+i])%17;return w;}
uint32_t key4(const V4&v){uint32_t k=0;for(int x:v)k=17*k+x;return k;}
struct LProf{array<int,2> ids;V8 h8;};unordered_map<uint32_t,vector<LProf>> light;
void initlight(){for(int a=0;a<72;++a)for(int b=a+1;b<72;++b){V4 h4{};V8 h8{};for(int id:{a,b}){int t=id/4,c=mu[id%4];for(int j=0;j<5;++j)h4[j]=(h4[j]+c*mon(t,4,j))%17;for(int j=0;j<9;++j)h8[j]=(h8[j]+c*c*mon(t,8,j))%17;}light[key4(h4)].push_back({{a,b},h8});}}
struct Candidate{Prof ids;V4 h4;V8 h8;V12 h12;};
struct Mask{uint32_t mask;vector<int> H,L;array<int,18> g;array<vector<Candidate>,289>D;map<vector<int>,Weights> w4,w8;};vector<Mask> masks;
void build_masks(){vector<array<unsigned char,18>> group;for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){int first=a?a:(b?b:(c?c:d));if(first!=1||mod(a*d-b*c)==0)continue;array<unsigned char,18>g{};for(int t=0;t<18;++t){int x=t==17?b:mod(a+b*t),y=t==17?d:mod(c+d*t);g[t]=x?y*inv[x]%17:17;}group.push_back(g);}assert(group.size()==4896);vector<bool>seen(1<<18);for(uint32_t m=0;m<(1<<18);++m)if(__builtin_popcount(m)==7&&!seen[m]){Mask r{};r.mask=m;for(int t=0;t<18;++t)((m>>t)&1?r.H:r.L).push_back(t);for(auto&g:group){uint32_t z=0;for(int t:r.H)z|=1u<<g[t];seen[z]=true;}for(int t:r.H){assert(t!=17);int z=1;for(int a:r.L)if(a!=17)z=mod(z*(t-a));r.g[t]=z;}masks.push_back(move(r));}assert(masks.size()==10);}
int e3(const Tri&a,const Tri&b,int t){int k=t==17?0:t+1;return (a.e3[k]+b.e3[k]+a.e1[k]*b.e2[k]+a.e2[k]*b.e1[k])%17;}
uint64_t total=0,can=0,eligible=0;
void domains(){for(unsigned i=0;i<ts.size();++i){auto&a=ts[i];for(unsigned j=starts[a.id[2]+1];j<ts.size();++j){++total;auto&b=ts[j];if(!canonical(a,b))continue;++can;uint32_t m=(a.cover[0]|b.cover[0])&(a.cover[1]|b.cover[1])&(a.cover[2]|b.cover[2])&(a.cover[3]|b.cover[3]);if(__builtin_popcount(m)<11)continue;uint32_t good=(m>>1)|((m&1)<<17);
 for(auto&W:masks)if((good|W.mask)==((1u<<18)-1)){++eligible;int t=W.H[0],s=W.H[1],x=e3(a,b,t)*inv[W.g[t]]%17,y=e3(a,b,s)*inv[W.g[s]]%17;int q=mod((y-x)*inv[mod(s-t)]),r=mod(x-q*t);for(int t:W.H)assert(e3(a,b,t)==W.g[t]*mod(r+q*t)%17);set<Prof> distinct;
  for(int z=0;z<4;++z){Prof p;for(int k=0;k<6;++k){int id=k<3?a.id[k]:b.id[k-3];p[k]=4*(id/4)+(id+z)%4;}sort(p.begin(),p.end());if(!distinct.insert(p).second)continue;int scale=mu[(3*z)%4];W.D[(r*scale%17)*17+q*scale%17].push_back({p,moment<5>(p,1),moment<9>(p,2),moment<13>(p,3)});}
 }
 }}assert(total==156238908&&can==39051108);cout<<"canonical profiles with mask "<<eligible<<endl;for(auto&W:masks){int n=0,nonempty=0;for(auto&D:W.D){n+=D.size();nonempty+=!D.empty();}cout<<"W mask "<<W.mask<<" profiles "<<n<<" E3 values "<<nonempty<<" zero "<<W.D[0].size()<<endl;}}
uint64_t matrices=0,nonempty=0,anchor=0,heavy4=0,light4=0,anchor8=0,light8=0,cap=0;
void test(Mask&U,Mask&W,int a,int b,int c,int d){++matrices;array<const vector<Candidate>*,7>D;for(int i=0;i<7;++i){int t=U.H[i],x=U.g[t]*mod(a+b*t)%17,y=U.g[t]*mod(c+d*t)%17;D[i]=&W.D[17*x+y];if(D[i]->empty())return;}++nonempty;
 array<int,7> order;for(int i=0;i<7;++i)order[i]=i;sort(order.begin(),order.end(),[&](int i,int j){return D[i]->size()!=D[j]->size()?D[i]->size()<D[j]->size():i<j;});vector<int> nodes;for(int i=0;i<5;++i)nodes.push_back(U.H[order[i]]);auto it=U.w4.find(nodes);if(it==U.w4.end())it=U.w4.emplace(nodes,weights(nodes,4)).first;auto&w=it->second;array<const Candidate*,7> chosen{};
 auto rec=[&](auto&&self,int i)->void{if(i<5){int j=order[i];for(auto&p:*D[j]){chosen[j]=&p;self(self,i+1);}return;}++anchor;bool any=false;for(int i=0;i<5;++i)for(int x:chosen[order[i]]->h4)any|=x!=0;if(!any)return;array<V4,18> v{};for(int t=0;t<18;++t){for(int k=0;k<5;++k)for(int i=0;i<5;++i)v[t][k]=(v[t][k]+w[t][i]*chosen[order[i]]->h4[k])%17;}
 array<vector<const Candidate*>,2> rem;for(int k=0;k<2;++k){int j=order[k+5],t=U.H[j];for(auto&p:*D[j])if(p.h4==v[t])rem[k].push_back(&p);if(rem[k].empty())return;}++heavy4;
 array<const vector<LProf>*,18>L{};for(int t:U.L){auto it=light.find(key4(v[t]));if(it==light.end())return;L[t]=&it->second;}++light4;
 vector<int> ls=U.L;sort(ls.begin(),ls.end(),[&](int a,int b){return L[a]->size()!=L[b]->size()?L[a]->size()<L[b]->size():a<b;});vector<int> nodes=U.H;nodes.push_back(ls[0]);nodes.push_back(ls[1]);auto it=U.w8.find(nodes);if(it==U.w8.end())it=U.w8.emplace(nodes,weights(nodes,8)).first;auto&ww=it->second;
 for(auto p:rem[0])for(auto q:rem[1]){chosen[order[5]]=p;chosen[order[6]]=q;for(auto&x:*L[ls[0]])for(auto&y:*L[ls[1]]){++anchor8;array<V8,9>h;for(int i=0;i<7;++i)h[i]=chosen[i]->h8;h[7]=x.h8;h[8]=y.h8;array<const LProf*,18> rows{};bool ok=true;for(int t:U.L){V8 v{};for(int k=0;k<9;++k)for(int i=0;i<9;++i)v[k]=(v[k]+ww[t][i]*h[i][k])%17;auto it=find_if(L[t]->begin(),L[t]->end(),[&](auto&p){return p.h8==v;});if(it==L[t]->end()){ok=false;break;}rows[t]=&*it;}if(!ok)continue;++light8;int counts[18]={};for(auto p:chosen)for(int id:p->ids)++counts[id/4];for(int t:U.L)for(int id:rows[t]->ids)++counts[id/4];for(int t=0;t<18;++t)if(counts[t]!=(W.mask>>t&1?6:2))ok=false;if(!ok)continue;++cap;cout<<"SURV "<<U.mask<<" "<<W.mask<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<endl;}}
 };rec(rec,0);
}
void solve(){for(auto&U:masks)for(auto&W:masks)for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){if(!(a||b||c||d))continue;test(U,W,a,b,c,d);}cout<<"matrices "<<matrices<<" nonempty "<<nonempty<<" anchor profiles "<<anchor<<" heavy H4 "<<heavy4<<" light H4 "<<light4<<" H8 anchors "<<anchor8<<" light H8 "<<light8<<" capacity "<<cap<<endl;}
int main(){for(int a=1;a<17;++a)for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;
 for(int m=0;m<16;++m)for(int r=0;r<4;++r)rot[m][r]=((m<<r)|(m>>(4-r)))&15;
 for(int id=0;id<72;++id){int t=id/4,c=mu[id%4];for(int j=0;j<K;++j){int x=(j==0?(t==17?0:1):(t==17?1:t-(j-1)));val[id][j]=c*fourth(x)%17;}}
 for(int a=0;a<72;++a){starts[a]=ts.size();for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){Tri t{};t.id={(unsigned char)a,(unsigned char)b,(unsigned char)c};for(int j=0;j<K;++j){int x=val[a][j],y=val[b][j],z=val[c][j];t.e1[j]=(x+y+z)%17;t.e2[j]=(x*y+x*z+y*z)%17;t.e3[j]=x*y*z%17;for(int z:{x,y,val[c][j]})if(z){int k=0;while(mu[k]!=z)++k;t.cover[k]|=1u<<j;}}ts.push_back(t);}}starts[72]=ts.size();build_masks();initlight();domains();solve();assert(eligible==231&&matrices==8352000&&nonempty==1952&&anchor==24410572&&heavy4==1536&&light4==0);}
