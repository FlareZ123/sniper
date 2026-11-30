// Exact three-good-slice extension check, reusing the integer clause solver.
// Generate cases: python3 robust_triangle_agent11.py pairs.txt three
// Build: g++ -O3 -std=c++20 check_triangle_three_good_agent11.cpp -o check_three
// Run: ./check_three three-orth.txt three-parallel.txt
#define main previous_robust_main
#include "check_triangle_robust_agent11.cpp"
#undef main
struct Projected {array<U,3> known; U unknown; int len;};
vector<Projected> PC;
void remap(int i,int j,int a,int b,bool orth){
 int ids[V],next=0,ip=1,jp=1;
 for(int z=0;z<i;++z)ip*=3;
 for(int z=0;z<j;++z)jp*=3;
 for(int x=0;x<V;++x){
  bool fixed=orth?(x<N||x/ip%3==a||x/jp%3==b):(x<2*N||x/ip%3==a);
  ids[x]=fixed?-1:next++;
 }
 assert(next==(orth?72:54)); PC.clear();
 for(int len:{3,4,6})for(auto p:paths[len]){
  Projected q{};q.len=len;
  for(int k=0;k<len;++k){
   int x=p[k];
   if(ids[x]<0)q.known[x/N]|=U(1)<<(x%N);
   else q.unknown|=U(1)<<ids[x];
  }
  PC.push_back(q);
 }
}
bool project_union(array<U,3> fixed,int budget,bool orth,U&res){
 Clauses c0,c1;
 for(auto q:PC){
  if(orth&&q.len!=6)continue;
  U u=q.unknown;int w=q.len==6?HARD:1;bool zero=true,one=true;
  for(int i=0;i<3;++i){zero&=!(q.known[i]&fixed[i]);one&=!(q.known[i]&~fixed[i]);}
  if(zero){if(!u){if(w>budget)return false;budget-=w;}else c0.push_back({u,w});}
  if(one){if(!u){if(w>budget)return false;budget-=w;}else c1.push_back({u,w});}
 }
 combine(c0);combine(c1);return solve(move(c0),move(c1),budget,0,0,res);
}
void check_file(const char* filename,bool orth){
 ifstream f(filename);assert(f);int i,j=0,a,b=0;array<int,4> old={-1,-1,-1,-1};string A,B,C;
 int n=0,entered=0;long long mx=0;calls=0;
 while(f>>i){
  if(orth)f>>j>>a>>b>>A>>B>>C;
  else f>>a>>A>>B>>C;
  assert(f);
  array<int,4> key={i,j,a,b};
  if(key!=old){remap(i,j,a,b,orth);old=key;}
  ++n;U res=0;long long start=calls;
  bool ok=project_union({parse(A),parse(B),parse(C)},orth?0:3,orth,res);
  mx=max(mx,calls-start);entered+=calls>start;
  if(ok){cerr<<"Unexpected completion "<<n<<" "<<A<<" "<<B<<" "<<C<<" "<<str(res)<<endl;exit(1);}
 }
 if(orth)assert(n==7310&&entered==4148&&calls==4148&&mx==1);
 else assert(n==8296&&entered==2416&&calls==2836&&mx==15);
 cout<<(orth?"orthogonal hard-only: ":"parallel/orthogonal budget 3: ")<<"UNSAT "<<n<<" entered "<<entered<<" calls "<<calls<<" max "<<mx<<endl;
}
int main(int argc,char**argv){
 assert(argc==3);
 for(int x=0;x<V;++x)for(int k:{1,3,9,27,81})for(int d:{1,2})adj[x].push_back(x+((x/k%3+d)%3-x/k%3)*k);
 for(int len:{3,4,6})for(int x=0;x<V;++x){array<int,6> p{};p[0]=x;dfs(x,x,1,len,p);}
 assert(paths[3].size()==405&&paths[4].size()==2430&&paths[6].size()==51840);
 check_file(argv[1],true);check_file(argv[2],false);
 return 0;
}
