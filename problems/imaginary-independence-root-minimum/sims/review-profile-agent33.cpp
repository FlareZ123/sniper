#include <array>
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <vector>
using namespace std;
#ifndef REVIEW_R
#error Compile with -DREVIEW_R=7 or -DREVIEW_R=8
#endif
constexpr int r=REVIEW_R,m=13-r;
static_assert(r==7||r==8);
using A=array<int,r+1>;
int C[r+1][r+1];
struct Dist {A v{},counts{};};
// v[k] = coefficient at x^k from outside cliques of size s.
map<array<int,3>,vector<Dist>> D;
set<A> WV;
long long tested=0;
void gen(int s,int d,int left,Dist z){
 if(d==0){z.counts[0]=left;z.v[s]+=left;int w=z.v[s],u=z.v[s+1];D[{s,w,u}].push_back(z);return;}
 for(int k=0;k<=left;k++){Dist v=z;v.counts[d]=k;for(int j=0;j<=d;j++)v.v[s+j]+=k*C[d][j];gen(s,d-1,left-k,v);}
}
void prep(){
 vector<pair<int,int>>edges;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)edges.push_back({i,j});
 vector<pair<int,int>>cl;for(int s=1;s<1<<m;s++){int b=0;for(int j=0;j<int(edges.size());j++){auto[a,c]=edges[j];if((s>>a&1)&&(s>>c&1))b|=1<<j;}cl.push_back({__builtin_popcount((unsigned)s),b});}
 for(int g=0;g<1<<edges.size();g++){A w{};for(auto[k,b]:cl)if((g&b)==b)w[k]++;WV.insert(w);}
 for(int s=1;s<=m;s++){set<int> ws;for(auto w:WV)ws.insert(w[s]);for(int w:ws)gen(s,r-s,w,{});}
}
long long profiles=0;
bool rec(int s,A rem,const A &w,const Dist&old,vector<Dist>&out){
 if(s>m){bool ok=all_of(rem.begin(),rem.end(),[](int x){return x==0;});if(ok){profiles++;for(int s=1;s<=m;s++){cout<<"  s="<<s<<":";for(int d=0;d<=r-s;d++)cout<<" "<<out[s-1].counts[d];cout<<"\n";}}return ok;}
 bool any=false;
 if(rem[s]!=w[s])return false;
 int u=rem[s+1]-w[s+1];if(u<0)return false;
 auto it=D.find({s,w[s],u});if(it==D.end())return false;
 for(const Dist&z:it->second){tested++;
  A v;bool ok=true;for(int k=0;k<=r;k++){v[k]=rem[k]-z.v[k];if(v[k]<0){ok=false;break;}}
  if(!ok)continue;
  if(s>1){int n=0,p=0;for(int d=r-s;d>=1;d--){n+=z.counts[d];p+=old.counts[d];if(d==r-s)p+=old.counts[d+1];if(s*n>(m-s+1)*p){ok=false;break;}}}
  if(!ok)continue;
  out.push_back(z);if(rec(s+1,v,w,z,out))any=true;out.pop_back();
 }
 return any;
}
int main(int argc,char**argv){
 assert(argc==2);
 C[0][0]=1;for(int i=1;i<=r;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 prep();cout<<"outside vectors="<<WV.size()<<" dist keys="<<D.size()<<"\n";
 ifstream f(argv[1]);assert(f);string l;int count=0,surv=0;while(getline(f,l))if(l.rfind("1,",0)==0){replace(l.begin(),l.end(),',',' ');istringstream ss(l);vector<int>a;int x;while(ss>>x)a.push_back(x);if(a.size()!=r+1)continue;count++;
 A rem{};for(int j=0;j<=r;j++)rem[j]=a[j]-C[r][j];
 bool ok=false;for(auto w:WV){vector<Dist> out;if(rec(1,rem,w,{},out)){ok=true;cout<<"survivor:";for(int x:a)cout<<" "<<x;cout<<"\n";}}
 if(ok)surv++;
 }
 cout<<"tested="<<tested<<" vectors="<<count<<" survivors="<<surv<<" profiles="<<profiles<<"\n";
 if(r==7)assert(count==117&&surv==0&&profiles==0);
 if(r==8)assert(count==1723&&surv==1&&profiles==1);
}
