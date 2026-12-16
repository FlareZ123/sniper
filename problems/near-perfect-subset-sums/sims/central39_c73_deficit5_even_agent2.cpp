// A2: deficit-five scalar C73 marginals with 0 or 2 odd extra multiplicities.
// E=O+2F, sign screen, exact GF512 last-two-doubled-label elimination.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using I=__int128_t;
constexpr int P=73,R=39,H=36,G=511;constexpr U ALL=(U(1)<<H)-1;
using D=array<int,5>;using E=array<int,10>;using Logs=array<uint16_t,10>;
int mod(int x,int q=P){x%=q;return x<0?x+q:x;}
int powmod(int x,int n,int q){int a=1;for(;n;n>>=1,x=x*x%q)if(n&1)a=a*x%q;return a;}
U choose(int n,int k){U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
vector<D> shapes(){set<D>s;for(int a=2;a<P;a++)for(int b=a+1;b<P;b++)for(int c=b+1;c<P;c++){D d{0,1,a,b,c},best=d;for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j){D t;int u=powmod(mod(d[j]-d[i]),P-2,P);for(int k=0;k<5;k++)t[k]=mod((d[k]-d[i])*u);sort(t.begin(),t.end());best=min(best,t);}s.insert(best);}assert(s.size()==2867);return {s.begin(),s.end()};}
struct GF{array<int,512>lg{};array<int,4*G>ex{};vector<int>reps;GF(){lg.fill(-1);int x=1;for(int i=0;i<G;i++){assert(x>0&&x<512&&lg[x]==-1);lg[x]=i;ex[i]=x;x<<=1;if(x&512)x^=0x211;}assert(x==1);for(int i=G;i<(int)ex.size();i++)ex[i]=ex[i-G];array<bool,P>seen{};for(int t=1;t<P;t++)if(!seen[t]){reps.push_back(t);int a=t,n=0;do{assert(!seen[a]);seen[a]=true;a=2*a%P;n++;}while(a!=t);assert(n==9);}assert(reps.size()==8);}int mul(int a,int b)const{return a&&b?ex[lg[a]+lg[b]]:0;}}gf;
struct PairTable{vector<uint32_t>div,off;vector<uint16_t>flat;array<vector<uint16_t>,512>noC;PairTable():div(512*512),off(512*512+1){for(int c=1;c<512;c++)for(int a=1;a<512;a++)div[(c<<9)|a]=gf.ex[mod(gf.lg[a]-gf.lg[c],G)];vector<vector<uint16_t>>tmp(512*512);for(int a=P-1;a>=0;a--)for(int b=P-1;b>=a;b--){int za=gf.ex[14*a%G],zb=gf.ex[14*b%G],s=za^zb,p=gf.mul(za,zb);uint16_t ab=(a<<7)|b;noC[s].push_back(ab);for(int bn=0;bn<512;bn++){int an=gf.mul(bn,s)^p;tmp[(bn<<9)|an].push_back(ab);}}for(int k=0;k<512*512;k++){off[k]=flat.size();flat.insert(flat.end(),tmp[k].begin(),tmp[k].end());}off.back()=flat.size();assert(flat.size()==choose(P+1,2)*512);}}pt;
struct Root{array<int,5>base{},shift{};array<array<int,5>,P>f{},twice{};};
Root root(int t,D d){Root z;for(int i=0;i<5;i++){int b=mod(7*t*R*d[i],G);for(int j=0;j<5;j++)if(j!=i)b-=gf.lg[1^gf.ex[mod(7*t*(d[j]-d[i]),G)]];z.base[i]=mod(b,G);z.shift[i]=mod(-14*t*d[i],G);for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end()){int v=gf.lg[1^gf.ex[mod(7*t*(x-d[i]),G)]];assert(v>=0);z.f[x][i]=v;z.twice[x][i]=2*v%G;}}return z;}
struct Counts{U sign=0,prefix=0,root1=0,root2=0,all=0,exact=0;};
bool exact(D d,E e){array<int,P>n{};n.fill(1);for(int x:d)n[x]--;for(int x:e)n[x]++;array<array<I,P>,R+1>f{};f[0][0]=1;int done=0;for(int x=0;x<P;x++)for(int j=0;j<n[x];j++){done++;for(int k=min(R,done);k>0;k--)for(int y=0;y<P;y++)f[k][y]+=f[k-1][mod(y-x)];}return all_of(f[R].begin(),f[R].end(),[&](I a){return a==f[R][0];});}
struct Prefix{array<uint8_t,3>a{};Logs l{};};
struct Search{
 D d;vector<int>labels;array<bool,P>allowed{};array<U,4>consts{};array<array<U,P>,4>masks{};array<Root,8>roots;array<array<uint32_t,2*G>,5>pack{};array<Logs,P>single{},twice{};Logs base{};
 Search(D dd):d(dd){for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end()){labels.push_back(x);allowed[x]=true;}assert(labels.size()==68);for(int t=1;t<=H;t++){D a=d;for(int&x:a)x=mod(t*x);sort(a.begin(),a.end());U bit=U(1)<<(t-1);for(int j=0;j<4;j++){if((a[j+1]-a[j]-1)&1)consts[j]|=bit;for(int x:labels){int y=mod(t*x);if(a[j]<y&&y<a[j+1])masks[j][x]|=bit;}}}for(int k=0;k<8;k++)roots[k]=root(gf.reps[k],d);for(int i=0;i<10;i++){base[i]=roots[i/5].base[i%5];for(int x:labels){single[x][i]=roots[i/5].f[x][i%5];twice[x][i]=roots[i/5].twice[x][i%5];}}for(int i=0;i<5;i++)for(int e=0;e<2*G;e++)pack[i][e]=uint32_t(gf.ex[e])|(uint32_t(gf.ex[e+roots[0].shift[i]])<<9)|(uint32_t(gf.ex[e+2*roots[0].shift[i]])<<18);}
 Logs add(const Logs&a,const Logs&b)const{Logs c;for(int i=0;i<10;i++){int z=a[i]+b[i];c[i]=z>=G?z-G:z;}return c;}
 bool signs(int a=-1,int b=-1)const{U z=0;for(int j=0;j<4;j++)z|=consts[j]^(a>=0?masks[j][a]^masks[j][b]:0);return z==ALL;}
 bool rootpass(const E&e,int k)const{int s=0;for(int i=0;i<5;i++){int a=roots[k].base[i];for(int x:e)a+=roots[k].f[x][i];s^=gf.ex[a%G];}return s==0;}
 vector<Prefix> prefixes(int n)const{assert(1<=n&&n<=3);vector<Prefix>v;Prefix z;auto rec=[&](auto&&self,int j,int lo,Logs l)->void{if(j==n){z.l=l;v.push_back(z);return;}for(int x:labels)if(x>=lo){z.a.at(j)=x;self(self,j+1,x,add(l,twice[x]));}};rec(rec,0,0,Logs{});assert(v.size()==choose(68+n-1,n));return v;}
 void pair(int oa,int ob,const Prefix&pr,int n,const Logs&l,int a,int b,Counts&c)const{if(!allowed[a]||!allowed[b])return;assert(a>=pr.a[n-1]&&b>=a);c.root1++;int z=0;for(int i=5;i<10;i++){int v=l[i]+twice[a][i]+twice[b][i];z^=gf.ex[v];}if(z)return;c.root2++;E e;int k=0;if(oa>=0){e[k++]=oa;e[k++]=ob;}for(int i=0;i<n;i++){e[k++]=pr.a[i];e[k++]=pr.a[i];}e[k++]=a;e[k++]=a;e[k++]=b;e[k++]=b;assert(k==10&&rootpass(e,0)&&rootpass(e,1));for(int i=2;i<8;i++)if(!rootpass(e,i))return;c.all++;bool ok=exact(d,e);if(ok)c.exact++;sort(e.begin(),e.end());cerr<<(ok?"UNIFORM":"ALLROOTS")<<" D";for(int x:d)cerr<<' '<<x;cerr<<" E";for(int x:e)cerr<<' '<<x;cerr<<'\n';}
 void solve(int oa,int ob,const Prefix&pr,int n,const Logs&l,Counts&c)const{c.prefix++;uint32_t z=0;for(int i=0;i<5;i++)z^=pack[i][l[i]];int A=z&511,B=(z>>9)&511,C=z>>18,m=pr.a[n-1];if(C){int an=pt.div[(C<<9)|A],bn=pt.div[(C<<9)|B],key=(bn<<9)|an;for(uint32_t j=pt.off[key];j<pt.off[key+1];j++){int a=pt.flat[j]>>7,b=pt.flat[j]&127;if(a<m)break;pair(oa,ob,pr,n,l,a,b,c);}}else if(B){int s=pt.div[(B<<9)|A];for(uint16_t ab:pt.noC[s]){int a=ab>>7,b=ab&127;if(a<m)break;pair(oa,ob,pr,n,l,a,b,c);}}else if(!A){for(int a:labels)if(a>=m)for(int b:labels)if(b>=a)pair(oa,ob,pr,n,l,a,b,c);}}
 Counts run(int k)const{Counts c;int n=(10-k)/2-2;if(k==0){if(!signs())return c;c.sign=1;auto ps=prefixes(n);for(const auto&pr:ps)solve(-1,-1,pr,n,add(base,pr.l),c);}else{assert(k==2);auto ps=prefixes(n);for(int a:labels)for(int b:labels)if(a<b&&signs(a,b)){c.sign++;Logs l=add(add(base,single[a]),single[b]);for(const auto&pr:ps)solve(a,b,pr,n,add(l,pr.l),c);}}return c;}
};
int main(int argc,char**argv){auto ds=shapes();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size(),klo=argc>3?atoi(argv[3]):0,khi=argc>4?atoi(argv[4]):2;assert(0<=lo&&lo<=hi&&hi<=(int)ds.size()&&0<=klo&&klo<=khi&&khi<=2&&klo%2==0&&khi%2==0);for(int i=lo;i<hi;i++){Search s(ds[i]);for(int k=klo;k<=khi;k+=2){auto t0=chrono::steady_clock::now();auto c=s.run(k);double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<i;for(int x:ds[i])cout<<' '<<x;cout<<" k "<<k<<" sign "<<c.sign<<" prefixes "<<c.prefix<<" root1 "<<c.root1<<" root2 "<<c.root2<<" all "<<c.all<<" exact "<<c.exact<<" sec "<<sec<<endl;}}}
