// Endpoint lower bound at q=7/2 on the established fixed-angle branch.
#define main a53_fixed_angle_main
#include "pf_fixed_angle_curvature_agent53.cpp"
#undef main
struct EBox{X x;int depth;};
int main(){X global={I::rat(2,7),range(0,1,3,125),range(0,1,1,40),range(9,20,1,2),range(21,10,16,5)};
 std::vector<EBox> todo{{global,0}};long long visits=0,passed=0;int maxd=0;I all;while(!todo.empty()){auto B=todo.back();todo.pop_back();visits++;maxd=std::max(maxd,B.depth);X b=B.x;bool ok=false;
  try{if(rootbox(b)&&b[4].l>I::rat(8,3).h){all=passed?hull(all,b[4]):b[4];passed++;ok=true;}}catch(std::runtime_error const&e){}
  if(ok)continue;
  if(B.depth>=32){std::cerr<<"FAIL "<<visits<<' '<<B.depth<<' '<<b[1]<<' '<<b[2]<<' '<<b[4]<<'\n';return 1;}
  int k=I128(B.x[1].h-B.x[1].l)*(global[2].h-global[2].l)>I128(B.x[2].h-B.x[2].l)*(global[1].h-global[1].l)?1:2;
  auto mid=B.x[k].mid();auto C=B;C.depth++;B.depth++;B.x[k].h=mid;C.x[k].l=mid;todo.push_back(C);todo.push_back(B);
 }
 if(visits!=2*passed-1)throw std::runtime_error("bad cover");std::cout<<"PASS endpoint lower "<<visits<<" leaves "<<passed<<" depth "<<maxd<<" A "<<all<<'\n';
}
