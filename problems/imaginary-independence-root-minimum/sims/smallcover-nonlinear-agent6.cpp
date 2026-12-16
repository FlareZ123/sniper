// Exact cover <=4 nonlinear factor exclusion, with isolated padding to 17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using P=array<int,5>;using V=array<int,18>;using I=uint64_t;
int C(int n,int k){if(k<0||k>n||n<0)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int KK(int s,int f){int x=0;while(f){int a=s;while(C(a+1,s)<=f)a++;f-=C(a,s);x+=C(a,s+1);s--;}return x;}
int k,r;vector<P> prof;map<P,int> ids;vector<vector<vector<pair<int,V>>>> edges;V c{};I leaves=0,passes1=0,passes2=0,passes3=0,passes4=0,passes5=0,exact=0;vector<pair<int,P>> path;
template<int p> int modgcd(){
 int a[10]{},b[10]{},d=r/2,e=(r-1)/2;
 for(int j=0;j<=d;j++)a[j]=c[2*j]%p;
 for(int j=0;j<=e;j++)b[j]=c[2*j+1]%p;
 while(d>=0&&!a[d])d--;while(e>=0&&!b[e])e--;
 if(d<e){swap(a,b);swap(d,e);}
 while(e>=2){
  while(d>=e){int z=a[d],w=b[e];for(int j=0;j<e;j++)a[d-e+j]=(a[d-e+j]*w+(p-z)*b[j])%p;for(int j=0;j<d-e;j++)a[j]=a[j]*w%p;a[d]=0;while(d>=0&&!a[d])d--;}
  swap(a,b);swap(d,e);
 }
 return e<0?d:e;
}
cpp_int gcd(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
using Big=vector<cpp_int>;
void norm(Big&a){while(!a.empty()&&!a.back())a.pop_back();cpp_int g=0;for(auto x:a)g=gcd(g,x);if(g!=0)for(auto&x:a)x/=g;}
Big exactgcd(){Big a,b;for(int j=0;j<=r;j++)(j&1?b:a).push_back(c[j]);norm(a);norm(b);while(!b.empty()){if(a.size()<b.size()){swap(a,b);continue;}int d=a.size()-b.size();cpp_int z=a.back(),w=b.back();for(auto&x:a)x*=w;for(int j=0;j<(int)b.size();j++)a[d+j]-=z*b[j];norm(a);}return a;}
void leaf(){leaves++;assert(c[r]>=1&&c[r]<=1<<k);if(modgcd<17>()<2)return;passes1++;if(modgcd<19>()<2)return;passes2++;if(modgcd<23>()<2)return;passes3++;if(modgcd<29>()<2)return;passes4++;if(modgcd<31>()<2)return;passes5++;auto g=exactgcd();if(g.size()<3)return;exact++;
 cout<<"EXACT k="<<k<<" r="<<r<<" gcd=";for(auto x:g)cout<<x<<",";cout<<" coeff=";for(int j=0;j<=r;j++)cout<<c[j]<<",";cout<<" path=";for(auto[a,t]:path){cout<<a<<":";for(int s=1;s<=k;s++)cout<<t[s]<<",";cout<<";";}cout<<endl;
}
void dfs(int a,int p){if(!a){assert(p==0);leaf();return;}for(auto&[q,v]:edges[a][p]){for(int j=0;j<=r;j++)c[j]+=v[j];P t{};for(int s=1;s<=k;s++)t[s]=prof[p][s]-prof[q][s];path.push_back({a,t});dfs(a-1,q);path.pop_back();for(int j=0;j<=r;j++)c[j]-=v[j];}}
int main(int argc,char**argv){assert(argc==2);k=atoi(argv[1]);r=17-k;assert(1<=k&&k<=4);P f{};auto rec=[&](auto&&self,int s,int x)->void{f[s]=x;if(s==k){ids[f]=prof.size();prof.push_back(f);return;}for(int y=0;y<=KK(s,x);y++)self(self,s+1,y);};for(int m=0;m<=k;m++)rec(rec,1,m);assert(prof[0]==P{});
 edges.resize(r+1,vector<vector<pair<int,V>>>(prof.size()));for(int a=1;a<=r;a++)for(int p=0;p<(int)prof.size();p++)for(int q=0;q<(int)prof.size();q++){bool ok=true;for(int s=1;s<=k;s++)if(prof[q][s]>prof[p][s]||s>=a&&prof[q][s]||s>a&&prof[p][s])ok=false;if(!ok)continue;V v{};for(int s=1;s<=k;s++)if(prof[p][s]>prof[q][s])for(int j=s;j<=r-a+s;j++)v[j]+=(prof[p][s]-prof[q][s])*C(r-a,j-s);edges[a][p].push_back({q,v});}
 vector<unsigned> need(1<<k);for(int S=1;S<(1<<k);S++){int b=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,b++)if((S>>i&1)&&(S>>j&1))need[S]|=1u<<b;}set<P> flags;for(unsigned e=0;e<(1u<<C(k,2));e++){P f{};for(int S=1;S<(1<<k);S++)if((e&need[S])==need[S])f[__builtin_popcount((unsigned)S)]++;flags.insert(f);}
 for(int j=0;j<=r;j++)c[j]=C(r,j);for(auto&p:flags){dfs(r,ids.at(p));cerr<<"FLAG ";for(int s=1;s<=k;s++)cerr<<p[s]<<",";cerr<<" leaves="<<leaves<<" passes="<<passes1<<","<<passes2<<","<<passes3<<","<<passes4<<","<<passes5<<" exact="<<exact<<endl;}
 cout<<"DONE "<<k<<" "<<r<<" "<<flags.size()<<" leaves="<<leaves<<" passes="<<passes1<<","<<passes2<<","<<passes3<<","<<passes4<<","<<passes5<<" exact="<<exact<<endl;return exact?1:0;
}
