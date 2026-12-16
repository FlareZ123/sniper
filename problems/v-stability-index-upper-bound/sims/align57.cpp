#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
using namespace std;
using R=array<int,12>;
struct Scan {
 int n,d,N; vector<int> powd; vector<int> G; int stamp=0; vector<vector<vector<int>>> diff;
 vector<pair<int,int>> pairs, rows;
 uint64_t count=0, aligned=0;
 ostream& out;
 Scan(int n,int d,ostream&out):n(n),d(d),out(out){powd={1};for(int i=1;i<=n;i++)powd.push_back(powd.back()*d);N=powd[n];G.assign(N,0);
  vector<vector<R>> z(n);for(int i=0;i<n;i++){R w{};w[i]=-1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)z[i].push_back(w);return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){w[j]=t;self(self,j+1,k-t);}w[j]=0;};dfs(dfs,0,3);}
  for(auto&a:z[0]){vector<vector<int>> cur;for(int i=1;i<n;i++){vector<int> dd;for(auto&b:z[i]){R r{};for(int j=0;j<n;j++)r[j]=b[j]-a[j];dd.push_back(code(r));}sort(dd.begin(),dd.end());dd.erase(unique(dd.begin(),dd.end()),dd.end());cur.push_back(move(dd));}diff.push_back(move(cur));}
  for(int a=0;a<d;a++)for(int b=0;b<d;b++)if(a||b)pairs.push_back({a,b});
 }
 int code(const R&r){int ans=0;for(int j=0;j<n;j++){int x=r[j]%d;if(x<0)x+=d;ans+=x*powd[j];}return ans;}
 bool align(const R&u,const R&v){stamp++;R b{};for(int s=0;s<d;s++){R c=b;for(int t=0;t<d;t++){int id=0;for(int j=0;j<n;j++)id+=c[j]*powd[j];G[id]=stamp;for(int j=0;j<n;j++){c[j]+=v[j];if(c[j]>=d)c[j]-=d;}}for(int j=0;j<n;j++){b[j]+=u[j];if(b[j]>=d)b[j]-=d;}}
  for(auto&a:diff){bool pass=true;for(auto&ds:a){bool ok=false;for(int x:ds)if(G[x]==stamp){ok=true;break;}if(!ok){pass=false;break;}}if(pass)return true;}return false;
 }
 void leaf(){R u{},v{};vector<pair<int,int>> rev;for(int i=0;i<n;i++){auto[a,b]=rows[i];u[i]=a;v[i]=b;rev.push_back({b,a});}if(u==v)return;sort(rev.begin(),rev.end());if(rows>rev)return;count++;
 if(align(u,v)){aligned++;out<<n<<" "<<d;for(int j=0;j<n;j++)out<<" "<<u[j];for(int j=0;j<n;j++)out<<" "<<v[j];out<<"\n";}}
 void walk(int k,int a,int b,int start){if(k==0){if(!a&&!b)leaf();return;}if(a+b<k)return;if(k==1){if(a>=d||b>=d||!(a||b))return;pair<int,int> p={a,b};if(start<(int)pairs.size()&&p>=pairs[start]){rows.push_back(p);leaf();rows.pop_back();}return;}
 for(int l=start;l<(int)pairs.size();l++){auto[x,y]=pairs[l];if(x>a)break;if(y>b||a+b-x-y<k-1)continue;rows.push_back({x,y});walk(k-1,a-x,b-y,l);rows.pop_back();}}
 void run(){walk(n,d,d,0);cerr<<"n="<<n<<" d="<<d<<" ideals="<<count<<" aligned="<<aligned<<"\n"<<flush;}
};
int main(){vector<pair<int,vector<int>>> cases={{5,{3,4,5,6,7,8,9,10,12,15}},{6,{3,4,5,6,8}},{7,{3,4,6}},{8,{4}}};for(auto &[n,ds]:cases)for(int d:ds)Scan(n,d,cout).run();}
