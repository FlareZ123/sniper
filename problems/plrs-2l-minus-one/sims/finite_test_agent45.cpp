// Exact exhaustive coverage for L=2..10. See manuscript section 6.
#include <cstdio>
#include <algorithm>
#include <cstdlib>
using namespace std;
using I=__int128;
int L,c[40],best;
long long H[40],total_cases,pass,cyc,unresolved;
void check(){
 total_cases++; long long B[256]={0},tot=0;
 for(int j=0;j<L;j++){B[j]=1+tot-H[j];tot+=H[j];}
 long long C=0;for(int i=1;i<=L;i++)C+=c[i];
 long long T=C-L-1;if(T<=0){pass++;return;}
 int pos=0;for(int j=0;j<L;j++)pos=(B[j]>0)?pos+1:0;
 for(int j=L;j<16*L;j++){
  I t=-T;for(int i=1;i<=L;i++)t+=I(c[i])*B[j-i];
  if(t<0){
   if(j>=2*L-1){printf("COUNTER L=%d first fail=%d c=",L,j+1);for(int i=1;i<=L;i++)printf(" %d",c[i]);printf("\nB=");for(int i=0;i<j;i++)printf(" %lld",B[i]);printf("\n");fflush(stdout);exit(2);}
   best=max(best,j+1);return;
  }
  if(t>1000000000000000000LL){fprintf(stderr,"overflow %d\n",j);exit(1);}
  B[j]=(long long)t;pos=B[j]>0?pos+1:0;if(pos>=L){pass++;return;}
  if(j>=2*L-1)for(int k=L-1;k<j;k++){
   bool ok=true;for(int z=0;z<L;z++)if(B[k-z]!=B[j-z]){ok=false;break;}
   if(ok){cyc++;pass++;return;}
  }
 }
 unresolved++;
}
void go(int j,long long s){
 long long base=(j<L);for(int i=1;i<j;i++)base+=c[i]*H[j-i];
 long long mx=1+s-base;
 for(int x=(j==1||j==L)?1:0;x<=mx;x++){
  c[j]=x;if(j==L)check();else{H[j]=base+x;go(j+1,s+H[j]);}
 }
}
int main(int argc,char**argv){
 if(argc!=2||atoi(argv[1])<2||atoi(argv[1])>10)return 1;
 for(L=2;L<=atoi(argv[1]);L++){
  H[0]=1;total_cases=pass=cyc=unresolved=best=0;go(1,1);
  printf("L=%d total_cases=%lld pass=%lld cycle=%lld unresolved=%lld maxfail=%d\n",L,total_cases,pass,cyc,unresolved,best);fflush(stdout);
  if(unresolved)return 3;
 }
}
