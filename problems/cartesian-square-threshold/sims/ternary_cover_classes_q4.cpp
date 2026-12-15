#include <array>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <string>
#include <cstdint>
#include <map>
using namespace std;
using H=uint64_t;
#ifndef QVAL
#define QVAL 5
#endif
constexpr int pow3(int q){return q==0?1:3*pow3(q-1);}
const int Q=QVAL,N=pow3(Q);
int p[Q],add[N][N],neg[N],can[N],dot[N][N];
vector<int> dirs;
H mix(H a,H b){a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);return a;}
H hashcount(const array<int,14>&v){H h=1;for(int a:v)h=mix(h,a);return h;}
struct Obj{vector<int>a;vector<H>c;vector<vector<H>>e;H key;};
Obj build(vector<int> a){int n=a.size();vector<array<int,14>>pc(n);vector<vector<array<int,14>>>ec(n,vector<array<int,14>>(n));array<int,14> counts{};
 for(int l:dirs){vector<int>I;for(int i=0;i<n;i++)if(!dot[l][a[i]])I.push_back(i);int k=I.size();counts[k]++;for(int i:I){pc[i][k]++;for(int j:I)ec[i][j][k]++;}}
 Obj o;o.a=a;o.c.resize(n);o.e.assign(n,vector<H>(n));for(int i=0;i<n;i++){o.c[i]=hashcount(pc[i]);for(int j=0;j<n;j++)o.e[i][j]=hashcount(ec[i][j]);}
 for(int t=0;t<3;t++){auto c=o.c;for(int i=0;i<n;i++){vector<pair<H,H>>v;for(int j=0;j<n;j++)if(i!=j)v.emplace_back(o.e[i][j],c[j]);sort(v.begin(),v.end());H h=c[i];for(auto [x,y]:v){h=mix(h,x);h=mix(h,y);}o.c[i]=h;}}
 auto c=o.c;sort(c.begin(),c.end());o.key=hashcount(counts);for(H x:c)o.key=mix(o.key,x);return o;}
uint64_t tries=0;
bool equivalent(const Obj&a,const Obj&b){int n=a.a.size();if(n!=(int)b.a.size())return false;array<int,Q>im{},order{};array<bool,13>used{};bool in[N]={};for(int v:b.a)in[v]=true;
 for(int i=0;i<Q;i++)order[i]=i;sort(order.begin(),order.end(),[&](int i,int j){return count(b.c.begin(),b.c.end(),a.c[i])<count(b.c.begin(),b.c.end(),a.c[j]);});
 auto check=[&](){tries++;for(int s=0;s<(1<<(Q-1));s++){int t[Q];for(int i=0;i<Q;i++)t[i]=((i&&(s>>(i-1)&1))?neg[b.a[im[i]]]:b.a[im[i]]);bool ok=true;for(int j=Q;j<n&&ok;j++){int y=0;for(int i=0;i<Q;i++){int v=a.a[j]/p[i]%3;if(v)y=add[y][v==1?t[i]:neg[t[i]]];}ok=in[can[y]];}if(ok){ // Check invertibility explicitly; singular maps could send different columns to same point.
  bool seen[N]={};for(int j=0;j<n;j++){int y=0;for(int i=0;i<Q;i++){int v=a.a[j]/p[i]%3;if(v)y=add[y][v==1?t[i]:neg[t[i]]];}if(!y||seen[can[y]]){ok=false;break;}seen[can[y]]=true;}
  if(ok){ // rank of image basis: test all nonzero coefficient tuples.
   for(int z=1;z<N&&ok;z++){int y=0;for(int i=0;i<Q;i++){int v=z/p[i]%3;if(v)y=add[y][v==1?t[i]:neg[t[i]]];}if(!y)ok=false;}if(ok)return true;
  }
 }}return false;};
 auto rec=[&](auto&&self,int k)->bool{if(k==Q)return check();int i=order[k];for(int j=0;j<n;j++)if(!used[j]&&a.c[i]==b.c[j]){bool ok=true;for(int l=0;l<k;l++)if(a.e[i][order[l]]!=b.e[j][im[order[l]]])ok=false;if(ok){im[i]=j;used[j]=true;if(self(self,k+1))return true;used[j]=false;}}return false;};return rec(rec,0);}
int main(int argc,char**argv){p[0]=1;for(int i=1;i<Q;i++)p[i]=3*p[i-1];for(int i=0;i<N;i++){for(int j=0;j<N;j++){int s=0,t=0;for(int k=0;k<Q;k++){int a=i/p[k]%3,b=j/p[k]%3;s+=(a+b)%3*p[k];t+=a*b;}add[i][j]=s;dot[i][j]=t%3;}neg[i]=add[i][i];if(i){for(int k=0;k<Q;k++)if(i/p[k]%3){can[i]=i/p[k]%3==1?i:neg[i];break;}if(can[i]==i)dirs.push_back(i);}}
 ifstream f(argc>1?argv[1]:"cover5survive.out");ofstream out(argc>2?argv[2]:"cover5classes.out");string line;unordered_map<H,vector<Obj>> buckets;map<int,int>nc,tot;int nread=0;
 while(getline(f,line)){if(line.rfind("solution rank ",0)!=0)continue;int d=stoi(line.substr(14));if(d<6||d>8)return 1;int pos=line.find(':')+2;vector<int>a(p,p+Q);for(int i=0;i<d;i++){int end=line.find(',',pos);if(end<0)return 1;a.push_back(stoi(line.substr(pos,end-pos)));pos=end+1;}for(int x:a)if(x<=0||x>=N||can[x]!=x)return 2;auto b=a;sort(b.begin(),b.end());if(unique(b.begin(),b.end())!=b.end()){cerr<<"repeated parity column\n";return 3;}
 Obj o=build(a);bool found=false;auto&bucket=buckets[o.key];for(auto &u:bucket)if(equivalent(u,o)){found=true;break;}if(!found){nc[d]++;bucket.push_back(move(o));out<<line<<"\n";}tot[d]++;nread++;}
 cout<<"reads "<<nread<<", buckets "<<buckets.size()<<", basis image attempts "<<tries<<"\n";for(auto [d,k]:nc)cout<<"rank "<<d<<" classes "<<k<<" / "<<tot[d]<<"\n";
}
