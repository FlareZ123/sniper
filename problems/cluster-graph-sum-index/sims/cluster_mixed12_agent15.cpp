// Exact mixed-cube certificate for the twelve-row five-column support bound.
// g++ -O3 -std=c++17 cluster_mixed12_agent15.cpp -o mixed12
// Modes: disjoint, canonical3335, canonical444, path, fork5. No input files.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <string>
using namespace std;
constexpr int D=8,R=12;
using V=array<long long,D>;using B=vector<V>;using P=vector<vector<V>>;
int pivot(const V& v){for(int i=0;i<D;i++)if(v[i])return i;return D;}
bool zero(const V&v){return pivot(v)==D;}
V norm(V v){long long g=0;for(auto a:v)g=gcd(g,a);if(!g)return v;if(v[pivot(v)]<0)g=-g;for(auto &a:v)a/=g;return v;}
V lin(V v,const V&r,long long n,long long m){for(int j=0;j<D;j++){__int128 t=(__int128)n*v[j]-(__int128)m*r[j];if(t>INT64_MAX||t< -(__int128)INT64_MAX)abort();v[j]=t;}return norm(v);}
V red(const B& b,V v){for(const auto&r:b){int i=pivot(r);if(v[i])v=lin(v,r,r[i],v[i]);}return v;}
B add(B b,V v){v=norm(red(b,v));int i=pivot(v);if(i==D)return b;for(auto &r:b)if(r[i])r=lin(r,v,v[i],r[i]);b.push_back(v);sort(b.begin(),b.end(),[](auto&x,auto&y){return pivot(x)<pivot(y);});return b;}
V sub(V a,V b){for(int i=0;i<D;i++)a[i]-=b[i];return a;}
V plusv(V a,V b){for(int i=0;i<D;i++)a[i]+=b[i];return a;}
V twice(V a){for(auto &v:a)v*=2;return a;}
V unit(int i){V a{};a[i]=1;return a;}
bool valid(const B& b,const vector<V>&f){for(auto&v:f)if(zero(red(b,v)))return false;return true;}
void forbidDistinct(vector<V>&f,const vector<V>&v){for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)f.push_back(norm(sub(v[i],v[j])));}
void dedup(vector<V>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
vector<vector<V>> cube(int k){vector<vector<V>> X;for(int a=0;a<2;a++)for(int b=0;b<2;b++)for(int c=0;c<3;c++){V A=a?unit(0):V{},Bv=b?unit(1):V{},C=c?unit(c+1):V{};vector<V> row={sub(plusv(A,Bv),C),plusv(sub(A,Bv),C),plusv(sub(Bv,A),C)};if(k==4)row.push_back(sub(sub(V{},plusv(A,Bv)),C));X.push_back(row);}return X;}
vector<V> baseForbid(const vector<vector<V>>&X){vector<V> f;for(int k=0;k<(int)X[0].size();k++){vector<V> v;for(auto&row:X)v.push_back(row[k]);forbidDistinct(f,v);}dedup(f);return f;}
struct Choice{vector<V> extra,y;};
struct Model{vector<vector<V>> X;vector<V> f;vector<int> caps;vector<vector<Choice>> ch;bool exact,excludeAffine,pruneExact;long long nodes=0;};
using Done=function<bool(const B&,const vector<int>&)>;
struct Search{
 Model& m;Done done;vector<int> pat;vector<vector<V>> z;
 Search(Model& mm,Done d):m(mm),done(d){}
 bool checkZ(const B& b){for(int i=0;i<(int)z.size();i++)for(int j=0;j<i;j++)for(int k=0;k<(int)z[i].size();k++)if(zero(red(b,sub(z[i][k],z[j][k]))))return false;return true;}
 bool checkP(const B& b,const P&p){for(auto&v:p)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(zero(red(b,sub(v[i],v[j]))))return false;return true;}
 bool affine(const B& b){int k=m.X[0].size(),n=k+z[0].size();for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int sign:{1,-1}){bool yes=true;for(int h=1;h<R;h++){auto diff=[&](int c){return c<k?sub(m.X[h][c],m.X[0][c]):sub(z[h][c-k],z[0][c-k]);};if(!zero(red(b,sign==1?sub(diff(i),diff(j)):plusv(diff(i),diff(j))))){yes=false;break;}}if(yes)return true;}return false;}
 bool palette(const B& b,int i,const Choice&c,int j,P p){if(j==(int)m.caps.size())return rows(b,i+1,p);V y=c.y[j];for(auto&v:p[j])if(zero(red(b,sub(y,v))))return palette(b,i,c,j+1,p);if((int)p[j].size()<m.caps[j]){auto pp=p;pp[j].push_back(y);if(palette(b,i,c,j+1,pp))return true;}for(auto&v:p[j]){B q=add(b,sub(y,v));if(!valid(q,m.f)||!checkZ(q)||(m.pruneExact&&!checkP(q,p)))continue;if(palette(q,i,c,j+1,p))return true;}return false;}
 bool rows(const B& b,int i,const P&p){m.nodes++;if(i==R){if(m.exact){for(int j=0;j<(int)m.caps.size();j++)if((int)p[j].size()!=m.caps[j])return false;if(!checkP(b,p))return false;}if(m.excludeAffine&&affine(b))return false;return done(b,pat);}for(int j=0;j<(int)m.ch[i].size();j++){auto&c=m.ch[i][j];z.push_back(c.extra);pat.push_back(j);bool ok=true;for(int h=0;h<i;h++)for(int k=0;k<(int)c.extra.size();k++)if(zero(red(b,sub(z[h][k],c.extra[k]))))ok=false;if(ok&&palette(b,i,c,0,p))return true;z.pop_back();pat.pop_back();}return false;}
 bool run(const B& b){return rows(b,0,P(m.caps.size()));}
};
// All covers of the distinct six base values by at most cap output colors.
vector<B> covers(vector<V> f,const vector<V>&w,int cap){vector<V> forb;forbidDistinct(forb,f);forbidDistinct(forb,w);int count=1;for(int i=0;i<6;i++)count*=w.size();set<B> out;array<V,6> v;for(int m=0;m<count;m++){int r=m;for(int i=0;i<6;i++){v[i]=plusv(f[i],w[r%w.size()]);r/=w.size();}function<void(int,B,vector<V>)> part=[&](int i,B b,vector<V> reps){if(i==6){if((int)reps.size()==cap&&valid(b,forb))out.insert(b);return;}if((int)reps.size()+6-i<cap)return;for(auto&x:reps)part(i+1,add(b,sub(v[i],x)),reps);if((int)reps.size()<cap){reps.push_back(v[i]);part(i+1,b,reps);}};part(0,{},{});}return vector<B>(out.begin(),out.end());}
vector<V> six(int axis,int signC,int signE){vector<V> f;for(int e=0;e<2;e++)for(int c=0;c<3;c++){V C=c?unit(c+1):V{},E=e?unit(axis):V{};f.push_back(plusv(signC>0?C:sub(V{},C),signE>0?E:sub(V{},E)));}return f;}
vector<B> joined(const Model&m,const vector<V>&w,int cap,bool leaf){auto L=covers(six(1,leaf?-1:1,leaf?1:-1),w,cap),Q=covers(six(0,leaf?-1:1,-1),w,cap);set<B> vis,good;for(auto&b:L)for(auto&c:Q){B q=b;for(auto&v:c)q=add(q,v);if(!vis.insert(q).second)continue;if(valid(q,m.f))good.insert(q);}cout<<"covers "<<L.size()<<" "<<Q.size()<<" joins "<<vis.size()<<" eligible "<<good.size()<<endl;return vector<B>(good.begin(),good.end());}
Model single(int k,int anchor,const vector<V>&w,vector<int>caps,bool exact){Model m;m.X=cube(k);m.f=baseForbid(m.X);forbidDistinct(m.f,w);m.caps=caps;m.exact=exact;m.excludeAffine=exact;m.pruneExact=exact;m.ch.resize(R);for(int i=0;i<R;i++)for(auto&v:w){V z=sub(twice(v),m.X[i][anchor]);Choice c{{z},{}};for(int j=0;j<k;j++)if(j!=anchor)c.y.push_back(plusv(z,m.X[i][j]));m.ch[i].push_back(c);}return m;}
using Family=pair<B,vector<int>>;
set<Family> enumerate(int colors,int cap){vector<V> w={V{},unit(4)};if(colors==3)w.push_back(unit(5));Model m=single(3,0,w,{cap,cap},true);auto flats=joined(m,w,cap,false);set<Family> out;for(auto&b:flats){Search s(m,[&](const B&q,const vector<int>&p){int used=0,first=-1;for(auto v:p){used|=1<<v;if(first<0&&v)first=v;}if(p[0]==0&&first==1&&used==(1<<colors)-1)out.insert({q,p});return false;});if(s.run(b))abort();}cout<<"extensions "<<out.size()<<" nodes "<<m.nodes<<endl;return out;}
// Reconstruct normalized extension in shared base coordinates, either palette variable pair.
struct Ext{B b;vector<V> z,f;};
Ext extend(const Family&fam,int shift,const vector<vector<V>>&X){Ext e;e.b=fam.first;if(shift==6)for(auto&v:e.b){v[6]=v[4];v[7]=v[5];v[4]=v[5]=0;}for(int i=0;i<R;i++){int w=fam.second[i];e.z.push_back(sub(w?twice(unit(shift+w-1)):V{},X[i][0]));}forbidDistinct(e.f,e.z);for(int k=0;k<3;k++){vector<V> rep;for(int i=0;i<R;i++){V y=plusv(e.z[i],X[i][k]);bool known=false;for(auto&r:rep)if(zero(red(e.b,sub(y,r))))known=true;if(!known)rep.push_back(y);}forbidDistinct(e.f,rep);}dedup(e.f);return e;}
long long pairNodes=0;
bool pairDFS(const B&b,const vector<V>&y,int i,const V&t,const vector<V>&f){pairNodes++;if(zero(red(b,t)))return false;while(i<(int)y.size()&&(zero(red(b,y[i]))||zero(red(b,sub(y[i],t)))))i++;if(i==(int)y.size())return true;for(V v:{y[i],sub(y[i],t)}){B q=add(b,v);if(zero(red(q,t))||!valid(q,f))continue;if(pairDFS(q,y,i+1,t,f))return true;}return false;}
int disjoint(){auto fs=enumerate(3,3);auto X=cube(3);auto f0=baseForbid(X);vector<Ext>L,Q;for(auto&v:fs){L.push_back(extend(v,4,X));Q.push_back(extend(v,6,X));}long long tested=0,eligible=0;for(int p=0;p<(int)L.size();p++)for(int q=p;q<(int)Q.size();q++){tested++;auto&l=L[p];auto&r=Q[q];B b=l.b;for(auto&v:r.b)b=add(b,v);if(!valid(b,f0)||!valid(b,l.f)||!valid(b,r.f))continue;eligible++;auto f=f0;f.insert(f.end(),l.f.begin(),l.f.end());f.insert(f.end(),r.f.begin(),r.f.end());vector<V> y;for(int i=1;i<R;i++)y.push_back(plusv(l.z[i],r.z[i]));B c=b;for(int i=0;i<(int)y.size();i++){if(!zero(red(c,y[i]))&&pairDFS(c,y,i+1,y[i],f))return 1;c=add(c,y[i]);if(!valid(c,f))break;}}cout<<"EXCLUDED disjoint pairs "<<tested<<" eligible "<<eligible<<" pair nodes "<<pairNodes<<endl;return 0;}
int canonical(bool binary){vector<V>w={V{},unit(4)};if(!binary)w.push_back(unit(5));auto m=single(4,binary?1:0,w,binary?vector<int>{4,4,4}:vector<int>{3,3,5},binary);auto flats=joined(m,w,binary?4:3,binary);for(auto&b:flats){Search s(m,[](const B&,const vector<int>&){return true;});if(s.run(b))return 1;}cout<<"EXCLUDED canonical "<<(binary?444:3335)<<" flats "<<flats.size()<<" nodes "<<m.nodes<<endl;return 0;}
int path(){for(int cap:{4,5}){Model m;m.X=cube(3);m.f=baseForbid(m.X);m.caps={3,3,cap,3,3};m.exact=m.excludeAffine=true;m.pruneExact=false;m.ch.resize(R);for(int i=0;i<R;i++)for(int w=0;w<4;w++){V W=w&1?unit(1):V{},T=w&2?unit(0):V{};V z=sub(twice(W),m.X[i][1]),t=sub(twice(T),z);auto&x=m.X[i];m.ch[i].push_back({{z,t},{plusv(z,x[2]),plusv(t,x[0]),plusv(z,x[0]),plusv(t,x[2]),plusv(t,x[1])}});}Search s(m,[](const B&,const vector<int>&){return true;});if(s.run({}))return 1;cout<<"EXCLUDED path cap "<<cap<<" nodes "<<m.nodes<<endl;}return 0;}
int fork5(){auto fs=enumerate(2,4);long long nodes=0;for(auto&fam:fs){Model m;m.X=cube(3);m.f=baseForbid(m.X);auto e=extend(fam,4,m.X);m.f.insert(m.f.end(),e.f.begin(),e.f.end());m.f.push_back(unit(5));m.caps={4,3,2};m.exact=m.excludeAffine=true;m.pruneExact=false;m.ch.resize(R);for(int i=0;i<R;i++)for(int w=0;w<2;w++){V z=e.z[i],t=sub(w?twice(unit(5)):V{},m.X[i][1]);m.ch[i].push_back({{z,t},{plusv(t,m.X[i][0]),plusv(t,m.X[i][2]),plusv(t,z)}});}Search s(m,[](const B&,const vector<int>&){return true;});if(s.run(e.b))return 1;nodes+=m.nodes;}cout<<"EXCLUDED fork5 families "<<fs.size()<<" nodes "<<nodes<<endl;return 0;}
int main(int argc,char**argv){if(argc!=2)return 2;string s=argv[1];if(s=="disjoint")return disjoint();if(s=="canonical3335")return canonical(false);if(s=="canonical444")return canonical(true);if(s=="path")return path();if(s=="fork5")return fork5();return 2;}
