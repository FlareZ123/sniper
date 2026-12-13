#define main enum_main
#include "enumdisk.cpp"
#undef main
#include <tuple>
int pop(U g){return __builtin_popcountll((uint64_t)g)+__builtin_popcountll((uint64_t)(g>>64));}
struct Node{int weight,dist;U g;bool operator<(const Node&o)const{return std::tie(weight,dist,g)>std::tie(o.weight,o.dist,o.g);}};
int escape(U g,Test&t,Canon&can,int cap,unsigned long long &visited){int w=pop(g),m=t.n*(t.n-1)/2;
 std::priority_queue<Node> q;std::unordered_set<U,Hash> seen;q.push({w,0,g});seen.insert(g);
 while(!q.empty()){
  Node x=q.top();q.pop();visited++;
  for(int e=0;e<m;e++){U h=x.g^(U(1)<<e);if(!t.ok(h,t.by[e]))continue;int ww=pop(h);if(ww<w)return x.dist+1;U z=can(h,t.n);if(seen.insert(z).second)q.push({ww,x.dist+1,z});}
  if(visited>(unsigned)cap)return -1;
 }return -2;
}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):12,cap=argc>2?atoi(argv[2]):200000;Test t(n);Canon c;std::ifstream f("/tmp/a81flip/bullfree-"+std::to_string(n)+".bin",std::ios::binary);U g=0;unsigned long long all=0,minima=0,passed=0,fail=0,seen=0,maxvisit=0;int maxpath=0;std::vector<U> minimaV;auto begin=std::chrono::steady_clock::now();while(f.read((char*)&g,n<=11?8:16)){all++;if(!g)continue;bool good=false;U z=g;while(z){int i=(uint64_t)z?__builtin_ctzll((uint64_t)z):64+__builtin_ctzll((uint64_t)(z>>64));z&=z-1;if(t.ok(g^(U(1)<<i),t.by[i])){good=true;break;}}if(!good)minimaV.push_back(g);}std::cerr<<"SCAN n="<<n<<" all="<<all<<" nonzero minima="<<minimaV.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
#pragma omp parallel reduction(+:passed,fail,seen) reduction(max:maxpath,maxvisit)
 {Canon can;
#pragma omp for schedule(dynamic,8)
 for(size_t i=0;i<minimaV.size();i++){U h=minimaV[i];unsigned long long visits=0;int d=escape(h,t,can,cap,visits);seen+=visits;maxvisit=std::max(maxvisit,visits);if(d>=0){passed++;maxpath=std::max(maxpath,d);}else{fail++;
#pragma omp critical
 std::cout<<"FAIL n="<<n<<" graph6="<<g6(h,n)<<" d="<<d<<" visits="<<visits<<std::endl;}}}
 std::cerr<<"DESCENT n="<<n<<" all="<<all<<" nonzero-minima="<<minimaV.size()<<" passed="<<passed<<" failed="<<fail<<" max-escape-length="<<maxpath<<" total-visits="<<seen<<" max-visits="<<maxvisit<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 return fail?1:0;}
