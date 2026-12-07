// Exact F2 obstruction for two-copy tetrahedral Dowker collars.
#include <bits/stdc++.h>
using namespace std;
using u64=uint64_t;
int rows[65536][4],cols[65536][4],pm[65536][4],pop[65536];
vector<int> by[17];
int edges[8][8], tr[56], triid[256], mapA[8],mapB[8];
int main(int argc,char**argv){
 int budget=argc>1?atoi(argv[1]):11;
 assert(budget>=0 && budget<=12);
 for(int x=0;x<65536;x++){pop[x]=__builtin_popcount(x); bool good=true;for(int i=0;i<4;i++){rows[x][i]=(x>>(4*i))&15;int c=0;for(int j=0;j<4;j++)c|=((x>>(4*j+i))&1)<<j;cols[x][i]=c;if(c==15)good=false;pm[x][i]=__builtin_ctz(15^c|16);}if(good)by[pop[x]].push_back(x);}
 int e=0,t=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){edges[i][j]=e++;for(int k=j+1;k<8;k++){tr[t]=(1<<i)|(1<<j)|(1<<k);triid[tr[t]]=t;t++;}}
 long long checked=0,passed=0;int best=100,count=0;
 for(int a=0;a<=budget/2;a++)for(int b=a;b<=budget-a;b++)for(int p:by[a])for(int q:by[b]){
  checked++;
  for(int i=0;i<4;i++){mapA[i]=i;mapA[i+4]=pm[p][i];mapB[i]=pm[q][i];mapB[i+4]=i;}
  int ca=0,cb=0; u64 ts=0;
  // Coverage of every face is necessary for a nonzero projection in H2.
  for(int i=0;i<4;i++)for(int j=0;j<4;j++){
   int s=(rows[q][j]&(15^(1<<i)))|((rows[p][i]&(15^(1<<j)))<<4);
   if(__builtin_popcount(s)<3)continue;
   int x=0,y=0;for(int k=0;k<8;k++)if((s>>k)&1){x|=1<<mapA[k];y|=1<<mapB[k];}
   if(__builtin_popcount(x)==3)ca|=1<<i;
   if(__builtin_popcount(y)==3)cb|=1<<j;
  }
  if(ca!=15||cb!=15)continue;
  passed++;
  for(int i=0;i<4;i++)for(int j=0;j<4;j++){
   int s=(rows[q][j]&(15^(1<<i)))|((rows[p][i]&(15^(1<<j)))<<4);
   for(int sub=s;sub;sub=(sub-1)&s)if(__builtin_popcount(sub)==3)ts|=1ULL<<triid[sub];
  }
  u64 piv[28]={};int img=0;
  while(ts){int k=__builtin_ctzll(ts);ts&=ts-1;int s=tr[k];int i=__builtin_ctz(s);s&=s-1;int j=__builtin_ctz(s);s&=s-1;int l=__builtin_ctz(s);u64 z=(1ULL<<edges[i][j])|(1ULL<<edges[i][l])|(1ULL<<edges[j][l]);int x=(1<<mapA[i])|(1<<mapA[j])|(1<<mapA[l]);int y=(1<<mapB[i])|(1<<mapB[j])|(1<<mapB[l]);if(x==14)z|=1ULL<<28;if(y==14)z|=1ULL<<29;
   while(z&((1ULL<<28)-1)){int k=__builtin_ctzll(z);if(piv[k])z^=piv[k];else{piv[k]=z;z=0;break;}}
   if(z)img|=1<<(z>>28);
  }
  if((img&14)==8){if(a+b<best){best=a+b;count=0;}if(a+b==best)count++;}
 }
 cout<<"checked="<<checked<<" passed="<<passed<<" best="<<best<<" count="<<count<<"\n";
}
