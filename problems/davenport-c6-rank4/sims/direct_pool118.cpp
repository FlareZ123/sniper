#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <bitset>
#include <vector>
using namespace std;
using Vec=vector<int>;using A=array<int,12>;
const int N=625, MASK=(1<<25)-1;
array<int,4> v[N];int ad[N][N],neg[N],sc[5][N],bperm[25][25];uint32_t lo[5],hi[5];
int enc(const array<int,4>& x){return x[0]+5*x[1]+25*x[2]+125*x[3];}
void setup(){
 for(int x=0;x<N;x++){int z=x;for(int &d:v[x]){d=z%5;z/=5;}for(int k=0;k<5;k++){auto a=v[x];for(int &d:a)d=d*k%5;sc[k][x]=enc(a);}neg[x]=sc[4][x];}
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){auto a=v[x];for(int k=0;k<4;k++)a[k]=(a[k]+v[y][k])%5;ad[x][y]=enc(a);}
 for(int a=0;a<25;a++)for(int b=0;b<25;b++)bperm[a][b]=((a%5+b%5)%5)+5*((a/5+b/5)%5);
 for(int k=0;k<5;k++){for(int y=0;y<5;y++)for(int x=0;x<5-k;x++)lo[k]|=1u<<(x+5*y);hi[k]=MASK^lo[k];}
}
// Exact translation of the lower two coordinates in one 25-bit word.
uint32_t shiftword(uint32_t t,int x,int y){
 if(x)t=((t&lo[x])<<x)|((t&hi[x])>>(5-x));
 if(y)t=((t<<y)&MASK)|(t>>(25-y));
 return t;
}
void check_shifts(){
 for(int a=0;a<25;a++)for(int b=0;b<25;b++){
  assert(shiftword(1u<<b,a%5,5*(a/5))==(1u<<bperm[a][b]));
  assert(bperm[a][b]==ad[25*a][25*b]/25);
 }
}
struct Reach{
 array<array<uint32_t,25>,16> b{};
 bool has(int g,int a)const{return (b[g][a/25]>>(a%25))&1;}
 bool append(int g,int a,Reach& out)const{
  if(has(g,neg[a]))return false;
  out=*this;int x=a%5,y=5*(a/5%5),z=a/25;auto& p=bperm[z];
  for(int h=0;h<16;h++)for(int i=0;i<25;i++){
   auto t=b[h][i];if(!t)continue;
   t=shiftword(t,x,y);
   out.b[h^g][p[i]]|=t;
  }
  return true;
 }
 bool add(int g,int a){Reach r;if(!append(g,a,r))return false;*this=r;return true;}
};
struct Row{A y;array<Vec,12>D;};
vector<Row> read(const char* direct){ifstream f(direct);vector<Row> rows;string tag;while(f>>tag){assert(tag=="Y");Row r;for(int& x:r.y)f>>x;for(int g=0;g<12;g++){auto& D=r.D[g];int n;f>>n;D.resize(n);for(int& x:D)f>>x;assert(find(D.begin(),D.end(),r.y[g])!=D.end());}assert(f);rows.push_back(r);}assert(rows.size()==522);return rows;}
Row orient(const Row& r,int C){Row s;Vec order;for(int i=0;i<3;i++)if(i!=C)order.push_back(i);order.push_back(C);for(int i=0;i<12;i++){int j=4*order[i/4]+i%4;s.y[i]=r.y[j];s.D[i]=r.D[j];}for(int i:{0,2,4,6})assert(s.y[i]==s.y[i+1]);return s;}

struct List {Vec x;int sum,m;};
long long tested=0,ABpass=0,startpass=0,localnodes=0,localemit=0,cappass=0,sumpass=0,joinnodes=0,fullpass=0;
bool independent3(int a,int b,int c){ // a,b independent already
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(ad[sc[i][a]][sc[j][b]]==c)return false;
 return true;
}
bool allowed_support(Vec const& support,int a){
 if(find(support.begin(),support.end(),a)!=support.end())return true;
 if(!a)return false;
 if(support.size()==1){for(int k=0;k<5;k++)if(sc[k][support[0]]==a)return false;return true;}
 // At size>=2 the first two are independent (affine line avoids zero).
 if(support.size()==2)return independent3(support[0],support[1],a);
 // No collinear triples and affine plane dimension<=2.
 for(size_t i=0;i<support.size();i++)for(size_t j=i+1;j<support.size();j++)
  for(int k=2;k<5;k++)if(ad[sc[k][support[i]]][sc[(6-k)%5][support[j]]]==a)return false;
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(ad[ad[sc[i][support[0]]][sc[j][support[1]]]][sc[(11-i-j)%5][support[2]]]==a)return true;
 return false;
}
vector<List> gen(Row const& r,Reach const& R,int g,int maxm){
 Vec D;for(int x:r.D[8+g])if(!R.has(12+g,neg[x]))D.push_back(x);
 vector<List> out{{{},0,0}};Vec chosen,support{r.y[8+g]};
 int cnt[N]{};cnt[support[0]]=1;
 auto rec=[&](auto&& self,int start,int sum,Reach const& rr)->void{
  ++localnodes;
  int dep=chosen.size();
  if(dep&&dep%2==0){int m=dep/2;bool ok=true;
   if(m>=4){for(int x:support)if(cnt[x]>4)ok=false;}
   if(m==5){Vec mult;for(int x:support)mult.push_back(cnt[x]);sort(mult.begin(),mult.end());if(mult!=Vec{3,4,4})ok=false;}
   if(ok){out.push_back({chosen,sum,m});++localemit;}
  }
  if(dep==2*maxm)return;
  if(dep>=8){for(int x:support)if(cnt[x]>4)return;}
  for(int j=start;j<(int)D.size();j++){
   int x=D[j];
   if(rr.has(12+g,neg[x])||!allowed_support(support,x))continue;
   Reach next;bool ok=rr.append(12+g,x,next);assert(ok);
   bool fresh=!cnt[x]++;if(fresh)support.push_back(x);chosen.push_back(x);
   self(self,j,ad[sum][x],next);
   chosen.pop_back();if(fresh)support.pop_back();--cnt[x];
  }
 };rec(rec,0,0,R);return out;
}
int maxm(vector<List>const& L){int m=0;for(auto& x:L)m=max(m,x.m);return m;}
void solve(Row const& r,Reach const& R,int target,int total,int id,int C,array<int,4> M){
 array<vector<List>,4>L;array<int,4>ord={0,1,2,3};
 sort(ord.begin(),ord.end(),[&](int a,int b){return make_pair(r.D[8+a].size(),a)<make_pair(r.D[8+b].size(),b);});
 int cap=20;
 for(int g:ord){
  if(cap<target)return;
  L[g]=gen(r,R,g,min(5,target));cap+=maxm(L[g])-5;
 }
 if(cap<target)return;
 ++cappass;
 sort(ord.begin(),ord.end(),[&](int a,int b){return make_pair(L[a].size(),a)<make_pair(L[b].size(),b);});
 // Suffix feasibility table by exact total pair count and odd sum.
 array<array<bitset<N>,14>,5> can{};can[4][0].set(0);
 for(int d=3;d>=0;--d){int g=ord[d];
  vector<pair<int,int>> keys;for(auto &u:L[g])keys.push_back({u.m,u.sum});
  sort(keys.begin(),keys.end());keys.erase(unique(keys.begin(),keys.end()),keys.end());
  for(auto [m,s]:keys)for(int k=0;k+m<=target;k++){
   auto& b=can[d+1][k];if(b.none())continue;
   for(int a=0;a<N;a++)if(b[a])can[d][k+m].set(ad[a][s]);
  }
 }
 if(!can[0][target][neg[total]])return;
 ++sumpass;
 array<const List*,4>sol{};
 auto rec=[&](auto&& self,int d,int left,int sum,Reach const& rr)->void{
  ++joinnodes;
  if(d==4){assert(left==0&&sum==0);++fullpass;cerr<<"SURVIVOR id="<<id<<" C="<<C<<" M=";for(int x:M)cerr<<x;cerr<<" lists:";for(int i=0;i<4;i++){cerr<<" [";for(int x:sol[i]->x)cerr<<x<<",";cerr<<"]";}cerr<<"\n";return;}
  int g=ord[d];for(auto& u:L[g])if(u.m<=left){int nextsum=ad[sum][u.sum];
   if(!can[d+1][left-u.m][neg[nextsum]])continue;
   Reach next=rr;bool ok=true;int n=u.x.size();
   // If this contains the final position, leave that position out.
   if(u.m==left&&u.m>0)--n;
   for(int j=0;j<n;j++)if(!next.add(12+g,u.x[j])){ok=false;break;}
   if(!ok)continue;
   sol[g]=&u;self(self,d+1,left-u.m,nextsum,next);
  }
 };rec(rec,0,target,total,R);
}
int main(int argc,char**argv){setup();check_shifts();assert(argc>=2);auto rows=read(argv[1]);
 vector<int> huge;
 for(int i=0;i<522;i++)for(int g=0;g<12;g++)if(rows[i].D[g].size()>14){
  assert(g>=8&&rows[i].D[g].size()==501&&rows[i].y[g]==125);
  for(int j=0;j<12;j++)if(j!=g)assert(rows[i].y[j]<125);
  assert(rows[i].y[0]==1&&rows[i].y[2]==5&&rows[i].y[4]==25);
  huge.push_back(i);
 }
 assert((huge==Vec{31,77,81,131}));int l=argc>2?atoi(argv[2]):0,h=argc>3?atoi(argv[3]):522;assert(0<=l&&l<=h&&h<=522);for(int id=l;id<h;id++){
 if(id==31||id==77||id==81||id==131)continue;
 for(int C=id<31?0:2;C<3;C++){Row r=orient(rows[id],C);for(int code=0;code<81;code++){int z=code;array<int,4>M;for(int& x:M){x=z%3;z/=3;}int sat=count(M.begin(),M.end(),2);if(sat==4)continue;++tested;
 Reach a;a.b[0][0]=1;bool ok=true;int total=0;
 for(int i=0;i<4&&ok;i++){for(int j=0;j<2*M[i]+1&&ok;j++)ok=a.add(4+2*i,r.y[2*i]);if(ok)ok=a.add(5+2*i,r.y[2*i]);total=ad[total][sc[(2*M[i]+2)%5][r.y[2*i]]];}
 if(!ok)continue;
 ++ABpass;
 for(int i=0;i<4&&ok;i++){ok=a.add(12+i,r.y[8+i]);total=ad[total][r.y[8+i]];}
 if(!ok)continue;
 ++startpass;solve(r,a,13-accumulate(M.begin(),M.end(),0),total,id,C,M);
 }}
 if(id%25==0)cerr<<"at "<<id<<" localnodes "<<localnodes<<" localemit "<<localemit<<" cap "<<cappass<<" sum "<<sumpass<<" join "<<joinnodes<<" full "<<fullpass<<"\n";
 }
 cerr<<"tested "<<tested<<" ABpass "<<ABpass<<" startpass "<<startpass<<" localnodes "<<localnodes<<" localemit "<<localemit<<" cap "<<cappass<<" sum "<<sumpass<<" join "<<joinnodes<<" full "<<fullpass<<"\n";
 return fullpass!=0;
}
