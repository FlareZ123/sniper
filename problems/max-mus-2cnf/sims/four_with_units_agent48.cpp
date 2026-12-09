// Exact all-four-variable, twenty-clause census with units.
// g++ -std=c++20 -O3 -march=native -fopenmp four_with_units_agent48.cpp -o mus4
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;
using u32=uint32_t;using u16=uint16_t;
vector<pair<int,int>> clauses;int cmap[8][8];u32 falsemask[16];
void init(){
 memset(cmap,-1,sizeof(cmap));
 for(int i=0;i<8;i++)clauses.push_back({i,i});
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int s=0;s<2;s++)for(int t=0;t<2;t++)clauses.push_back({2*i+s,2*j+t});
 assert(clauses.size()==32);
 for(int i=0;i<32;i++){
  auto [a,b]=clauses[i];cmap[a][b]=cmap[b][a]=i;
  for(int x=0;x<16;x++)if((((x>>(a/2))&1)^(a&1))==0&&(((x>>(b/2))&1)^(b&1))==0)falsemask[x]|=1u<<i;
 }
}
struct Search{
 u32 edges[16];u16 cc[32];int ne;uint64_t nodes=0;
 int dfs(u16 U,u32 A,int k,const u16* priv){
  nodes++;if(!U)return 1;
  for(u32 aa=A;aa;aa&=aa-1){int i=__builtin_ctz(aa);u16 v=cc[i];if(!(v&U)){A&=~(1u<<i);continue;}for(int j=0;j<k;j++)if(!(priv[j]&~v)){A&=~(1u<<i);break;}}
  u32 E=0;int best=100;
  for(u16 uu=U;uu;uu&=uu-1){int j=__builtin_ctz(uu);u32 f=edges[j]&A;int n=__builtin_popcount(f);if(n<best){best=n;E=f;if(n==0)return 0;if(n==1)break;}}
  int ans=0;
  for(;E;E&=E-1){int i=__builtin_ctz(E);A&=~(1u<<i);u16 v=cc[i],pp[20];for(int j=0;j<k;j++){pp[j]=priv[j]&~v;assert(pp[j]);}pp[k]=U&v;assert(pp[k]);ans+=dfs(U&~v,A,k+1,pp);}
  return ans;
 }
 int score(u32 F){
  u32 a[16];for(int i=0;i<16;i++){a[i]=falsemask[i]&F;if(!a[i])return 0;}
  ne=0;for(int i=0;i<16;i++){bool keep=true;for(int j=0;j<16;j++)if(i!=j&&(a[j]&a[i])==a[j]&&(a[j]!=a[i]||j<i)){keep=false;break;}if(keep)edges[ne++]=a[i];}
  memset(cc,0,sizeof(cc));for(int j=0;j<ne;j++)for(u32 a=edges[j];a;a&=a-1)cc[__builtin_ctz(a)]|=1u<<j;
  return dfs((1u<<ne)-1,F,0,nullptr);
 }
};
vector<array<int,24>> stabilizer(int a,int b){
 vector<array<int,24>> ret;int p[]={0,1,2,3};auto type=[&](int i){return i<a?0:i<a+b?1:2;};
 do{bool ok=true;for(int i=0;i<4;i++)if(type(i)!=type(p[i]))ok=false;if(!ok)continue;
  for(int s=0;s<16;s++){bool ok2=true;for(int i=a;i<a+b;i++)if((s>>i)&1)ok2=false;if(!ok2)continue;
   array<int,24> perm;for(int i=8;i<32;i++){auto[x,y]=clauses[i];int u=2*p[x/2]+((x&1)^((s>>(x/2))&1));int v=2*p[y/2]+((y&1)^((s>>(y/2))&1));perm[i-8]=cmap[u][v]-8;assert(0<=perm[i-8]&&perm[i-8]<24);}ret.push_back(perm);
  }
 }while(next_permutation(p,p+4));
 return ret;
}
int main(int argc,char**argv){
 init();if(argc==1){Search S;u32 f=0;for(int i=8;i<32;i++)f|=1u<<i;for(auto p:{pair{0,2},pair{0,3},pair{1,4},pair{1,5}})f^=1u<<cmap[p.first][p.second];assert(S.score(f)==577);cout<<"577 nodes "<<S.nodes<<endl;return 0;}
 int a=atoi(argv[1]),b=atoi(argv[2]);assert(a>=0&&b>=0&&a+b<=4);int k=20-2*a-b;u32 U=0;for(int i=0;i<a;i++)U|=3u<<(2*i);for(int i=a;i<a+b;i++)U|=1u<<(2*i);
 auto group=stabilizer(a,b);vector<bool> vis(1u<<24);vector<u32> reps;uint64_t cnt=0;
 for(u32 f=(1u<<k)-1;f<(1u<<24);){
  cnt++;if(!vis[f]){reps.push_back(U|(f<<8));for(auto& p:group){u32 g=0;for(u32 x=f;x;x&=x-1)g|=1u<<p[__builtin_ctz(x)];vis[g]=true;}}
  u32 c=f&-f,r=f+c;f=(((r^f)>>2)/c)|r;
 }
 cout<<"TYPE "<<a<<","<<b<<" raw "<<cnt<<" group "<<group.size()<<" reps "<<reps.size()<<endl;
 int start=argc>3?atoi(argv[3]):0,end=argc>4?min((int)reps.size(),atoi(argv[4])):reps.size();int mx=-1;uint64_t nmax=0,allnodes=0;u32 best=0;
 #pragma omp parallel
 {Search S;int localmax=-1;uint64_t localnum=0;u32 localbest=0;
 #pragma omp for schedule(dynamic,64)
 for(int i=start;i<end;i++){int v=S.score(reps[i]);if(v>localmax){localmax=v;localnum=1;localbest=reps[i];}else if(v==localmax)localnum++;}
 #pragma omp critical
 {allnodes+=S.nodes;if(localmax>mx){mx=localmax;nmax=localnum;best=localbest;}else if(localmax==mx){nmax+=localnum;best=min(best,localbest);}}
 }
 cout<<"RANGE "<<start<<" "<<end<<" max "<<mx<<" numorbits "<<nmax<<" mask "<<hex<<best<<dec<<" nodes "<<allnodes<<endl;
}
