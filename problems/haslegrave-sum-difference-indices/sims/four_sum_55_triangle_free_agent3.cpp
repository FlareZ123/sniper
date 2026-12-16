// Reuse the exact finite embedding solver from the 62-vertex witness.
#define main four_sum_62_previous_main
#include "four_sum_62_agent3.cpp"
#undef main
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int rad=argc>1?atoi(argv[1]):3;
 unsigned long long lim=argc>2?stoull(argv[2]):ULLONG_MAX;
 vector<V> refl={{0,0,0},{1,0,0},{0,1,0},{0,0,1}},root={{0,0,0}};
 auto g=make(rad,root,refl,true);
 int N;cin>>N;
 for(int z=0;z<N;z++){
  int id;cin>>id;vector<V>step(4);
  for(auto &a:step)for(int &x:a)cin>>x;
  for(int i=0;i<4;i++)step.push_back(sub({0,0,0},step[i]));
  auto h=make(rad,root,step,false);Solve sol(g,h,lim);bool ok=sol.run();
  cout<<id<<" "<<(ok?"YES":sol.timeout?"TIME":"NO")<<" "<<sol.nodes<<"\n";
 }
 return 0;
}
