#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <string>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=int64_t;using W=__int128_t;
struct Mat {I a[2][4]{};};
struct Mode {array<int,2> m; Mat a; int reflect;};
vector<Mode> modes;
vector<vector<int>> adj;vector<vector<bool>> edge;
using Big=boost::multiprecision::int256_t;
string str(W x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
Mat mul(const Mat&a,const Mat&b,I den){Mat c;for(int i=0;i<2;i++){for(int j=0;j<2;j++)for(int k=0;k<2;k++)c.a[i][j]+=a.a[i][k]*b.a[k][j];for(int j=2;j<4;j++){c.a[i][j]=a.a[i][j]*den;for(int k=0;k<2;k++)c.a[i][j]+=a.a[i][k]*b.a[k][j];}}return c;}
void generate(){for(int a=0;a<32;a++)for(int b=0;b<32;b++){array<int,2> m={a,b};if(!(a&1)||!(b&2))continue;if((a&2)&&!(b&1))continue;array<int,3> p={0,1,3};bool contiguous=false;do{int order[5]={2,p[0],p[1],p[2],4};bool all=true;for(int i=0;i<2;i++){int first=5,last=-1;for(int j=0;j<5;j++)if(m[i]>>order[j]&1){first=min(first,j);last=max(last,j);}if(last-first+1!=__builtin_popcount(m[i]))all=false;}if(all){contiguous=true;break;}}while(next_permutation(p.begin(),p.end()));if(!contiguous)continue;Mode M{};M.m=m;for(int i=0;i<2;i++){I s=60/__builtin_popcount(m[i]);for(int j=0;j<2;j++)M.a.a[i][j]=(m[i]>>j&1)*s;M.a.a[i][2]=(m[i]>>4&1)*s;M.a.a[i][3]=(m[i]>>3&1)*s;}modes.push_back(M);}
 for(auto&M:modes){auto r=M.m;for(auto& x:r)x=(x&11)|((x&4)<<2)|((x&16)>>2);auto it=lower_bound(modes.begin(),modes.end(),r,[](const Mode&a,const array<int,2>&b){return a.m<b;});assert(it!=modes.end()&&it->m==r);M.reflect=it-modes.begin();}}
struct F {W a=0,b=0;};F operator+(F a,F b){return {a.a+b.a,a.b+b.b};}F operator-(F a,F b){return {a.a-b.a,a.b-b.b};}F operator-(F a){return {-a.a,-a.b};}bool operator==(F a,F b){return a.a==b.a&&a.b==b.b;}
struct R{W n,d;}; bool lt(R a,R b){return Big(a.n)*Big(b.d)<Big(b.n)*Big(a.d);}
struct Interval{R l={0,1},u={1,1};};
bool clip(Interval &v,F f){if(f.b==0)return f.a>0;R r={-f.a,f.b};if(r.d<0){r.d=-r.d;r.n=-r.n;}if(f.b>0){if(lt(v.l,r))v.l=r;}else if(lt(r,v.u))v.u=r;return lt(v.l,v.u);}
// restrict to |untrusted|>|trusted|. All boundaries strict; represent open intervals.
bool outside(vector<Interval>&v,F inc,F exc){vector<Interval> out;for(auto z:v){auto a=z,b=z;if(clip(a,exc-inc)&&clip(a,exc+inc))out.push_back(a);if(clip(b,inc-exc)&&clip(b,-exc-inc))out.push_back(b);}v.swap(out);return !v.empty();}
I nword=0,nsing=0,nstat=0,nrej=0,npass=0,npre=0;
bool canonical(const vector<int>& w){int q=w.size();for(int k=0;k<q;k++)for(int r=0;r<2;r++){for(int i=0;i<q;i++){int a=w[(i+k)%q];if(r)a=modes[a].reflect;if(a<w[i])return false;if(a>w[i])break;}}return true;}
void check(const vector<int>&w,const Mat&P,I D){nword++;I a=D-P.a[0][0],b=-P.a[0][1],c=-P.a[1][0],d=D-P.a[1][1];W den=(W)a*d-(W)b*c;if(!den){nsing++;return;}assert(den>0);array<F,2>x={F{(W)P.a[0][2]*d-(W)b*P.a[1][2],(W)P.a[0][3]*d-(W)b*P.a[1][3]},F{(W)a*P.a[1][2]-(W)P.a[0][2]*c,(W)a*P.a[1][3]-(W)P.a[0][3]*c}};auto initial=x;for(F z:x)assert(z.a>=0&&z.b>=0&&z.a+z.b<=den);vector<Interval> v(1);vector<F>L[2],U[2];int change=0;
 for(int j:w){auto&M=modes[j];F z[5]={x[0],x[1],{0,0},{0,den},{den,0}};array<F,2> y{};for(int k=0;k<2;k++){F s{};for(int l=0;l<5;l++){F dist=z[k]-z[l];if(M.m[k]>>l&1){if(!(dist==F{})){for(auto u:U[k])if(!outside(v,dist,u)){nrej++;return;}if(k==0)for(auto u:U[1])if(!outside(v,dist,u)){nrej++;return;}L[k].push_back(dist);}s=s+z[l];}else {for(auto t:L[k])if(!outside(v,t,dist)){nrej++;return;}if(k==1)for(auto t:L[0])if(!outside(v,t,dist)){nrej++;return;}if(!outside(v,F{},dist)){nrej++;return;}U[k].push_back(dist);}}int n=__builtin_popcount(M.m[k]);assert(s.a%n==0&&s.b%n==0);y[k]={s.a/n,s.b/n};if(!(y[k]==x[k]))change|=1<<k;}x=y;}
 assert(x==initial);if(change!=3){nstat++;return;}npass++;printf("FOUND q%zu den=%s x=(%s+%su,%s+%su) word",w.size(),str(den).c_str(),str(x[0].a).c_str(),str(x[0].b).c_str(),str(x[1].a).c_str(),str(x[1].b).c_str());for(int j:w)printf(" %d/%d",modes[j].m[0],modes[j].m[1]);printf(" interval %s/%s,%s/%s\n",str(v[0].l.n).c_str(),str(v[0].l.d).c_str(),str(v[0].u.n).c_str(),str(v[0].u.d).c_str());fflush(stdout);}
void run(int q,int lo,int hi){nword=nsing=nstat=nrej=npass=npre=0;vector<int>w;auto rec=[&](auto&&self,Mat P,I D)->void{if((int)w.size()==q){if(!edge[w.back()][w[0]]||!canonical(w))return;for(int i=0;i<2;i++){int n=0;for(int j:w)n+=modes[j].m[i]!=(1<<i);if(n<2){npre++;return;}}check(w,P,D);return;}int a=w.empty()?lo:w[0],b=w.empty()?hi:(int)modes.size();auto use=[&](int j){if(j<a||j>=b)return;if(w.empty()&&j>modes[j].reflect)return;if(!w.empty()&&modes[j].reflect<w[0])return;if((int)w.size()==q-1&&!edge[j][w[0]])return;w.push_back(j);self(self,mul(modes[j].a,P,D),D*60);w.pop_back();};if(w.empty()){for(int j=a;j<b;j++)use(j);}else for(int j:adj[w.back()])use(j);};Mat Id;for(int i=0;i<2;i++)Id.a[i][i]=1;rec(rec,Id,1);printf("q=%d range=%d,%d modes=%zu pre=%lld checked=%lld singular=%lld stationary=%lld rejected=%lld feasible=%lld\n",q,lo,hi,modes.size(),(long long)npre,(long long)nword,(long long)nsing,(long long)nstat,(long long)nrej,(long long)npass);fflush(stdout);}
int main(int argc,char**argv){generate();printf("modes=%zu\n",modes.size());int q=argc>1?atoi(argv[1]):2;assert(q>=2&&q<=10);adj.resize(modes.size());edge.assign(modes.size(),vector<bool>(modes.size()));ifstream f("hk5_transitions_two.txt");int a,b;int n=0;while(f>>a>>b){adj[a].push_back(b);edge[a][b]=true;n++;}assert(n==759);run(q,argc>2?atoi(argv[2]):0,argc>3?atoi(argv[3]):modes.size());}
