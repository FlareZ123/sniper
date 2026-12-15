// Exact radical lift, affine incidence DP, affine disequality search and full final split.
#include <array>
#include <vector>
#include <map>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <unordered_map>
using namespace std;
using U=uint32_t;constexpr int N=21,T=N,R=N+1,M=N+2,G=32*3*27;
struct Row{U a=0,b=0;void set(int j,int x){assert(!((a|b)>>j&1));if(x==1)a|=1u<<j;if(x==2)b|=1u<<j;}int at(int j)const{return a>>j&1?1:b>>j&1?2:0;}int pivot()const{return a|b?__builtin_ctz(a|b):M;}void neg(){swap(a,b);}void add(Row r){U c=(a&~(r.a|r.b))|(~(a|b)&r.a)|(b&r.b),d=(b&~(r.a|r.b))|(~(a|b)&r.b)|(a&r.a);a=c;b=d;}void sub(Row r){r.neg();add(r);}};
struct Basis{array<Row,M> rows{};U used=0;int rank=0;bool insert(Row r){for(int j=r.pivot();j<M;j=r.pivot()){if(j==R)return false;if(!(used>>j&1)){if(r.at(j)==2)r.neg();rows[j]=r;used|=1u<<j;rank++;return true;}if(r.at(j)==1)r.sub(rows[j]);else r.add(rows[j]);}return true;}Row reduce(Row r)const{U u=used;while(u){int j=__builtin_ctz(u);u&=u-1;int v=r.at(j);if(v==1)r.sub(rows[j]);if(v==2)r.add(rows[j]);}return r;}Basis project()const{Row p;for(int j=0;j<R;j++)if(used>>j&1&&rows[j].at(T)){p=rows[j];if(p.at(T)==2)p.neg();break;}if(!p.a&&!p.b)return *this;Basis o;for(int j=0;j<R;j++)if(used>>j&1){Row q=rows[j];int v=q.at(T);if(v==1)q.sub(p);if(v==2)q.add(p);assert(!q.at(T)&&o.insert(q));}return o;}};
int add[27][27],neg[27];int idx(int g,int b,int p){return (g*3+b)*27+p;}
vector<Basis> dp(G),tmp(G);
void prep(){for(int x=0;x<27;x++)for(int y=0;y<27;y++){int a=x,b=y,z=0,p=1;for(int j=0;j<3;j++,p*=3){z+=((a%3+b%3)%3)*p;a/=3;b/=3;}add[x][y]=z;}for(int x=0;x<27;x++)neg[x]=add[x][x];}
int typ[N],beta[N],proj[N];
void masks(){fill(dp.begin(),dp.end(),Basis{});Row a;a.set(T,1);assert(dp[0].insert(a));for(int i=0;i<N;i++){for(int g=0;g<32;g++)for(int b=0;b<3;b++)for(int p=0;p<27;p++){int j=idx(g,b,p),k=idx(g^typ[i],(b+3-beta[i])%3,add[p][neg[proj[i]]]);tmp[j]=dp[j];U u=dp[k].used;while(u){int s=__builtin_ctz(u);u&=u-1;Row r=dp[k].rows[s];r.set(i,r.at(T));assert(tmp[j].insert(r));}}dp.swap(tmp);}}
struct BLabel{int p,r;};BLabel B[6];
array<int,27> support(int omit){array<int,27>s{};s[0]=1;for(int j=3;j<6;j++)if(j!=omit){auto t=s;for(int p=0;p<27;p++)for(int r=0;r<3;r++)if(s[p]>>r&1)t[add[p][B[j].p]]|=1<<((r+B[j].r)%3);s=t;}return s;}
int rs[4];
Basis base(int z){Basis b;Row r{};for(int i=0;i<17;i++)r.set(i,1);r.set(R,z);assert(b.insert(r));for(int j=0;j<4;j++){r={};r.set(9+2*j,1);r.set(10+2*j,1);r.set(R,rs[j]);assert(b.insert(r));}for(int j=0;j<2;j++){r={};r.set(17+2*j,1);r.set(18+2*j,1);assert(b.insert(r));}return b;}
struct Option{int g,b,x;Basis eq;};
vector<Option> options(int i,Basis const& base){auto s=support(i);vector<Option> out;for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int b=0;b<2;b++)for(int x=0;x<27;x++){
 Basis eq=base;bool ok=true;for(int p=0;p<27;p++){auto& A=dp[idx(g,(3-b)%3,p)];if(!A.rank)continue;int m=s[neg[add[p][x]]];if(m==7){ok=false;break;}if(__builtin_popcount(m)!=2)continue;int rhs=(3-__builtin_ctz(7^m))%3;U u=A.used;while(u){int j=__builtin_ctz(u);u&=u-1;Row r=A.rows[j];r.set(R,r.at(T)*rhs%3);if(!eq.insert(r)){ok=false;break;}}if(!ok)break;}
 if(ok)out.push_back({g,b,x,eq.project()});}return out;}
vector<U> actual[G];
void masksActual(){for(auto& x:actual)x.clear();vector<int> g(1u<<N),b(1u<<N),p(1u<<N);for(U m=0;m<(1u<<N);m++){if(m){int i=__builtin_ctz(m);U s=m&(m-1);g[m]=g[s]^typ[i];b[m]=(b[s]+beta[i])%3;p[m]=add[p[s]][proj[i]];}actual[idx(g[m],b[m],p[m])].push_back(m);}}
uint64_t nodes=0,spaces=0;
bool search(Basis b,vector<Row> const& constraints,vector<Basis>& out){nodes++;
 while(true){unordered_map<uint64_t,int> hist;hist.reserve(constraints.size());vector<Row> reduced;bool forced=false;Row force;
 for(auto r:constraints){r=b.reduce(r);if(!(r.a|r.b))return false;if(r.pivot()==R)continue;if(r.at(r.pivot())==2)r.neg();int rhs=r.at(R);r.a&=~(1u<<R);r.b&=~(1u<<R);uint64_t key=uint64_t(r.a)|(uint64_t(r.b)<<R);int& h=hist[key];h|=1<<rhs;if(h==7)return false;if(__builtin_popcount(h)==2){force=r;force.set(R,__builtin_ctz(7^h));forced=true;break;}}
 if(forced){if(!b.insert(force))return false;continue;}
 if(hist.empty()){out.push_back(b);spaces++;return true;}
 Row best;int bm=100;for(auto [k,h]:hist){Row r{U(k&((1u<<R)-1)),U(k>>R)};int n=__builtin_popcount(r.a|r.b);if(n<bm){bm=n;best=r;best.set(R,__builtin_ctz(h));}}
 reduced.reserve(hist.size());for(auto [k,h]:hist){Row r{U(k&((1u<<R)-1)),U(k>>R)};r.set(R,__builtin_ctz(h));reduced.push_back(r);}
 bool found=false;int v=best.at(R);best.a&=~(1u<<R);best.b&=~(1u<<R);for(int x=0;x<3;x++)if(x!=v){Row r=best;r.set(R,x);Basis c=b;if(c.insert(r)&&search(c,reduced,out))found=true;}return found;
 }
}
vector<Basis> solveOption(int i,Option const& o){auto s=support(i);Basis eq=o.eq;vector<Row> cs;
 for(int p=0;p<27;p++){int m=s[neg[add[p][o.x]]];auto& ms=actual[idx(o.g,(3-o.b)%3,p)];if(!m||ms.empty())continue;assert(m!=7);if(__builtin_popcount(m)==2){int rhs=(3-__builtin_ctz(7^m))%3;for(U v:ms){Row r{v|(1u<<T),0};r.set(R,rhs);if(!eq.insert(r))return {};}}else{int rhs=(3-__builtin_ctz(m))%3;for(U v:ms){Row r{v|(1u<<T),0};r.set(R,rhs);cs.push_back(r);}}}
 vector<Basis> out;search(eq,cs,out);return out;
}
int main(int argc,char**argv){assert(argc==2);prep();ifstream f(argv[1]);assert(f);int id,k,j,ci,cases=0;uint64_t total=0;while(f>>id>>k>>j>>ci){for(int& x:rs)f>>x;int p=ci==0?1:ci==1?3:9;B[3]={2*p,0};B[4]={2*p,1};B[5]={p,1};for(int i=0;i<N;i++)f>>typ[i]>>beta[i]>>proj[i];assert(f);++cases;masks();masksActual();auto b=base(1);int i=3;auto ds=options(i,b);total+=ds.size();for(auto& o:ds){auto ss=solveOption(i,o);assert(ss.empty());}cout<<"case "<<id<<" profile "<<k<<" pattern "<<j<<" circuit "<<ci<<" affine options "<<ds.size()<<" exact options 0"<<endl;}cout<<"cases "<<cases<<" affine options "<<total<<" exact options 0"<<endl;assert(cases==144&&total==1436);}
