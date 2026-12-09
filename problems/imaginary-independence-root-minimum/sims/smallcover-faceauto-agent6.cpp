// Exact finite face-profile quotient certificate (Agent 6). No floating-point arithmetic.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using A=array<int,8>; using ll=long long;
int C(int n,int k){if(k<0||k>n||n<0)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int KK(int s,int f){int x=0;while(f){int a=s;while(C(a+1,s)<=f)a++;f-=C(a,s);x+=C(a,s+1);s--;}return x;}
int k,h,r,M; vector<A> prof; map<A,int> ids;vector<vector<int>> nexts; vector<vector<int>> bucket;
const ll L=1LL<<30;vector<pair<int,int>> dirs;vector<vector<ll>> zpow;vector<vector<vector<ll>>> low; // [a][p][direction]
ll nodesPrune=0;
using boost::multiprecision::cpp_int;
ll floorp(cpp_int a,cpp_int b){assert(b>0);cpp_int q=a/b;if(a<0&&a%b!=0)--q;return q.convert_to<ll>();}
void prep(){
 for(int u=-3;u<=3;u++)for(int v=-3;v<=3;v++)if(gcd(abs(u),abs(v))==1)dirs.push_back({u,v});
 sort(dirs.begin(),dirs.end(),[](auto p,auto q){return make_pair(-p.first,abs(p.second))<make_pair(-q.first,abs(q.second));});
 int D=dirs.size();vector<vector<vector<ll>>> val(k+1,vector<vector<ll>>(r+1,vector<ll>(D)));zpow.assign(r+1,vector<ll>(D));
 for(int s=0;s<=k;s++){
  cpp_int A=0,B=0,d=1;int sg=(s/2&1)?-1:1;if(s&1)B=sg;else A=sg;for(int j=0;j<s/2;j++)d*=h;
  for(int a=0;a<=r;a++){
   for(int i=0;i<D;i++){auto [u,v]=dirs[i];val[s][a][i]=floorp(L*(u*A+v*B),d);if(!s)zpow[a][i]=val[s][a][i];}
   cpp_int na=h*A+B,nb=h*(B-A);A=na;B=nb;d*=h+1;
  }
 }
 low.assign(r+1,vector<vector<ll>>(prof.size(),vector<ll>(D,LLONG_MAX/16)));
 // Integer minimization over all nested face profiles.  A componentwise
 // dominated valid profile is reachable by single-face decrements.
 vector<int> order(prof.size());iota(order.begin(),order.end(),0);
 sort(order.begin(),order.end(),[](int a,int b){return accumulate(prof[a].begin(),prof[a].end(),0)<accumulate(prof[b].begin(),prof[b].end(),0);});
 vector<vector<int>> pred(prof.size());
 for(int p:order)for(int s=1;s<=k;s++)if(prof[p][s]){A f=prof[p];f[s]--;auto it=ids.find(f);if(it!=ids.end())pred[p].push_back(it->second);}
 for(int i=0;i<D;i++)low[0][0][i]=L*dirs[i].first;
 for(int a=1;a<=r;a++)for(int i=0;i<D;i++){
  vector<ll> best(prof.size());
  for(int p:order){ll dot=0;bool valid=true;for(int s=1;s<=k;s++){if(s>a&&prof[p][s])valid=false;dot+=prof[p][s]*val[s][a][i];}
   best[p]=low[a-1][p][i]-dot;
   for(int q:pred[p])best[p]=min(best[p],best[q]);
   if(valid)low[a][p][i]=best[p]+dot;
  }
 }

}

struct State{int a,p,v,w;A pending;bool operator==(const State&o)const{return a==o.a&&p==o.p&&v==o.v&&w==o.w&&pending==o.pending;}};
struct Hash{size_t operator()(const State&x)const{size_t z=x.a*100003+x.p;z=z*100003+(x.v+1024);z=z*100003+(x.w+1024);for(int i=0;i<k;i++)z=z*100003+(x.pending[i]+65536);return z;}};
unordered_set<State,Hash> bad; vector<pair<int,A>> path; ll nodes,trans;ll maxnodes=25000000;bool stopped=false;
int maxdim(const A&p){for(int s=k;s>0;s--)if(p[s])return s;return 0;}
bool dfs(State x){
 if(bad.count(x))return false;
 ++nodes;
 const A&p=prof[x.p];
 if(x.a>k){int sum=1;for(int s=1;s<=k;s++)sum+=p[s];if(sum<h){nodesPrune++;return false;}}
 // Bound the residual after subtracting the already determined high quotient.
 for(int i=0;i<(int)dirs.size();i++){
  ll b=low[x.a][x.p][i];
  for(int j=0;j<max(k,2)&&j<=x.a;j++){
   int c=x.pending[j];if(j==0)c+=2*h*x.v-h*x.w;if(j==1)c-=h*x.v;
   // floor(t)-1 <= -ceil(-t); for negative c, use floor+1.
   b+=c*(zpow[x.a-j][i]+(c<0));
  }
  if(b>0){nodesPrune++;return false;}
 }

 if(nodes-nodesPrune>maxnodes){stopped=true;return true;}
 if(x.a==1){if(maxdim(p)>1)return false;int q1=x.pending[0]-p[1],q0=x.pending[1]+p[1]+1;if(q1+2*h*x.v-h*x.w==0&&q0==h*x.v){path.push_back({1,p});return true;}bad.insert(x);return false;}
 // t_s cliques have union degree a, contributions expansion z^(a-s)(1-z)^s.
 for(int id:nexts[x.p]){const A&f=prof[id];if(maxdim(f)>=x.a)continue;if(p[k]&&f[k]&&p!=f)continue;
  int t0=x.pending[0];for(int s=1;s<=k;s++)t0+=(s&1?-1:1)*(p[s]-f[s]);
  int num=t0+2*h*x.v-h*x.w;if(num%(h+1))continue;int v=num/(h+1);if(abs(v)>M)continue;
  State y{};y.a=x.a-1;y.p=id;y.v=v;y.w=x.v;for(int j=0;j<k;j++){y.pending[j]=x.pending[j+1];for(int s=j+1;s<=k;s++)y.pending[j]+=(s-j-1&1?-1:1)*C(s,j+1)*(p[s]-f[s]);}
  trans++;
  // At least one tight clique and total tight count multiple of h, checked at finish using q0.
  if(dfs(y)){A t{};for(int s=1;s<=k;s++)t[s]=p[s]-f[s];path.push_back({x.a,t});return true;}
 }
 bad.insert(x);return false;
}
void profiles(){A f{};function<void(int,int)> rec=[&](int s,int z){f[s]=z;if(s==k){ids[f]=prof.size();prof.push_back(f);return;}for(int y=0;y<=KK(s,z);y++)rec(s+1,y);};for(int m=0;m<=k;m++)rec(1,m);nexts.resize(prof.size());for(int i=0;i<(int)prof.size();i++)for(int j=0;j<(int)prof.size();j++){bool ok=true;for(int s=1;s<=k;s++)if(prof[j][s]>prof[i][s]){ok=false;break;}if(ok)nexts[i].push_back(j);}}
set<A> flagprofiles(){vector<unsigned> need(1<<k);for(int s=1;s<(1<<k);s++){int b=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,b++)if((s>>i&1)&&(s>>j&1))need[s]|=1u<<b;}set<A> ans;for(unsigned e=0;e<(1u<<C(k,2));e++){A f{};for(int s=1;s<(1<<k);s++)if((e&need[s])==need[s])f[__builtin_popcount(s)]++;ans.insert(f);}return ans;}
int main(int argc,char**argv){assert(argc==4||argc==5);k=atoi(argv[1]);r=atoi(argv[2]);h=atoi(argv[3]);assert(1<=k&&k<=7&&k<=r&&r<=17&&h>=2&&h<=128);if(argc>4)maxnodes=atoll(argv[4]);int p3=1;for(int j=0;j<k;j++)p3*=3;M=(p3+2*k-1)/(4*(h+1));profiles();prep();auto fs=flagprofiles();cerr<<"profiles "<<prof.size()<<" flags "<<fs.size()<<" M "<<M<<endl;int checked=0;for(auto&p:fs){int sum=1;for(int s=1;s<=k;s++)sum+=p[s];if(sum<h)continue;State x{};x.a=r;x.p=ids.at(p);path.clear();if(dfs(x)){cout<<(stopped?"STOP":"ACCEPT")<<" k="<<k<<" r="<<r<<" h="<<h<<" nodes="<<nodes<<" trans="<<trans<<" P=";for(int s=1;s<=k;s++)cout<<p[s]<<",";cout<<endl;for(auto[a,t]:path){cout<<a<<":";for(int s=1;s<=k;s++)cout<<t[s]<<",";cout<<endl;}return 1;}checked++;}cout<<"EXCLUDED "<<k<<" "<<r<<" "<<h<<" flags="<<checked<<" nodes="<<nodes<<" trans="<<trans<<" cache="<<bad.size()<<" projection_prunes="<<nodesPrune<<endl;return 0;}
