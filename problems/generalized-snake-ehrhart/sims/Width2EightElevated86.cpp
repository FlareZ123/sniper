// Exact degree-eight residual certificates after multiplication by B^2.
// g++ -O3 -std=c++17 Width2EightElevated86.cpp -o eight86
// ./eight86 INDEX  (INDEX in 0,1,2,3,4,8,9,10); no NDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t; using I=__int128; using P=unordered_map<U,I>;
using Ty=pair<int,int>; using DP=array<array<int,9>,9>;
constexpr int a=8,K=15,d=10;
set<vector<Ty>> reps; vector<Ty> ts; array<int,K> mult{};
long long fac[9];
int digit(U x,int j){return (x>>(4*j))&15;}
int supp(U x){int c=0;while(x){c+=(x&15)!=0;x>>=4;}return c;}
void paths(int l,int r,vector<Ty>&v){bool added=l<r;if(added)v.emplace_back(l,r);if(l==a&&r==a){vector<Ty>w;for(auto it=v.rbegin();it!=v.rend();it++)w.emplace_back(a-it->second,a-it->first);reps.insert(min(v,w));}else{if(r<a)paths(l,r+1,v);if(l<r)paths(l+1,r,v);}if(added)v.pop_back();}
DP append(DP old,Ty t){DP z{};for(int i=0;i<=a;i++)z[i][0]=1;for(int i=1;i<=a;i++)for(int k=1;k<=a;k++){z[i][k]=z[i-1][k]+old[i][k]-old[i-1][k]+(t.first<i&&i<=t.second?old[i-1][k-1]:0);assert(0<=z[i][k]&&z[i][k]<=4900);}return z;}
void coefficients(int j,int s,const DP& h,P& p){if(s==a){I c=0;long long den=1;U key=0;for(int k=0;k<=a;k++)c+=(k%2?-1:1)*I(fac[k])*fac[a-k]*h[a][k];for(int i=0;i<K;i++){den*=fac[mult[i]];key|=U(mult[i])<<(4*i);}assert(fac[a]%den==0);c*=fac[a]/den;assert(c>-(I(1)<<47)&&c<(I(1)<<47));if(c){assert(!p.count(key));p.emplace(key,c);}return;}for(int i=j;i<K;i++){mult[i]++;coefficients(i,s+1,append(h,ts[i]),p);mult[i]--;}}
I power(int u,int n){I v=1;while(n--)v*=u;return v;}
I gcdI(I x,I y){if(x<0)x=-x;if(y<0)y=-y;while(y){I z=x%y;x=y;y=z;}return x;}
struct Pair{U b,g;int n,m;};
void gen(int i,int sum,U b,U g,const vector<pair<int,int>>& s,const P&p,vector<Pair>& v,int n,int m){if(i==(int)s.size()){if(!sum&&b<g){auto ib=p.find(b),ig=p.find(g);if(ib!=p.end()&&ig!=p.end()&&ib->second>0&&ig->second>0)v.push_back({b,g,n,m});}return;}auto [j,h]=s[i];for(int e=-h/m;e<=h/n;e++){int y=h+m*e,z=h-n*e;assert(y>=0&&z>=0);if(y>15||z>15)continue;gen(i+1,sum+e,b|(U(y)<<(4*j)),g|(U(z)<<(4*j)),s,p,v,n,m);}}
struct Weight{I cp,cq,cn;int u,v;long double ratio;};
struct Opt{I cap,cp,cq,cn,q;int u,v;};
vector<Weight> ratios[16][16];
void init(){for(int n=1;n<d;n++)for(int m=1;n+m<=d;m++)if(gcd(n,m)==1){auto &v=ratios[n][m];for(int u=1;u<=64;u++)for(int w=1;w<=64;w++)if(gcd(u,w)==1&&min(u,w)<=16){I cp=n*power(u,n+m),cq=m*power(w,n+m),cn=(n+m)*power(u,n)*power(w,m);v.push_back({cp,cq,cn,u,w,(long double)cp/cq});}sort(v.begin(),v.end(),[](auto &x,auto &y){return x.ratio<y.ratio;});}}
Opt opt(I x,I y,int n,int m){if(x<=0||y<=0)return {};auto& v=ratios[n][m];long double r=(long double)x/y;auto it=lower_bound(v.begin(),v.end(),r,[](const Weight& w,long double r){return w.ratio<r;});Opt best{};int j=int(it-v.begin());for(int i=max(0,j-2);i<=min(j+1,(int)v.size()-1);i++){auto w=v[i];I q=min(x/w.cp,y/w.cq),cap=q*w.cn;if(cap>best.cap)best={cap,w.cp,w.cq,w.cn,q,w.u,w.v};}return best;}
long double capacity(I x,I y,int n,int m){if(x<=0||y<=0)return 0;return (n+m)*pow((long double)x/n,(long double)n/(n+m))*pow((long double)y/m,(long double)m/(n+m));}
struct Neg{U a;vector<Pair> v;long double cap;};
struct Cert{U a,b,g;int n,m,u,v;I q;};
int main(int argc,char**argv){assert(argc==2);int idx=atoi(argv[1]);assert(idx==0||idx==1||idx==2||idx==3||idx==4||idx==8||idx==9||idx==10);int mode=idx<=2;fac[0]=1;for(int i=1;i<=8;i++)fac[i]=i*fac[i-1];vector<Ty>v;paths(0,0,v);assert(reps.size()==750);vector<vector<Ty>> all(reps.begin(),reps.end());ts=all[idx];assert(ts.size()==K);DP h{};for(auto&r:h)r[0]=1;P p;coefficients(0,0,h,p);for(int e=0;e<2;e++){P q;q.reserve(p.size()*2);for(auto [k,c]:p)if(c)for(int j=0;j<K;j++)q[k+(U(1)<<(4*j))]+=c;p=move(q);}I gc=0;for(auto [k,c]:p)gc=gcdI(gc,c);assert(gc==40320);I D=power(10,18);for(auto& [k,c]:p){c/=gc;assert(c>-(I(1)<<116)/D&&c<(I(1)<<116)/D);}P cur=p;for(auto&[k,c]:cur)c*=D;init();vector<Neg> ng;for(auto [k,c]:p)if(c<0){vector<pair<int,int>>s;for(int j=0;j<K;j++)if(int x=digit(k,j))s.emplace_back(j,x);Neg n{k,{},0};for(int u=1;u<d;u++)for(int w=1;u+w<=d;w++)if(gcd(u,w)==1)gen(0,0,0,0,s,p,n.v,u,w);assert(!n.v.empty());for(auto t:n.v)n.cap+=capacity(p.at(t.b),p.at(t.g),t.n,t.m)/(-c);ng.push_back(move(n));}
sort(ng.begin(),ng.end(),[&](auto&x,auto&y){int s=supp(x.a),t=supp(y.a);if(s!=t)return s<t;if(mode&&x.v.size()!=y.v.size())return x.v.size()<y.v.size();if(x.cap!=y.cap)return x.cap<y.cap;return x.a<y.a;});vector<Cert>cert;for(auto&n:ng){while(cur[n.a]<0){Opt best{};Pair t{};for(auto s:n.v){I x=cur[s.b],y=cur[s.g];if(x<=0||y<=0)continue;long double upper=capacity(x,y,s.n,s.m);if(upper<(long double)best.cap*0.999999)continue;Opt o=opt(x,y,s.n,s.m);if(o.cap>best.cap){best=o;t=s;}}assert(best.cap>0);I q=min(best.q,(-cur[n.a]+best.cn-1)/best.cn);assert(q>0);cur[n.a]+=q*best.cn;cur[t.b]-=q*best.cp;cur[t.g]-=q*best.cq;assert(cur[t.b]>=0&&cur[t.g]>=0);cert.push_back({n.a,t.b,t.g,t.n,t.m,best.u,best.v,q});}}
// Replay from the original normalized integer polynomial, with no numerical inequalities.
for(auto [k,c]:p)cur[k]=D*c;for(auto t:cert){assert(t.q>0&&t.b!=t.g&&t.n>0&&t.m>0&&t.u>0&&t.v>0);assert(t.n+t.m<=d&&t.u<=64&&t.v<=64);for(int j=0;j<K;j++)assert(t.n*digit(t.b,j)+t.m*digit(t.g,j)==(t.n+t.m)*digit(t.a,j));I cp=t.n*power(t.u,t.n+t.m),cq=t.m*power(t.v,t.n+t.m),cn=(t.n+t.m)*power(t.u,t.n)*power(t.v,t.m);assert(t.q<=cur[t.b]/cp&&t.q<=cur[t.g]/cq);cur[t.a]+=t.q*cn;cur[t.b]-=t.q*cp;cur[t.g]-=t.q*cq;}for(auto [k,c]:cur)assert(c>=0);cout<<"PATH "<<idx<<" PASS monomials="<<p.size()<<" negative="<<ng.size()<<" circuits="<<cert.size()<<endl;return 0;}
