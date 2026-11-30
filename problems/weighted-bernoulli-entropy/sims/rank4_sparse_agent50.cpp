#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
using A=array<int,4>;using I=long long;using U=uint64_t;using U128=__uint128_t;
I C[41][41]{};
vector<A> types;vector<int> axes,nonaxes;vector<array<int,40>> perms;
int weight(A a){return count_if(a.begin(),a.end(),[](int x){return x!=0;});}
A canon(A a){for(int x:a)if(x){if(x<0)for(int &z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int d3(int a,int b,int c,int d,int e,int f,int g,int h,int i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
A normal(A a,A b,A c){return {d3(a[1],a[2],a[3],b[1],b[2],b[3],c[1],c[2],c[3]),-d3(a[0],a[2],a[3],b[0],b[2],b[3],c[0],c[2],c[3]),d3(a[0],a[1],a[3],b[0],b[1],b[3],c[0],c[1],c[3]),-d3(a[0],a[1],a[2],b[0],b[1],b[2],c[0],c[1],c[2])};}
int dot(A a,A b){int x=0;for(int j=0;j<4;j++)x+=a[j]*b[j];return x;}
int det(A a,A b,A c,A d){return -dot(normal(a,b,c),d);}
struct R{A coef;U mask;};
struct Model{
 vector<R> rs;bool init(U T){vector<int> ts;for(int i=0;i<40;i++)if(T>>i&1)ts.push_back(i);if(ts.size()<4)return false;
  A a{},b{},c{},d{};int D=0;
  for(int i=0;i<(int)ts.size()&&!D;i++)for(int j=i+1;j<(int)ts.size()&&!D;j++)for(int k=j+1;k<(int)ts.size()&&!D;k++)for(int l=k+1;l<(int)ts.size()&&!D;l++)if((D=det(types[ts[i]],types[ts[j]],types[ts[k]],types[ts[l]])))a=types[ts[i]],b=types[ts[j]],c=types[ts[k]],d=types[ts[l]];
  if(!D)return false;
  array<A,4> cs;for(int k=0;k<4;k++)cs[k]={a[k],b[k],c[k],d[k]};assert(det(cs[0],cs[1],cs[2],cs[3])==D);
  for(A z:types){A x={det(z,cs[1],cs[2],cs[3]),det(cs[0],z,cs[2],cs[3]),det(cs[0],cs[1],z,cs[3]),det(cs[0],cs[1],cs[2],z)};U mask=0;bool ok=true;for(int i:ts){int t=dot(x,types[i]);if(t!=0&&t!=D&&t!=-D){ok=false;break;}if(t)mask|=U(1)<<i;}if(ok){assert(mask);rs.push_back({x,mask});}}
  assert(rs.size()>=4&&rs.size()<=40);return true;
 }
 bool pass(const array<int,40>& cnt,int N,int &stage){
  int Rn=rs.size();array<I,40> B{},P{};I tot=0,unit=1000000,target=unit*N;
  for(int i=0;i<Rn;i++){int h=0;for(U m=rs[i].mask;m;m&=m-1)h+=cnt[__builtin_ctzll(m)];if(h<2){stage=0;return true;}int d=h-2;B[i]=C[N][h];assert(B[i]>0);P[i]=(I(max(69*h+31*d*d,70*h+30*d*d))*10000+(1LL<<(h-1))-1)/(1LL<<(h-1));tot+=B[i];}
  if(tot<=target){stage=1;return true;}
  for(int i=0;i<Rn;i++)if(tot-B[i]+P[i]<=target){stage=2;return true;}
  vector<int> order(Rn);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return B[i]>B[j];});
  for(int i:order)for(int j:order)if(i!=j)for(int k:order)if(k!=i&&k!=j){A v=normal(rs[i].coef,rs[j].coef,rs[k].coef);if(v==A{})continue;I cross=0;for(int l=0;l<Rn;l++)if(dot(v,rs[l].coef))cross+=B[l];if(3*unit+cross<=target){stage=3;return true;}}
  for(int i:order)for(int j:order)if(i!=j){I cross=0;for(int l=0;l<Rn;l++)if(normal(rs[i].coef,rs[j].coef,rs[l].coef)!=A{})cross+=B[l];if(2*unit+cross<=target){stage=4;return true;}}
  return false;
 }
};
array<int,40> cnt{};A load{};vector<int> seq;int minN=14,maxH=7,maxE=14;
array<I,35> total{},invalid{},simple{},one{},three{},two{},fail{};I nodes=0,connected=0,canonical=0;ofstream out;
U128 pack(vector<int>&a){U128 v=0;for(int x:a)v=(v<<6)|x;return v;}
bool canon_nonaxis(){U128 k=pack(seq);vector<int>a(seq.size());for(auto &p:perms){for(int j=0;j<(int)seq.size();j++)a[j]=p[seq[j]];sort(a.begin(),a.end());if(pack(a)<k)return false;}return true;}
bool conn(){int seen=1;while(true){int old=seen;for(int t:seq){int mask=0;for(int j=0;j<4;j++)if(types[t][j])mask|=1<<j;if(mask&seen)seen|=mask;}if(old==seen)return seen==15;}}
void axis_rec(int i,int N,U T,map<U,Model>&cache,set<U>&bad){if(i==4){if(N<minN)return;total[N]++;if(bad.count(T)){invalid[N]++;return;}auto it=cache.find(T);if(it==cache.end()){Model m;if(!m.init(T)){bad.insert(T);invalid[N]++;return;}it=cache.emplace(T,move(m)).first;}int stage=-1;if(it->second.pass(cnt,N,stage)){if(stage==0)invalid[N]++;else if(stage==1)simple[N]++;else if(stage==2)one[N]++;else if(stage==3)three[N]++;else two[N]++;}else{fail[N]++;out<<N;for(int x:cnt)out<<' '<<x;out<<endl;}return;}
 int possible=N;for(int j=i;j<4;j++)possible+=maxH-load[j];if(possible<minN)return;
 int t=axes[i];for(int c=max(0,2-load[i]);c<=maxH-load[i];c++){cnt[t]=c;axis_rec(i+1,N+c,T|(c?(U(1)<<t):0),cache,bad);}cnt[t]=0;
}
void process(){nodes++;if(!conn())return;connected++;canonical++;U T=0;for(int t:seq)T|=U(1)<<t;map<U,Model>cache;set<U>bad;axis_rec(0,seq.size(),T,cache,bad);}
void rec(int start,int e){if(!canon_nonaxis())return;process();for(int j=start;j<(int)nonaxes.size();j++){int t=nonaxes[j],w=weight(types[t])-1;if(e+w>maxE)continue;bool ok=true;for(int k=0;k<4;k++)if(types[t][k]&&load[k]>=maxH)ok=false;if(!ok)continue;seq.push_back(t);cnt[t]++;for(int k=0;k<4;k++)if(types[t][k])load[k]++;rec(j,e+w);for(int k=0;k<4;k++)if(types[t][k])load[k]--;cnt[t]--;seq.pop_back();}}
int main(int argc,char**argv){if(argc>1)minN=atoi(argv[1]);if(argc>2)maxH=atoi(argv[2]);maxE=4*maxH-minN;assert(maxE>=0&&maxE<=18&&4*maxH<35);
 {ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);assert(C[19][2]);}if(argc>3)out.open(argv[3]);for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)for(int k=-1;k<=1;k++)for(int l=-1;l<=1;l++){A a={i,j,k,l};if(a!=A{}&&canon(a)==a)types.push_back(a);}assert(types.size()==40);axes.resize(4);for(int i=0;i<40;i++)if(weight(types[i])==1){for(int j=0;j<4;j++)if(types[i][j])axes[j]=i;}else nonaxes.push_back(i);A p={0,1,2,3};do{for(int signs=0;signs<16;signs++){array<int,40>P{};for(int i=0;i<40;i++){A a;for(int j=0;j<4;j++)a[j]=types[i][p[j]]*((signs>>j&1)?-1:1);P[i]=idx(a);}if(find(perms.begin(),perms.end(),P)==perms.end())perms.push_back(P);}}while(next_permutation(p.begin(),p.end()));assert(perms.size()==192);rec(0,0);cout<<"nonaxis patterns "<<nodes<<" connected "<<connected<<" canonical "<<canonical<<endl;for(int n=minN;n<=4*maxH-3;n++){assert(total[n]==invalid[n]+simple[n]+one[n]+three[n]+two[n]+fail[n]);cout<<n<<" total "<<total[n]<<" invalid "<<invalid[n]<<" simple "<<simple[n]<<" rank1 "<<one[n]<<" rank3 "<<three[n]<<" rank2 "<<two[n]<<" fail "<<fail[n]<<endl;assert(!fail[n]);}}
