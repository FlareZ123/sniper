#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 int m=atoi(argv[1]);assert(7<=m&&m<=13);
 vector<int> support(1<<m,0);
 for(int mask=1;mask<(1<<m);mask++){
   int k=__builtin_popcount((unsigned)mask);
   if(k!=2&&k!=4&&k!=8)continue;
   int allowed=(1<<(m+1))-1;bool ok=true;
   for(int j=0;j<m;j++)if(mask>>j&1){
     if(j+1>=m || !(mask>>(j+1)&1)){ok=false;break;}
     allowed &= ~(1<<(j+1));j++;
   }
   if(ok)support[mask]=allowed;
 }
 vector<int>b(m);iota(b.begin(),b.end(),0);
 U total=0,kept=0,perms_kept=0;
 int allx=(1<<(m+1))-1;
 do{
   if(b.front()>b.back())continue;
   bool skip=false;
   for(int j=0;j<m;j++){
     int d=m-1-b[m-1-j];if(b[j]!=d){skip=b[j]>d;break;}
   }
   if(skip)continue;
   int avoid=0;
   int es[20];for(int j=0;j<m-1;j++){
     es[j]=(1<<b[j])|(1<<b[j+1]);
     avoid|=support[es[j]];
   }
   if(avoid!=allx)for(int j=0;j<m-1&&avoid!=allx;j++)for(int k=j+2;k<m-1&&avoid!=allx;k++){
     int mask=es[j]|es[k];avoid|=support[mask];
     for(int l=k+2;l<m-1&&avoid!=allx;l++)for(int t=l+2;t<m-1&&avoid!=allx;t++)
       avoid|=support[mask|es[l]|es[t]];
   }
   total+=m+1;
   if(avoid!=allx){
     int alive=allx^avoid;kept+=__builtin_popcount((unsigned)alive);perms_kept++;
     if(argc>2){printf("%d ",alive);for(int x:b)printf("%d ",x);puts("");}
   }
 }while(next_permutation(b.begin(),b.end()));
 fprintf(stderr,"m=%d total=%llu kept=%llu perms=%llu\n",m,(unsigned long long)total,(unsigned long long)kept,(unsigned long long)perms_kept);
}
