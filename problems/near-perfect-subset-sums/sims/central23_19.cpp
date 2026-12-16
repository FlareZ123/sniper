// Independent unsigned C5/C9/C15/C45 quotient enumeration for r=23.
// First-digit systems at full primary moduli are supplied by primary19.py.
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;using ll=long long;using V=vector<int>;
const int r=23,m=46;const ll N=8233430727600LL;
int powm(int a,int b,int p){int z=1;while(b){if(b&1)z=ll(z)*a%p;a=ll(a)*a%p;b/=2;}return z;}
bool prime(int x){if(x<2)return false;for(int i=2;i*i<=x;i++)if(x%i==0)return false;return true;}
struct Root{int p,w;V a;Root(int p,int w,int d):p(p),w(w),a(d){for(int i=0;i<d;i++)a[i]=powm(w,i,p);}};
vector<Root> roots(int d){vector<Root> z;for(int p=1001;z.size()<3;p++)if((p-1)%d==0&&prime(p)){for(int w=2;w<p;w++)if(powm(w,d,p)==1){bool ok=true;for(int k=1;k<d;k++)if(powm(w,k,p)==1){ok=false;break;}if(ok){z.emplace_back(p,w,d);break;}}}return z;}
bool vanish(const V& n,const Root& q){int a[r+1]={1};int tot=0;for(int x=0;x<(int)n.size();x++)for(int j=0;j<n[x];j++){tot++;for(int k=min(tot,r);k>0;k--)a[k]=(a[k]+q.a[x]*a[k-1])%q.p;}return a[r]==0;}
bool uniform(const V& n){int d=n.size();vector<vector<ll>>F(r+1,vector<ll>(d));F[0][0]=1;for(int x=0;x<d;x++)for(int j=0;j<n[x];j++)for(int k=r;k>0;k--)for(int y=0;y<d;y++)F[k][(x+y)%d]+=F[k-1][y];return all_of(F[r].begin(),F[r].end(),[&](ll a){return a==N/d;});}
vector<Root> rt;ll stages[5];
void test(const V& n){stages[0]++;for(int i=0;i<3;i++){if(!vanish(n,rt[i]))return;stages[i+1]++;}if(!uniform(n))return;stages[4]++;for(int x:n)cout<<x<<' ';cout<<'\n';}
// All capped compositions with prescribed total.  Each vector is emitted once.
vector<V> comps(const V& caps,int total){vector<V> out;V a(caps.size());function<void(int,int)> rec=[&](int i,int t){if(i==(int)caps.size()){if(!t)out.push_back(a);return;}int low=max(0,t-accumulate(caps.begin()+i+1,caps.end(),0));for(int x=low;x<=min(caps[i],t);x++){a[i]=x;rec(i+1,t-x);}};rec(0,total);return out;}
int label(int a,int b,int d1,int d2){for(int x=a;x<d1*d2;x+=d1)if(x%d2==b)return x;assert(false);return -1;}
struct Eq{int p,v;V a;};
vector<Eq> read_eq(int d,int p){int n;cin>>n;vector<Eq> e;while(n--){Eq q{p,0,V(d)};cin>>q.v;for(int&x:q.a)cin>>x;e.push_back(q);}return e;}
int dot(const V&a,const V&b,int p){ll s=0;for(int i=0;i<(int)a.size();i++)s+=a[i]*b[i];return s%p;}
bool satisfy(const vector<Eq>& eq,const V& t){for(auto&e:eq)if(dot(e.a,t,e.p)!=e.v)return false;return true;}
struct Table{V n,s;};
int encode(const V&s,const vector<Eq>& eq){int h=0,k=1;for(int i=0;i<(int)s.size();i++){h+=k*s[i];k*=eq[i].p;}return h;}
int main(int argc,char**argv){assert(argc==2);int d=stoi(argv[1]);rt=roots(d);cerr<<"d="<<d<<" roots";for(auto q:rt)cerr<<' '<<q.p<<':'<<q.w;cerr<<'\n';
 if(d==5){for(auto n:comps(V(5,m),m))test(n);}
 if(d==9){auto e=read_eq(3,3);auto A=comps(V(3,16),16),B=comps(V(3,15),15);for(auto&a:A)for(auto&b:B)for(auto&c:B){V t={a[1]+2*a[2],b[1]+2*b[2],c[1]+2*c[2]};if(!satisfy(e,t))continue;V n(9);for(int i=0;i<3;i++){n[3*i]=a[i];n[3*i+1]=b[i];n[3*i+2]=c[i];}test(n);}}
 if(d==15){auto e5=read_eq(3,5),e3=read_eq(5,3);V cap={10,9,9,9,9};for(auto&a:comps(cap,15)){V left(5);for(int j=0;j<5;j++)left[j]=cap[j]-a[j];for(auto&b:comps(left,15)){V c(5),S(3),T(5),n(15);for(int j=0;j<5;j++){c[j]=left[j]-b[j];S[0]+=j*c[j];S[1]+=j*a[j];S[2]+=j*b[j];T[j]=a[j]+2*b[j];n[label(0,j,3,5)]=c[j];n[label(1,j,3,5)]=a[j];n[label(2,j,3,5)]=b[j];}if(satisfy(e5,S)&&satisfy(e3,T))test(n);}}}
 if(d==45){V n15(15);for(int&x:n15)cin>>x;auto e3=read_eq(15,3),e5=read_eq(9,5);vector<Eq> eq=e3;eq.insert(eq.end(),e5.begin(),e5.end());vector<Table> groups[3];
  for(int s=0;s<3;s++){V cap(5);for(int j=0;j<5;j++)cap[j]=n15[label(s,j,3,5)];for(auto&a:comps(cap,5)){V left(5);for(int j=0;j<5;j++)left[j]=cap[j]-a[j];for(auto&b:comps(left,5)){V n(45),T(15),S(9);for(int j=0;j<5;j++){int c=left[j]-b[j];n[label(s,j,9,5)]=c;n[label(s+3,j,9,5)]=a[j];n[label(s+6,j,9,5)]=b[j];T[label(s,j,3,5)]=a[j]+2*b[j];S[s]+=j*c;S[s+3]+=j*a[j];S[s+6]+=j*b[j];}V sig;for(auto&e:e3)sig.push_back(dot(e.a,T,3));for(auto&e:e5)sig.push_back(dot(e.a,S,5));groups[s].push_back({n,sig});}}}
  cerr<<"table counts "<<groups[0].size()<<' '<<groups[1].size()<<' '<<groups[2].size()<<'\n';unordered_map<int,vector<int>> mp;for(int i=0;i<(int)groups[2].size();i++)mp[encode(groups[2][i].s,eq)].push_back(i);
  for(auto&a:groups[0])for(auto&b:groups[1]){V t(eq.size());for(int i=0;i<(int)t.size();i++)t[i]=(eq[i].v+2*eq[i].p-a.s[i]-b.s[i])%eq[i].p;auto it=mp.find(encode(t,eq));if(it==mp.end())continue;for(int k:it->second){auto&c=groups[2][k];V n(45);for(int i=0;i<45;i++)n[i]=a.n[i]+b.n[i]+c.n[i];test(n);}}
 }
 cerr<<"stages";for(ll x:stages)cerr<<' '<<x;cerr<<'\n';
}
