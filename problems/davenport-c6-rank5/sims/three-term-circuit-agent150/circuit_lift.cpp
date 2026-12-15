// Exhaustive scalar lift of a three-term circuit (a,b,a+b) with radical a-b.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <sstream>
#include <map>
#include <set>
#include <unordered_set>
using namespace std;using U=uint32_t;using Q=uint64_t;
constexpr int M=21,N=M+1,V=81;constexpr U ALL=(1u<<N)-1,MALL=(1u<<M)-1,HBIT=1u<<M;
struct Row{U a=0,b=0;};Row add(Row x,Row y){U z=ALL^(x.a|x.b),w=ALL^(y.a|y.b);return {(x.a&w)|(z&y.a)|(x.b&y.b),(x.b&w)|(z&y.b)|(x.a&y.a)};}Row neg(Row x){return{x.b,x.a};}Row diff(U x,U y){return{x&~y,y&~x};}Q key(Row r){return Q(r.a)|(Q(r.b)<<N);}Row fromkey(Q k){return{U(k)&ALL,U(k>>N)};}Row normal(Row r){if((r.a|r.b)&&(r.b>>__builtin_ctz(r.a|r.b)&1))return neg(r);return r;}
int dot(Row r,Row w){return (__builtin_popcount(r.a&w.a)+__builtin_popcount(r.b&w.b)+2*(__builtin_popcount(r.a&w.b)+__builtin_popcount(r.b&w.a)))%3;}
int dotmask(Row r,U m){return (__builtin_popcount(r.a&m)+2*__builtin_popcount(r.b&m))%3;}
struct Space{array<Row,N> rows{};int rank=0,first=-1;unsigned count=0;
 void insert(Row r){while(r.a|r.b){int i=__builtin_ctz(r.a|r.b);if(r.b>>i&1)r=neg(r);if(!(rows[i].a|rows[i].b)){rows[i]=r;++rank;return;}r=add(r,neg(rows[i]));}}
 void push(U m){++count;if(first<0){first=m;return;}if(rank==M)return;insert(diff(m,first));}
 Row reduce(Row r)const{for(int i=0;i<N;i++)if(rows[i].a|rows[i].b){if(r.a>>i&1)r=add(r,neg(rows[i]));else if(r.b>>i&1)r=add(r,rows[i]);}return normal(r);}
};
long long calls=0,terminals=0,solutions=0,options=0,feas=0,emptyFibers=0,rowsTested=0,single=0,arc=0,joint=0;
set<Q> labels;
void emit(Space const&b,vector<Row>const&v){++terminals;vector<int>free;for(int i=0;i<N;i++)if(!(b.rows[i].a|b.rows[i].b))free.push_back(i);int count=1;for(int i:free)count*=3;
 for(int code=0;code<count;code++){int q=code;Row w;for(int i:free){int r=q%3;q/=3;if(r==1)w.a|=1u<<i;if(r==2)w.b|=1u<<i;}for(int i=N-1;i>=0;i--)if(b.rows[i].a|b.rows[i].b){int d=(3-dot(b.rows[i],w))%3;if(d==1)w.a|=1u<<i;if(d==2)w.b|=1u<<i;}if(!v.empty()&&!dot(v[0],w))continue;++solutions;w.a&=MALL;w.b&=MALL;labels.insert(key(w));}}
void solve(Space b,vector<Row>const&input){++calls;vector<Row>v;unordered_set<Q>seen;seen.reserve(input.size()*2+1);for(Row r:input){r=b.reduce(r);Q k=key(r);if(!k)return;if(seen.insert(k).second)v.push_back(r);}if(v.size()<2){emit(b,v);return;}
 for(int j=0;j<min(8,int(v.size()));j++){Row u=v[j];bool changed=false;for(Row r:v){if(key(r)==key(u))continue;Row plus=normal(add(u,r)),minus=normal(add(u,neg(r)));bool p=seen.count(key(plus)),m=seen.count(key(minus));if(p&&m)return;if(p){b.insert(minus);changed=true;}if(m){b.insert(plus);changed=true;}}if(changed){solve(b,v);return;}}
 Space b2=b;b.insert(add(v[0],v[1]));solve(b,v);b2.insert(add(v[0],neg(v[1])));solve(b2,v);
}
int A[V][V],ne[V],bt[M]={3,5,7,8,10,12,14,16,17},c[M],ell[V];
int bq[3],br[3]={0,1,1};unsigned S[32][V];vector<vector<U>> masks(32*V);
struct Opt{int g,q,r;};vector<Opt> dom[3];
bool avoid(int g,int q,int r,int omitted){for(int m=0;m<8;m++)if(!(m&omitted)){int z=q,x=r;for(int i=0;i<3;i++)if(m>>i&1)z=A[z][bq[i]],x+=br[i];if(S[g][ne[z]]>>(3-x%3)%3&1)return false;}return true;}
Opt other(int i,Opt a){return{a.g,A[bq[i]][ne[a.q]],(br[i]+3-a.r)%3};}
bool compatible(int i,Opt a,int j,Opt b){for(Opt x:{a,other(i,a)})for(Opt y:{b,other(j,b)})if(!avoid(x.g^y.g,A[x.q][y.q],(x.r+y.r)%3,(1<<i)|(1<<j)))return false;return true;}
void test(Row w){++rowsTested;for(int g=0;g<32;g++)for(int z=0;z<V;z++){unsigned s=0;for(U m:masks[g*V+z]){s|=1u<<((ell[z]+dotmask(w,m))%3);if(s==7)break;}S[g][z]=s;}
 for(int i=0;i<3;i++){dom[i].clear();for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int q=0;q<V;q++)for(int r=0;r<3;r++){Opt x{g,q,r},y=other(i,x);if(3*q+r>3*y.q+y.r)continue;if(avoid(g,q,r,1<<i)&&avoid(g,y.q,y.r,1<<i))dom[i].push_back(x);}if(dom[i].empty())return;}++single;
 bool change=true;while(change){change=false;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){auto&a=dom[i];auto&b=dom[j];auto t=remove_if(a.begin(),a.end(),[&](Opt x){return none_of(b.begin(),b.end(),[&](Opt y){return compatible(i,x,j,y);});});if(t!=a.end()){a.erase(t,a.end());change=true;}if(a.empty())return;}}++arc;
 for(Opt a:dom[0])for(Opt b:dom[1])if(compatible(0,a,1,b))for(Opt c:dom[2])if(compatible(0,a,2,c)&&compatible(1,b,2,c)){bool ok=true;for(Opt x:{a,other(0,a)})for(Opt y:{b,other(1,b)})for(Opt z:{c,other(2,c)})if(!avoid(x.g^y.g^z.g,A[A[x.q][y.q]][z.q],(x.r+y.r+z.r)%3,7))ok=false;if(ok){++joint;cout<<"GENUINE LIFT scalar row "<<key(w)<<" pairs "<<a.g<<','<<a.q<<','<<a.r<<' '<<b.g<<','<<b.q<<','<<b.r<<' '<<c.g<<','<<c.q<<','<<c.r<<endl;}}}
int main(int argc,char**argv){for(int x=0;x<V;x++)for(int y=0;y<V;y++){int z=0;for(int p=1;p<V;p*=3)z+=p*((x/p+y/p)%3);A[x][y]=z;if(!z)ne[x]=y;}int k=0;
 for(int f=1;f<argc;f++){ifstream in(argv[f]);string ln;while(getline(in,ln)){if(ln.rfind("LIFT ",0))continue;istringstream is(ln.substr(5));int t;is>>t;bq[0]=bq[1]=t;bq[2]=ne[t];for(int i=0;i<9;i++)is>>c[i];for(int j=0;j<6;j++){is>>bt[9+2*j]>>c[9+2*j]>>c[10+2*j];bt[10+2*j]=bt[9+2*j];}assert(is);vector<Space>s(32*V);for(auto&m:masks)m.clear();U prev=0;int g=0,z=0;for(U i=0;i<=MALL;i++){U m=i^(i>>1);if(i){int j=__builtin_ctz(m^prev);g^=bt[j];z=A[z][(m>>j&1)?c[j]:ne[c[j]]];}s[g*V+z].push(m);masks[g*V+z].push_back(m);prev=m;}assert(s[0].count==1&&s[ne[t]].count==1);
 vector<int>span={0,t,ne[t]},gauge;for(int i=0;i<M;i++){if(find(span.begin(),span.end(),c[i])!=span.end())continue;gauge.push_back(i);int l=span.size();for(int j=0;j<l;j++)span.push_back(A[span[j]][c[i]]),span.push_back(A[span[j]][ne[c[i]]]);if(span.size()==V)break;}assert(gauge.size()==3&&span.size()==V);
 int nf=0;for(int f=0;f<V;f++){auto eval=[&](int x){int v=0;for(int p=1;p<V;p*=3)v+=(f/p%3)*(x/p%3);return v%3;};if(eval(t)!=2)continue;bool ok=true;for(int i:gauge)if(eval(c[i]))ok=false;if(!ok)continue;for(int x=0;x<V;x++)ell[x]=eval(x);nf++;}assert(nf==1);
 labels.clear();long long start=solutions,sc=single,ac=arc,jc=joint,fc=feas;for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int z=0;z<V;z++){++options;auto b=s[g*V+z];if(!b.count)++emptyFibers;else b.insert({U(b.first)|HBIT,0});b.insert({MALL,0});for(int i:gauge)b.insert({1u<<i,0});vector<Row> constraints;bool pass=true;for(int y:{A[z][t],A[z][ne[t]]}){for(U m:masks[g*V+y]){Row r=b.reduce({m|HBIT,0});if(!key(r)){pass=false;break;}constraints.push_back(r);}if(!pass)break;}if(!pass)continue;auto old=solutions;solve(b,constraints);if(solutions!=old)++feas;}
 for(Q k:labels)test(fromkey(k));cout<<"ATOM "<<k++<<" feasible_options "<<feas-fc<<" assignments "<<solutions-start<<" labels "<<labels.size()<<" single "<<single-sc<<" arc "<<arc-ac<<" joint "<<joint-jc<<endl;}}
 cout<<"TOTAL atoms "<<k<<" options "<<options<<" empty "<<emptyFibers<<" feasible "<<feas<<" assignments "<<solutions<<" labels "<<rowsTested<<" single "<<single<<" arc "<<arc<<" joint "<<joint<<" solver_calls "<<calls<<" terminal "<<terminals<<'\n';}
