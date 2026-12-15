#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <set>
using namespace std;
using U=uint32_t;
const U ALL=(1u<<27)-1;
int add[27][27], neg[27]; U tr[27][27];
int btype[9]={3,5,7,8,10,12,14,16,17};
int sx[512]; vector<int> blocks; vector<array<int,7>> perms;
U trans(U s,int t){U ans=0;while(s){int x=__builtin_ctz(s);s&=s-1;ans|=1u<<add[x][t];}return ans;}
U minussets(U s,U t){U ans=0;while(s){int x=__builtin_ctz(s);s&=s-1;U v=t;while(v){int y=__builtin_ctz(v);v&=v-1;ans|=1u<<neg[add[x][y]];}}return ans;}
int sumq(const vector<int>& a){int s=0;for(int x:a)s=add[s][x];return s;}
int sumMask(const array<int,9>& a,int mask){int s=0;for(int i=0;i<9;++i)if(mask>>i&1)s=add[s][a[i]];return s;}
struct Choice{int g,x,y;};
struct Stats{long long assignments=0,single=0,arc=0,solutions=0,leaves=0,nodes=0;};
vector<int> E;
U sig[32],holes[32][32];
vector<Choice> dom[5];
Choice sel[5];
int xors[32]; U ss[32]; array<int,9> currentC;
// For selected mask I, ss[I] is the set of sums of one endpoint per pair, xors[I] their binary sum.
bool dfs(int depth,int chosen,const array<int,5>& order,Stats& st){
 if(depth==5){++st.leaves;cout<<"LIFT ";for(int x:currentC)cout<<x<<" ";for(int i=0;i<5;i++)cout<<sel[i].g<<" "<<sel[i].x<<" "<<sel[i].y<<" ";cout<<"\n";return true;}
 int i=order[depth];bool any=false;
 for(auto c:dom[i]){++st.nodes;bool ok=true;
  for(int m=chosen;;m=(m-1)&chosen){int n=m|(1<<i);xors[n]=xors[m]^c.g;ss[n]=trans(ss[m],c.x)|trans(ss[m],c.y);if(ss[n]&~holes[n][xors[n]]){ok=false;break;}if(!m)break;}
  if(!ok)continue;sel[i]=c;
  if(dfs(depth+1,chosen|(1<<i),order,st))any=true;
 }
 return any;
}
bool compatible(int i,Choice a,int j,Choice b){U s=0;for(int x:{a.x,a.y})for(int y:{b.x,b.y})s|=1u<<add[x][y];return (s&~holes[(1<<i)|(1<<j)][a.g^b.g])==0;}
bool check(const array<int,9>& C,Stats& st){
 ++st.assignments;currentC=C;
 fill(begin(sig),end(sig),0);int sums[512]={0};for(int m=0;m<512;m++){if(m){int i=__builtin_ctz((U)m);sums[m]=add[sums[m&(m-1)]][C[i]];}sig[sx[m]]|=1u<<sums[m];}
 // only populate single holes until all single domains nonempty.
 auto calc=[&](int mask){U subset=1;for(int j=0;j<5;j++)if(!(mask>>j&1))subset|=trans(subset,E[j]);for(int g=0;g<32;g++)holes[mask][g]=ALL^minussets(sig[g],subset);};
 for(int i=0;i<5;i++){calc(1<<i);dom[i].clear();for(int g=1;g<32;g++)if(!((0xaa55u>>g)&1)){U allow=holes[1<<i][g];for(int x=0;x<27;x++){int y=add[E[i]][neg[x]];if(x<=y&&(allow>>x&1)&&(allow>>y&1))dom[i].push_back({g,x,y});}}if(dom[i].empty())return false;}
 ++st.single;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)calc((1<<i)|(1<<j));
 bool changed=true;while(changed){changed=false;for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j){auto& a=dom[i];auto& b=dom[j];auto it=remove_if(a.begin(),a.end(),[&](Choice x){return none_of(b.begin(),b.end(),[&](Choice y){return compatible(i,x,j,y);});});if(it!=a.end()){changed=true;a.erase(it,a.end());if(a.empty())return false;}}}
 ++st.arc;
 for(int m=1;m<32;m++)if(__builtin_popcount((U)m)>=3)calc(m);
 array<int,5> order={0,1,2,3,4};sort(order.begin(),order.end(),[](int a,int b){return dom[a].size()<dom[b].size();});xors[0]=0;ss[0]=1;
 if(!dfs(0,0,order,st))return false;
 ++st.solutions;
 cout<<"PROJECTED ATOM C=";for(int x:C)cout<<x<<",";cout<<" pairs=";for(int i=0;i<5;i++)cout<<"("<<sel[i].g<<","<<sel[i].x<<","<<sel[i].y<<")";cout<<"\n";return true;
}
int main(){for(int a=0;a<27;a++)for(int b=0;b<27;b++){int s=0,p=1;for(int i=0;i<3;i++){s+=((a/p%3+b/p%3)%3)*p;p*=3;}add[a][b]=s;if(!s)neg[a]=b;}
 for(int m=0;m<512;m++){for(int i=0;i<9;i++)if(m>>i&1)sx[m]^=btype[i];if(m<128&&!sx[m]&&__builtin_popcount((U)m)==4)blocks.push_back(m);}assert(blocks.size()==7);
 // GL(3,2) acts on the 7 nonzero W coordinates; use any ordered basis of W to identify with integers 1..7.
 int w[8]={0,2,4,6,9,11,13,15}; // h=1, W = span(2,4,9)
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(a!=b)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b)){
  int map[7];for(int i=0;i<7;i++){int wi=btype[i]^1;int z=find(w,w+8,wi)-w;assert(z>0&&z<8);int zz=(z&1?a:0)^(z&2?b:0)^(z&4?c:0);map[i]=find(btype,btype+7,w[zz]^1)-btype;assert(map[i]<7);}
  array<int,7> pm{};for(int j=0;j<7;j++){int m=0;for(int i=0;i<7;i++)if(blocks[j]>>i&1)m|=1<<map[i];pm[j]=find(blocks.begin(),blocks.end(),m)-blocks.begin();assert(pm[j]<7);}perms.push_back(pm);
 }assert(perms.size()==168);
 for(int i=0;i<7;i++)for(int j=0;j<7;j++){int s=0;for(int k=0;k<7;k++)if(blocks[i]>>k&1)s+=(blocks[j]>>k&1)?1:2;assert(s%3==(i==j));}
 for(vector<int> e: {vector<int>{1,3,4,9,10},vector<int>{1,3,4,9,13}}){E=e;U s=1;for(int x:E){assert(!(s>>neg[x]&1));s|=trans(s,x);}vector<int> H;for(int x=0;x<27;x++)if(!(s>>neg[x]&1))H.push_back(x);assert(H.size()==4);Stats st;int reps=0;int tot=neg[sumq(E)];
  for(int idx=0;idx<(1<<14);idx++){
   array<int,7> bs;for(int i=0;i<7;i++)bs[i]=idx>>(2*i)&3;
   bool canon=true;for(auto p:perms){array<int,7> t;for(int i=0;i<7;i++)t[p[i]]=bs[i];if(t<bs){canon=false;break;}}if(!canon)continue;++reps;
   array<int,9>C{};for(int k=0;k<7;k++)for(int j=0;j<7;j++){int v=H[bs[j]];if(!(blocks[j]>>k&1))v=neg[v];C[k]=add[C[k]][v];}
   for(int j=0;j<7;j++)assert(sumMask(C,blocks[j])==H[bs[j]]);
   int outer=tot;for(int i=0;i<7;i++)outer=add[outer][neg[C[i]]];
   for(int x=0;x<27;x++){int y=add[outer][neg[x]];if(x>y)continue;C[7]=x;C[8]=y;check(C,st);}
  }
  cout<<"TYPE ";for(int x:E)cout<<x<<",";cout<<" reps="<<reps<<" assignments="<<st.assignments<<" single="<<st.single<<" arc="<<st.arc<<" solutions="<<st.solutions<<" leaves="<<st.leaves<<" nodes="<<st.nodes<<"\n";
 }
}
