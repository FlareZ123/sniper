#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
const array<int,7> H4={1,3,5,6,5,3,1};
const array<int,11> H5={1,4,9,15,20,22,20,15,9,4,1};
const array<int,16> H6={1,5,14,29,49,71,90,101,101,90,71,49,29,14,5,1};
const array<int,16> K0={-1,0,-1,0,-1,0,1,1,0,1,0,0,0,0,0,0};
const array<int,16> K1={0,-1,0,-1,0,-1,0,0,1,0,1,1,0,0,0,0};
const array<int,16> K3={-1,-1,-2,-2,-3,-3,-2,-1,-2,0,-1,0,0,1,1,0};
const array<int,16> K4={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1};
int typ(int a,int b,int c){int p=(a>b)+(a>c),q=(b>a)+(b>c);return 2*p+q-(q>p);}
int mak(const vector<int>&w){int n=w.size(),s=0;for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){s++;for(int j=i+2;j<n;j++)s+=w[j]<w[i];for(int j=0;j<i;j++)s+=w[j]<w[i+1];}return s;}
struct Row{int m,p;array<int,16> f;array<int,4> k;};
int dot(const array<int,16>&a,const array<int,16>&b){int z=0;for(int j=0;j<16;j++)z+=a[j]*b[j];return z;}
vector<Row> rows(int n){vector<Row>r;vector<int>w(n);iota(w.begin(),w.end(),0);do{Row z{};z.m=mak(w);z.p=typ(w[0],w[1],w[2]);z.f[z.p]=1;for(int j=1;j<n-2;j++)z.f[6+typ(w[j],w[j+1],w[j+2])]++;z.f[12]=w[n-2]>w[n-1];z.f[13]=w[0];z.f[14]=w[n-1];z.f[15]=(n-4)*(w[0]>w[1]);z.k={dot(z.f,K0),dot(z.f,K1),dot(z.f,K3),dot(z.f,K4)};r.push_back(z);}while(next_permutation(w.begin(),w.end()));return r;}
vector<Row> r4,r5,r6;array<vector<Row>,6> g4;
I nBase=0,n4=0,n5range=0,n5=0,n6=0;
array<int,16> par{};
array<int,7> rem;
struct Opt{int x;array<int,7> hist;};
array<vector<Opt>,6> opt;
array<int,6> order;
vector<array<int,16>> surv;
int val(const Row&r,const array<int,16>&p){return r.m+dot(r.f,p);}
void extend(){
 n4++;
 // group S5 by the pair of signs after the exact mean elimination, then k slope
 // group index 0: +h0, 1: -h0, 2: +h1, 3: -h1
 array<array<vector<int>,5>,4> histbase;
 int sum=0;array<int,120> raw{};for(int i=0;i<120;i++){raw[i]=val(r5[i],par);sum+=raw[i];}
 if((600-sum)%60)return;
 int L=(600-sum)/60;
 array<array<int,5>,4> mn,mx;for(auto& x:mn)x.fill(100000);for(auto& x:mx)x.fill(-100000);
 for(int i=0;i<120;i++){
  const auto&k=r5[i].k;assert(k[0]+k[1]==1);int h0=k[0]-k[3],h1=k[1]-k[3];int gr=h0==1?0:h0==-1?1:h1==1?2:3;assert(abs(h0)+abs(h1)==1);int z=k[2]+2;assert(z>=0&&z<=4);int b=raw[i]+L*k[3];histbase[gr][z].push_back(b);mn[gr][z]=min(mn[gr][z],b);mx[gr][z]=max(mx[gr][z],b);
 }
 int low=-100000,high=100000;
 auto floordiv=[](int a,int b){assert(b>0);int q=a/b,r=a%b;return q-(r<0);};
 auto ceildiv=[&](int a,int b){return -floordiv(-a,b);};
 for(int g=0;g<4;g++)for(int x=0;x<5;x++)if(!histbase[g][x].empty())for(int y=0;y<5;y++)if(!histbase[g][y].empty()){
  int d=x-y,lim=10-mx[g][x]+mn[g][y];if(d>0)high=min(high,floordiv(lim,d));else if(d<0)low=max(low,ceildiv(-lim,-d));else if(lim<0)return;
 }
 assert(low>-100000&&high<100000);
 for(int k=low;k<=high;k++){
  array<int,2> lo={-100000,-100000},hi={100000,100000};
  for(int g=0;g<4;g++)for(int j=0;j<5;j++)if(!histbase[g][j].empty()){
   int a=mn[g][j]+k*(j-2),b=mx[g][j]+k*(j-2),h=g/2;
   if(g%2==0){lo[h]=max(lo[h],-a);hi[h]=min(hi[h],10-b);}else{lo[h]=max(lo[h],b-10);hi[h]=min(hi[h],a);}
  }
  if(lo[0]>hi[0]||lo[1]>hi[1])continue;
  n5range+=(I)(hi[0]-lo[0]+1)*(hi[1]-lo[1]+1);
  // Packed histogram; the final join also tests every digit explicitly.
  uint64_t target=0;for(int j=0;j<11;j++)target|=(uint64_t)H5[j]<<(5*j);
  array<vector<pair<uint64_t,int>>,2> cand;
  for(int h=0;h<2;h++)for(int t=lo[h];t<=hi[h];t++){
   array<int,11> z{};bool ok=true;for(int g=2*h;g<=2*h+1;g++)for(int j=0;j<5;j++)for(int b:histbase[g][j]){
    int v=b+k*(j-2)+(g%2?-t:t);assert(v>=0&&v<=10);if(++z[v]>H5[v])ok=false;
   }
   if(ok){uint64_t key=0;for(int j=0;j<11;j++)key|=(uint64_t)z[j]<<(5*j);cand[h].emplace_back(key,t);}
  }
  for(auto [key0,u]:cand[0])for(auto [key1,v]:cand[1])if(key0+key1==target){
   bool ok=true;for(int j=0;j<11;j++)if(((key0>>(5*j))&31)+((key1>>(5*j))&31)!=(uint64_t)H5[j])ok=false;if(!ok)continue;
   n5++;int d=L-u-v;array<int,16> p=par;for(int j=0;j<16;j++)p[j]+=u*K0[j]+v*K1[j]+k*K3[j]+d*K4[j];
   cout<<"S5 ";for(int a:p)cout<<a<<' ';cout<<"\n";
   array<int,16> h{};ok=true;for(const Row&r:r6){int x=val(r,p);if(x<0||x>15||++h[x]>H6[x]){ok=false;break;}}
   if(ok){n6++;surv.push_back(p);cout<<"SURV ";for(int a:p)cout<<a<<' ';cout<<"\n";cout.flush();}
  }
 }
}
void dfs(int l){if(l==6){extend();return;}int g=order[l];for(const auto&o:opt[g]){bool ok=true;for(int j=0;j<7;j++)if(o.hist[j]>rem[j]){ok=false;break;}if(!ok)continue;for(int j=0;j<7;j++)rem[j]-=o.hist[j];par[g]=o.x;dfs(l+1);for(int j=0;j<7;j++)rem[j]+=o.hist[j];}}
int main(int argc,char**argv){r4=rows(4);r5=rows(5);r6=rows(6);for(auto&r:r4)g4[r.p].push_back(r);assert(g4[0].size()==4);array<int,5> md={g4[0][1].m-g4[0][0].m,g4[0][2].m-g4[0][0].m,g4[0][3].m-g4[0][0].m,g4[1][1].m-g4[1][0].m,g4[1][2].m-g4[1][0].m};
 array<int,5> cols={6,7,8,10,13};const int mat[5][5]={{-1,1,0,0,0},{-1,0,0,0,0},{-1,0,0,0,1},{0,0,-1,1,0},{0,0,-1,0,0}};for(int i=0;i<5;i++){int g=i/3,t=i%3+1;for(int j=0;j<5;j++)assert(g4[g][t].f[cols[j]]-g4[g][0].f[cols[j]]==mat[i][j]);}
 for(const Row&r:r4)assert((r.k==array<int,4>{0,0,0,0}));
 for(const auto& u: {array<int,4>{1,0,0,0},array<int,4>{0,1,0,0},array<int,4>{1,0,1,0},array<int,4>{1,0,0,1}})
  assert(any_of(r5.begin(),r5.end(),[&](const Row&r){return r.k==u;}));
 array<int,4> sums{};for(const Row&r:r5)for(int j=0;j<4;j++)sums[j]+=r.k[j];assert((sums==array<int,4>{60,60,0,60}));

 int begin=argc>1?atoi(argv[1]):-6,end=argc>2?atoi(argv[2]):6;
 for(int a=begin;a<=end;a++){for(int b=-6;b<=6;b++)for(int c=-6;c<=6;c++)for(int d=-6;d<=6;d++)for(int e=-6;e<=6;e++){
  array<int,5> t={a-md[0],b-md[1],c-md[2],d-md[3],e-md[4]};par.fill(0);par[6]=-t[1];par[7]=t[0]-t[1];par[8]=-t[4];par[10]=t[3]-t[4];par[13]=t[2]-t[1];bool ok=true;
  for(int g=0;g<6;g++){opt[g].clear();array<int,4> v{};for(int i=0;i<4;i++)v[i]=val(g4[g][i],par);int lo=-*min_element(v.begin(),v.end()),hi=6-*max_element(v.begin(),v.end());for(int x=lo;x<=hi;x++){Opt z{};z.x=x;for(int s:v)z.hist[s+x]++;bool good=true;for(int j=0;j<7;j++)if(z.hist[j]>H4[j])good=false;if(good)opt[g].push_back(z);}if(opt[g].empty()){ok=false;break;}}
  if(ok){nBase++;iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[](int g,int h){return opt[g].size()<opt[h].size();});rem=H4;dfs(0);}
 }
 cerr<<"a="<<a<<" base="<<nBase<<" S4="<<n4<<" range="<<n5range<<" S5="<<n5<<" S6="<<n6<<"\n";}
 cout<<"TOTAL "<<nBase<<' '<<n4<<' '<<n5range<<' '<<n5<<' '<<n6<<"\n";
}
