#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
int CAP, INF;
struct P{int a,b,c,cost;};
struct Prof { vector<P> p; };
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):24, c=argc>2?atoi(argv[2]):8, sp=argc>3?atoi(argv[3]):11, w=argc>4?atoi(argv[4]):1, v=argc>5?atoi(argv[5]):1, maxL=argc>6?atoi(argv[6]):49; int wc=argc>7?atoi(argv[7]):1, ws=argc>8?atoi(argv[8]):1, rc=argc>9?atoi(argv[9]):0, rs=argc>10?atoi(argv[10]):0; const int WT=wc+2*ws; CAP=2*D+1; INF=CAP; assert(CAP<255); assert(3*c<=D&&2*sp<=D&&2*c+2*w<=D&&2*sp+w+v<=D&&w>0&&v>=0);
 array<array<int,3>,27> col{};array<array<int,3>,27> count{};int clique[27],match[27][27];
 for(int x=0;x<27;x++) { col[x]={x/9,x/3%3,x%3}; for(int i=0;i<3;i++)count[x][col[x][i]]+=(i==0?wc:ws); clique[x]=w*((col[x][0]!=col[x][1])+(col[x][0]!=col[x][2]))+v*(col[x][1]!=col[x][2]); }
 for(int x=0;x<27;x++)for(int y=0;y<27;y++)match[x][y]=c*(col[x][0]!=col[y][0])+sp*(col[x][1]!=col[y][1])+sp*(col[x][2]!=col[y][2]);
 vector<array<int,2>> pairs={{0,0},{0,1},{0,2},{1,1},{1,2},{2,2}};
 int pairid[3][3];for(int i=0;i<6;i++)pairid[pairs[i][0]][pairs[i][1]]=pairid[pairs[i][1]][pairs[i][0]]=i;
 vector<array<int,3>> roots={{0,0,0},{0,0,1},{0,1,1},{0,1,2},{1,1,1},{1,1,2}};
 vector<vector<unsigned char>> dp(6,vector<unsigned char>(27,INF));for(int i=0;i<6;i++)dp[i][3*pairs[i][0]+pairs[i][1]]=0;
 for(int L=1;L<=maxL;L++){
  const int oldN=WT*(L-1)+1,N=WT*L+1;array<Prof,6> pr;
  for(int p=0;p<6;p++){
   vector<unsigned char> next(N*N*27,INF);
   for(int a=0;a<oldN;a++)for(int b=0;b<oldN-a;b++)for(int x=0;x<27;x++){
    int v=dp[p][(a*oldN+b)*27+x];if(v>=CAP)continue;
    for(int y=0;y<27;y++){int cost=v+match[x][y]+clique[y];if(cost>=CAP)continue;
     auto &z=next[((a+count[y][0])*N+b+count[y][1])*27+y];z=min((int)z,cost);
    }
   }
   dp[p].swap(next);
   for(int a=0;a<N;a++)for(int b=0;b<N-a;b++){
    auto t=dp[p].begin()+(a*N+b)*27;int cost=*min_element(t,t+27);if(cost<CAP)pr[p].p.push_back({a,b,WT*L-a-b,cost});
   }
  }
  int best=INF,lim=(3*WT*L+rc+3*rs)/2;array<int,3> witness{};
  for(auto rt:roots){
   int ids[3]={pairid[rt[1]][rt[2]],pairid[rt[0]][rt[2]],pairid[rt[0]][rt[1]]};
   // Pairwise min convolution, with exact cost budget and each color cap.
   int rw[3]={rc,0,0};for(int z:rt)rw[z]+=rs;const int Q=2*WT*L+1;vector<unsigned char> comb(Q*Q,INF);
   for(auto x:pr[ids[0]].p)for(auto y:pr[ids[1]].p){int a=x.a+y.a,b=x.b+y.b,c=x.c+y.c,cost=x.cost+y.cost;if(cost>=best||max({a+rw[0],b+rw[1],c+rw[2]})>lim)continue;auto &z=comb[a*Q+b];z=min((int)z,cost);}
   for(int a=0;a<Q;a++)for(int b=0;b<Q-a;b++){
    int cost=comb[a*Q+b],c=2*WT*L-a-b;if(cost>=best)continue;
    for(auto z:pr[ids[2]].p)if(cost+z.cost<best&&max({a+z.a+rw[0],b+z.b+rw[1],c+z.c+rw[2]})<=lim){best=cost+z.cost;witness=rt;}
   }
  }
  cout<<"L="<<L<<" min_capped="<<best<<" profile_sizes=";for(auto &p:pr)cout<<p.p.size()<<",";cout<<" root="<<witness[0]<<witness[1]<<witness[2]<<endl;
  if(best==CAP){cout<<"FIRST_EXCLUSION_L="<<L<<endl;break;}
 }
}
