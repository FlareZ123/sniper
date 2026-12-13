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
int main(int argc,char**argv){assert(argc>=3);int n=atoi(argv[1]),cap=argc>3?atoi(argv[3]):200000;Test t(n);std::ifstream f(argv[2],std::ios::binary);assert(f);std::vector<U> mins;U g;while(f.read((char*)&g,16))mins.push_back(g);unsigned long long passed=0,fail=0,seen=0,maxvisit=0;int maxpath=0;auto begin=std::chrono::steady_clock::now();
#pragma omp parallel reduction(+:passed,fail,seen) reduction(max:maxpath,maxvisit)
 {Canon can;
#pragma omp for schedule(dynamic,8)
 for(size_t i=0;i<mins.size();i++){U h=mins[i];assert(h&&t.ok(h,t.all));unsigned long long visits=0;int d=escape(h,t,can,cap,visits);seen+=visits;maxvisit=std::max(maxvisit,visits);if(d>=0){passed++;maxpath=std::max(maxpath,d);}else{fail++;
#pragma omp critical
 std::cout<<"FAIL n="<<n<<" graph6="<<g6(h,n)<<" d="<<d<<" visits="<<visits<<std::endl;}}}
 std::cerr<<"DESCENT n="<<n<<" nonzero-minima="<<mins.size()<<" passed="<<passed<<" failed="<<fail<<" max-escape-length="<<maxpath<<" total-visits="<<seen<<" max-visits="<<maxvisit<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;return fail?1:0;}
