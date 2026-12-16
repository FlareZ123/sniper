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
Basis base(int z){Basis b;Row r;r.set(0,1);assert(b.insert(r));r={};for(int i=0;i<15;i++)r.set(i,1);r.set(R,z);assert(b.insert(r));for(int j=0;j<3;j++){r={};r.set(15+2*j,1);r.set(16+2*j,1);r.set(R,B[j].r);assert(b.insert(r));}return b;}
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
using Mask=__uint128_t;constexpr int H=81;Mask shifts[H][9][512],ss[32][3],st[32][3];int addH[H][H],negH[H];const Mask ALL=(Mask(1)<<H)-1;
void prepH(){for(int x=0;x<H;x++)for(int y=0;y<H;y++)addH[x][y]=add[x%27][y%27]+27*((x/27+y/27)%3);for(int x=0;x<H;x++)negH[x]=addH[x][x];for(int x=0;x<H;x++)for(int j=0;j<9;j++)for(int m=0;m<512;m++){Mask v=0;for(int z=0;z<9;z++)if(m>>z&1)v|=Mask(1)<<addH[x][9*j+z];shifts[x][j][m]=v;}}
Mask trans(Mask m,int x){Mask v=0;for(int j=0;j<9;j++){if(!m)break;v|=shifts[x][j][unsigned(m&511)];m>>=9;}return v;}
struct L{int g,b,x;};int first(Mask x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
void sums(vector<L>const& C){for(auto&a:ss)for(auto&b:a)b=0;ss[0][0]=1;for(auto u:C){for(int g=0;g<32;g++)for(int b=0;b<3;b++)st[g][b]=ss[g][b]|trans(ss[g^u.g][(3+b-u.b)%3],u.x);for(int g=0;g<32;g++)for(int b=0;b<3;b++)ss[g][b]=st[g][b];}}
uint64_t lifts=0,onePair=0,twoPair=0,actualAtoms=0;
vector<L> domain(int other){vector<L>D;for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int b=0;b<2;b++){Mask m=ss[g][(3-b)%3];m|=trans(m,other);Mask ok=ALL^m;while(ok){int x=first(ok);ok&=ok-1;D.push_back({g,b,negH[x]});}}return D;}
bool compat(L a,L b,int aa,int bb){for(int u=0;u<2;u++)for(int v=0;v<2;v++){int x=u?addH[aa][negH[a.x]]:a.x,y=v?addH[bb][negH[b.x]]:b.x;int s=((u?3-a.b:a.b)+(v?3-b.b:b.b))%3;if(ss[a.g^b.g][(3-s)%3]>>negH[addH[x][y]]&1)return false;}return true;}
bool atom(vector<L>const& C){int d[32][3][H]={},e[32][3][H];d[0][0][0]=1;for(auto u:C){for(int g=0;g<32;g++)for(int b=0;b<3;b++)for(int x=0;x<H;x++)e[g][b][x]=min(3,d[g][b][x]+d[g^u.g][(b+3-u.b)%3][addH[x][negH[u.x]]]);for(int g=0;g<32;g++)for(int b=0;b<3;b++)for(int x=0;x<H;x++)d[g][b][x]=e[g][b][x];}return d[0][0][0]==2;}
void finish(array<int,R> const& v,Option const& o,int i){lifts++;vector<L>C;for(int j=0;j<N;j++)C.push_back({typ[j],beta[j],proj[j]+27*v[j]});int x=o.x+27*v[T],a=B[i].p+27*B[i].r;C.push_back({o.g,o.b,x});C.push_back({o.g,(3-o.b)%3,addH[a][negH[x]]});sums(C);int rem[2],k=0;for(int j=3;j<6;j++)if(j!=i)rem[k++]=B[j].p+27*B[j].r;auto da=domain(rem[1]);if(da.empty())return;auto db=domain(rem[0]);if(db.empty())return;onePair++;
 bool has=false;for(auto aa:da)for(auto bb:db)if(compat(aa,bb,rem[0],rem[1])){if(!has){twoPair++;has=true;}auto D=C;D.push_back(aa);D.push_back({aa.g,(3-aa.b)%3,addH[rem[0]][negH[aa.x]]});D.push_back(bb);D.push_back({bb.g,(3-bb.b)%3,addH[rem[1]][negH[bb.x]]});if(atom(D)){actualAtoms++;cout<<"ATOM";for(auto u:D)cout<<' '<<u.g<<','<<u.b<<','<<u.x;cout<<endl;}}
}
void expand(Basis const& b,int j,array<int,R>&v,Option const&o,int i){if(j<0){finish(v,o,i);return;}if(b.used>>j&1){auto r=b.rows[j];int x=r.at(R);for(int k=j+1;k<R;k++)x-=r.at(k)*v[k];v[j]=(x%3+3)%3;expand(b,j-1,v,o,i);}else for(int x=0;x<3;x++){v[j]=x;expand(b,j-1,v,o,i);}}
int main(int argc,char**argv){assert(argc==2);prep();prepH();ifstream f(argv[1]);assert(f);int k,j,z;int cases=0;uint64_t total=0;while(f>>k>>j>>z){for(auto& x:B)f>>x.p>>x.r;for(int i=0;i<N;i++)f>>typ[i]>>beta[i]>>proj[i];assert(f);++cases;masks();masksActual();auto b=base(z);int i=3;auto ds=options(i,b);map<int,int> h;uint64_t n0=nodes,s0=spaces;int success=0;lifts=onePair=twoPair=actualAtoms=0;for(auto& o:ds){auto ss=solveOption(i,o);if(!ss.empty()){success++;for(auto& s:ss){h[s.rank]++;array<int,R> v;expand(s,R-1,v,o,i);}}}cout<<"K "<<k<<" case "<<j<<" affine options "<<ds.size()<<" exact options "<<success<<" nodes "<<nodes-n0<<" spaces "<<spaces-s0<<" lifts "<<lifts<<" two individual "<<onePair<<" simultaneous "<<twoPair<<" actual atoms "<<actualAtoms<<" ranks";for(auto [r,c]:h)cout<<' '<<r<<':'<<c;cout<<endl;assert(!onePair&&!twoPair&&!actualAtoms);total+=lifts;}
 cout<<"cases "<<cases<<" total lifts "<<total<<endl;assert(cases==36&&total==8136);
}
