#include <array>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <algorithm>
using namespace std;
using Mask=array<uint16_t,4>;using Prof=array<unsigned char,7>;using Eval=array<unsigned char,18>;using Key=array<unsigned char,54>;using Triple=array<int,3>;
const array<int,3> H={0,1,17};int mu[4]={1,4,16,13},pw[17][17];
int mod(int x){x%=17;return x<0?x+17:x;}
int val(int id,int t){int s=id/4,c=mu[id%4];return c*pw[t==17?(s==17?0:1):(s==17?1:mod(s-t))][4]%17;}
int rowkey(int a,int b,int c){return (a*17+b)*17+c;}
constexpr uint64_t R=4913;
template<class P> int cell(const P&p,int t){int z=0;for(int id:p)if(id/4==t)z|=1<<(id%4);return z;}
int invert(int m){return (m&5)|((m&2)<<2)|((m&8)>>2);}
template<class P> int crossrow(const P&p){int m=0;for(int t:H)m=m*16+cell(p,t);return m;}
template<class P> array<int,18> moments(const P&p){array<int,18> m{};for(int t=0;t<18;++t){int a=0,b=0,c=0;for(int id:p){int v=val(id,t);a=(a+v)%17;b=(b+pw[v][2])%17;c=(c+pw[v][3])%17;}m[t]=rowkey(a,b,c);}return m;}
struct Data{Prof p;array<int,18> mom,e4,counts;};vector<Data> P;
struct Quad{array<unsigned char,4> id;Mask mask;};Mask cover[72];vector<Quad> qs;int starts[73];
Mask join(const Mask&a,const Mask&b){Mask r{};for(int k=0;k<4;++k)r[k]=a[k]|b[k];return r;}
void profile(Prof p){Data d{};d.p=p;d.mom=moments(p);for(int id:p)++d.counts[id/4];for(int t=0;t<18;++t){int e[5]={1,0,0,0,0};for(int id:p){int v=val(id,t);for(int j=4;j>=1;--j)e[j]=(e[j]+v*e[j-1])%17;}d.e4[t]=e[4];if(t>=2&&t<=16)assert(e[4]==16);}P.push_back(d);}
// Every seven-subset has a unique split into its three smallest and four largest IDs.
void census(){for(int id=0;id<72;++id)for(int t=2;t<=16;++t){int v=val(id,t);if(v){int k=0;while(mu[k]!=v)++k;cover[id][k]|=1u<<(t-2);}}
 for(int a=0;a<72;++a){starts[a]=qs.size();for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c)for(int d=c+1;d<72;++d)qs.push_back({{(unsigned char)a,(unsigned char)b,(unsigned char)c,(unsigned char)d},join(join(cover[a],cover[b]),join(cover[c],cover[d]))});}starts[72]=qs.size();
 uint64_t count=0,good=0;for(int a=0;a<72;++a)for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){Mask m=join(join(cover[a],cover[b]),cover[c]);array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[&](int i,int j){return __builtin_popcount(m[i])<__builtin_popcount(m[j]);});int x=order[0],y=order[1],z=order[2],w=order[3];count+=qs.size()-starts[c+1];for(int j=starts[c+1];j<(int)qs.size();++j){auto&q=qs[j];if((m[x]|q.mask[x])!=32767||(m[y]|q.mask[y])!=32767||(m[z]|q.mask[z])!=32767||(m[w]|q.mask[w])!=32767)continue;++good;Prof p={(unsigned char)a,(unsigned char)b,(unsigned char)c,q.id[0],q.id[1],q.id[2],q.id[3]};bool ok=true;for(int i=0;i<4;++i)if(p[i]/4==p[i+3]/4){ok=false;break;}if(ok)profile(p);}}
 cout<<"all "<<count<<" coverage-good "<<good<<" radial-line-free "<<P.size()<<endl;assert(count==1473109704&&good==150804&&P.size()==456);
}
unordered_map<uint64_t,vector<Key>> table;
void trajectories(){vector<Eval> qs;for(int t=0;t<18;++t)for(int c:mu){Eval q{};for(int u=0;u<18;++u)q[u]=c*pw[t==17?(u==17?0:1):(u==17?1:mod(u-t))][4]%17;qs.push_back(q);}
 for(int i=0;i<72;++i)for(int j=i;j<72;++j)for(int k=j;k<72;++k){Key v{};for(int t=0;t<18;++t)for(int a=1;a<=3;++a)v[(a-1)*18+t]=(pw[qs[i][t]][a]+pw[qs[j][t]][a]+pw[qs[k][t]][a])%17;uint64_t key=0;for(int t:H)key=key*R+rowkey(v[t],v[18+t],v[36+t]);table[key].push_back(v);}
 size_t mx=0,total=0;for(auto&[k,v]:table){mx=max(mx,v.size());total+=v.size();}cout<<"scalar anchor keys "<<table.size()<<" max domain "<<mx<<endl;assert(table.size()==18424&&mx==31&&total==64824);
}
vector<Triple> triples;
void buildtriples(){uint64_t all=0,e4good=0,capgood=0;for(int i=0;i<(int)P.size();++i)for(int j=0;j<(int)P.size();++j){auto&a=P[i];auto&b=P[j];bool cap=true;for(int t=0;t<18;++t)if(a.counts[t]+b.counts[t]>(t==0||t==1||t==17?7:3)){cap=false;break;}if(!cap)continue;for(int k=0;k<(int)P.size();++k){auto&c=P[k];++all;bool ok=true;for(int t:H)if((a.e4[t]+b.e4[t]+c.e4[t])%17!=15){ok=false;break;}if(!ok)continue;++e4good;for(int t=0;t<18;++t)if(a.counts[t]+b.counts[t]+c.counts[t]>(t==0||t==1||t==17?7:3)){ok=false;break;}if(!ok)continue;++capgood;for(int t=2;t<=16;++t)if(!table.count((a.mom[t]*R+b.mom[t])*R+c.mom[t])){ok=false;break;}if(ok)triples.push_back({i,j,k});}}
 cout<<"triple tests "<<all<<" E4 "<<e4good<<" cap "<<capgood<<" scalar "<<triples.size()<<endl;assert(all==87004800&&e4good==682944&&capgood==637056&&triples.size()==2784);
}
struct Light{array<unsigned char,3> p;array<int,18> mom;};vector<Light>L[4096];
void lights(){int count=0;for(int a=0;a<72;++a)for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){array<unsigned char,3> p={(unsigned char)a,(unsigned char)b,(unsigned char)c};L[crossrow(p)].push_back({p,moments(p)});++count;}assert(count==59640);}
uint64_t crosskey(const Triple&r,bool transpose){uint64_t k=0;for(int i=0;i<3;++i)for(int j=0;j<3;++j)k=k*16+(transpose?invert(cell(P[r[j]].p,H[i])):cell(P[r[i]].p,H[j]));return k;}
int rowmask(const Triple&r,int t){int m=0;for(int j=0;j<3;++j)m=m*16+invert(cell(P[r[j]].p,t));return m;}
uint64_t cross=0,nonempty=0;
void check(const Triple&r,const Triple&c){++cross;array<array<unordered_set<int>,18>,18>A;for(int w=2;w<=16;++w){uint64_t key=0;for(int i:r)key=key*R+P[i].mom[w];for(auto&v:table.at(key))for(int t=2;t<=16;++t)A[w][t].insert(rowkey(v[t],v[18+t],v[36+t]));}
 // This is a relaxation: trajectory choices may differ across rows. Every actual row must still have a domain here.
 for(int t=2;t<=16;++t){int k=rowmask(c,t);bool found=false;for(auto&p:L[k]){bool ok=true;for(int w=2;w<=16;++w)if(!A[w][t].count(p.mom[w])){ok=false;break;}if(ok){found=true;break;}}if(!found)return;}++nonempty;
}
int main(){for(int a=0;a<17;++a){pw[a][0]=1;for(int j=1;j<=16;++j)pw[a][j]=pw[a][j-1]*a%17;}census();trajectories();buildtriples();lights();unordered_map<uint64_t,vector<Triple>> cols;for(auto&r:triples)cols[crosskey(r,true)].push_back(r);size_t maxn=0;for(auto&[k,v]:cols)maxn=max(maxn,v.size());cout<<"cross keys "<<cols.size()<<" max "<<maxn<<endl;assert(cols.size()==2568&&maxn==2);for(auto&r:triples){auto it=cols.find(crosskey(r,false));if(it==cols.end())continue;for(auto&c:it->second)check(r,c);}cout<<"cross-compatible "<<cross<<" all light domains "<<nonempty<<endl;assert(cross==720&&nonempty==0);}
