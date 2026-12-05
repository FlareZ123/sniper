// Edge-rooted thresholds for two- and four-pole fragments.
// Build with the adjacent published frontier source.
#define main frontier_main
#include "cubic_bipartite_frontier_agent17.cpp"
#undef main
int main(int argc,char**argv){
 assert(argc==6);
 string action=argv[1];assert(action=="two"||action=="four");
 int n=atoi(argv[2]),start=atoi(argv[4]),end=atoi(argv[5]);assert(n>=6&&n<=28&&start>=0&&start<=end);
 ifstream in(argv[3]);assert(in);int idx=0;string row;Game game(n);
 long long tests=0,fail=0;int cap=7*(action=="four"?n-2:n)/13;
 while(idx<end&&getline(in,row)){if(idx++<start)continue;auto g=decode(n,row.substr(0,row.find(' ')));game.reset(g);
 for(int a=0;a<n;a++)for(Mask m=g[a]&((1u<<a)-1);m;m&=m-1){int b=bit(m);
 Mask U=action=="four"?full(n)&~(game.N[a]|game.N[b]):full(n)&~((1u<<a)|(1u<<b));
 tests++;if(!game.atmost(U,cap)){fail++;cout<<idx-1<<" "<<a<<" "<<b<<" "<<game.exact(U)<<"\n";}
 }}
 cerr<<action<<" n="<<n<<" start="<<start<<" end="<<idx<<" tests="<<tests<<" failures="<<fail<<"\n";
 return fail!=0;
}
