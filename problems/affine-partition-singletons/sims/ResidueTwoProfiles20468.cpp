#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;
using A=array<int,17>;
const int P=17,D=6;
int pw[17][17];
int norm(int x){x%=17;return x<0?x+17:x;}
struct Entry{uint32_t key;uint64_t code;};
uint32_t key(int total, const array<int,D>&m){uint32_t k=total;for(int z:m)k=k*17+z;return k;}
void decode(uint64_t c, const vector<int>&xs,A &a){for(int x:xs){a[x]=c&31;c>>=5;}}
void gen(const vector<int>&xs,int pos,int left,int total,array<int,D> m,uint64_t code,int maxval,vector<Entry>&out){
 if(pos==(int)xs.size()){out.push_back({key(total,m),code});return;}
 int x=xs[pos];
 for(int v=0;v<=min(maxval,left);v++){
  gen(xs,pos+1,left-v,total+v,m,code|(uint64_t(v)<<(5*pos)),maxval,out);
  for(int j=0;j<D;j++)m[j]=norm(m[j]+pw[x][j+1]);
 }
}
void run(const char*label,A fixed,const array<int,D>&target,int mass,int maxval,int output,int expected){
 vector<int> xs;int base=0;array<int,D> goal=target;
 for(int i=0;i<17;i++)if(fixed[i]==0)xs.push_back(i);else{
  base+=fixed[i];for(int j=0;j<D;j++)goal[j]=norm(goal[j]-fixed[i]*pw[i][j+1]);
 }
 int N=mass-base;vector<int> X(xs.begin(),xs.begin()+xs.size()/2),Y(xs.begin()+xs.size()/2,xs.end());
 vector<Entry>L,R;gen(X,0,N,0,{},0,maxval,L);gen(Y,0,N,0,{},0,maxval,R);
 sort(L.begin(),L.end(),[](auto&a,auto&b){return a.key<b.key;});
 for(Entry &e:R){uint32_t k=e.key;array<int,D> m{};for(int j=D-1;j>=0;j--){m[j]=norm(goal[j]-int(k%17));k/=17;}e.key=key(N-int(k),m);}
 sort(R.begin(),R.end(),[](auto&a,auto&b){return a.key<b.key;});
 size_t i=0,j=0;map<pair<int,int>,int> counts;int n=0,mincost=999;
 while(i<L.size()&&j<R.size()){
  if(L[i].key<R[j].key){i++;continue;}if(L[i].key>R[j].key){j++;continue;}
  size_t ii=i+1,jj=j+1;while(ii<L.size()&&L[ii].key==L[i].key)ii++;while(jj<R.size()&&R[jj].key==R[j].key)jj++;
  for(size_t u=i;u<ii;u++)for(size_t v=j;v<jj;v++){
   A a=fixed;decode(L[u].code,X,a);decode(R[v].code,Y,a);int sum=0,cost=0;for(int z:a){sum+=z;cost+=z*(z-1)/2;}assert(sum==mass);int deg=0;for(int d=1;d<=16;d++){int s=0;for(int x=0;x<17;x++)s+=a[x]*pw[x][16-d];if(norm(s))deg=d;}
   for(int j0=0;j0<D;j0++){int s=0;for(int x=0;x<17;x++)s+=a[x]*pw[x][j0+1];assert(norm(s)==target[j0]);}
   counts[{deg,cost}]++;n++;mincost=min(mincost,cost);
   if(output){printf("%s %d %d",label,deg,cost);for(int z:a)printf(" %d",z);puts("");}
  }
  i=ii;j=jj;
 }
 fprintf(stderr,"%s half=%zu,%zu n=%d mincost=%d hist:",label,L.size(),R.size(),n,mincost);for(auto [dc,k]:counts)fprintf(stderr," (%d,%d)=%d",dc.first,dc.second,k);fputc('\n',stderr);assert(n==expected);
}
// Exhaust all coefficient tuples of exact degrees 1..4. Minimal signed mass
// is obtained by replacing at most two residues 16 by -1, or one 15 by -2.
void small_degrees(){
 int c[5]{};int expected[]={0,119,85,68,51};
 for(int d=1;d<=4;d++){
  int best=999;long long n=0;
  int N=1;for(int j=0;j<=d;j++)N*=17;
  for(int m=N/17;m<N;m++){
   int z=m;for(int j=0;j<=d;j++){c[j]=z%17;z/=17;}
   int sum=0,a=0,b=0;for(int x=0;x<17;x++){int y=0;for(int j=0;j<=d;j++)y+=pw[x][j]*c[j];y%=17;sum+=y;a+=(y==16);b+=(y==15);}
   int neg=min(2,a);if(!neg&&b)neg=1;best=min(best,sum-17*neg);++n;
  }
  assert(best==expected[d]);fprintf(stderr,"degree %d: %lld polys, min %d\n",d,n,best);
 }
}
int main(int argc,char**argv){for(int x=0;x<17;x++){pw[x][0]=1;for(int j=1;j<=16;j++)pw[x][j]=pw[x][j-1]*x%17;}
 small_degrees();array<int,D> zero{};A fix{};
 run("ordinary",fix,zero,17,16,1,69);
 fix[0]=-1;run("minus1",fix,zero,17,16,1,48);
 fix[0]=-2;run("minus2",fix,zero,17,16,1,48);
 fix[0]=-1;fix[1]=-1;run("minus11",fix,zero,17,16,1,28);
 fix={};array<int,D> tar{};int h=3;for(int j=1;j<=D;j++)if(j%2==0)tar[j-1]=2*pw[h][j/2]%17;
 run("nonsquare",fix,tar,19,19,1,167);
}
