// Complete full-angle continuous phase derivative cover, Agent 8.
#define PF_PHASE_NO_MAIN
#include "pf_phase_derivative_agent8.cpp"

struct Box{X x;int depth;};
int main(int argc,char**argv){
 int shard=argc>1?std::atoi(argv[1]):0;
 int denom=argc>2?std::atoi(argv[2]):40;
 int parts=argc>3?std::atoi(argv[3]):4;
 if(parts<=0||shard<0||shard>=parts||denom<40)throw std::runtime_error("invalid cover arguments");
 X global={range(1,4,2,7),range(0,1,3,125),range(0,1,1,denom),range(9,20,1,2),range(21,10,16,5)};
 X part=global;
 part[0]=I(global[0].l+(global[0].h-global[0].l)*shard/parts,global[0].l+(global[0].h-global[0].l)*(shard+1)/parts);
 const int gf[3]={5,2,3},gh[6]={80,35,10,35,10,20};
 const int Af[3]={20,1,8},Ah[6]={200,50,10,150,10,60};
 const int xf[3]={1,1,1},xh[6]={5,5,5,5,5,5};
 std::vector<Box>todo{{part,0}};long long visits=0,passed=0;int maxd=0;std::array<I,28> all{};
 while(!todo.empty()){auto B=todo.back();todo.pop_back();visits++;maxd=std::max(maxd,B.depth);X b=B.x;bool ok=false;
  try{if(rootbox(b)){auto ip=implicit(b);auto g=compose(phase(b).g,ip);ok=g[0].mag()<S;
      for(int i=0;i<3;i++)ok=ok&&g[1+i].mag()<I128(gf[i])*S&&ip.y[i][1].mag()<I128(Af[i])*S&&ip.y[i][0].mag()<I128(xf[i])*S;
      ok=ok&&g[2].mag()<I128(3)*S/2&&ip.y[1][1].mag()<S/2&&ip.y[1][0].mag()<S/10;
      for(int i=1;i<6;i++)ok=ok&&g[4+i].mag()<I128(gh[i])*S&&ip.yy[i][1].mag()<I128(Ah[i])*S&&ip.yy[i][0].mag()<I128(xh[i])*S;
      if(ok){std::array<I,28> out;int k=0;for(auto a:g)out[k++]=a;for(int u:{1,0}){for(auto a:ip.y)out[k++]=a[u];for(auto a:ip.yy)out[k++]=a[u];}for(int j=0;j<28;j++)all[j]=passed?hull(all[j],out[j]):out[j];passed++;}
   }}catch(std::runtime_error const&e){}
  if(ok)continue;
  if(B.depth>=45||visits>8000000){std::cerr<<"FAIL "<<visits<<" depth "<<B.depth<<" params "<<B.x[0]<<B.x[1]<<B.x[2]<<" contracted "<<b[3]<<b[4]<<'\n';return 1;}
  int k=-1;for(int j=0;j<3;j++){if(global[j].h-global[j].l<=1)continue;if(k<0){k=j;continue;}I128 lhs=I128(B.x[j].h-B.x[j].l)*(global[k].h-global[k].l),rhs=I128(B.x[k].h-B.x[k].l)*(global[j].h-global[j].l);if(lhs>rhs)k=j;}
  if(k<0)throw std::runtime_error("no split");auto mid=B.x[k].mid();if(mid<=B.x[k].l||mid>=B.x[k].h)throw std::runtime_error("split");auto C0=B;C0.depth++;B.depth++;B.x[k].h=mid;C0.x[k].l=mid;todo.push_back(C0);todo.push_back(B);
  if(visits%1000==0)std::cout<<"progress "<<visits<<" pass "<<passed<<" stack "<<todo.size()<<std::endl;
 }
 if(visits!=2*passed-1)throw std::runtime_error("bad cover");std::cout<<"PASS offbranch "<<shard<<'/'<<parts<<' '<<visits<<" leaves "<<passed<<" depth "<<maxd<<" bounds";for(auto a:all)std::cout<<' '<<a;std::cout<<std::endl;
}
