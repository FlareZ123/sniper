#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <chrono>
#include <omp.h>
using U=uint64_t;using Arr=std::array<int,4>;constexpr int p=17;constexpr int target=13;
int inv(int t){for(int i=1;i<17;i++)if(i*t%17==1)return i;abort();}
unsigned translate(unsigned a,int t){return ((a<<t)|(a>>(17-t)))&((1u<<17)-1);}
unsigned scale(unsigned a,int s){unsigned r=0;for(int i=0;i<17;i++)if(a>>i&1)r|=1u<<(i*s%17);return r;}
Arr arr(unsigned a){Arr r{};int j=0;for(int i=0;i<17;i++)if(a>>i&1)r[j++]=i;return r;}
std::vector<Arr> ts,as;
const int times[17][5]={ {2,3,4,5,7},{2,3,5,6,7},{2,3,4,5,6},{2,3,4,6,7},{3,4,5,6,8},{2,3,5,6,8},{2,4,5,6,8},{2,3,4,5,8},{2,3,5,8,10},{2,3,5,6,9},{3,4,5,7,8},{2,3,4,7,8},{3,4,5,6,9},{2,3,5,7,8},{2,3,4,6,10},{2,4,6,7,8},{2,5,6,8,9}};
struct Search{
 U f[5][17]{};int best=0;U witness=0;uint64_t nodes=0; int firstbest=0;
 struct Row{int n;U m;};
 static bool cmp(Row a,Row b){return a.n>b.n;}
 bool dfs(U m,int active){
  ++nodes;int sz=__builtin_popcountll(m);if(sz<target)return false;
  if(!active){best=sz;witness=m;return true;}
  int use=-1,score=100,ct=0;Row r[17];
  for(int d=0;d<5;d++)if(active>>d&1){
    int a=0,b=0,c=0,e=0,n=0;Row rr[17];
    for(int j=0;j<17;j++){
      U z=m&f[d][j]; if(!z)continue;
      int v=__builtin_popcountll(z);rr[n++]={v,z};
      if(v>a){e=c;c=b;b=a;a=v;}else if(v>b){e=c;c=b;b=v;}else if(v>c){e=c;c=v;}else if(v>e)e=v;
    }
    if(n<=4){active^=1<<d;continue;}
    int sum=a+b+c+e;if(sum<target)return false;
    if(sum<score){score=sum;use=d;ct=n;std::copy(rr,rr+n,r);}
  }
  if(!active){best=sz;witness=m;return true;}
  if(use<0)abort();
  std::sort(r,r+ct,cmp);active^=1<<use;
  for(int i=0;i+3<ct;i++){
    if(r[i].n+r[i+1].n+r[i+2].n+r[i+3].n<target)break;
    for(int j=i+1;j+2<ct;j++){
      if(r[i].n+r[j].n+r[j+1].n+r[j+2].n<target)break;
      for(int k=j+1;k+1<ct;k++){
        int s=r[i].n+r[j].n+r[k].n;if(s+r[k+1].n<target)break;
        U z=r[i].m|r[j].m|r[k].m;
        for(int l=k+1;l<ct;l++){
          if(s+r[l].n<target)break;
          if(dfs(z|r[l].m,active))return true;
        }
      }
    }
  }
  return false;
 }
 Search(Arr A,Arr B,Arr C,int orb){
  for(int d=0;d<5;d++){
    int t=times[orb][d],x=(18-t)%17,y=t,z=t*(t-1)%17;
    for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)f[d][(A[i]*x+B[j]*y+C[k]*z)%17]|=1ull<<(i*16+j*4+k);
  }
 }
};
int main(int argc,char**argv){
 for(unsigned a=0;a<1u<<17;a++)if(__builtin_popcount(a)==4){bool t=true;for(int j=1;j<17;j++)if(translate(a,j)<a){t=false;break;}if(!t)continue;ts.push_back(arr(a));bool b=true;for(int s=2;s<17&&b;s++){unsigned r=scale(a,s);for(int j=0;j<17;j++)if(translate(r,j)<a){b=false;break;}}if(b)as.push_back(arr(a));}
 printf("sets %zu %zu\n",ts.size(),as.size());fflush(stdout); if(ts.size()!=140||as.size()!=11)abort();
 int orb=atoi(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);hi=std::min(hi,11*140*140);uint64_t nodes=0,ok=0;int maxw=0;auto start=std::chrono::steady_clock::now();
 #pragma omp parallel for reduction(+:nodes,ok) reduction(max:maxw) schedule(dynamic,32)
 for(int x=lo;x<hi;x++){
  Arr A=as[x/(140*140)],B=ts[(x/140)%140],C=ts[x%140];Search s(A,B,C,orb);
  if(s.dfs(~0ull,31)){
    ++ok;maxw=std::max(maxw,s.best);
    if(ok==1){
      #pragma omp critical
      {printf("WITNESS orb=%d grid=%d size=%d mask=%llx A=%d,%d,%d,%d B=%d,%d,%d,%d C=%d,%d,%d,%d\n",orb,x,s.best,(unsigned long long)s.witness,A[0],A[1],A[2],A[3],B[0],B[1],B[2],B[3],C[0],C[1],C[2],C[3]);fflush(stdout);}
    }
  }nodes+=s.nodes;
 }
 double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
 printf("orb=%d range=[%d,%d) found=%llu max=%d nodes=%llu sec=%.3f\n",orb,lo,hi,(unsigned long long)ok,maxw,(unsigned long long)nodes,sec);
}
