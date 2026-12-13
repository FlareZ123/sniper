// Exhaustive literal open-side census, terminals 0 and 1, each with
// one external incidence and odd full degree, equal B, B sum and
// proper-color sum zero, joined opposite proper middles, rigid groups.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <utility>
using namespace std;
using U=unsigned;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
int N; U adj[8], H[8], deg[8], odd;
U flood(U seed,U allowed,U* A){U reached=seed,pending=seed;while(pending){int v=first(pending);pending&=pending-1;U p=A[v]&allowed&~reached;reached|=p;pending|=p;}return reached;}
bool props(){
 U all=(1u<<N)-1;
 odd=3;
 int B=0;
 for(int i=0;i<N;i++){deg[i]=pc(adj[i])+(i<2);if(deg[i]<1)return false;if(i<2&&!(deg[i]&1))return false;if(deg[i]&1)odd|=1u<<i;B^=(deg[i]>>1)&1;}
 if(B||((deg[0]^deg[1])&2))return false;
 if(flood(1,all,adj)!=all)return false;
 for(int i=0;i<N;i++)H[i]=adj[i]&((odd>>i&1)?odd:~odd);
 U seen=0,col=0;int C=0;bool joined=false;
 for(int v=0;v<N;v++)if(!(seen>>v&1)){
  U part=1u<<v,fr=part,a=part,b=0;bool flip=false;
  while(fr){U newfr=0;for(U s=fr;s;s&=s-1)newfr|=H[first(s)];if(newfr&(flip?b:a))return false;newfr&=~part;part|=newfr;if(flip)a|=newfr;else b|=newfr;fr=newfr;flip=!flip;}
  if(pc(part)&1)return false;
  C^=pc(b)&1;col|=b;seen|=part;
  if((part&3)==3)joined=true;
 }
 if(C||!joined||pc(col&3)!=1)return false;
 // Every component after deleting either terminal has exactly two
 // terminal incidences: necessary for a rigid distinct terminal.
 for(int v=0;v<2;v++){
  U rem=all^(1u<<v);
  while(rem){U part=flood(rem&-rem,rem,adj);rem^=part;if(pc(part&adj[v])!=2)return false;}
 }
 return true;
}
bool label(){
 vector<pair<int,int>> edges;
 for(int i=0;i<N;i++)for(U a=adj[i]&~((1u<<(i+1))-1);a;a&=a-1)edges.emplace_back(i,first(a));
 // Enumerate all internal bits via Gray code, external bits (0,1).
 U red[8]={0,1,0,0,0,0,0,0};
 U max=1u<<edges.size();
 for(U m=0;m<max;m++){
  if(m){int e=first(m);auto [v,w]=edges[e];int s=((m^(m>>1))>>e&1)?1:-1;red[v]+=s;red[w]+=s;}
  bool ok=true;U R[8];for(int i=0;i<N;i++)R[i]=((deg[i]>>1)+red[i])&3;
  for(int i=0;i<N&&ok;i++)for(U a=H[i]&~((1u<<(i+1))-1);a;a&=a-1)if(R[i]==R[first(a)]){ok=false;break;}
  if(ok)return true;
 }
 return false;
}
void run(int n){
 N=n;int k=n-2;U z=1u<<k;
 vector<pair<int,int>> pairs;for(int i=2;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);
 uint64_t passed=0,failed=0,admitted=0,tests=0;
 for(U m=0;m<(1u<<pairs.size());m++){
  U inner[8]={};for(U s=m;s;s&=s-1){auto [i,j]=pairs[first(s)];inner[i]|=1u<<j;inner[j]|=1u<<i;}
  for(U a=1;a<z;a++)for(U b=1;b<z;b++){
   if((pc(a)^pc(b))&1)continue;
   U t=pc(a)&1; // both terminals have even internal degree
   if(pc(a)+t<2||pc(b)+t<2||(((pc(a)+t)^(pc(b)+t))&2))continue;
   for(int i=2;i<n;i++)adj[i]=inner[i]|(a>>(i-2)&1)|((b>>(i-2)&1)<<1);
   adj[0]=(a<<2)|(t<<1);adj[1]=(b<<2)|t;
   tests++;
   if(!props())continue;
   admitted++;
   if(label())passed++;else{
    failed++;if(failed<=10){printf("FAIL n=%d adj=",n);for(int i=0;i<n;i++)printf(" %x",adj[i]);puts("");fflush(stdout);}
   }
  }
 }
 printf("n=%d candidates=%llu admitted=%llu pass=%llu fail=%llu\n",n,(unsigned long long)tests,(unsigned long long)admitted,(unsigned long long)passed,(unsigned long long)failed);fflush(stdout);
 if(failed)exit(1);
}
int main(){for(int n:{2,4,6,8})run(n);}
