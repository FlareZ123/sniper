#include <array>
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
constexpr int K=13;
int mu[4]={1,4,16,13},inv[17],rot[16][4],val[72][K],h4[72][5];
struct Tri{array<unsigned char,3> id; unsigned char e1[K],e2[K],e3[K],h[5];};
vector<Tri> ts;int starts[73];
struct Rec{uint64_t q;uint32_t h;uint32_t ix;};
vector<Rec> records;
int fourth(int x){x=(x%17+17)%17;return x*x%17*x%17*x%17;}
// Reject full rays and choose the lexicographically least directional-mask string under global mu4 scaling.
bool canonical(const Tri&a,const Tri&b){
 int mask=0,last=-1;unsigned active=15;
 for(int i=0;i<6;++i){int id=i<3?a.id[i]:b.id[i-3],t=id/4;
  if(t!=last&&last!=-1){if(mask==15)return false;unsigned next=0;for(int r=0;r<4;++r)if((active>>r)&1){int m=rot[mask][r];if(m<mask)return false;if(m==mask)next|=1u<<r;}active=next;mask=0;}
  mask|=1<<(id%4);last=t;
 }
 if(mask==15)return false;for(int r=0;r<4;++r)if((active>>r)&1)if(rot[mask][r]<mask)return false;
 return true;
}
uint32_t hk(const Tri&a,const Tri&b){int v[5],s=0;for(int j=0;j<5;++j){v[j]=(a.h[j]+b.h[j])%17;if(!s&&v[j])s=inv[v[j]];}uint32_t r=0;for(int x:v)r=17*r+x*s%17;return r;}
uint64_t qk(const Tri&a,const Tri&b){int v[K],s=0;for(int j=0;j<K;++j){v[j]=(a.e3[j]+b.e3[j]+a.e1[j]*b.e2[j]+a.e2[j]*b.e1[j])%17;if(!s&&v[j])s=inv[v[j]];}uint64_t r=0;for(int x:v)r=17*r+x*s%17;return r;}
using Prof=array<int,6>;using V=array<int,5>;using V8=array<int,9>;
struct Transform{array<unsigned char,72> label;array<unsigned char,18> dir;};
vector<Transform> group;
int mod(int x){x%=17;return x<0?x+17:x;}
uint32_t key4(const V&v){uint32_t k=0;for(int x:v)k=17*k+x;return k;}
Prof unpack(uint32_t ix){Prof s;for(int j=0;j<3;++j){s[j]=ts[ix>>16].id[j];s[j+3]=ts[ix&65535].id[j];}return s;}
pair<uint64_t,int> defect(const Prof&s){int v[K],scale=0;for(int j=0;j<K;++j){int a=0,b=0,c=0;for(int id:s){int z=val[id][j];c=(c+b*z)%17;b=(b+a*z)%17;a=(a+z)%17;}v[j]=c;if(!scale&&c)scale=c;}uint64_t k=0;for(int x:v)k=17*k+x*inv[scale]%17;return {k,scale};}
int labelIndex(int c){for(int i=0;i<4;++i)if(mu[i]==c)return i;abort();}
void build_group(){for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){int first=a?a:(b?b:(c?c:d));if(first!=1||mod(a*d-b*c)==0)continue;Transform g{};for(int t=0;t<18;++t){int x=t==17?b:mod(a+b*t),y=t==17?d:mod(c+d*t);int t2=x?y*inv[x]%17:17,sc=fourth(x?x:y);g.dir[t]=t2;for(int l=0;l<4;++l)g.label[4*t+l]=4*t2+labelIndex(mu[l]*sc%17);}group.push_back(g);}assert(group.size()==4896);}
int mon(int t,int d,int j){if(t==17)return j==d;int x=1;for(int k=0;k<j;++k)x=x*t%17;return x;}
vector<vector<int>> evalweights(const vector<int>&nodes,int d){int n=d+1;assert((int)nodes.size()==n);vector<vector<int>> a(n,vector<int>(2*n));for(int i=0;i<n;++i){for(int j=0;j<n;++j)a[i][j]=mon(nodes[i],d,j);a[i][i+n]=1;}for(int j=0;j<n;++j){int i=j;while(i<n&&!a[i][j])++i;assert(i<n);swap(a[i],a[j]);int z=inv[a[j][j]];for(int &x:a[j])x=x*z%17;for(i=0;i<n;++i)if(i!=j){z=a[i][j];for(int k=0;k<2*n;++k)a[i][k]=mod(a[i][k]-z*a[j][k]);}}vector<vector<int>> w(18,vector<int>(n));for(int t=0;t<18;++t)for(int i=0;i<n;++i)for(int j=0;j<n;++j)w[t][i]=(w[t][i]+mon(t,d,j)*a[j][n+i])%17;return w;}
struct Mask{vector<int> H,L;array<int,6> g,w;vector<vector<int>> e4;map<array<int,3>,vector<vector<int>>> e8;};
vector<Mask> masks;
void build_masks(){vector<bool> seen(1<<18);for(uint32_t m=0;m<(1<<18);++m)if(__builtin_popcount(m)==6&&!seen[m]){Mask r;for(int t=0;t<18;++t)((m>>t)&1?r.H:r.L).push_back(t);for(auto&tr:group){uint32_t n=0;for(int t:r.H)n|=1u<<tr.dir[t];seen[n]=true;}for(int i=0;i<6;++i){int t=r.H[i];int g=1;if(t!=17)for(int a:r.L)if(a!=17)g=mod(g*(t-a));r.g[i]=g;int w=1;if(t==17)w=16;else{for(int a:r.H)if(a!=17&&a!=t)w=mod(w*(t-a));w=inv[w];}r.w[i]=w;}r.e4=evalweights(vector<int>(r.H.begin(),r.H.begin()+5),4);masks.push_back(move(r));}cout<<"U six-heavy masks modulo PGL "<<masks.size()<<endl;}
template<size_t N> array<int,N> moment(const vector<int>&ids,int k){array<int,N> v{};for(int id:ids){int t=id/4,c=1;for(int j=0;j<k;++j)c=c*mu[id%4]%17;for(int j=0;j<(int)N;++j)v[j]=(v[j]+c*mon(t,N-1,j))%17;}return v;}
struct LProf{vector<int> ids;V8 h8;};
unordered_map<uint32_t,vector<LProf>> light;
void build_light(){for(int a=0;a<72;++a)for(int b=a+1;b<72;++b){vector<int>s={a,b};auto h4=moment<5>(s,1);auto h8=moment<9>(s,2);auto &v=light[key4(h4)];for(auto&p:v)assert(p.h8!=h8);v.push_back({s,h8});}}
struct Candidate{vector<int> ids;V h4;V8 h8;};
uint64_t class_reps=0,orbit_skip=0,mask_cosets=0,domain_ok=0,mitm_matches=0,h4ok=0,h8tests=0,h8ok=0,capok=0,h12ok=0;
void check_assignment(Mask&m,const array<vector<Candidate>,6>&D,const array<int,6>&ix){++mitm_matches;array<const Candidate*,6> H;bool any=false;for(int i=0;i<6;++i){H[i]=&D[i][ix[i]];for(int x:H[i]->h4)if(x)any=true;}if(!any)return;
 array<const vector<LProf>*,18> L{};for(int t:m.L){V v{};for(int j=0;j<5;++j)for(int i=0;i<5;++i)v[j]=(v[j]+m.e4[t][i]*H[i]->h4[j])%17;auto it=light.find(key4(v));if(it==light.end())return;L[t]=&it->second;}++h4ok;
 vector<int> order=m.L;sort(order.begin(),order.end(),[&](int a,int b){return L[a]->size()!=L[b]->size()?L[a]->size()<L[b]->size():a<b;});array<int,3> anchors={order[0],order[1],order[2]};sort(anchors.begin(),anchors.end());auto it=m.e8.find(anchors);if(it==m.e8.end()){vector<int> nodes=m.H;for(int t:anchors)nodes.push_back(t);it=m.e8.emplace(anchors,evalweights(nodes,8)).first;}auto&w=it->second;
 for(auto&a:*L[anchors[0]])for(auto&b:*L[anchors[1]])for(auto&c:*L[anchors[2]]){++h8tests;array<V8,9> vs;for(int i=0;i<6;++i)vs[i]=H[i]->h8;vs[6]=a.h8;vs[7]=b.h8;vs[8]=c.h8;array<vector<int>,18> rows;for(int i=0;i<6;++i)rows[m.H[i]]=H[i]->ids;bool good=true;
  for(int t:m.L){V8 v{};for(int j=0;j<9;++j)for(int i=0;i<9;++i)v[j]=(v[j]+w[t][i]*vs[i][j])%17;auto it2=find_if(L[t]->begin(),L[t]->end(),[&](auto &p){return p.h8==v;});if(it2==L[t]->end()){good=false;break;}rows[t]=it2->ids;}if(!good)continue;++h8ok;
  int count[18]={};for(auto&r:rows)for(int id:r)++count[id/4];int heavy=0;for(int c:count){if(c==6)++heavy;else if(c!=2)good=false;}if(!good||heavy!=6)continue;++capok;
  vector<int> nodes;for(int t=0;t<13;++t)nodes.push_back(t);auto ww=evalweights(nodes,12);array<array<int,13>,18> v12;for(int t=0;t<18;++t)v12[t]=moment<13>(rows[t],3);for(int t=13;t<18&&good;++t)for(int j=0;j<13;++j){int x=0;for(int i=0;i<13;++i)x=(x+ww[t][i]*v12[i][j])%17;if(x!=v12[t][j]){good=false;break;}}if(!good)continue;++h12ok;cout<<"SURVIVING full row moments"<<endl;for(int t=0;t<18;++t){cout<<t<<":";for(int id:rows[t])cout<<" ("<<id/4<<","<<mu[id%4]<<")";cout<<endl;}
 }
}
void test_mask(Mask&m,const vector<pair<Prof,int>>&profiles,int c){++mask_cosets;array<vector<Candidate>,6>D;for(int i=0;i<6;++i){int target=c*m.g[i]%17;for(auto &[p,r]:profiles){int ratio=target*inv[r]%17,d=0;for(int x:mu)if(x*x*x%17==ratio)d=x;if(!d)continue;vector<int>s;for(int id:p)s.push_back(4*(id/4)+labelIndex(mu[id%4]*d%17));D[i].push_back({s,moment<5>(s,1),moment<9>(s,2)});}if(D[i].empty())return;}++domain_ok;
 unordered_multimap<uint32_t,array<int,3>> left;
 auto triplekey=[&](int i,int j,int k,int offset,int sign){V v{};int ix[3]={i,j,k};for(int a=0;a<3;++a)for(int l=0;l<5;++l)v[l]=(v[l]+m.w[a+offset]*D[a+offset][ix[a]].h4[l])%17;if(sign<0)for(int&x:v)x=mod(-x);return key4(v);};
 for(int a=0;a<(int)D[0].size();++a)for(int b=0;b<(int)D[1].size();++b)for(int d=0;d<(int)D[2].size();++d)left.emplace(triplekey(a,b,d,0,1),array<int,3>{a,b,d});
 for(int a=0;a<(int)D[3].size();++a)for(int b=0;b<(int)D[4].size();++b)for(int d=0;d<(int)D[5].size();++d){auto range=left.equal_range(triplekey(a,b,d,3,-1));for(auto it=range.first;it!=range.second;++it){auto x=it->second;check_assignment(m,D,{x[0],x[1],x[2],a,b,d});}}
}
void solve(){build_group();build_masks();build_light();unordered_set<uint64_t> seen;uint64_t classes=0,one=0,multiple=0;map<int,uint64_t> hist;
 for(size_t i=0;i<records.size();){size_t j=i+1;int nh=records[i].h!=0;uint32_t prev=records[i].h;while(j<records.size()&&records[j].q==records[i].q){if(records[j].h&&records[j].h!=prev)++nh;prev=records[j].h;++j;}++classes;hist[nh]++;if(nh<=1){++one;i=j;continue;}++multiple;if(seen.count(records[i].q)){++orbit_skip;i=j;continue;}++class_reps;
 Prof a=unpack(records[i].ix);for(auto&tr:group){Prof b;for(int k=0;k<6;++k)b[k]=tr.label[a[k]];seen.insert(defect(b).first);}vector<pair<Prof,int>> profiles;for(size_t k=i;k<j;++k){auto p=unpack(records[k].ix);auto [q,r]=defect(p);assert(q==records[i].q&&r);profiles.push_back({p,r});}
 for(auto&m:masks)for(int c:{1,2,3,6})test_mask(m,profiles,c);
 i=j;
 }
 cout<<"classes "<<classes<<" single "<<one<<" multiple "<<multiple<<" W orbit representatives "<<class_reps<<" covered nontrivial "<<seen.size()<<endl;
 assert(class_reps==120&&seen.size()==428706&&classes==38323746&&masks.size()==10);
 assert(mask_cosets==4800&&domain_ok==461&&mitm_matches==7173&&h4ok==12&&h8tests==12&&h8ok==0);
 cout<<"mask-cosets "<<mask_cosets<<" nonempty domains "<<domain_ok<<" H4 relation matches "<<mitm_matches<<" H4 light feasible "<<h4ok<<" H8 tested "<<h8tests<<" H8 feasible "<<h8ok<<" capacity feasible "<<capok<<" H12 feasible "<<h12ok<<endl;
}
int main(){for(int a=1;a<17;++a)for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;
 for(int m=0;m<16;++m)for(int r=0;r<4;++r)rot[m][r]=((m<<r)|(m>>(4-r)))&15;
 for(int id=0;id<72;++id){int t=id/4,c=mu[id%4];for(int j=0;j<K;++j){int x=(j==0?(t==17?0:1):(t==17?1:t-(j-1)));val[id][j]=c*fourth(x)%17;}int z=1;for(int j=0;j<5;++j){h4[id][j]=c*(t==17?(j==4):z)%17;z=z*t%17;}}
 for(int a=0;a<72;++a){starts[a]=ts.size();for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){Tri t{};t.id={(unsigned char)a,(unsigned char)b,(unsigned char)c};for(int j=0;j<K;++j){int x=val[a][j],y=val[b][j],z=val[c][j];t.e1[j]=(x+y+z)%17;t.e2[j]=(x*y+x*z+y*z)%17;t.e3[j]=x*y*z%17;}for(int j=0;j<5;++j)t.h[j]=(h4[a][j]+h4[b][j]+h4[c][j])%17;ts.push_back(t);}}starts[72]=ts.size();
 records.reserve(40000000);uint64_t total=0,can=0,zero=0,hzero=0;
 for(unsigned i=0;i<ts.size();++i){auto &a=ts[i];for(unsigned j=starts[a.id[2]+1];j<ts.size();++j){++total;auto &b=ts[j];if(!canonical(a,b))continue;++can;uint64_t q=qk(a,b);if(!q){++zero;int masks[18]={};for(int id:a.id)masks[id/4]|=1<<(id%4);for(int id:b.id)masks[id/4]|=1<<(id%4);for(int m:masks)assert(m==0||m==5||m==10);continue;}uint32_t h=hk(a,b);if(!h)++hzero;records.push_back({q,h,(i<<16)|j});}}
 assert(total==156238908&&can==39051108&&zero==3264&&hzero==204);
 cout<<"subsets "<<total<<" canonical "<<can<<" e3zero "<<zero<<" h4zero_nonzeroe3 "<<hzero<<" entries "<<records.size()<<endl;
 sort(records.begin(),records.end(),[](auto&a,auto&b){return a.q!=b.q?a.q<b.q:a.h<b.h;});
 solve();
}
