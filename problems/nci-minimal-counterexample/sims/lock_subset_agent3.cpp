#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
struct Block{int source,mark;};
vector<Block> B;
array<vector<int>,18> incidents;
vector<unsigned> visit(1<<18);unsigned epoch=0;
vector<int> queuev(1<<18);
pair<bool,int> reachable(uint64_t H){
 ++epoch;int head=0,tail=1;queuev[0]=0;visit[0]=epoch;
 while(head<tail){int s=queuev[head++];if(s==(1<<18)-1)return {true,tail};
  for(int x=0;x<18;x++){
   int t=s^(1<<x);if(visit[t]==epoch)continue;bool ok=true;
   for(int i:incidents[x])if((H>>i)&1){auto b=B[i];if((s>>b.source&1)&&!(s&b.mark&~(1<<x))){ok=false;break;}}
   if(ok){visit[t]=epoch;queuev[tail++]=t;}
  }
 }
 return {false,tail};
}
int main(int argc,char**argv){
 vector<pair<int,int>> pairs;for(int a=2;a<6;a++)for(int b=a+1;b<6;b++)pairs.emplace_back(a,b);
 for(int g=0;g<3;g++)for(int u=0;u<6;u++){
  int t=(g+1)%3*6;auto [a,b]=pairs[u];int m1=(1<<t)|(1<<(t+a))|(1<<(t+b));int m2=(63<<t)^m1;
  B.push_back({6*g+u,m1});B.push_back({6*g+u,m2});
 }
 for(int i=0;i<36;i++)for(int x=0;x<18;x++)if(B[i].mark>>x&1)incidents[x].push_back(i);
 uint64_t full=(1ULL<<36)-1,best=full;auto [win,n]=reachable(full);cout<<"full "<<win<<" "<<n<<endl;
 for(int i=0;i<36;i++){auto [w,k]=reachable(full^(1ULL<<i));cout<<"remove "<<i<<" "<<w<<" "<<k<<endl;if(!w)best=full^(1ULL<<i);}
 if(best==full)return 0;
 mt19937 rng(3532);int nr=argc>1?atoi(argv[1]):100;vector<int> order(36);for(int i=0;i<36;i++)order[i]=i;
 for(int run=0;run<nr;run++){shuffle(order.begin(),order.end(),rng);uint64_t h=full;
  for(int i:order){uint64_t g=h^(1ULL<<i);if(!reachable(g).first)h=g;}
  if(__builtin_popcountll(h)<=__builtin_popcountll(best)){best=h;cout<<"best "<<__builtin_popcountll(best)<<" "<<hex<<best<<dec<<" states "<<reachable(best).second<<endl;}
 }
}
