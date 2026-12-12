// Exhaustive up to relabeling: fix a pair of distance >=4 as u,v.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;
int n,r;int parts=1,part=0;U ALL,adj[32]; U RA,RB;vector<array<U,5>> types; vector<array<int,5>> autos[23]; int tx,ty;vector<U> sub[7][7];int deg[10],rem[6],row[10],used[10];long long leaves=0,partial=0,near=0;int best=100;
U nb(U s){U ret=0;while(s){int u=countr_zero(s);s&=s-1;ret|=adj[u];}return ret;}
void add(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;}
void del(int a,int b){adj[a]^=1u<<b;adj[b]^=1u<<a;}
void test(){leaves++;uint64_t w[32];int count=0;for(int q=0;q<n;q++){int u=q==0?0:q==1?6:q<=6?q-1:q;U seen=1u<<u,layer=seen;uint64_t code=0;while(seen!=ALL){layer=nb(layer)&~seen;if(!layer)return;seen|=layer;code=code*32+popcount(layer);}for(int i=0;i<count;i++)if(w[i]==code)return;w[count++]=code;}cout<<"FOUND "<<n<<"\n";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]>>j&1)cout<<"("<<i<<","<<j<<"),";cout<<"\n";exit(0);}
// enumerate simple graph among R with exact remaining degrees.
void finish(int i){if(i==r){test();return;}int d=rem[i];if(d<0||d>r-i-1)return;U available=0;for(int j=i+1;j<r;j++)if(rem[j]>0)available|=1u<<j;if(popcount(available)<d)return;
 for(U m=available;;m=(m-1)&available){if(popcount(m)==d){U s=m;while(s){int j=countr_zero(s);s&=s-1;rem[j]--;add(i+12,j+12);}finish(i+1);s=m;while(s){int j=countr_zero(s);s&=s-1;rem[j]++;del(i+12,j+12);}}if(!m)break;}
}
bool canonical(bool second){
 // Canonical representative under permutations of the internal side, with
 // arbitrary R relabeling restored by sorting complete column words.
 int m=second?10:5, side=second?ty:tx, shift=second?0:0;
 int vals[6]; for(auto &p:autos[side]){
  bool id=true;for(int a=0;a<5;a++)if(p[a]!=a){id=false;break;} if(id)continue;
  for(int j=0;j<r;j++){int t=used[j]>>5;if(!second)t=0;for(int a=0;a<5;a++)t=(t<<1)+(1&(used[j]>>(4-p[a])));vals[j]=t;}
  sort(vals,vals+r,greater<int>());for(int j=0;j<r;j++){if(vals[j]>used[j])return false;if(vals[j]<used[j])break;}
 }
 return true;
}
void fillrow(int i){if(i==5){RA=0;for(int j=0;j<5;j++)RA|=row[j];if(RA==(1u<<r)-1||!canonical(false))return;
 U code=0;for(int j=0;j<r;j++)code=(code<<5)|used[j];
 code^=code>>16;code*=0x7feb352dU;code^=code>>15;code*=0x846ca68bU;code^=code>>16;
 if(code%parts!=part)return;}if(i==10){RB=0;for(int j=5;j<10;j++)RB|=row[j];if(popcount(RB)<popcount(RA)||RA==RB||!canonical(true))return;partial++;for(int j=0;j<r;j++)if(rem[j]<0||rem[j]>r-1)return;
 // Twins in R with same A/B adjacencies can possibly be split by internal R graph, so do not prune.
 finish(0);return;}
 int v=(i<5)?i+1:i+2; // u=0 A=1..5 v=6 B=7..11
 for(U m:sub[r][deg[i]]){bool ok=true;for(int j=0;j<r;j++){if(((m>>j&1)&&!rem[j]) || (rem[j]-(int)(m>>j&1)>r-1+9-i)){ok=false;break;} // identical previous column prefixes: only take ones on left
  if(j>0&&(m>>j&1)&&!(m>>(j-1)&1)&&used[j]==used[j-1]){ok=false;break;}}
 if(!ok)continue;
 // identical neighborhoods in fixed u/A/v/B part => avoid false or true twins.
 for(int j=(i<5?0:5);j<i;j++){int w=(j<5)?j+1:j+2;if(row[j]==(int)m && ((adj[v]^(adj[w]&4095))&4095&~((1u<<v)|(1u<<w)))==0){ok=false;break;}}
 if(!ok)continue;
 if(i<5){U a=m;for(int j=0;j<i;j++)a|=row[j];if(a==(1u<<r)-1)continue;}
 row[i]=m;for(int j=0;j<r;j++){used[j]=2*used[j]+(m>>j&1);if(m>>j&1){rem[j]--;add(v,12+j);}}
 fillrow(i+1);
 for(int j=0;j<r;j++){used[j]/=2;if(m>>j&1){rem[j]++;del(v,12+j);}}
 }
}
int main(int argc,char**argv){n=atoi(argv[1]);if(argc>5){parts=atoi(argv[4]);part=atoi(argv[5]);}r=n-12;ALL=(1u<<n)-1;
 // all unlabeled 5-vertex simple graphs of max degree <=3, by exact permutation canon.
 vector<pair<int,int>>es;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)es.push_back({i,j});
 for(int mask=0;mask<(1<<10);mask++){array<U,5>a{};for(int j=0;j<10;j++)if(mask>>j&1){auto[x,y]=es[j];a[x]|=1u<<y;a[y]|=1u<<x;}bool ok=true;for(U x:a)if(popcount(x)>3)ok=false;if(!ok)continue;array<int,5>p={0,1,2,3,4};do{int code=0;for(int j=0;j<10;j++){auto[x,y]=es[j];if(a[p[x]]>>p[y]&1)code|=1<<j;}if(code<mask){ok=false;break;}}while(next_permutation(p.begin(),p.end()));if(ok)types.push_back(a);}
 cerr<<"types="<<types.size()<<"\n";
 for(int x=0;x<(int)types.size();x++){auto &a=types[x];array<int,5>p={0,1,2,3,4};do{bool ok=true;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if((a[i]>>j&1)!=(a[p[i]]>>p[j]&1))ok=false;if(ok)autos[x].push_back(p);}while(next_permutation(p.begin(),p.end()));}
 for(U m=0;m<(1u<<r);m++)sub[r][popcount(m)].push_back(m);
 for(int x=0;x<(int)types.size();x++)for(int y=0;y<(int)types.size();y++){if(argc>2&&x!=atoi(argv[2]))continue;if(argc>3&&y!=atoi(argv[3]))continue;fill(adj,adj+n,0);int sum=0;bool ok=true;for(int i=0;i<5;i++){deg[i]=4-popcount(types[x][i]);deg[i+5]=4-popcount(types[y][i]);sum+=deg[i]+deg[i+5];if(deg[i]>r||deg[i+5]>r)ok=false;add(0,i+1);add(6,i+7);for(int j=i+1;j<5;j++){if(types[x][i]>>j&1)add(i+1,j+1);if(types[y][i]>>j&1)add(i+7,j+7);}}
 if(!ok||sum>5*r||sum<5*r-r*(r-1)||(5*r-sum)%2)continue;
 tx=x;ty=y;fill(rem,rem+r,5);fill(used,used+r,0);auto l=leaves,p=partial;fillrow(0);cerr<<x<<","<<y<<" sum="<<sum<<" partial="<<partial-p<<" leaves="<<leaves-l<<"\n";
 }
 cout<<"NO DDI n="<<n<<" partial="<<partial<<" leaves="<<leaves<<"\n";
}
