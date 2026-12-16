#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
using U=uint64_t;
struct Masks { U uz,uo,ut,vz,vo,vt; };
struct Solver {
 int n,d; U full; std::array<int,128> chips{}; std::array<std::array<int,3>,128> adj{};
 uint64_t supports=0,candidates=0,first_burn_fail=0,first_full_test_fail=0,rank_pass=0,fire_calls=0,burn_rounds=0;
 int pos[64],m=0,target=0; bool found=false; std::vector<int> witness;
 Solver(int n_,int d_):n(n_),d(d_),full((U(1)<<n)-1){for(int i=0;i<n;++i){adj[i]={(i+n-1)%n,(i+1)%n,n+i};adj[n+i]={n+(i+n-2)%n,n+(i+2)%n,i};}}
 inline U left(U x,int k)const{return ((x<<k)|(x>>(n-k)))&full;}
 inline U right(U x,int k)const{return (x>>k)|((x<<(n-k))&full);}
 inline std::pair<U,U> burn(const Masks &a,int q) {
  U bu=q<n?U(1)<<q:0,bv=q>=n?U(1)<<(q-n):0;
  for(;;){U x=left(bu,1),y=right(bu,1),z=bv; U nu=bu|((x|y|z)&a.uz)|(((x&y)|(x&z)|(y&z))&a.uo)|((x&y&z)&a.ut);
   x=left(bv,2);y=right(bv,2);z=bu;U nv=bv|((x|y|z)&a.vz)|(((x&y)|(x&z)|(y&z))&a.vo)|((x&y&z)&a.vt);
   if(nu==full&&nv==full)return {full,full};if(nu==bu&&nv==bv)return {bu,bv};bu=nu;bv=nv;
  }
 }
 Masks masks(const std::array<int,128>&a)const {Masks m{};for(int i=0;i<n;++i){U bit=U(1)<<i;switch(a[i]){case 0:m.uz|=bit;break;case 1:m.uo|=bit;break;case 2:m.ut|=bit;break;}switch(a[n+i]){case 0:m.vz|=bit;break;case 1:m.vo|=bit;break;case 2:m.vt|=bit;break;}}return m;}
 bool reaches(int q,const Masks& initial,std::pair<U,U> br){
  if(chips[q])return true;if(br.first==full&&br.second==full)return false;
  std::array<int,128>a=chips; auto [bu,bv]=br;int iterations=0;
  for(;;){++fire_calls;++iterations;assert(iterations<=2*n*n*d+1);
   U un_u=full^bu,un_v=full^bv;auto un=[&](int i){return i<n?((un_u>>i)&1):((un_v>>(i-n))&1);};
   // Every unburned vertex may fire the whole unburned set legally.
   for(int i=0;i<2*n;++i){int inc=0;bool ui=un(i);for(int j:adj[i])inc+=int(un(j))-int(ui);a[i]+=inc;assert(a[i]>=0);}
   if(a[q]>0)return true;auto b=burn(masks(a),q);bu=b.first;bv=b.second;if(bu==full&&bv==full)return false;
  }
 }
 bool reaches(int q,const Masks& a){if(chips[q])return true;return reaches(q,a,burn(a,q));}
 void test(const Masks& a){
  ++candidates;auto br=burn(a,target);if(br.first==full&&br.second==full){++first_burn_fail;return;}if(!reaches(target,a,br)){++first_full_test_fail;return;}
  // Try other lane at same empty column, then the diametric columns, then all vertices.
  if(!reaches(n+target,a))return;
  for(int j=1;j<n;++j){int i=(target+j)%n;if(!reaches(i,a)||!reaches(n+i,a))return;}
  ++rank_pass;found=true;witness.assign(chips.begin(),chips.begin()+2*n);
 }
 void assign(int j,int rem,Masks a){
  if(found)return;
  if(j==m){if(rem==0)test(a);return;}
  int i=pos[j],maxv=rem-(m-j-1);U bit=U(1)<<i;
  for(int total=1;total<=maxv;++total){for(int u=0;u<=total;++u){int v=total-u;chips[i]=u;chips[n+i]=v;Masks b=a;
    if(u){b.uz^=bit;if(u==1)b.uo|=bit;else if(u==2)b.ut|=bit;}if(v){b.vz^=bit;if(v==1)b.vo|=bit;else if(v==2)b.vt|=bit;}
    assign(j+1,rem-total,b);if(found)break;
   }if(found)break;}
  chips[i]=chips[n+i]=0;
 }
 bool canonical(U x){
  U y=x;while(y){int b=__builtin_ctzll(y);y&=y-1;if(b&&right(x,b)<x)return false;}
  // reflection i -> -i modulo n
  U rev=0;y=x;while(y){int b=__builtin_ctzll(y);y&=y-1;rev|=U(1)<<((n-b)%n);}
  y=rev;while(y){int b=__builtin_ctzll(y);y&=y-1;if((b?right(rev,b):rev)<x)return false;}return true;
 }
 void process(U x){
  if(!canonical(x))return;++supports;m=0;U y=x;while(y){int b=__builtin_ctzll(y);y&=y-1;pos[m++]=b;}
  int maxgap=-1;for(int j=0;j<m;++j){int next=j+1<m?pos[j+1]:n+pos[0],gap=next-pos[j];if(gap>maxgap){maxgap=gap;target=(pos[j]+gap/2)%n;}}
  assert(maxgap>=2&&!(x&(U(1)<<target)));assign(0,d,Masks{full,0,0,full,0,0});
 }
};
int main(int argc,char**argv){int n=atoi(argv[1]),d=argc>2?atoi(argv[2]):9,nt=argc>3?atoi(argv[3]):4;assert(2*d<n+2&&n>=5&&n<64);auto start=std::chrono::steady_clock::now();std::atomic<int> next{1};std::atomic<bool> found{false};std::vector<std::thread> threads;std::vector<Solver> sol;for(int t=0;t<nt;++t)sol.emplace_back(n,d);
 for(int t=0;t<nt;++t)threads.emplace_back([&,t]{Solver&s=sol[t];for(;;){int m=next.fetch_add(1);if(m>d||found)return; if(m==1)s.process(1);else{U y=(U(1)<<(m-1))-1,limit=U(1)<<(n-1);while(y<limit&&!s.found&&!found){s.process((y<<1)|1);U c=y&-y,r=y+c;y=(((r^y)>>2)/c)|r;}}if(s.found){found=true;return;}std::cerr<<"m="<<m<<" done by "<<t<<" cumulative "<<s.candidates<<"\n";}});
 for(auto&t:threads)t.join();uint64_t supports=0,candidates=0,burnfail=0,fullfail=0,pass=0,fire=0;for(auto&s:sol){supports+=s.supports;candidates+=s.candidates;burnfail+=s.first_burn_fail;fullfail+=s.first_full_test_fail;pass+=s.rank_pass;fire+=s.fire_calls;if(s.found){std::cout<<"WITNESS";for(int x:s.witness)std::cout<<" "<<x;std::cout<<"\n";}}
 std::cout<<"n="<<n<<" d="<<d<<" supports="<<supports<<" candidates="<<candidates<<" burnfail="<<burnfail<<" fullfail="<<fullfail<<" pass="<<pass<<" fire_calls="<<fire<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<" status="<<(found?"FOUND":"EXHAUSTED")<<"\n";
}
