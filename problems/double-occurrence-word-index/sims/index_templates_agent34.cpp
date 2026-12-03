#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std;
// A template consists of b pairs of slots. Type 0=singleton, 1=parallel, 2=reversed.
// This enumerates each perfect matching of ordered slots exactly once.
struct Counter {
  int b,N,target; int mate[14], pid[14], kind[7];
  uint16_t full;
  int candidates[7][2], nc=0;
  uint64_t count[8][8]{}, all=0, maximal=0;
  int first(int m){return __builtin_ctz((unsigned)m);}
  bool join(int i,int j,int alive){
    int p=mate[i],q=mate[j]; if(p==j)return false;
    int a=kind[pid[i]],c=kind[pid[j]];
    if(p<q){if(a==2||c==2)return false;}
    else{if(a==1||c==1)return false; int t=p;p=q;q=t;}
    return !(alive & (((1<<q)-1)^((1<<(p+1))-1)));
  }
  int blocks(int alive, uint16_t *removals){
    if(!alive)return 0;
    uint16_t cc[14]; int pos[14],n=0;
    int x=alive,i=first(x);x &= x-1; int mask=1<<i;
    while(x){int j=first(x);x&=x-1;if(!join(i,j,alive)){cc[n++]=mask;mask=0;}mask|=1<<j;i=j;}
    cc[n++]=mask;
    if(!removals)return n/2;
    for(int k=0;k<n;k++){int s=cc[k];while(s){int j=first(s);s&=s-1;pos[j]=k;}}
    int r=0;for(int k=0;k<n;k++){int q=pos[mate[first(cc[k])]];assert(q!=k);if(k<q)removals[r++]=cc[k]|cc[q];}
    assert(n==2*r);return r;
  }
  bool atmost(int alive,int k){
    if(!alive)return true;
    if(k==0)return false;
    uint16_t removals[7];int z=blocks(alive,k==1?nullptr:removals);
    if(z>3*k-2)return false;
    if(z<=k)return true;
    for(int j=0;j<z;j++)if(atmost(alive^removals[j],k-1))return true;
    return false;
  }
  void typed(int q,int l){
    if(q==b){++all;
      if(b==7){
        bool possible=false;for(int a=0;a<nc;a++){int i=candidates[a][0],j=candidates[a][1];int alive=full^((1<<i)|(1<<j));if(join(i-1,i+1,alive)&&join(j-1,j+1,alive)){possible=true;break;}}
        if(!possible)return;
      }
      for(int i=0;i<N-1;i++)if(join(i,i+1,full))return;
      ++maximal;
      if(b==7){for(int a=0;a<nc;a++){int i=candidates[a][0],j=candidates[a][1],alive=full^((1<<i)|(1<<j));if(join(i-1,i+1,alive)&&join(j-1,j+1,alive)&&atmost(alive,2)){++count[b][l];break;}}}
      else if(atmost(full,target)&&!atmost(full,target-1))++count[b][l];
      return;
    }
    for(int t=0;t<3;t++){kind[q]=t;typed(q+1,l+(t!=0));}
  }
  void matching(int left,int q){
    if(!left){
      if(b==7){nc=0;for(int i=1;i<N-1;i++){int j=mate[i];if(j<i+2||j>=N-1)continue;
        if(abs(mate[i-1]-mate[i+1])!=1||abs(mate[j-1]-mate[j+1])!=1)continue;
        candidates[nc][0]=i;candidates[nc++][1]=j;
      }
      if(!nc){all+=2187;return;}
      }
      typed(0,0);return;}
    int i=first(left);left^=1<<i;
    int x=left;while(x){int j=first(x);x&=x-1;
      mate[i]=j;mate[j]=i;pid[i]=pid[j]=q;
      matching(left^(1<<j),q+1);
    }
  }
  void run(int t,int maxb){target=t;
    for(b=1;b<=maxb;b++){N=2*b;full=(1<<N)-1;all=maximal=0;matching(full,0);
      cout<<"k="<<t<<" b="<<b<<" all="<<all<<" maximal_after_prefilter="<<maximal<<" counts:";for(int l=0;l<=b;l++)cout<<" "<<count[b][l];cout<<endl;}
  }
};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):3;assert(k>=1&&k<=3);Counter c;c.run(k,3*k-2);}
