#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using ll=long long;
constexpr int INF=1000000000;
int p;
int mod(ll a){a%=p;return a<0?a+p:a;}
int inv(int a){assert(a);int r=1;for(int e=p-2;e;e>>=1,a=mod(ll(a)*a))if(e&1)r=mod(ll(r)*a);return r;}
struct Profile {int b,c,v;vector<int> counts;};
vector<vector<vector<int>>> minima;
vector<vector<vector<Profile>>> cubic;
void profiles(bool keep){
 minima.assign(4,vector<vector<int>>(p,vector<int>(p+1,INF)));
 cubic.assign(p,vector<vector<Profile>>(p+1));
 for(int d=1;d<=3;d++)for(int a=1;a<p;a++)for(int b=0;b<(d==3?p:1);b++){
  vector<int> z(p);for(int x=0;x<p;x++){int y=1;for(int j=0;j<d;j++)y=mod(ll(y)*x);z[x]=mod(ll(a)*y+b*x);}
  for(int c=0;c<p;c++){
   vector<int> vals(p),zeros;int sum=0,ss=0;
   for(int x=0;x<p;x++){int y=vals[x]=mod(z[x]+c);sum+=y;ss+=y*y;if(!y)zeros.push_back(x);}
   assert(sum%p==0 && zeros.size()<=size_t(d));
   for(unsigned mask=0;mask<(1u<<zeros.size());mask++){
    int j=__builtin_popcount(mask),n=sum/p+j;if(n<1||n>p/2)continue;
    int v=ss+j*p*p-p*n*n;assert(v>=0);minima[d][a][n]=min(minima[d][a][n],v);
    if(keep && d==3){auto u=vals;for(unsigned i=0;i<zeros.size();i++)if(mask>>i&1)u[zeros[i]]=p;cubic[a][n].push_back({b,c,v,move(u)});}
   }
  }
 }
}
int min_degree(int d,int n){int v=INF;for(int a=1;a<p;a++)v=min(v,minima[d][a][n]);return v;}
int det(int a,int b){if(a==p)return b==p?0:p-1;if(b==p)return 1;return mod(b-a);}
pair<int,int> canonical(const array<int,5>& D){
 pair<int,int> best={p,p};
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j)for(int k=0;k<5;k++)if(k!=i&&k!=j){
  int a=D[i],b=D[j],c=D[k];int h=mod(ll(det(c,a))*inv(det(c,b)));vector<int> r;
  for(int l=0;l<5;l++)if(l!=i&&l!=j&&l!=k){int v=D[l];r.push_back(mod(ll(det(v,b))*inv(det(v,a))*h));}
  sort(r.begin(),r.end());best=min(best,make_pair(r[0],r[1]));
 }
 return best;
}
struct Candidate{const Profile* f;int x,y;};
ll key(int x,int y,int c,int v){return ((ll(v)*p+mod(x))*p+mod(y))*p+mod(c);}
vector<int> cube_reps(){set<int> seen;vector<int> out;for(int a=1;a<p;a++)if(!seen.count(a)){out.push_back(a);for(int t=1;t<p;t++)seen.insert(mod(ll(a)*t*t*t));}return out;}
ll trials=0,matches=0;
bool check_cubic(int n,const array<int,5>& D,const array<int,5>& a){
 int budget=p*n*(p-n),summin=0;array<int,5> mn;for(int i=0;i<5;i++){mn[i]=minima[3][a[i]][n];if(mn[i]==INF)return false;summin+=mn[i];}if(summin>budget)return false;
 array<vector<Candidate>,5> cand;
 for(int i=0;i<5;i++)for(auto& f:cubic[a[i]][n])if(f.v<=budget-summin+mn[i]){
  int x=D[i]==p?f.b:mod(-ll(D[i])*f.b),y=D[i]==p?0:f.b;cand[i].push_back({&f,x,y});
 }
 array<int,5> idx={0,1,2,3,4};sort(idx.begin(),idx.end(),[&](int i,int j){return cand[i].size()<cand[j].size();});
 int i0=idx[0],i1=idx[1],i2=idx[2],i3=idx[3],i4=idx[4];
 unordered_multimap<ll,pair<int,int>> pairs;
 for(int j=0;j<(int)cand[i3].size();j++)for(int k=0;k<(int)cand[i4].size();k++){
  auto u=cand[i3][j],v=cand[i4][k];int var=u.f->v+v.f->v;
  if(var>budget-mn[i0]-mn[i1]-mn[i2])continue;
  pairs.emplace(key(u.x+v.x,u.y+v.y,u.f->c+v.f->c,var),make_pair(j,k));
 }
 for(auto u:cand[i0])for(auto v:cand[i1])for(auto w:cand[i2]){
  int var=budget-u.f->v-v.f->v-w.f->v;if(var<mn[i3]+mn[i4])continue;
  trials++;
  auto range=pairs.equal_range(key(-u.x-v.x-w.x,-u.y-v.y-w.y,4*n-u.f->c-v.f->c-w.f->c,var));
  for(auto it=range.first;it!=range.second;++it){
   matches++;array<const Profile*,5> f;f[i0]=u.f;f[i1]=v.f;f[i2]=w.f;f[i3]=cand[i3][it->second.first].f;f[i4]=cand[i4][it->second.second].f;
   vector<pair<int,int>> S;bool ok=true;
   for(int x=0;x<p&&ok;x++)for(int y=0;y<p;y++){
    int z=0;for(int i=0;i<5;i++)z+=f[i]->counts[D[i]==p?x:mod(y-ll(D[i])*x)];
    if(z==4*n+p)S.push_back({x,y});else if(z!=4*n){ok=false;break;}
   }
   if(!ok)continue;
   assert(S.size()==size_t(p*n));int k=0;
   for(int m=0;m<=p;m++){vector<int> cnt(p);for(auto [x,y]:S)cnt[m==p?x:mod(y-ll(m)*x)]++;if(*min_element(cnt.begin(),cnt.end())!=*max_element(cnt.begin(),cnt.end()))k++;}
   assert(k==5);
   cout<<"WITNESS p="<<p<<" n="<<n<<" directions";for(int d:D)cout<<" "<<d;cout<<" coefficients (a,b,c), full positions:";for(int i=0;i<5;i++){cout<<" ("<<a[i]<<","<<f[i]->b<<","<<f[i]->c<<") [";for(int t=0;t<p;t++)if(f[i]->counts[t]==p)cout<<t<<",";cout<<"]";}cout<<"\n";return true;
  }
 }
 return false;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):97;
 for(p=5;p<=97;p+=2){if(p<lo||p>hi)continue;bool prime=true;for(int d=2;d*d<=p;d++)if(p%d==0)prime=false;if(!prime)continue;
  profiles(p<=43);vector<int> quadratic,cubic_n;
  for(int n=1;n<=p/2;n++){ll budget=ll(p)*n*(p-n);if(5ll*min(min_degree(1,n),min_degree(2,n))<=budget)quadratic.push_back(n);if(5ll*min_degree(3,n)<=budget)cubic_n.push_back(n);}
  cout<<"p="<<p<<" low-degree n:";for(int n:quadratic)cout<<" "<<n;cout<<" cubic n:";for(int n:cubic_n)cout<<" "<<n;cout<<"\n"<<flush;
  if(cubic_n.empty())continue;
  assert(p<=43);int orbits=0;trials=matches=0;auto reps=cube_reps();bool found=false;
  for(int r=2;r<p&&!found;r++)for(int s=r+1;s<p&&!found;s++){
   array<int,5>D={p,0,1,r,s};if(canonical(D)!=make_pair(r,s))continue;orbits++;
   for(int lam:reps){array<int,5>a;a[0]=lam;for(int i=1;i<5;i++){int den=1;for(int j=1;j<5;j++)if(i!=j)den=mod(ll(den)*(D[i]-D[j]));a[i]=mod(ll(lam)*inv(den));}for(int n:cubic_n)if(check_cubic(n,D,a)){found=true;break;}if(found)break;}
  }
  cout<<"cubic search p="<<p<<" orbits visited="<<orbits<<" triples="<<trials<<" matches="<<matches<<" witness="<<found<<"\n"<<flush;
 }
}
