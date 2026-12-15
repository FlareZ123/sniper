#define TIELIB
#include "tie.cpp"
#include <cstring>
#include <chrono>
struct Bits{
 U r=0,c=0;
 bool empty()const{return !(r|c);}
 int size()const{return pc(r)+pc(c);}
 Bits operator&(Bits b)const{return {r&b.r,c&b.c};}
 Bits operator|(Bits b)const{return {r|b.r,c|b.c};}
 Bits operator-(Bits b)const{return {r&~b.r,c&~b.c};}
 int pop(){if(r){int i=first(r);r&=r-1;return i;}int i=first(c);c&=c-1;return i+64;}
 void add(int v){if(v<64)r|=U(1)<<v;else c|=U(1)<<(v-64);}
 void erase(int v){if(v<64)r&=~(U(1)<<v);else c&=~(U(1)<<(v-64));}
};
uint64_t nodes=0,leaves=0,exceptional=0,orbits=0,peels=0,scanned=0;
uint64_t sizes[64][64]{};uint64_t detSizes[15]{};
int threshold=13;
bool cover(int t,U selected){if(!t)return true;int low=t&-t;for(int u=t;u;u=(u-1)&t)if((u&low)&&(selected>>u&1)&&cover(t^u,selected))return true;return false;}
U atoms(U selected){U a=0;for(U u=selected;u;u&=u-1){int x=first(u);if(!cover(x,selected&~(U(1)<<x)))a|=U(1)<<x;}return a;}
struct Search:Tied{
 Bits adjac[128]{}; int coeff[2][64][6]{};int d2;
 explicit Search(U base):Tied(base){d2=det*det;for(int x=1;x<64;x++)for(int j=0;j<6;j++)for(int k=0;k<6;k++)if(x>>k&1){coeff[0][x][j]+=adj[k][j];coeff[1][x][j]+=adj[j][k];}}
 bool pairOK(int side,int x,int y)const{
  const int *old=side?ccodes:rcodes;
  for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
   int v=std::abs(coeff[side][x][i]*coeff[side][y][j]-coeff[side][x][j]*coeff[side][y][i]);
   if(v>d2)return false;
   if(v!=d2)continue;
   int diff=pc((U)x)+pc((U)y)-pc((U)old[i])-pc((U)old[j]);
   if(diff>0)return false;if(diff<0)continue;
   U m=0;if(!side)m=(rows&~(U(1)<<old[i])&~(U(1)<<old[j]))|(U(1)<<x)|(U(1)<<y);
   else for(int k=0;k<6;k++){int z=(rcodes[k]&~((1<<i)|(1<<j)))|((x>>k&1)<<i)|((y>>k&1)<<j);m|=U(1)<<z;}
   assert(pc(m)==6);if(canon(m)>rows)return false;
  }
  return true;
 }
 void link(int a,int b){adjac[a].add(b);adjac[b].add(a);}
 Bits peel(Bits p){bool changed=true;int need=threshold-6;while(changed){changed=false;Bits q=p;while(!q.empty()){int v=q.pop();auto a=p&adjac[v];if(pc(a.r)<need-(v<64)||pc(a.c)<need-(v>=64)){p.erase(v);changed=true;++peels;}}}return p;}
 void emit(Bits q){
  U r=q.r|rows,c=q.c|cols;int n=pc(r),m=pc(c);assert(n>=threshold&&m>=threshold);
  ++leaves;++sizes[n][m];++detSizes[std::abs(det)];
  U ar=atoms(r),ac=atoms(c);int na=pc(ar),ma=pc(ac);
  if(na<=12||ma<=12)return;
  ++exceptional;std::cout<<na<<' '<<ma<<' '<<std::hex<<rows<<' '<<r<<' '<<c;
  for(U u=ar;u;u&=u-1){int x=first(u);U row=0;int j=0;for(U v=ac;v;v&=v-1,j++)if(positive(x,first(v)))row|=U(1)<<j;std::cout<<' '<<row;}
  std::cout<<std::dec<<'\n';
 }
 void bk(Bits R,Bits p,Bits x){
  ++nodes;int need=threshold-6;if(pc(R.r|p.r)<need||pc(R.c|p.c)<need)return;
  if(p.empty()){if(x.empty())emit(R);return;}
  int pivot=-1,best=-1;for(Bits all=p|x;!all.empty();){int v=all.pop(),score=(p&adjac[v]).size();if(score>best){pivot=v;best=score;}}
  assert(pivot>=0);
  Bits candidates=p-adjac[pivot];while(!candidates.empty()){
   int v=candidates.pop();Bits next=R;next.add(v);bk(next,p&adjac[v],x&adjac[v]);p.erase(v);x.add(v);
   if(pc(R.r|p.r)<need||pc(R.c|p.c)<need)break;
  }
 }
 void run(){
  Bits p{rowTie()&~rows,colTie()&~cols};int need=threshold-6;if(pc(p.r)<need||pc(p.c)<need)return;
  ++scanned;
  for(U u=p.r;u;u&=u-1){int x=first(u);for(U v=u&(u-1);v;v&=v-1){int y=first(v);if(pairOK(0,x,y))link(x,y);}for(U v=p.c;v;v&=v-1){int y=first(v);if(compatible(x,y))link(x,y+64);}}
  for(U u=p.c;u;u&=u-1){int x=first(u);for(U v=u&(u-1);v;v&=v-1){int y=first(v);if(pairOK(1,x,y))link(x+64,y+64);}}
  p=peel(p);if(pc(p.r)<need||pc(p.c)<need)return;++orbits;
  bk({},p,{});
 }
};
int main(int argc,char**argv){
 threshold=argc>1?std::atoi(argv[1]):13;assert(threshold>=7&&threshold<=63);prep();auto B=allBases();size_t low=argc>2?std::strtoull(argv[2],nullptr,10):0,high=argc>3?std::strtoull(argv[3],nullptr,10):B.size();assert(low<high&&high<=B.size());
 auto start=std::chrono::steady_clock::now();for(size_t i=low;i<high;i++){Search s(B[i]);s.run();if((i+1)%1000==0)std::cerr<<"PROGRESS "<<i+1<<" / "<<high<<" nodes "<<nodes<<" leaves "<<leaves<<" exceptions "<<exceptional<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";}
 std::cerr<<"COMPLETE "<<low<<" "<<high<<" threshold "<<threshold<<" scanned "<<scanned<<" surviving "<<orbits<<" peels "<<peels<<" nodes "<<nodes<<" leaves "<<leaves<<" exceptions "<<exceptional<<"\n";
 for(int n=threshold;n<64;n++)for(int m=threshold;m<64;m++)if(sizes[n][m])std::cerr<<"SIZE "<<n<<" "<<m<<" "<<sizes[n][m]<<"\n";
 for(int d=1;d<=14;d++)if(detSizes[d])std::cerr<<"DETLEAVES "<<d<<" "<<detSizes[d]<<"\n";
}
