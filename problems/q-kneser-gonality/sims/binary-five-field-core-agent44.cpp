#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;using U=uint32_t;using R=array<int,7>;using F=array<int,4>;using Pair=array<F,2>;using Part=array<int,7>;
int mul[32][32],iv[32],lg[32],pw[31];int mul0(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
void initfield(){for(int a=0;a<32;a++)for(int b=0;b<32;b++)mul[a][b]=mul0(a,b);for(int a=1;a<32;a++){for(int b=1;b<32;b++)if(mul[a][b]==1)iv[a]=b;assert(iv[a]);}pw[0]=1;for(int i=1;i<31;i++)pw[i]=mul[2][pw[i-1]];for(int i=0;i<31;i++)lg[pw[i]]=i;assert(mul[pw[30]][2]==1);}
vector<Part> parts;vector<int> masks;void initparts(){for(int m=0;m<2187;m++){Part p;int x=m,c[3]={},first=0;bool ok=1;for(int &j:p){j=x%3;x/=3;if(j>first){ok=0;break;}if(j==first)first++;c[j]++;}if(ok&&*max_element(c,c+3)<=3)parts.push_back(p);}assert(parts.size()==175);for(int m=0;m<128;m++)if(__builtin_popcount(m)==4)masks.push_back(m);}
vector<R> nullsp(vector<R> a){int d=0;bool used[7]={};vector<int>pv;for(int j=0;j<7&&d<(int)a.size();j++){int t=d;while(t<(int)a.size()&&!a[t][j])t++;if(t==(int)a.size())continue;swap(a[t],a[d]);int c=iv[a[d][j]];for(int k=j;k<7;k++)a[d][k]=mul[a[d][k]][c];for(int i=0;i<(int)a.size();i++)if(i!=d&&a[i][j]){int c=a[i][j];for(int k=j;k<7;k++)a[i][k]^=mul[c][a[d][k]];}pv.push_back(j);used[j]=1;d++;}vector<R> out;for(int f=0;f<7;f++)if(!used[f]){R r{};r[f]=1;for(int i=0;i<d;i++)r[pv[i]]=a[i][f];out.push_back(r);}return out;}
F form(const R&r){return {r[3],r[4],r[5],r[6]};}F norm(F v){for(int x:v)if(x){int c=iv[x];for(int &y:v)y=mul[y][c];break;}return v;}
int dot(F a,F b){return mul[a[0]][b[0]]^mul[a[1]][b[1]]^mul[a[2]][b[2]]^mul[a[3]][b[3]];}
vector<F> allproj;void initproj(){for(int i=0;i<4;i++){int n=1<<(5*(3-i));for(int m=0;m<n;m++){F x{};x[i]=1;for(int j=i+1;j<4;j++)x[j]=(m>>(5*(j-i-1)))&31;allproj.push_back(x);}}assert(allproj.size()==33825);}
struct C{F v;array<U,175> p;array<int,35> z;};
int run(vector<R> g,bool verbose){auto dn=nullsp(g);if(dn.size()!=4)return -1;
vector<Pair> f;vector<F> h;for(auto p:parts){vector<R> a;for(auto r:g){R s{},t{};for(int j=0;j<7;j++){if(p[j]!=1)s[j]=r[j];if(p[j]!=0)t[j]=r[j];}a.push_back(s);a.push_back(t);}auto n=nullsp(a);if(n.size()!=1)return -1;R s{},t{};for(int j=0;j<7;j++){if(p[j]!=1)s[j]=n[0][j];if(p[j]!=0)t[j]=n[0][j];}F x=form(s),y=form(t);f.push_back({x,y});h.push_back(norm(x));h.push_back(norm(y));F z{};for(int i=0;i<4;i++)z[i]=x[i]^y[i];h.push_back(norm(z));}
vector<F> proj;for(int m:masks){vector<R>a=g;for(int j=0;j<7;j++)if(!(m>>j&1)){R r{};r[j]=1;a.push_back(r);}auto n=nullsp(a);if(n.size()!=1)return -1;F z=norm(form(n[0]));proj.push_back(z);h.push_back(z);}sort(h.begin(),h.end());h.erase(unique(h.begin(),h.end()),h.end());if(h[0]==F{})return -1;
vector<C> cand;for(F x:allproj){bool ok=1;for(F a:proj)if(!dot(a,x)){ok=0;break;}if(!ok)continue;for(F a:h)if(!dot(a,x)){ok=0;break;}if(!ok)continue;C c;c.v=x;for(int i=0;i<35;i++)c.z[i]=lg[dot(proj[i],x)];for(int i=0;i<175;i++){int a=dot(f[i][0],x),b=dot(f[i][1],x);assert(a&&b&&a!=b);c.p[i]=(1U<<lg[a])|(1U<<lg[b])|(1U<<lg[a^b]);}cand.push_back(c);}
if(verbose)cerr<<"forms "<<h.size()<<" candidates "<<cand.size()<<"\n";
constexpr U ALL=(1U<<31)-1;
for(int i=0;i<(int)cand.size();i++)for(int j=0;j<=i;j++){U allowed=ALL;for(int k=0;k<175&&allowed;k++){U a=cand[i].p[k],b=cand[j].p[k];U deny=0;while(b){int s=__builtin_ctz(b);b&=b-1;int z=(31-s)%31;deny|=((uint64_t(a)<<z)|(uint64_t(a)>>(31-z)))&ALL;}allowed&=~deny;}for(int k=0;k<35&&allowed;k++){int z=(cand[i].z[k]-cand[j].z[k]+31)%31;allowed&=~(1U<<z);}if(allowed){int z=__builtin_ctz(allowed),scale=pw[z];cout<<"SUCCESS\n";for(auto r:g){for(int x:r)cout<<x<<" ";cout<<"\n";}for(int x:cand[i].v)cout<<x<<" ";cout<<"\n";for(int x:cand[j].v)cout<<mul[scale][x]<<" ";cout<<"\n";return 1000000;}}
return cand.size();}
#include <set>
using P=array<int,3>;using Arc=vector<P>;
P norm3(P a){for(int x:a)if(x){int c=iv[x];for(int &y:a)y=mul[y][c];break;}return a;}int dot3(P a,P b){return mul[a[0]][b[0]]^mul[a[1]][b[1]]^mul[a[2]][b[2]];}P cross(P a,P b){return {mul[a[1]][b[2]]^mul[a[2]][b[1]],mul[a[2]][b[0]]^mul[a[0]][b[2]],mul[a[0]][b[1]]^mul[a[1]][b[0]]};}
int enc(P a){return a[0]|(a[1]<<5)|(a[2]<<10);}P dec(int a){return {a&31,(a>>5)&31,(a>>10)&31};}
vector<P> points;vector<int> lines(const Arc&a){vector<int> l;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)l.push_back(enc(norm3(cross(a[i],a[j]))));return l;}
vector<P> extend(const Arc&a){auto l=lines(a);vector<P> out;for(P p:points){bool ok=1;for(int x:l)if(!dot3(p,dec(x))){ok=0;break;}if(ok)out.push_back(p);}return out;}
vector<int> key(const Arc&a){int n=a.size();vector<int> best(n,32768);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(j!=i)for(int k=0;k<n;k++)if(k!=i&&k!=j){P b0=cross(a[j],a[k]),b1=cross(a[i],a[k]),b2=cross(a[i],a[j]);for(int l=0;l<n;l++)if(l!=i&&l!=j&&l!=k){int s0=iv[dot3(b0,a[l])],s1=iv[dot3(b1,a[l])],s2=iv[dot3(b2,a[l])];vector<int> t;for(P p:a)t.push_back(enc(norm3({mul[s0][dot3(b0,p)],mul[s1][dot3(b1,p)],mul[s2][dot3(b2,p)]})));sort(t.begin(),t.end());if(t<best)best=t;}}return best;}
int main(int argc,char**argv){initfield();initparts();initproj();for(int i=0;i<3;i++){int n=1<<(5*(2-i));for(int m=0;m<n;m++){P x{};x[i]=1;for(int j=i+1;j<3;j++)x[j]=(m>>(5*(j-i-1)))&31;points.push_back(x);}}assert(points.size()==1057);set<vector<int>> cur;cur.insert({1,32,1024,1057});for(int d=4;d<6;d++){set<vector<int>> nxt;long long trials=0;for(auto a:cur){Arc b;for(int x:a)b.push_back(dec(x));for(P p:extend(b)){Arc c=b;c.push_back(p);nxt.insert(key(c));trials++;}}cur=move(nxt);cerr<<"d "<<d+1<<" orbits "<<cur.size()<<" trials "<<trials<<"\n";}
set<vector<int>> semi;while(!cur.empty()){auto a=*cur.begin();Arc b;for(int x:a)b.push_back(dec(x));semi.insert(a);for(int j=0;j<5;j++){cur.erase(key(b));for(P&p:b)for(int&x:p)x=mul[x][x];}}
cerr<<"semilinear six-point orbits "<<semi.size()<<"\n";int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):semi.size();long long trials=0,cand=0;int best=0,idx=0;for(auto a:semi){if(idx>=end)break;if(idx++<start)continue;Arc b;for(int x:a)b.push_back(dec(x));auto ext=extend(b);for(P p:ext){Arc c=b;c.push_back(p);vector<R>g(3);for(int i=0;i<3;i++)for(int j=0;j<7;j++)g[i][j]=c[j][i];int r=run(g,false);assert(r>=0);if(r==1000000)return 0;trials++;cand+=r;best=max(best,r);}cerr<<"parent "<<idx-1<<" tested "<<ext.size()<<" cumulative "<<trials<<" candidates "<<cand<<" best "<<best<<"\n";}cout<<"EXHAUSTED PARENTS ["<<start<<","<<end<<") TRIALS "<<trials<<" CANDIDATES "<<cand<<" MAX "<<best<<"\n";}
